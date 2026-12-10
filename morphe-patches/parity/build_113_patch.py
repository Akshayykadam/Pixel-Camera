#!/usr/bin/env python3
"""Build the Android 17 Pixel Camera 1.1.6 Morphe bundle (.mpp) and optional standalone Eng APK."""

import argparse
from base64 import b64decode
import hashlib
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
from zipfile import ZIP_DEFLATED, ZIP_STORED, ZipFile, ZipInfo

from port_113_features import (
    PORTRAIT_DEPTH_MODEL,
    PORTRAIT_HAIR_MODEL,
    PORTRAIT_MATTING_MODEL,
    PORTRAIT_SEGMENTER,
    patch_camera_metadata,
    patch_capture,
    patch_compatibility_and_immersive,
    patch_content_provider_and_pro_and_creator,
    patch_looks,
    patch_native_flags,
    patch_portrait,
    patch_quick_access,
    patch_video,
    patch_zoom_and_focal_cycling,
    replace_once,
)
from port_113_settings import patch_settings, patch_settings_resources


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
PAYLOAD = "camera-11.3/"
STOCK_PACKAGE = "com.google.android.GoogleCamera"
MORPHE_PACKAGE = "com.google.android.GoogleCamera.morphe"
ENG_PACKAGE = "com.google.android.GoogleCameraEng"
STOCK_VERSION = "11.3.038.1025013078.20"
PATCH_VERSION = "1.1.6"
LOOKS_LIBRARY = "lib/arm64-v8a/libpropatcher.so"
DEX_DIRS = {
    "classes.dex": "smali",
    "classes2.dex": "smali_classes2",
    "classes3.dex": "smali_classes3",
    "classes4.dex": "smali_classes4",
}
PREBUILT_RESOURCES = (
    "AndroidManifest.xml",
    "resources.arsc",
    "res/layout/options_bottomsheet_tab.xml",
)


def patch_smali(decoded, package_name, fast_night_sight=False):
    sys.path.insert(0, str(ROOT))
    import build_and_patch_pixelcamera as camera

    camera.APKTOOL_DIR = str(decoded)
    camera.patch_disabled_capture_features("ksv", "kqi", "kqg", ("n", "u"), "rgt")

    patch_native_flags(decoded)
    patch_portrait(decoded)
    patch_quick_access(decoded)
    patch_camera_metadata(decoded)
    patch_looks(decoded, camera)
    patch_capture(decoded)
    if fast_night_sight:
        patch_fast_night_sight(decoded)
    patch_video(decoded)
    patch_zoom_and_focal_cycling(decoded)
    patch_compatibility_and_immersive(decoded)
    patch_content_provider_and_pro_and_creator(decoded, package_name=package_name)
    patch_settings(decoded, STOCK_VERSION, PATCH_VERSION)

    # Stock classes2.dex is near the 64K method-reference limit. Move touched
    # classes into classes4.dex without changing any class descriptors.
    for name in ("rix.smali", "uyz.smali", "qzg.smali", "mjw.smali", "mka.smali", "mjs.smali", "jnt.smali", "qyx.smali"):
        src = decoded / "smali_classes2" / name
        if src.exists():
            src.rename(decoded / "smali_classes4" / name)


def patch_fast_night_sight(decoded):
    path = decoded / "smali/mwt.smali"
    anchor = "    invoke-virtual {v8}, Lmtm;->a()Lcom/google/googlex/gcam/BuildPayloadBurstSpecOptions;"
    replace_once(
        path,
        anchor,
        "    move-object/from16 v9, p3\n\n"
        "    invoke-static {v1, v8, v9}, Lmwt;->applyFastNightSightBudget(Lmzd;Lmtm;Lvpd;)V\n\n"
        + anchor,
        ".method public final h(Lmzd;Lvpi;Lvpd;",
    )
    with path.open("a", encoding="utf-8") as smali:
        smali.write("\n" + (HERE / "fast_night_sight_113.smali").read_text(encoding="utf-8"))


