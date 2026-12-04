#!/usr/bin/env python3
"""Build a local Morphe parity bundle from an official merged APK and a tested APK."""

import argparse
import base64
from collections import defaultdict
import hashlib
import json
from pathlib import Path
import struct
import subprocess
import tempfile
from zipfile import ZIP_DEFLATED, ZIP_STORED, ZipFile


VERSION = "1.1.5"
STOCK_PACKAGE = "com.google.android.GoogleCamera"
MORPHE_PACKAGE = STOCK_PACKAGE + ".morphe"
STOCK_VERSION = "11.1.040.982810059.19"
PATCH_NAME = "Pixel Camera 1.1.5"
PATCH_DESCRIPTION = "Complete signed 1.1.5 feature set for the full Pixel Camera APKM."
HERE = Path(__file__).resolve().parent


def payload_entries(apk):
    entries = {}
    for entry in apk.infolist():
        name = entry.filename
        parent, _, basename = name.rpartition("/")
        if entry.is_dir() or basename == ".DS_Store" or name == "stamp-cert-sha256":
            continue
        if parent == "META-INF" and (basename == "MANIFEST.MF" or basename.endswith((".RSA", ".DSA", ".EC", ".SF"))):
            continue
        if any(character in name for character in "\t\r\n") or name in entries:
            raise ValueError(f"Unexpected duplicate or malformed APK entry: {name}")
        entries[name] = entry
    return entries


def fingerprint(entry):
    return entry.file_size, entry.CRC


def morphe_manifest(manifest):
    """Extract native libraries because Morphe still uses 4 KB ZIP alignment."""
    if not any(MORPHE_PACKAGE.encode(encoding) + b"\x00" in manifest for encoding in ("utf-8", "utf-16le")):
        raise ValueError("Prepare the .morphe reference APK before building or comparing the bundle")
    data = bytearray(manifest)
    xml_type, header_size, total_size = struct.unpack_from("<HHI", data)
    if xml_type != 0x0003 or total_size != len(data):
        raise ValueError("Expected a binary Android manifest")

    offset = header_size
    attribute_index = None
    while offset < total_size:
        kind, header_size, size = struct.unpack_from("<HHI", data, offset)
        end = offset + size
        if size < header_size or size < 8 or end > total_size:
            raise ValueError("Invalid Android manifest chunk")
        if kind == 0x0180:
            ids = struct.unpack_from(f"<{(size - header_size) // 4}I", data, offset + header_size)
            attribute_index = ids.index(0x010104EA)  # android.R.attr.extractNativeLibs
        elif kind == 0x0102 and attribute_index is not None:
            extension = offset + header_size
            first, stride, count = struct.unpack_from("<HHH", data, extension + 8)
            for index in range(count):
                attribute = extension + first + index * stride
                name = struct.unpack_from("<I", data, attribute + 4)[0]
                if name == attribute_index:
                    if data[attribute + 15] != 0x12:
                        raise ValueError("Expected a boolean extractNativeLibs attribute")
                    struct.pack_into("<I", data, attribute + 8, 0xFFFFFFFF)
                    struct.pack_into("<I", data, attribute + 16, 0xFFFFFFFF)
                    return bytes(data)
        offset = end
    raise ValueError("The reference APK is missing extractNativeLibs")


def git_delta(original, patched, work_dir):
    before, after = work_dir / "before.bin", work_dir / "after.bin"
    before.write_bytes(original)
    after.write_bytes(patched)
    result = subprocess.run(
        ["git", "diff", "--no-index", "--binary", "--no-color", "--no-ext-diff", "--", str(before), str(after)],
        capture_output=True, check=False,
    )
    if result.returncode != 1:
        raise RuntimeError(result.stderr.decode(errors="replace") or "Git could not generate a binary delta")
    _, _, encoded = result.stdout.partition(b"GIT binary patch\n")
    if not encoded or not encoded.startswith(b"delta "):
        return None
    lines = encoded.split(b"\n\n", 1)[0].splitlines()[1:]
    parts = []
    for line in lines:
        length = line[0] - 64 if line[0] <= 90 else line[0] - 70
        parts.append(base64.b85decode(line[1:])[:length])
    return b"".join(parts)


