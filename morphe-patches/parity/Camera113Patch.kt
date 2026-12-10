package app.morphe.patches.pixelcamera.parity

import app.morphe.patcher.patch.PatchException
import app.morphe.patcher.patch.rawResourcePatch
import com.reandroid.json.JSONArray
import com.reandroid.json.JSONObject
import java.io.File
import java.io.InputStream
import java.security.MessageDigest
import java.util.zip.ZipInputStream

private const val stockPackage = "com.google.android.GoogleCamera"
private const val looksLibrary = "lib/arm64-v8a/libpropatcher.so"

private fun resource(path: String): InputStream =
    object {}.javaClass.classLoader.getResourceAsStream("camera-11.3/$path")
        ?: throw PatchException("Missing Camera 11.3 patch resource $path")

private fun digest(file: File): String {
    val sha = MessageDigest.getInstance("SHA-256")
    file.inputStream().use { input ->
        val buffer = ByteArray(65536)
        while (true) {
            val count = input.read(buffer)
            if (count < 0) break
            sha.update(buffer, 0, count)
        }
    }
    return sha.digest().joinToString("") { "%02x".format(it.toInt() and 255) }
}

private fun unpackResourcesZip(apkRoot: File) {
    apkRoot.resolve("res").deleteRecursively()
    val canonicalRoot = apkRoot.canonicalPath + File.separator
    resource("resources.zip").use { stream ->
        ZipInputStream(stream).use { zip ->
            while (true) {
                val entry = zip.nextEntry ?: break
                if (entry.isDirectory) continue
                val target = apkRoot.resolve(entry.name)
                if (!target.canonicalPath.startsWith(canonicalRoot)) {
                    throw PatchException("Unsafe resource path ${entry.name}")
                }
                target.parentFile?.mkdirs()
                target.outputStream().use { output -> zip.copyTo(output) }
            }
        }
    }
}

private fun updateUncompressedFiles(workspace: File) {
    val target = workspace.resolve("uncompressed-files.json")
    val json = if (target.isFile) JSONObject(target.readText()) else JSONObject()
    val kept = LinkedHashSet<String>()
    json.optJSONArray("paths")?.let { existing ->
        for (index in 0 until existing.length()) {
            val path = existing.getString(index)
            if (!path.startsWith("res/")) {
                kept.add(path)
            }
        }
    }
    resource("uncompressed-resources.txt").bufferedReader().useLines { lines ->
        lines.filter { it.isNotEmpty() }.forEach { kept.add(it) }
    }
    val pathsArray = JSONArray()
    kept.forEach { pathsArray.put(it) }
    json.put("paths", pathsArray)
    target.writeText(json.toString())
}

@Suppress("unused")
val pixelCamera113Patch = rawResourcePatch(
    name = "Pixel Camera 11.3 Custom Looks Beta",
    description = "Includes the Camera 11.3 feature set, custom .cube Looks, Look restoration, and photo sharpness and noise reduction fixes. Requires the complete APKM and Android 17.",
    default = true,
) {
    compatibleWith(stockPackage to setOf("11.3.038.1025013078.20"))
    execute {
        val entries = listApkEntries().toSet()
        // Keep the input's stock, device-specific models. The patch only
        // requires the camera library and the Portrait models it selects.
        val required = listOf(
            "lib/arm64-v8a/libgcastartup.so",
            "assets/1c33c30c31a74d99b66f54c22014a27a/1c33c30c31a74d99b66f54c22014a27a.uncompressed",
            "assets/midasnet_mobilenetv2_dptmqn_dec256_sep_082421_384_384_fp16_opt.tflite.uncompressed",
            "assets/portrait_matting_mask_1024_768.tflite.uncompressed",
            "assets/matting_v2_768.f16.tflite.uncompressed",
        )
        val missing = required.firstOrNull { it !in entries }
        if (missing != null) throw PatchException("Missing $missing. Select the complete Pixel Camera 11.3 APKM.")
        val files = resource("stock-dex-sha256.txt").bufferedReader().use { it.readLines() }.map { line ->
            val (name, sha) = line.split('\t')
            val file = get(name)
            if (digest(file) != sha) throw PatchException("Unexpected $name. Select the supported Pixel Camera 11.3 APKM.")
            name to file
        }
        val workspace = get("AndroidManifest.xml").parentFile
        val apkRoot = get("pinlist.meta").parentFile
        unpackResourcesZip(apkRoot)
        updateUncompressedFiles(workspace)
        val library = apkRoot.resolve(looksLibrary)
        library.parentFile.mkdirs()
        resource(looksLibrary).use { input -> library.outputStream().use { input.copyTo(it) } }
        files.forEach { (name, file) ->
            resource(name).use { input -> file.outputStream().use { input.copyTo(it) } }
        }
    }
}