def distinguish_shadows_look(res_dir):
    labels = re.compile(
        r'<string name="(?P<name>sauce_shadows_label|sauce_label_content_description|manual_shadows|shadows)"'
        r'[^>]*>(?P<value>[^<]*)</string>'
    )
    english = re.compile(r"values(?:-en(?:-r[A-Z]{2})?|-b\+en(?:\+[^-]+)*)?")
    placeholder = re.compile(r"%1\$s|%s")
    for strings_xml in (res_dir / "res").glob("values*/strings.xml"):
        source = strings_xml.read_text(encoding="utf-8")
        entries = {match["name"]: match for match in labels.finditer(source)}
        look = entries.get("sauce_shadows_label")
        if look is None or all(look["value"] != entries[name]["value"]
                               for name in ("manual_shadows", "shadows") if name in entries):
            continue

        locale = strings_xml.parent.name
        if english.fullmatch(locale) and locale != "values-en-rXA":
            label = "Deep Shadows"
        elif template := entries.get("sauce_label_content_description"):
            label = placeholder.sub(lambda _: look["value"], template["value"], count=1)
            if label == template["value"]:
                continue
        else:
            continue
        start, end = look.span("value")
        strings_xml.write_text(source[:start] + label + source[end:], encoding="utf-8")


def patch_resources(res_dir):
    sys.path.insert(0, str(ROOT))
    import build_and_patch_pixelcamera as camera

    previous = camera.APKTOOL_DIR
    camera.APKTOOL_DIR = str(res_dir)
    try:
        camera.patch_app_name()
    finally:
        camera.APKTOOL_DIR = previous

    distinguish_shadows_look(res_dir)
    patch_settings_resources(res_dir / "res")

    styles_xml = res_dir / "res/values/styles.xml"
    if styles_xml.exists():
        styles = styles_xml.read_text(encoding="utf-8")
        target = '<style name="Theme.Camera" parent="@style/Theme.GoogleMaterial3.Dark.NoActionBar">'
        if target in styles and "android:windowLayoutInDisplayCutoutMode" not in styles:
            cutout = (
                '        <item name="android:windowLayoutInDisplayCutoutMode">@integer/m3c_window_layout_in_display_cutout_mode</item>\n'
                '        <item name="android:windowTranslucentStatus">false</item>\n'
            )
            styles_xml.write_text(styles.replace(target, target + "\n" + cutout, 1), encoding="utf-8")

    tab_xml = res_dir / "res/layout/options_bottomsheet_tab.xml"
    if tab_xml.exists():
        tab = tab_xml.read_text(encoding="utf-8")
        tab = tab.replace('android:layout_marginBottom="48.0dp"', 'android:layout_marginBottom="0.0dp"')
        tab_xml.write_text(tab, encoding="utf-8")

    yml = res_dir / "apktool.yml"
    if yml.exists():
        yml_text = yml.read_text(encoding="utf-8")
        yml_text = re.sub(r"minSdkVersion:\s*\d+", "minSdkVersion: 30", yml_text)
        yml_text = re.sub(r"targetSdkVersion:\s*\d+", "targetSdkVersion: 35", yml_text)
        yml.write_text(yml_text, encoding="utf-8")