def add_patch_data(bundle, stock_apk, signed_apk, work_dir):
    prefix = "pixelcamera-parity/"
    with ZipFile(stock_apk) as stock, ZipFile(signed_apk) as signed:
        old_entries = payload_entries(stock)
        new_entries = payload_entries(signed)
        stock_by_content = defaultdict(list)
        for path, entry in sorted(old_entries.items()):
            if not path.startswith("res/"):
                stock_by_content[fingerprint(entry)].append(path)

        operations, stored = [], []
        bundled_files = {}
        counts = defaultdict(int)
        for index, (path, target) in enumerate(sorted(new_entries.items())):
            if target.compress_type == ZIP_STORED:
                stored.append(path)
            original = old_entries.get(path)
            target_fingerprint = fingerprint(target)
            # Morphe versions can assign different paths to the same resources,
            # including raw files and drawables. Supply the target resource set.
            bundled_resource = path.startswith("res/") or path in ("AndroidManifest.xml", "resources.arsc")
            if not bundled_resource and original is not None and fingerprint(original) == target_fingerprint:
                continue
            data = signed.read(target)
            if path == "AndroidManifest.xml":
                data = morphe_manifest(data)
            digest = hashlib.sha256(data).hexdigest()
            source = next(iter(stock_by_content.get(target_fingerprint, ())), None)
            if source is not None and not bundled_resource:
                operation, parameter = "copy", source
            elif not bundled_resource and original is not None and (
                path.startswith("classes") and path.endswith(".dex") or path.endswith(".so")
            ):
                original_data = stock.read(original)
                delta = git_delta(original_data, data, work_dir)
                if delta is None:
                    if path == "lib/arm64-v8a/libgcastartup.so":
                        raise ValueError("The native library must be reconstructed from the stock split")
                    operation = "file"
                else:
                    blob = f"data/{index}"
                    bundle.writestr(prefix + blob, delta, compress_type=ZIP_STORED)
                    operation, parameter = "delta", f"{hashlib.sha256(original_data).hexdigest()}:{blob}"
            else:
                operation = "file"
            if operation == "file":
                if digest not in bundled_files:
                    blob = f"data/{index}"
                    bundle.writestr(prefix + blob, data)
                    bundled_files[digest] = blob
                parameter = bundled_files[digest]
            counts[operation] += 1
            operations.append(f"{operation}\t{path}\t{target.file_size}\t{digest}\t{parameter}")

        bundle.writestr(prefix + "operations.tsv", "\n".join(operations) + "\n")
        bundle.writestr(prefix + "entries.txt", "\n".join(sorted(new_entries)) + "\n")
        bundle.writestr(prefix + "uncompressed-files.json", json.dumps({"extensions": [], "paths": stored}))
        print(f"Prepared {len(new_entries)} APK entries with operations {dict(counts)}", flush=True)


def compile_patch(args, work_dir):
    java = str(args.java.resolve())
    patcher = str(args.patcher.resolve())
    jvm_jar = work_dir / "patch.jar"
    subprocess.run([
        java, "-cp", str(args.kotlin_lib.resolve() / "*"), "org.jetbrains.kotlin.cli.jvm.K2JVMCompiler",
        "-jvm-target", "17", "-language-version", "2.2", "-no-stdlib", "-no-reflect", "-classpath", patcher,
        "-d", str(jvm_jar), str(HERE / "CompleteCameraPatch.kt"),
    ], check=True)
    dex_output = work_dir / "dex"
    dex_output.mkdir()
    subprocess.run([
        str(args.d8.resolve()), "--min-api", "31", "--lib", str(args.android_jar.resolve()),
        "--classpath", patcher, "--output", str(dex_output), str(jvm_jar),
    ], check=True)
    return jvm_jar, dex_output / "classes.dex"


def merge_stock_apk(args, work_dir):
    if args.stock_apk:
        return args.stock_apk
    merged = work_dir / "stock-merged.apk"
    launcher = work_dir / "MergeStock.java"
    launcher.write_text("""import app.morphe.patcher.apk.ApkMerger;
import java.io.File;

class MergeStock {
    public static void main(String[] args) {
        new ApkMerger().merge(new File(args[0]), new File(args[1]), true, null, true, null, false);
    }
}
""", encoding="utf-8")
    subprocess.run([
        str(args.java.resolve()), "-cp", str(args.patcher.resolve()),
        str(launcher), str(args.stock_apkm.resolve()), str(merged),
    ], check=True)
    return merged


