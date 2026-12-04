package app.morphe.patches.pixelcamera.parity

import app.morphe.patcher.patch.PatchException
import app.morphe.patcher.patch.rawResourcePatch
import java.io.File
import java.io.InputStream
import java.io.OutputStream
import java.io.RandomAccessFile
import java.security.MessageDigest
import java.util.zip.InflaterInputStream

private object BundleResources {
    fun open(name: String): InputStream = javaClass.classLoader.getResourceAsStream("pixelcamera-parity/$name")
        ?: throw PatchException("Missing Pixel Camera bundle entry $name")
}

private fun sha256(file: File): String {
    val digest = MessageDigest.getInstance("SHA-256")
    file.inputStream().buffered().use { stream ->
        val buffer = ByteArray(64 * 1024)
        while (true) {
            val count = stream.read(buffer)
            if (count == -1) break
            digest.update(buffer, 0, count)
        }
    }
    return digest.digest().joinToString("") { "%02x".format(it.toInt() and 255) }
}

private fun InputStream.requiredByte(): Int = read().also { check(it >= 0) { "Truncated binary patch" } }

private fun InputStream.deltaLength(): Long {
    var result = 0L
    for (shift in 0..56 step 7) {
        val value = requiredByte()
        result = result or ((value and 127).toLong() shl shift)
        if (value and 128 == 0) return result
    }
    error("Invalid binary patch length")
}

// Git's pack-delta format references byte ranges in the user's stock APK.
private fun applyDelta(source: File, patch: InputStream, output: OutputStream, expectedSize: Long) {
    RandomAccessFile(source, "r").use { original ->
        InflaterInputStream(patch).buffered().use { delta ->
            check(delta.deltaLength() == original.length() && delta.deltaLength() == expectedSize)
            val buffer = ByteArray(64 * 1024)
            var written = 0L
            while (written < expectedSize) {
                val opcode = delta.requiredByte()
                var count = 0
                if (opcode and 128 != 0) {
                    var offset = 0L
                    for (i in 0..3) {
                        if (opcode and (1 shl i) != 0) offset = offset or (delta.requiredByte().toLong() shl (8 * i))
                    }
                    for (i in 0..2) {
                        if (opcode and (16 shl i) != 0) count = count or (delta.requiredByte() shl (8 * i))
                    }
                    if (count == 0) count = 65536
                    check(offset + count <= original.length() && written + count <= expectedSize)
                    original.seek(offset)
                    var remaining = count
                    while (remaining > 0) {
                        val chunk = minOf(remaining, buffer.size)
                        original.readFully(buffer, 0, chunk)
                        output.write(buffer, 0, chunk)
                        remaining -= chunk
                    }
                } else {
                    count = opcode
                    check(count > 0 && written + count <= expectedSize)
                    for (i in 0 until count) buffer[i] = delta.requiredByte().toByte()
                    output.write(buffer, 0, count)
                }
                written += count
            }
            check(delta.read() == -1) { "Unexpected data after binary patch" }
        }
    }
}

private fun bundledLines(name: String): List<String> = BundleResources.open(name).bufferedReader().use { it.readLines() }

private fun safeEntry(root: File, path: String): File {
    check(path.isNotEmpty() && path.split('/').none { it in setOf("", ".", "..") } && '\\' !in path) {
        "Invalid APK entry $path"
    }
    return root.resolve(path)
}

@Suppress("unused")
val completePixelCameraPatch = rawResourcePatch(
    name = "Pixel Camera 1.1.5",
    description = "Applies the complete signed 1.1.5 feature set. Use the full Pixel Camera 11.1.040.982810059.19 APKM and select this patch alone.",
    default = true
) {
    compatibleWith("com.google.android.GoogleCamera" to setOf("11.1.040.982810059.19"))
    execute {
        val inputNames = listApkEntries().toSet()
        val manifest = get("AndroidManifest.xml")
        val root = get("pinlist.meta").parentFile
        val workspace = manifest.parentFile
        val targetNames = bundledLines("entries.txt").toSet()
        val staged = workspace.resolve("pixelcamera-parity-stage")
        check(staged.mkdir()) { "Could not create Pixel Camera patch staging directory" }
        try {
            val instructions = bundledLines("operations.tsv")
            val outputs = instructions.map { line ->
                val (operation, path, size, hash, value) = line.split('\t')
                val destination = safeEntry(staged, path)
                check(destination.parentFile.isDirectory || destination.parentFile.mkdirs())
                fun stockEntry(name: String): File {
                    if (name !in inputNames) throw PatchException("Missing $name. Select the complete Pixel Camera APKM.")
                    val file = safeEntry(root, name)
                    return if (file.isFile || name.startsWith("res/")) file else get(name)
                }
                try {
                    destination.outputStream().buffered().use { output ->
                        when (operation) {
                            "copy" -> stockEntry(value).inputStream().use { it.copyTo(output) }
                            "delta" -> {
                                val (sourceHash, blob) = value.split(':', limit = 2)
                                val source = stockEntry(path)
                                check(sha256(source) == sourceHash) { "Stock file checksum differs" }
                                BundleResources.open(blob).use { applyDelta(source, it, output, size.toLong()) }
                            }
                            "file" -> BundleResources.open(value).use { it.copyTo(output) }
                            else -> error("Unknown binary patch operation $operation")
                        }
                    }
                    check(destination.length() == size.toLong() && sha256(destination) == hash) {
                        "Patched file checksum differs"
                    }
                } catch (error: Exception) {
                    throw PatchException("Could not patch $path. Use the complete supported Pixel Camera APKM.", error)
                }
                path to destination
            }

            val missing = targetNames - inputNames - outputs.map { it.first }.toSet()
            if (missing.isNotEmpty()) throw PatchException("Missing ${missing.first()}. Select the complete Pixel Camera APKM.")

            outputs.forEach { (path, source) ->
                val destination = safeEntry(root, path)
                check(destination.parentFile.isDirectory || destination.parentFile.mkdirs())
                if (destination.exists()) check(destination.delete()) { "Could not replace $path" }
                check(source.renameTo(destination)) { "Could not stage $path" }
            }
            // In raw mode the patcher tracks files removed from its root resource workspace.
            (inputNames - targetNames).filter { it.isNotEmpty() && !it.endsWith('/') && !it.startsWith("META-INF/") }
                .forEach { path ->
                    if (path.startsWith("res/")) {
                        safeEntry(root, path).let { if (it.exists()) check(it.delete()) { "Could not remove $path" } }
                    } else {
                        delete(path)
                    }
                }
            BundleResources.open("uncompressed-files.json").use { input ->
                workspace.resolve("uncompressed-files.json").outputStream().use { input.copyTo(it) }
            }
        } finally {
            staged.deleteRecursively()
        }
    }
}