def patch_manifest_for_package(manifest_path, target_package):
    content = manifest_path.read_text(encoding="utf-8")
    content = content.replace("    <queries>\n", """    <queries>
        <intent>
            <action android:name="android.intent.action.VIEW"/>
            <data android:scheme="content" android:mimeType="image/*"/>
        </intent>
        <intent>
            <action android:name="android.intent.action.VIEW"/>
            <data android:mimeType="image/*"/>
        </intent>
        <intent>
            <action android:name="android.provider.action.REVIEW"/>
            <data android:mimeType="image/*"/>
        </intent>
        <intent>
            <action android:name="android.provider.action.REVIEW_SECURE"/>
            <data android:mimeType="image/*"/>
        </intent>
        <intent>
            <action android:name="com.android.camera.action.REVIEW"/>
            <data android:mimeType="image/*"/>
        </intent>
        <intent>
            <action android:name="com.google.android.apps.photos.mars.api.ACTION_REVIEW"/>
            <data android:mimeType="image/*"/>
        </intent>
        <intent>
            <action android:name="com.google.android.apps.photos.mars.api.ACTION_REVIEW_SECURE"/>
            <data android:mimeType="image/*"/>
        </intent>
""", 1)
    content = content.replace(f'package="{STOCK_PACKAGE}"', f'package="{target_package}"')
    content = content.replace(
        f'android:name="{STOCK_PACKAGE}.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION"',
        f'android:name="{target_package}.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION"',
    )
    content = content.replace(
        f'android:host="{STOCK_PACKAGE}"',
        f'android:host="{target_package}"',
    )
    for suffix in ("DebugContentProvider", "DbDebugDumper", "MetricsProvider", "fileprovider", "mlkitinitprovider"):
        content = content.replace(
            f'android:authorities="{STOCK_PACKAGE}.{suffix}"',
            f'android:authorities="{target_package}.{suffix}"',
        )
    content = content.replace(
        f'android:authorities="{STOCK_PACKAGE}"',
        f'android:authorities="{target_package}.search"',
    )

    if target_package == ENG_PACKAGE:
        content = content.replace(
            'android:authorities="com.google.android.apps.camera.specialtypes.SpecialTypesProvider"',
            f'android:authorities="{ENG_PACKAGE}.specialtypes.SpecialTypesProvider;com.google.android.apps.camera.specialtypes.SpecialTypesProviderEng" android:grantUriPermissions="true"',
        )
    else:
        content = content.replace(
            'android:authorities="com.google.android.apps.camera.specialtypes.SpecialTypesProvider"',
            f'android:authorities="{target_package}.specialtypes.SpecialTypesProvider" android:grantUriPermissions="true"',
        )

    content = content.replace('android:extractNativeLibs="false"', 'android:extractNativeLibs="true"')
    content = content.replace('android:requiredSplitTypes=""', "")
    content = content.replace('android:splitTypes=""', "")
    for meta in ("splits", "derived\\.apk\\.id"):
        content = re.sub(rf'<meta-data android:name="com\.android\.vending\.{meta}"[^>]*/>', "", content)
    for meta in ("source", "type"):
        content = re.sub(rf'<meta-data android:name="com\.android\.stamp\.{meta}"[^>]*/>', "", content)

    for alias in ("com.android.camera.CameraLauncher", "com.android.camera.CameraImageActivity"):
        plain = f'<activity-alias android:exported="true" android:name="{alias}"'
        if plain in content:
            content = content.replace(
                plain,
                f'<activity-alias android:exported="true" android:label="@string/app_name" android:name="{alias}"',
            )
    act = 'android:name="com.google.android.apps.camera.activity.main.CameraActivity"'
    if act in content and 'android:label="@string/app_name"' not in content.split(act)[0].split("<activity")[-1]:
        content = content.replace(act, f'android:label="@string/app_name" {act}')

    photos_visibility_alias = """        <activity-alias android:exported="true" android:icon="@mipmap/adaptiveproduct_pixelcamera" android:label="@string/app_name" android:name="com.android.camera.PhotosVisibilityAlias" android:targetActivity="com.google.android.apps.camera.activity.main.CameraActivity">
            <intent-filter>
                <action android:name="android.intent.action.ATTACH_DATA"/>
                <category android:name="android.intent.category.DEFAULT"/>
                <data android:mimeType="image/*"/>
            </intent-filter>
            <intent-filter>
                <action android:name="android.intent.action.VIEW"/>
                <category android:name="android.intent.category.DEFAULT"/>
                <data android:mimeType="image/*"/>
            </intent-filter>
            <intent-filter>
                <action android:name="android.intent.action.SEND"/>
                <category android:name="android.intent.category.DEFAULT"/>
                <data android:mimeType="image/*"/>
            </intent-filter>
        </activity-alias>"""
    if "PhotosVisibilityAlias" not in content and "</activity-alias>" in content:
        launcher_end = content.find("</activity-alias>") + len("</activity-alias>")
        content = content[:launcher_end] + "\n" + photos_visibility_alias + content[launcher_end:]

    lut_activity = '        <activity android:name="com.google.android.patch.cameralooks.TomteLutActivity" android:exported="false" android:theme="@android:style/Theme.DeviceDefault.NoActionBar"/>'
    if "com.google.android.patch.cameralooks.TomteLutActivity" not in content and "</application>" in content:
        content = content.replace("</application>", lut_activity + "\n    </application>", 1)

    content = re.sub(r'android:compileSdkVersion="[^"]*"', 'android:compileSdkVersion="35"', content)
    content = re.sub(r'android:compileSdkVersionCodename="[^"]*"', 'android:compileSdkVersionCodename="15"', content)
    content = re.sub(r'platformBuildVersionCode="[^"]*"', 'platformBuildVersionCode="35"', content)
    content = re.sub(r'platformBuildVersionName="[^"]*"', 'platformBuildVersionName="15"', content)
    manifest_path.write_text(content, encoding="utf-8")