def build(args):
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="parity-build-", dir=args.output.parent) as temporary:
        work_dir = Path(temporary).resolve()
        jvm_jar, classes_dex = compile_patch(args, work_dir)
        stock_apk = merge_stock_apk(args, work_dir)
        output = work_dir / args.output.name
        with ZipFile(output, "w", compression=ZIP_DEFLATED, compresslevel=9) as bundle:
            bundle.writestr("META-INF/MANIFEST.MF", "\r\n".join([
                "Manifest-Version: 1.0", "Name: Pixel Camera", f"Version: {VERSION}",
                "Source: https://github.com/akshayykadam/Pixel-Camera", "Author: Akshay Kadam",
                "License: GPLv3", "Patcher-Version: 1.8.0", "", "",
            ]))
            with ZipFile(jvm_jar) as code:
                for entry in code.infolist():
                    if entry.filename != "META-INF/MANIFEST.MF":
                        bundle.writestr(entry.filename, code.read(entry))
            bundle.write(classes_dex, "classes.dex")
            bundle.writestr("patches-list.json", json.dumps({
                "version": VERSION,
                "patches": [{"name": PATCH_NAME, "description": PATCH_DESCRIPTION, "default": True,
                             "dependencies": [], "compatiblePackages": [{"packageName": STOCK_PACKAGE,
                                 "name": "Pixel Camera", "apkFileType": "APK_REQUIRED", "targets": [{
                                     "version": STOCK_VERSION, "versionCodes": [69703284], "minSdk": 31,
                                     "description": "Full official Pixel Camera APKM",
                                 }]}]}],
            }, indent=2))
            add_patch_data(bundle, stock_apk, args.signed_apk, work_dir)
        output.replace(args.output)
    print(f"Created {args.output.resolve()}", flush=True)


def compare(args):
    with ZipFile(args.signed_apk) as reference, ZipFile(args.patched_apk) as output:
        expected = payload_entries(reference)
        actual = payload_entries(output)
        missing = sorted(expected.keys() - actual.keys())
        extras = sorted(actual.keys() - expected.keys())
        changed = []
        for name in sorted(expected.keys() & actual.keys()):
            if name == "pinlist.meta" and args.signed_output:
                continue  # The APK signer can regenerate ZIP byte offsets for prefetching.
            if name == "AndroidManifest.xml":
                if morphe_manifest(reference.read(name)) != output.read(name):
                    changed.append(name)
                continue
            if fingerprint(expected[name]) != fingerprint(actual[name]):
                changed.append(name)
                continue
            with reference.open(expected[name]) as left, output.open(actual[name]) as right:
                if hashlib.file_digest(left, "sha256").digest() != hashlib.file_digest(right, "sha256").digest():
                    changed.append(name)
        compressed = sorted(name for name in expected.keys() & actual.keys()
                            if expected[name].compress_type == ZIP_STORED and actual[name].compress_type != ZIP_STORED)
        for label, entries in (("Missing", missing), ("Extra", extras), ("Changed", changed),
                               ("Should be stored uncompressed", compressed)):
            print(f"{label}: {len(entries)}")
            print("\n".join(entries[:15]))
        if missing or extras or changed or compressed:
            raise SystemExit(1)
        print(f"Matched all {len(expected)} application entries with the Morphe native-library extraction setting")


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    commands = cli.add_subparsers(dest="command", required=True)
    create = commands.add_parser("build")
    stock = create.add_mutually_exclusive_group(required=True)
    stock.add_argument("--stock-apk", type=Path)
    stock.add_argument("--stock-apkm", type=Path)
    for name in ("signed-apk", "java", "kotlin-lib", "patcher", "d8", "android-jar", "output"):
        create.add_argument(f"--{name}", type=Path, required=True)
    validation = commands.add_parser("compare")
    validation.add_argument("--signed-apk", type=Path, required=True)
    validation.add_argument("--patched-apk", type=Path, required=True)
    validation.add_argument("--signed-output", action="store_true",
                            help="Allow the signer to regenerate APK prefetch offsets in pinlist.meta")
    args = cli.parse_args()
    (build if args.command == "build" else compare)(args)


if __name__ == "__main__":
    main()