def find_sdk_tool(name):
    candidates = sorted((Path.home() / "Library/Android/sdk/build-tools").glob(f"*/{name}"))
    if candidates:
        return str(candidates[-1])
    found = shutil.which(name)
    if not found:
        raise FileNotFoundError(f"Could not find {name} in PATH or Android SDK build-tools")
    return found


def assemble_dexes(args, decoded, out_dir):
    out_dir.mkdir(parents=True, exist_ok=True)
    for name, source_dir in DEX_DIRS.items():
        subprocess.run([
            args.java, "-cp", args.patcher, "com.android.tools.smali.smali.Main", "assemble",
            "-o", out_dir / name, decoded / source_dir,
        ], check=True)


def read_looks_library():
    loader = (ROOT / "smali_patches/TomteProPatcherLoader.smali").read_text(encoding="utf-8")
    payload = re.search(r'SO_BASE64:Ljava/lang/String; = "([^"]+)"', loader)
    size = re.search(r"EXPECTED_SIZE:I = (0x[0-9a-f]+)", loader)
    if payload is None or size is None:
        raise ValueError("Missing embedded 1.1.5 Looks library")
    library = b64decode(payload[1], validate=True)
    if len(library) != int(size[1], 16) or not library.startswith(b"\x7fELF"):
        raise ValueError("Invalid embedded Looks library")
    return library


def build_signed_eng_apk(args, stock_merged, res_eng_apk, dex_dir, output_apk, looks_library):
    sys.path.insert(0, str(ROOT))
    import build_and_patch_pixelcamera as camera

    camera.ensure_keystore()
    keystore = ROOT / "keystore/debug.keystore"
    if output_apk.exists():
        output_apk.unlink()
    with tempfile.TemporaryDirectory(prefix="camera-113-eng-", dir=output_apk.parent) as tmp:
        tmp_dir = Path(tmp)
        unaligned = tmp_dir / "unaligned.apk"
        aligned = tmp_dir / "aligned.apk"

        replacements = {LOOKS_LIBRARY: looks_library}
        res_compress = {}
        with ZipFile(res_eng_apk) as res_zip:
            for info in res_zip.infolist():
                name = info.filename
                if name in ("AndroidManifest.xml", "resources.arsc") or name.startswith("res/"):
                    replacements[name] = res_zip.read(name)
                    res_compress[name] = info.compress_type
        for dex_name in DEX_DIRS:
            replacements[dex_name] = (dex_dir / dex_name).read_bytes()
            res_compress[dex_name] = ZIP_STORED

        # Python stdlib zipfile defaults ZIP64_LIMIT to 2 GiB (0x7fffffff), which writes
        # ZIP64 extra fields that Android zipalign rejects on 2-4 GiB APKs.
        import zipfile as _zipfile
        prev_limit = _zipfile.ZIP64_LIMIT
        _zipfile.ZIP64_LIMIT = (1 << 32) - 1
        try:
            with ZipFile(stock_merged, "r") as src, ZipFile(unaligned, "w", allowZip64=False) as dst:
                for info in src.infolist():
                    name = info.filename
                    if name.startswith("META-INF/") or name.startswith("res/") or name in replacements:
                        continue
                    new_info = ZipInfo(name, info.date_time)
                    new_info.compress_type = info.compress_type
                    new_info.external_attr = info.external_attr
                    with src.open(info, "r") as stream:
                        dst.writestr(new_info, stream.read(), compress_type=info.compress_type)
                for name, payload in replacements.items():
                    new_info = ZipInfo(name)
                    comp_type = res_compress.get(name, ZIP_DEFLATED)
                    if name == "resources.arsc" or name.endswith((".dex", ".so")):
                        comp_type = ZIP_STORED
                    new_info.compress_type = comp_type
                    dst.writestr(new_info, payload, compress_type=comp_type)
        finally:
            _zipfile.ZIP64_LIMIT = prev_limit

        subprocess.run([find_sdk_tool("zipalign"), "-f", "-P", "16", "4", str(unaligned), str(aligned)], check=True)
        unaligned.unlink(missing_ok=True)
        if output_apk.exists():
            output_apk.unlink()
        subprocess.run([
            find_sdk_tool("apksigner"), "sign",
            "--ks", str(keystore),
            "--ks-pass", "pass:android",
            "--key-pass", "pass:android",
            "--v1-signing-enabled", "true",
            "--v2-signing-enabled", "true",
            "--v3-signing-enabled", "true",
            # Avoid startup timeouts while ART reads DEX from an incremental install.
            "--v4-signing-enabled", "false",
            "--out", str(output_apk),
            str(aligned),
        ], check=True)
        output_apk.with_suffix(output_apk.suffix + ".idsig").unlink(missing_ok=True)
        aligned.unlink(missing_ok=True)


def build(args):
    with ZipFile(args.stock_merged) as stock:
        for model in (PORTRAIT_SEGMENTER, PORTRAIT_DEPTH_MODEL, PORTRAIT_MATTING_MODEL, PORTRAIT_HAIR_MODEL):
            stock.getinfo(f"assets/{model}")
    looks_library = read_looks_library()
    with tempfile.TemporaryDirectory(prefix="camera-113-", dir=args.output.parent) as temporary:
        temp = Path(temporary).resolve()

        # 1. Decode and patch resources + compile binary manifests for .morphe and Eng.
        res_base = temp / "res_base"
        subprocess.run([
            args.java, "-jar", ROOT / "tools/apktool.jar", "d", "-s", "--no-assets",
            "-o", res_base, args.stock_base,
        ], check=True)
        patch_resources(res_base)
        stock_manifest = (res_base / "AndroidManifest.xml").read_text(encoding="utf-8")

        patch_manifest_for_package(res_base / "AndroidManifest.xml", MORPHE_PACKAGE)
        res_morphe_apk = temp / "res-morphe.apk"
        subprocess.run([
            args.java, "-jar", ROOT / "tools/apktool.jar", "b", "-f",
            "-o", res_morphe_apk, res_base,
        ], check=True)

        res_eng_apk = None
        if args.signed_apk is not None:
            (res_base / "AndroidManifest.xml").write_text(stock_manifest, encoding="utf-8")
            patch_manifest_for_package(res_base / "AndroidManifest.xml", ENG_PACKAGE)
            res_eng_apk = temp / "res-eng.apk"
            subprocess.run([
                args.java, "-jar", ROOT / "tools/apktool.jar", "b", "-f",
                "-o", res_eng_apk, res_base,
            ], check=True)

        # 2. Decode stock dexes in raw mode and assemble .morphe dex payload.
        decoded = temp / "decoded"
        subprocess.run([
            args.java, "-jar", ROOT / "tools/apktool.jar", "d", "-r", "--no-assets",
            "-o", decoded, args.stock_base,
        ], check=True)
        patch_smali(decoded, MORPHE_PACKAGE, fast_night_sight=args.fast_night_sight_experiment)
        morphe_dex = temp / "dex-morphe"
        assemble_dexes(args, decoded, morphe_dex)

        dex_checksums = []
        with ZipFile(args.stock_base) as stock:
            for name in DEX_DIRS:
                dex_checksums.append(f"{name}\t{hashlib.sha256(stock.read(name)).hexdigest()}\n")

        # 3. Compile Camera113Patch.kt -> dex (zero runtime arsclib calls) and pack .mpp.
        patch_jar = temp / "patch.jar"
        subprocess.run([
            args.java, "-cp", str(args.kotlin_lib / "*"), "org.jetbrains.kotlin.cli.jvm.K2JVMCompiler",
            "-jvm-target", "17", "-language-version", "2.2", "-no-stdlib", "-no-reflect",
            "-classpath", args.patcher, "-d", patch_jar, HERE / "Camera113Patch.kt",
        ], check=True)
        android_patch = temp / "android"
        android_patch.mkdir()
        subprocess.run([
            args.d8, "--min-api", "31", "--lib", args.android_jar,
            "--classpath", args.patcher, "--output", android_patch, patch_jar,
        ], check=True)
        resources_zip_path = temp / "resources.zip"
        uncompressed_resources = []
        with ZipFile(res_morphe_apk, "r") as res_zip, ZipFile(resources_zip_path, "w", compression=ZIP_DEFLATED, compresslevel=6) as rzip:
            for info in res_zip.infolist():
                if info.filename in ("AndroidManifest.xml", "resources.arsc") or info.filename.startswith("res/"):
                    rzip.writestr(info.filename, res_zip.read(info.filename))
                    if info.compress_type == ZIP_STORED:
                        uncompressed_resources.append(info.filename)

        bundle_path = temp / args.output.name
        with ZipFile(bundle_path, "w", compression=ZIP_DEFLATED, compresslevel=6) as bundle:
            bundle.writestr("META-INF/MANIFEST.MF", "\r\n".join([
                "Manifest-Version: 1.0", f"Name: Pixel Camera {PATCH_VERSION}", f"Version: {PATCH_VERSION}",
                "Source: https://github.com/akshayykadam/Pixel-Camera", "Author: Akshay Kadam",
                "License: GPLv3", "Patcher-Version: 1.8.0", "", "",
            ]))
            with ZipFile(patch_jar) as code:
                for entry in code.infolist():
                    if not entry.is_dir() and entry.filename != "META-INF/MANIFEST.MF":
                        bundle.writestr(entry.filename, code.read(entry))
            bundle.write(android_patch / "classes.dex", "classes.dex")
            bundle.writestr(PAYLOAD + "stock-dex-sha256.txt", "".join(dex_checksums))
            bundle.writestr(PAYLOAD + "uncompressed-resources.txt", "".join(f"{name}\n" for name in uncompressed_resources))
            bundle.write(resources_zip_path, PAYLOAD + "resources.zip")
            bundle.writestr(PAYLOAD + LOOKS_LIBRARY, looks_library)
            for name in DEX_DIRS:
                bundle.write(morphe_dex / name, PAYLOAD + name)
        bundle_path.replace(args.output)

        # 4. Assemble and sign the standalone GoogleCameraEng APK if requested.
        if args.signed_apk is not None:
            decoded_eng = temp / "decoded_eng"
            subprocess.run([
                args.java, "-jar", ROOT / "tools/apktool.jar", "d", "-r", "--no-assets",
                "-o", decoded_eng, args.stock_base,
            ], check=True)
            patch_smali(decoded_eng, ENG_PACKAGE, fast_night_sight=args.fast_night_sight_experiment)
            eng_dex = temp / "dex-eng"
            assemble_dexes(args, decoded_eng, eng_dex)
            build_signed_eng_apk(args, args.stock_merged, res_eng_apk, eng_dex, args.signed_apk, looks_library)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("stock-base", "stock-merged", "java", "kotlin-lib", "patcher", "d8", "android-jar", "output"):
        parser.add_argument(f"--{name}", required=True, type=lambda value: Path(value).resolve())
    parser.add_argument("--signed-apk", required=False, type=lambda value: Path(value).resolve(), default=None)
    parser.add_argument("--fast-night-sight-experiment", action="store_true",
                        help="Include the ADB-controlled handheld 1x Night Sight experiment on Pixel 8 Pro")
    args = parser.parse_args()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    if args.signed_apk is not None:
        args.signed_apk.parent.mkdir(parents=True, exist_ok=True)
    build(args)


if __name__ == "__main__":
    main()
