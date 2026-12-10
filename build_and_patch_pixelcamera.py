#!/usr/bin/env python3
"""
Automated Build Script: PixelCamera Clone with Camera Looks Enabled
1. Renames package to com.google.android.GoogleCameraEng (Google internal whitelisted clone package)
2. Sets application label to 'PixelCamera'
3. Patches AndroidManifest.xml providers and permissions to prevent conflicts with stock Camera
4. Patches smali in uyv.smali (uyv.l() -> true)
5. Patches smali in qau.smali (sauce eligibility predicate -> true)
6. Injects libgcastartup.so from split_startup_jni_split_module.apk into lib/arm64-v8a/
7. Injects neural models from split_all_in_feature_module_p26.apk and split_hdrplus_asset_module_p26.apk into assets/
8. Injects TomteInitHelper to initialize native Gcam Tomte Grain model and track active Look ID
9. Patches qkp.smali and qkq.smali to return real Look Manager and Look State instead of dummy no-ops
10. Invokes apktool to recompile
11. Signs APK with debug keystore using apksigner
"""

import os
import sys
import shutil
import zipfile
import subprocess
import re
import struct
import tempfile
from pathlib import Path

ROOT_DIR = os.path.dirname(os.path.abspath(__file__))
APKTOOL_DIR = os.path.join(ROOT_DIR, "apktool_full")
BUILD_DIR = os.path.join(ROOT_DIR, "build")
KEYSTORE = os.path.join(ROOT_DIR, "keystore", "debug.keystore")

def find_tool(tool_name):
    # 1. System PATH
    found = shutil.which(tool_name)
    if found:
        return found
    # 2. Check ANDROID_HOME or ANDROID_SDK_ROOT
    for env_var in ["ANDROID_HOME", "ANDROID_SDK_ROOT"]:
        sdk = os.environ.get(env_var)
        if sdk:
            bt_dir = os.path.join(sdk, "build-tools")
            if os.path.isdir(bt_dir):
                for v in sorted(os.listdir(bt_dir), reverse=True):
                    cand = os.path.join(bt_dir, v, tool_name)
                    if os.path.exists(cand):
                        return cand
    # 3. macOS standard Android SDK directory
    mac_sdk = os.path.expanduser("~/Library/Android/sdk/build-tools")
    if os.path.isdir(mac_sdk):
        for v in sorted(os.listdir(mac_sdk), reverse=True):
            cand = os.path.join(mac_sdk, v, tool_name)
            if os.path.exists(cand):
                return cand
    return tool_name

APKSIGNER = find_tool("apksigner")
ZIPALIGN = find_tool("zipalign")

def ensure_keystore():
    if not os.path.exists(KEYSTORE):
        os.makedirs(os.path.dirname(KEYSTORE), exist_ok=True)
        print("[*] Generating missing debug.keystore...")
        cmd = [
            "keytool", "-genkey", "-v",
            "-keystore", KEYSTORE,
            "-storepass", "android",
            "-alias", "androiddebugkey",
            "-keypass", "android",
            "-keyalg", "RSA",
            "-keysize", "2048",
            "-validity", "10000",
            "-dname", "CN=Android Debug,O=Android,C=US"
        ]
        try:
            subprocess.run(cmd, check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
            print("    [+] Successfully generated keystore/debug.keystore.")
        except Exception as e:
            print(f"    [!] Warning: Failed to generate debug.keystore: {e}")

def patch_manifest():
    print("[*] Patching AndroidManifest.xml...")
    manifest_path = os.path.join(APKTOOL_DIR, "AndroidManifest.xml")
    with open(manifest_path, "r", encoding="utf-8") as f:
        content = f.read()

    # 1. Package name
    content = content.replace('package="com.google.android.GoogleCamera"', 'package="com.google.android.GoogleCameraEng"')
    
    # 2. Permission
    content = content.replace('android:name="com.google.android.GoogleCamera.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION"',
                            'android:name="com.google.android.GoogleCameraEng.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION"')
    
    # 3. Scheme launch
    content = content.replace('android:host="com.google.android.GoogleCamera"',
                            'android:host="com.google.android.GoogleCameraEng"')

    # 4. Providers
    content = content.replace('android:authorities="com.google.android.GoogleCamera.DebugContentProvider"',
                            'android:authorities="com.google.android.GoogleCameraEng.DebugContentProvider"')
    content = content.replace('android:authorities="com.google.android.GoogleCamera.DbDebugDumper"',
                            'android:authorities="com.google.android.GoogleCameraEng.DbDebugDumper"')
    content = content.replace('android:authorities="com.google.android.GoogleCamera.MetricsProvider"',
                            'android:authorities="com.google.android.GoogleCameraEng.MetricsProvider"')
    content = content.replace('android:authorities="com.google.android.GoogleCamera.fileprovider"',
                            'android:authorities="com.google.android.GoogleCameraEng.fileprovider"')
    content = content.replace('android:authorities="com.google.android.apps.camera.specialtypes.SpecialTypesProvider"',
                            'android:authorities="com.google.android.GoogleCameraEng.specialtypes.SpecialTypesProvider;com.google.android.apps.camera.specialtypes.SpecialTypesProviderEng" android:grantUriPermissions="true"')
    content = content.replace('android:authorities="com.google.android.GoogleCameraEng.specialtypes.SpecialTypesProvider" android:exported="true"',
                            'android:authorities="com.google.android.GoogleCameraEng.specialtypes.SpecialTypesProvider;com.google.android.apps.camera.specialtypes.SpecialTypesProviderEng" android:exported="true" android:grantUriPermissions="true"')
    # Normalize if duplicate android:grantUriPermissions="true" occurred
    content = content.replace('android:grantUriPermissions="true" android:grantUriPermissions="true"', 'android:grantUriPermissions="true"')
    content = content.replace('com.google.android.apps.camera.specialtypes.SpecialTypesProviderEng;com.google.android.apps.camera.specialtypes.SpecialTypesProviderEng',
                            'com.google.android.apps.camera.specialtypes.SpecialTypesProviderEng')
    content = content.replace('android:authorities="com.google.android.GoogleCamera"',
                            'android:authorities="com.google.android.GoogleCameraEng.search"')
    content = content.replace('android:authorities="com.google.android.GoogleCamera.mlkitinitprovider"',
                            'android:authorities="com.google.android.GoogleCameraEng.mlkitinitprovider"')

    # 5. Remove split attributes and split metadata to convert to monolithic standalone APK
    content = content.replace('android:requiredSplitTypes=""', '')
    content = content.replace('android:splitTypes=""', '')
    content = re.sub(r'<meta-data android:name="com\.android\.vending\.splits"[^>]*/>', '', content)
    content = re.sub(r'<meta-data android:name="com\.android\.vending\.derived\.apk\.id"[^>]*/>', '', content)
    content = re.sub(r'<meta-data android:name="com\.android\.stamp\.source"[^>]*/>', '', content)
    content = re.sub(r'<meta-data android:name="com\.android\.stamp\.type"[^>]*/>', '', content)

    # 6. Ensure launcher activity-alias and activities explicitly carry app_name label
    if '<activity-alias android:exported="true" android:name="com.android.camera.CameraLauncher"' in content:
        content = content.replace(
            '<activity-alias android:exported="true" android:name="com.android.camera.CameraLauncher"',
            '<activity-alias android:exported="true" android:label="@string/app_name" android:name="com.android.camera.CameraLauncher"'
        )
    if '<activity-alias android:exported="true" android:name="com.android.camera.CameraImageActivity"' in content:
        content = content.replace(
            '<activity-alias android:exported="true" android:name="com.android.camera.CameraImageActivity"',
            '<activity-alias android:exported="true" android:label="@string/app_name" android:name="com.android.camera.CameraImageActivity"'
        )
    if 'android:name="com.google.android.apps.camera.activity.main.CameraActivity"' in content and 'android:label="@string/app_name"' not in content.split('android:name="com.google.android.apps.camera.activity.main.CameraActivity"')[0].split('<activity')[-1]:
        content = content.replace(
            'android:name="com.google.android.apps.camera.activity.main.CameraActivity"',
            'android:label="@string/app_name" android:name="com.google.android.apps.camera.activity.main.CameraActivity"'
        )

    # 6a. App Visibility & Media Integration for Google Photos & OS Chooser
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

    # 6b. Sanitize compileSdkVersion and codenames to avoid "There was a problem parsing the package" on older/production OS
    content = re.sub(r'android:compileSdkVersion="[^"]*"', 'android:compileSdkVersion="35"', content)
    content = re.sub(r'android:compileSdkVersionCodename="[^"]*"', 'android:compileSdkVersionCodename="15"', content)
    content = re.sub(r'platformBuildVersionCode="[^"]*"', 'platformBuildVersionCode="35"', content)
    content = re.sub(r'platformBuildVersionName="[^"]*"', 'platformBuildVersionName="15"', content)

    lut_activity = '        <activity android:exported="false" android:name="com.google.android.patch.cameralooks.TomteLutActivity" android:theme="@android:style/Theme.DeviceDefault.NoActionBar"/>'
    if "com.google.android.patch.cameralooks.TomteLutActivity" not in content and "</application>" in content:
        content = content.replace("</application>", lut_activity + "\n    </application>", 1)

    # 6c. Ensure Android 11+ <queries> visibility for stock/patched/cloned Google Photos & gallery apps
    gallery_query_intents = [
        ('android.intent.action.VIEW', '            <intent>\n                <action android:name="android.intent.action.VIEW"/>\n                <data android:mimeType="image/*" android:scheme="content"/>\n            </intent>'),
        ('android.intent.action.VIEW_MIME', '            <intent>\n                <action android:name="android.intent.action.VIEW"/>\n                <data android:mimeType="image/*"/>\n            </intent>'),
        ('android.provider.action.REVIEW', '            <intent>\n                <action android:name="android.provider.action.REVIEW"/>\n                <data android:mimeType="image/*"/>\n            </intent>'),
        ('android.provider.action.REVIEW_SECURE', '            <intent>\n                <action android:name="android.provider.action.REVIEW_SECURE"/>\n                <data android:mimeType="image/*"/>\n            </intent>'),
        ('com.android.camera.action.REVIEW', '            <intent>\n                <action android:name="com.android.camera.action.REVIEW"/>\n                <data android:mimeType="image/*"/>\n            </intent>'),
        ('com.google.android.apps.photos.mars.api.ACTION_REVIEW', '            <intent>\n                <action android:name="com.google.android.apps.photos.mars.api.ACTION_REVIEW"/>\n                <data android:mimeType="image/*"/>\n            </intent>'),
        ('com.google.android.apps.photos.mars.api.ACTION_REVIEW_SECURE', '            <intent>\n                <action android:name="com.google.android.apps.photos.mars.api.ACTION_REVIEW_SECURE"/>\n                <data android:mimeType="image/*"/>\n            </intent>'),
    ]
    if "<queries>" not in content and "<application" in content:
        content = content.replace("<application", "    <queries>\n    </queries>\n    <application", 1)
    if "</queries>" in content:
        q_start = content.find("<queries>")
        q_end = content.find("</queries>", q_start)
        queries_block = content[q_start:q_end]
        to_add = []
        for marker, snippet in gallery_query_intents:
            if marker == 'android.intent.action.VIEW':
                if 'android:scheme="content"' not in queries_block or 'android.intent.action.VIEW' not in queries_block:
                    to_add.append(snippet)
            elif marker == 'android.intent.action.VIEW_MIME':
                if '<action android:name="android.intent.action.VIEW"/>\n                <data android:mimeType="image/*"/>' not in queries_block:
                    to_add.append(snippet)
            elif marker not in queries_block:
                to_add.append(snippet)
        if to_add:
            content = content[:q_end] + "\n".join(to_add) + "\n    " + content[q_end:]

    with open(manifest_path, "w", encoding="utf-8") as f:
        f.write(content)
    print("    [+] AndroidManifest.xml successfully patched.")

    # 7. Lower minSdkVersion in apktool.yml so APK can install on Android 11, 12, 13, 14, 15, and 16
    apktool_yml_path = os.path.join(APKTOOL_DIR, "apktool.yml")
    if os.path.exists(apktool_yml_path):
        with open(apktool_yml_path, "r", encoding="utf-8") as f:
            yml_content = f.read()
        yml_content = re.sub(r'minSdkVersion:\s*\d+', 'minSdkVersion: 30', yml_content)
        yml_content = re.sub(r'targetSdkVersion:\s*\d+', 'targetSdkVersion: 35', yml_content)
        if "- uncompressed" not in yml_content:
            yml_content = yml_content.replace("doNotCompress:\n", "doNotCompress:\n- uncompressed\n- tflite\n")

        # CRITICAL FIX: Apktool 3.0.3 has a bug where extension-based doNotCompress
        # entries (e.g. "- uncompressed", "- tflite") are NOT honored during ZIP
        # creation. Only explicit full-path entries work. We must enumerate ALL
        # .uncompressed and .tflite asset files by their full relative path so that
        # AssetManager.openFd() can provide file descriptors (requires ZIP_STORED).
        # Without this, TomteGrain, PortraitSegmenter, and MidasNet models all fail.
        assets_dir = os.path.join(APKTOOL_DIR, "assets")
        added_count = 0
        if os.path.isdir(assets_dir):
            for dirpath, dirnames, filenames in os.walk(assets_dir):
                for fname in filenames:
                    if fname.endswith('.uncompressed') or fname.endswith('.tflite'):
                        full_path = os.path.join(dirpath, fname)
                        rel_path = os.path.relpath(full_path, APKTOOL_DIR)
                        entry = f"- {rel_path}"
                        if entry not in yml_content:
                            yml_content += f"{entry}\n"
                            added_count += 1

        with open(apktool_yml_path, "w", encoding="utf-8") as f:
            f.write(yml_content)
        print(f"    [+] apktool.yml: minSdkVersion=30, targetSdkVersion=35.")
        if added_count:
            print(f"    [+] apktool.yml: Added {added_count} explicit asset paths to doNotCompress (apktool 3.0.3 bug workaround).")

def patch_view_thread_diagnostics():
    smali_dir = Path(APKTOOL_DIR) / "smali"
    diagnostics = smali_dir / "urd.smali"
    listener = smali_dir / "wqs.smali"
    source = diagnostics.read_text(encoding="utf-8")
    listener_source = listener.read_text(encoding="utf-8")
    helper = "Lwqs;->registerViewThreadListener(Lwqu;)V"
    if helper in source:
        return

    start = source.index(".method public constructor <init>(Landroid/content/Context;Lwqu;)V")
    end = source.index(".end method", start)
    constructor = source[start:end]
    register = "    iget-object p0, p2, Lwqu;->b:Landroid/view/View$CalledFromWrongThreadListener;"
    listener_start = constructor.index(register)
    listener_code = constructor[listener_start:]
    isolated_code = re.sub(r"\bp0\b", "v0", listener_code)
    isolated_code = re.sub(r"\bp2\b", "p0", isolated_code)

    # The diagnostic listener exists on API 37+. Keep the lifecycle and component callbacks on all versions.
    guarded = f"""    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 p1, 0x25
    if-lt p0, p1, :tomte_view_thread_done

    invoke-static {{p2}}, {helper}

    :tomte_view_thread_done
    return-void
"""
    listener.write_text(
        listener_source + "\n.method public static registerViewThreadListener(Lwqu;)V\n"
        + "    .locals 1\n\n" + isolated_code + ".end method\n",
        encoding="utf-8",
    )
    diagnostics.write_text(source[:start] + constructor[:listener_start] + guarded + source[end:], encoding="utf-8")


def patch_camera2_platform_compatibility():
    root = Path(APKTOOL_DIR)
    helper = "Lcom/google/android/patch/cameralooks/TomteInitHelper;"
    readers = root / "smali" / "yk.smali"
    source = readers.read_text(encoding="utf-8")
    factory = f"{helper}->newMultiResolutionReader(Ljava/util/Collection;IILjava/lang/Long;Z)Landroid/hardware/camera2/MultiResolutionImageReader;"
    if factory not in source:
        start = source.index("    new-instance v12, Landroid/hardware/camera2/MultiResolutionImageReader$Builder;")
        result = "    move-result-object v18"
        end = source.index(result, start) + len(result)
        reader_setup = f"""    move-object/from16 v15, v21
    move/from16 v12, p3
    invoke-static {{v6, v9, v3, v15, v12}}, {factory}
    move-result-object v18"""
        readers.write_text(source[:start] + reader_setup + source[end:], encoding="utf-8")

    additional_results_key = "Landroid/hardware/camera2/CaptureRequest$Key;"
    stock = f"    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->LOGICAL_MULTI_CAMERA_ADDITIONAL_RESULTS:{additional_results_key}"
    key = f"{helper}->getAdditionalCameraResultsKey(){additional_results_key}"
    provider = root / "smali_classes2" / "wf.smali"
    source = provider.read_text(encoding="utf-8")
    if key not in source:
        start = source.index(stock)
        end = source.index("    return-object p0", start) + len("    return-object p0")
        request = f"""    invoke-static {{}}, {key}
    move-result-object p0
    if-nez p0, :tomte_additional_results
    invoke-static {{}}, Lrdb;->n()Lpfy;
    move-result-object p0
    return-object p0

    :tomte_additional_results
""" + source[start + len(stock):end].lstrip("\n")
        provider.write_text(source[:start] + request + source[end:], encoding="utf-8")

    raw_requests = root / "smali_classes2" / "ipn.smali"
    source = raw_requests.read_text(encoding="utf-8")
    if key not in source:
        if source.count(stock) != 1:
            raise ValueError("Unexpected additional camera results in ipn.smali")
        request = f"""    invoke-static {{}}, {key}
    move-result-object p0
    if-eqz p0, :goto_1"""
        raw_requests.write_text(source.replace(stock, request, 1), encoding="utf-8")


def patch_app_name():
    print("[*] Setting app label to 'Pixel Camera' with comprehensive international localization...")
    lang_map = {
        "values": "Pixel Camera",
        "values-en-rGB": "Pixel Camera",
        "values-en-rXA": "[Þîxéļ Çåméŕå one]",
        "values-ar-rXB": "‏‮Pixel Camera‬‏",
        "values-de": "Pixel Kamera",
        "values-de-rAT": "Pixel Kamera",
        "values-de-rCH": "Pixel Kamera",
        "values-gsw": "Pixel Kamera",
        "values-fr": "Appareil photo Pixel",
        "values-fr-rCA": "Appareil photo Pixel",
        "values-fr-rCH": "Appareil photo Pixel",
        "values-es": "Cámara Pixel",
        "values-es-rUS": "Cámara Pixel",
        "values-b+es+419": "Cámara Pixel",
        "values-es-rAR": "Cámara Pixel",
        "values-es-rBO": "Cámara Pixel",
        "values-es-rCL": "Cámara Pixel",
        "values-es-rCO": "Cámara Pixel",
        "values-es-rCR": "Cámara Pixel",
        "values-es-rDO": "Cámara Pixel",
        "values-es-rEC": "Cámara Pixel",
        "values-es-rGT": "Cámara Pixel",
        "values-es-rHN": "Cámara Pixel",
        "values-es-rMX": "Cámara Pixel",
        "values-es-rNI": "Cámara Pixel",
        "values-es-rPA": "Cámara Pixel",
        "values-es-rPE": "Cámara Pixel",
        "values-es-rPR": "Cámara Pixel",
        "values-es-rPY": "Cámara Pixel",
        "values-es-rSV": "Cámara Pixel",
        "values-es-rUY": "Cámara Pixel",
        "values-es-rVE": "Cámara Pixel",
        "values-it": "Fotocamera Pixel",
        "values-pt": "Câmera Pixel",
        "values-pt-rBR": "Câmera Pixel",
        "values-pt-rPT": "Câmara Pixel",
        "values-nl": "Pixel Camera",
        "values-pl": "Aparat Pixel",
        "values-ru": "Камера Pixel",
        "values-uk": "Камера Pixel",
        "values-cs": "Fotoaparát Pixel",
        "values-sk": "Kamera Pixel",
        "values-sl": "Fotoaparat Pixel",
        "values-ro": "Camera Pixel",
        "values-mo": "Camera Pixel",
        "values-bg": "Камера Pixel",
        "values-hr": "Pixel kamera",
        "values-sr": "Pixel камера",
        "values-b+sr+Latn": "Pixel kamera",
        "values-bs": "Pixel kamera",
        "values-hu": "Pixel kamera",
        "values-el": "Κάμερα Pixel",
        "values-tr": "Pixel Kamera",
        "values-sv": "Pixel Kamera",
        "values-da": "Pixel Kamera",
        "values-nb": "Pixel Kamera",
        "values-no": "Pixel Kamera",
        "values-fi": "Pixel Kamera",
        "values-ca": "Càmera Pixel",
        "values-gl": "Cámara Pixel",
        "values-eu": "Pixel kamera",
        "values-is": "Pixel Myndavél",
        "values-lt": "Pixel fotoaparatas",
        "values-lv": "Pixel kamera",
        "values-et": "Pixel kaamera",
        "values-be": "Камера Pixel",
        "values-mk": "Камера Pixel",
        "values-sq": "Pixel Kamera",
        "values-ga": "Pixel Camera",
        "values-cy": "Pixel Camera",
        "values-hy": "Pixel տեսախցիկ",
        "values-ka": "Pixel კამერა",
        "values-az": "Pixel Kamera",
        "values-kk": "Pixel камерасы",
        "values-ky": "Pixel камера",
        "values-uz": "Pixel Kamera",
        "values-af": "Pixel Kamera",
        "values-zu": "Ikhamera yePixel",
        "values-sw": "Kamera ya Pixel",
        "values-am": "Pixel ካሜራ",
        "values-ar": "كاميرا Pixel",
        "values-ar-rEG": "كاميرا Pixel",
        "values-ar-rSA": "كاميرا Pixel",
        "values-iw": "מצלמת Pixel",
        "values-he": "מצלמת Pixel",
        "values-fa": "دوربین Pixel",
        "values-ur": "Pixel کیمرا",
        "values-hi": "Pixel कैमरा",
        "values-mr": "Pixel Camera",
        "values-gu": "Pixel Camera",
        "values-bn": "Pixel ক্যামেরা",
        "values-pa": "Pixel ਕੈਮਰਾ",
        "values-ta": "Pixel கேமரா",
        "values-te": "Pixel కెమెరా",
        "values-kn": "Pixel ಕ್ಯಾಮರಾ",
        "values-ml": "Pixel ക്യാമറ",
        "values-or": "Pixel କେମେରା",
        "values-as": "Pixel কেমেৰা",
        "values-ne": "Pixel क्यामेरा",
        "values-si": "Pixel කැමරාව",
        "values-my": "Pixel ကင်မရာ",
        "values-km": "កាមេរ៉ា Pixel",
        "values-lo": "ກ້ອງ Pixel",
        "values-th": "กล้อง Pixel",
        "values-vi": "Camera Pixel",
        "values-in": "Kamera Pixel",
        "values-id": "Kamera Pixel",
        "values-ms": "Kamera Pixel",
        "values-tl": "Pixel Camera",
        "values-fil": "Pixel Camera",
        "values-ja": "Pixel カメラ",
        "values-ko": "Pixel 카메라",
        "values-zh": "Pixel 相機",
        "values-zh-rCN": "Pixel 相机",
        "values-zh-rHK": "Pixel 相機",
        "values-zh-rTW": "Pixel 相機",
        "values-mn": "Pixel Камер",
        "values-en-rAU": "Pixel Camera",
        "values-en-rCA": "Pixel Camera",
        "values-en-rIE": "Pixel Camera",
        "values-en-rIN": "Pixel Camera",
        "values-en-rSG": "Pixel Camera",
        "values-en-rXC": "Pixel Camera",
        "values-en-rZA": "Pixel Camera",
    }
    res_dir = os.path.join(APKTOOL_DIR, "res")
    updated_count = 0
    if os.path.isdir(res_dir):
        for entry in os.listdir(res_dir):
            if entry.startswith("values"):
                strings_file = os.path.join(res_dir, entry, "strings.xml")
                if os.path.exists(strings_file):
                    label = lang_map.get(entry, "Pixel Camera")
                    with open(strings_file, "r", encoding="utf-8") as f:
                        c = f.read()
                    if '<string name="app_name">' in c:
                        c = re.sub(r'<string name="app_name">.*?</string>', f'<string name="app_name">{label}</string>', c)
                    else:
                        c = c.replace('<resources>', f'<resources>\n    <string name="app_name">{label}</string>')
                    with open(strings_file, "w", encoding="utf-8") as f:
                        f.write(c)
                    updated_count += 1
    print(f"    [+] App label set to 'Pixel Camera' across {updated_count} language locales.")

def patch_vku_smali():
    print("[*] Patching vku.smali (Device Eligibility Checks, was uyv)...")
    vku_path = os.path.join(APKTOOL_DIR, "smali", "vku.smali")
    if not os.path.exists(vku_path):
        print("    [!] Warning: vku.smali not found.")
        return
    with open(vku_path, "r", encoding="utf-8") as f:
        content = f.read()

    def replace_method(src, name, ret_code):
        m_start = src.find(f".method public final {name}")
        if m_start == -1:
            print(f"    [!] Warning: Method {name} not found in vku.smali")
            return src
        m_end = src.find(".end method", m_start) + len(".end method")
        new_m = f""".method public final {name}
    .locals 1

    {ret_code}
.end method"""
        return src[:m_start] + new_m + src[m_end:]

    content = replace_method(content, "l()Z", "const/4 v0, 0x1\n\n    return v0")
    content = replace_method(content, "q()Z", "const/4 v0, 0x1\n\n    return v0")
    hdr60_device_check = """invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPixel10Family()Z

    move-result v0

    if-nez v0, :stock_hdr60

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->is60FpsHdrSupported()Z

    move-result v0

    return v0

    :stock_hdr60
    iget-boolean v0, p0, Lvku;->Z:Z

    if-nez v0, :return_hdr60

    iget-boolean v0, p0, Lvku;->aa:Z

    :return_hdr60
    return v0"""
    content = replace_method(content, "f()Z", hdr60_device_check)

    # Ensure e()Z checks T (Pixel 10 base), U (Pixel 10 Pro XL), and V (Pixel 10 Pro)
    e_code = """iget-boolean v0, p0, Lvku;->T:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lvku;->U:Z

    if-nez v0, :cond_1

    iget-boolean p0, p0, Lvku;->V:Z

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0"""
    content = replace_method(content, "e()Z", e_code)

    with open(vku_path, "w", encoding="utf-8") as f:
        f.write(content)
    print("    [+] vku.smali patched: standalone eligibility and stock Pixel 10 video capabilities.")

def patch_ksf_smali():
    print("[*] Patching ksf.smali (Gouda flags, Mantis, Looks, Segmenter model interception, was klm)...")
    ksf_path = os.path.join(APKTOOL_DIR, "smali_classes2", "ksf.smali")
    if not os.path.exists(ksf_path):
        print("    [!] Warning: ksf.smali not found.")
        return
    with open(ksf_path, "r", encoding="utf-8") as f:
        content = f.read()

    # 1. Patch q(Lkps;)Z
    q_start = content.find(".method public final q(Lkps;)Z")
    if q_start != -1:
        q_end = content.find(".end method", q_start)
        target_marker = "iget-object v0, p0, Lksf;->b:Ljava/util/Map;"
        map_idx = content.find(target_marker, q_start)
        if map_idx != -1 and map_idx < q_end:
            new_q = """.method public final q(Lkps;)Z
    .locals 3

    if-eqz p1, :cond_check_orig

    iget-object v0, p1, Lkpq;->a:Ljava/lang/String;

    if-eqz v0, :cond_check_orig

    const-string v1, "camera.lasagna"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_use_eclipse

    const/4 v0, 0x0

    return v0

    :cond_check_use_eclipse
    const-string v1, "camera.use_eclipse"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_milk

    const/4 v0, 0x0

    return v0

    :cond_check_milk
    const-string v1, "camera.milk"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_ceftazidime

    const/4 v0, 0x0

    return v0

    :cond_check_ceftazidime
    const-string v1, "camera.ceftazidime"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_decepticon

    const/4 v0, 0x0

    return v0

    :cond_check_decepticon
    const-string v1, "camera.decepticon"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_sauce

    const/4 v0, 0x0

    return v0

    :cond_check_sauce
    const-string v1, "camera.sauce"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_twilight

    const/4 v0, 0x1

    return v0

    :cond_check_twilight
    const-string v1, "camera.enable_twilight"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_single_knob

    const/4 v0, 0x1

    return v0

    :cond_check_single_knob
    const-string v1, "camera.dualev.singleKnob"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_dualev

    const/4 v0, 0x0

    return v0

    :cond_check_dualev
    const-string v1, "camera.dualev"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_qa

    const/4 v0, 0x1

    return v0

    :cond_check_qa
    const-string v1, "camera.quick_access"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_gs

    const/4 v0, 0x1

    return v0

    :cond_check_gs
    const-string v1, "camera.getting_started_enabled"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_chameleon

    const/4 v0, 0x1

    return v0

    :cond_check_chameleon
    const-string v1, "camera.chameleon"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_cct

    const/4 v0, 0x1

    return v0

    :cond_check_cct
    const-string v1, "camera.enable_show_cct"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_freesia

    const/4 v0, 0x1

    return v0

    :cond_check_freesia
    const-string v1, "camera.enable_freesia"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_peony

    const/4 v0, 0x1

    return v0

    :cond_check_peony
    const-string v1, "camera.enable_peony"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_basil

    const/4 v0, 0x1

    return v0

    :cond_check_basil
    const-string v1, "camera.enable_basil"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_creator_granite

    const/4 v0, 0x1

    return v0

    :cond_check_creator_granite
    const-string v1, "camera.enable_granite"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_creator_biotite

    const/4 v0, 0x1

    return v0

    :cond_check_creator_biotite
    const-string v1, "camera.enable_biotite"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_creator_mica

    const/4 v0, 0x1

    return v0

    :cond_check_creator_mica
    const-string v1, "camera.enable_mica"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_creator_slate

    const/4 v0, 0x1

    return v0

    :cond_check_creator_slate
    const-string v1, "camera.enable_slate"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_creator_basalt

    const/4 v0, 0x1

    return v0

    :cond_check_creator_basalt
    const-string v1, "camera.enable_basalt"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_creator_autoscroll

    const/4 v0, 0x1

    return v0

    :cond_check_creator_autoscroll
    const-string v1, "camera.biotite_auto_scroll"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_almond_tpu

    const/4 v0, 0x1

    return v0

    :cond_check_almond_tpu
    const-string v1, "camera.almond_use_tpu"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_cyclops_tpu

    const/4 v0, 0x0

    return v0

    :cond_check_cyclops_tpu
    const-string v1, "camera.cyclops_use_tpu"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_macro_badging

    const/4 v0, 0x0

    return v0

    :cond_check_macro_badging
    const-string v1, "camera.enable_macro_focus_badging"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_centaur_setting

    const/4 v0, 0x1

    return v0

    :cond_check_centaur_setting
    const-string v1, "camera.enable_centaur"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_boba_jelly

    const/4 v0, 0x0

    return v0

    :cond_check_boba_jelly
    const-string v1, "camera.enable_boba_jelly"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_boba_eligible

    const/4 v0, 0x1

    return v0

    :cond_check_boba_eligible
    const-string v1, "camera.boba_jelly_eligible"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_lasagna_darwinn

    const/4 v0, 0x1

    return v0

    :cond_check_lasagna_darwinn
    const-string v1, "camera.lasagna.use_darwinn"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_tpu_generic

    const/4 v0, 0x0

    return v0

    :cond_check_tpu_generic
    const-string v1, "use_tpu"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_check_darwinn_generic

    const/4 v0, 0x0

    return v0

    :cond_check_darwinn_generic
    const-string v1, "darwinn"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_check_ark_lens

    const/4 v0, 0x0

    return v0

    :cond_check_ark_lens
    const-string v1, "camera.ark_lens_selector"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_ark

    const/4 v0, 0x1

    return v0

    :cond_check_ark
    const-string v1, "camera.ark"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_jellybean_setting

    const/4 v0, 0x1

    return v0

    :cond_check_jellybean_setting
    const-string v1, "camcorder.jellybean_setting"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_jellybean_feature

    const/4 v0, 0x1

    return v0

    :cond_check_jellybean_feature
    const-string v1, "camcorder_jellybean_feature"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_24fps

    const/4 v0, 0x1

    return v0

    :cond_check_24fps
    const-string v1, "camcorder.24fps"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_video_smooth_filter

    const/4 v0, 0x1

    return v0

    :cond_check_video_smooth_filter
    const-string v1, "camera.video_smooth_zoom_filter"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_video_smooth_spring

    const/4 v0, 0x1

    return v0

    :cond_check_video_smooth_spring
    const-string v1, "camera.video_smooth_zoom_spring"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_video_prewarm

    const/4 v0, 0x1

    return v0

    :cond_check_video_prewarm
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getVideoSessionFlagOverride(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_check_raw_separate_folder

    return v1

    :cond_check_raw_separate_folder
    const-string v1, "enable_camera_raw_folder_burst"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_opencl

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isRawSeparateFolderEnabled()Z

    move-result v0

    return v0

    :cond_check_gouda_opencl
    const-string v1, "camera.gouda.depth_use_opencl"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_power_hint

    const/4 v0, 0x0

    return v0

    :cond_check_power_hint
    const-string v1, "power_hint"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_rear_rgbpd

    const/4 v0, 0x0

    return v0

    :cond_check_gouda_rear_rgbpd
    const-string v1, "camera.gouda.rear_rgbpd"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_front_learned

    const/4 v0, 0x0

    return v0

    :cond_check_gouda_front_learned
    const-string v1, "camera.gouda.front_learned"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_orig

    const/4 v0, 0x0

    return v0

    :cond_check_orig
    """
            content = content[:q_start] + new_q + content[map_idx:]

    # 1b. Patch x(Lkps;)Z
    x_start = content.find(".method public final x(Lkps;)Z")
    if x_start != -1:
        x_end = content.find(".end method", x_start)
        target_marker_x = "iget-object p0, p0, Lksf;->b:Ljava/util/Map;"
        map_idx_x = content.find(target_marker_x, x_start)
        if map_idx_x != -1 and map_idx_x < x_end:
            flags_x = [
                "camera.enable_granite",
                "camera.enable_biotite",
                "camera.enable_mica",
                "camera.enable_slate",
                "camera.enable_basalt",
                "camera.biotite_auto_scroll",
                "camera.enable_macro_focus_badging",
                "camera.enable_boba_jelly",
                "camera.boba_jelly_eligible",
                "camera.chameleon",
                "camera.enable_show_cct",
                "camera.enable_freesia",
                "camera.enable_peony",
                "camera.enable_basil",
                "camera.ark_enabled",
                "camera.ark_focus_available",
                "camera.ark_edge_hex",
                "camera.ark_shutter_speed_available",
                "camera.ark_ISO_available",
                "camera.ark_lens_selector_available",
                "camera.ark_lens_selector",
                "camcorder.jellybean_setting",
                "camcorder_jellybean_feature",
                "camcorder.24fps",
                "camera.video_smooth_zoom_filter",
                "camera.video_smooth_zoom_spring",
            ]
            video_session_flags = [
                "camera.video_prewarm",
                "camcorder.scalable_vpipe",
                "camcorder.surface_share",
                "camcorder.stokes_dyn",
                "camcorder.4k60fps",
                "camcorder.glimmerix",
                "camcorder.halifax",
                "camcorder.amethyst",
                "camcorder.amethyst_opt",
                "camcorder.zenthoria",
            ]
            flags_x += video_session_flags
            chain_x = ""
            for idx, flag in enumerate(flags_x):
                next_label = f"cond_check_creator_x_{idx+1}" if idx+1 < len(flags_x) else "cond_check_orig_x"
                stock_video_check = """
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getVideoSessionFlagOverride(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_check_orig_x
""" if flag in video_session_flags else ""
                chain_x += f"""    const-string v1, "{flag}"

    invoke-virtual {{v0, v1}}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :{next_label}
{stock_video_check}
    const/4 v0, 0x1

    return v0

    :{next_label}
"""
            add_me_device_checks = {}
            for label, devices in (
                # Pixel 8, 8 Pro, and 8a use the backported capture path.
                ("backport", ("shiba", "husky", "akita")),
                # Pixel 6 and 7 series.
                ("disable_flag", ("oriole", "raven", "bluejay", "panther", "cheetah", "lynx")),
                # Pixel 9 through 11 use their native capture path.
                ("enable", (
                    "tokay", "caiman", "komodo", "comet", "tegu",
                    "frankel", "blazer", "mustang", "rango", "stallion",
                    "cubs", "grizzly", "kodiak", "yogi",
                )),
            ):
                add_me_device_checks[label] = "".join(
                    f"""    const-string v1, "{device}"
    invoke-virtual {{v1, v2}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :cond_add_me_{label}

"""
                    for device in devices
                )
            new_x = f""".method public final x(Lkps;)Z
    .locals 3

    if-eqz p1, :cond_check_orig_x

    iget-object v0, p1, Lkpq;->a:Ljava/lang/String;

    if-eqz v0, :cond_check_orig_x

    sget-object v2, Landroid/os/Build;->DEVICE:Ljava/lang/String;

{add_me_device_checks["backport"]}    const-string v1, "camera.cottage_enabled"
    invoke-virtual {{v1, v0}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :cond_add_me_defaults

{add_me_device_checks["disable_flag"]}{add_me_device_checks["enable"]}    goto :cond_add_me_defaults

    :cond_add_me_backport
    const-string v1, "camera.cottage_enabled"
    invoke-virtual {{v1, v0}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :cond_add_me_enable

    const-string v1, "camera.cottage_use_tpu"
    invoke-virtual {{v1, v0}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :cond_add_me_disable_flag

    # On Pixel 8 devices, use ARCore's tracking status for capture readiness.
    const-string v1, "camera.cottage_arcore_reliability_check"
    invoke-virtual {{v1, v0}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :cond_add_me_defaults

    :cond_add_me_disable_flag
    const/4 v0, 0x0
    return v0

    :cond_add_me_enable
    const/4 v0, 0x1
    return v0

    :cond_add_me_defaults
    const-string v1, "camera.lasagna"

    invoke-virtual {{v0, v1}}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_use_eclipse_x

    const/4 v0, 0x0

    return v0

    :cond_check_use_eclipse_x
    const-string v1, "camera.use_eclipse"

    invoke-virtual {{v0, v1}}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_milk_x

    const/4 v0, 0x0

    return v0

    :cond_check_milk_x
    const-string v1, "camera.milk"

    invoke-virtual {{v0, v1}}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_ceftazidime_x

    const/4 v0, 0x0

    return v0

    :cond_check_ceftazidime_x
    const-string v1, "camera.ceftazidime"

    invoke-virtual {{v0, v1}}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_decepticon_x

    const/4 v0, 0x0

    return v0

    :cond_check_decepticon_x
    const-string v1, "camera.decepticon"

    invoke-virtual {{v0, v1}}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_tpu_generic_x

    const/4 v0, 0x0

    return v0

    :cond_check_tpu_generic_x
    const-string v1, "use_tpu"

    invoke-virtual {{v0, v1}}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_check_darwinn_generic_x

    const/4 v0, 0x0

    return v0

    :cond_check_darwinn_generic_x
    const-string v1, "darwinn"

    invoke-virtual {{v0, v1}}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_check_ark_lens_x

    const/4 v0, 0x0

    return v0

    :cond_check_ark_lens_x
    const-string v1, "camera.ark_lens_selector"

    invoke-virtual {{v0, v1}}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_ark_x

    const/4 v0, 0x1

    return v0

    :cond_check_ark_x
    const-string v1, "camera.ark"

    invoke-virtual {{v0, v1}}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_lobster_x

    const/4 v0, 0x1

    return v0

    :cond_check_lobster_x
    const-string v1, "camera.lobster"

    invoke-virtual {{v0, v1}}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_creator_x_0

    invoke-static {{}}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isProDevice()Z

    move-result v1

    if-eqz v1, :cond_lobster_disabled_x

    const-string v1, "camera.lobster.default"

    invoke-virtual {{v0, v1}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_lobster_enabled_x

    const/4 v0, 0x0

    return v0

    :cond_lobster_enabled_x
    const/4 v0, 0x1

    return v0

    :cond_lobster_disabled_x
    const/4 v0, 0x0

    return v0

    :cond_check_creator_x_0
{chain_x}"""
            content = content[:x_start] + new_x + content[map_idx_x:]
            print("    [+] klm.smali: x(Lkps;) patched (lasagna disabled, creator flags enabled, ark pro controls, AV1 video encoding).")

    # 2. Patch h(Lkps;)Ljava/lang/String;
    h_start = content.find(".method public final h(Lkps;)Ljava/lang/String;")
    if h_start != -1:
        h_end = content.find(".end method", h_start)
        target_marker = "iget-object v0, p0, Lksf;->b:Ljava/util/Map;"
        map_idx = content.find(target_marker, h_start)
        if map_idx != -1 and map_idx < h_end:
            new_h = """.method public final h(Lkps;)Ljava/lang/String;
    .locals 3

    if-eqz p1, :cond_check_orig_h

    iget-object v0, p1, Lkpq;->a:Ljava/lang/String;

    if-eqz v0, :cond_check_orig_h

    const-string v1, "camera.lasagna.motion_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_lasagna_saliency_model

    const-string v0, "motion-custom_op-p23.tflite.uncompressed"

    return-object v0

    :cond_check_lasagna_saliency_model
    const-string v1, "camera.lasagna.saliency_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_panoptic_model

    :cond_check_gouda_panoptic_model
    const-string v1, "camera.gouda.panoptic_segmenter_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_multiclass_segmenter

    const-string v0, "panoptic_segmenter_61586074_fp16_meta.tflite.uncompressed"

    return-object v0

    :cond_check_gouda_multiclass_segmenter
    const-string v1, "camera.gouda.portrait_multiclass_segmenter"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_foreground_color_estimator

    const-string v0, "1c33c30c31a74d99b66f54c22014a27a/1c33c30c31a74d99b66f54c22014a27a.uncompressed"

    return-object v0

    :cond_check_gouda_foreground_color_estimator
    const-string v1, "camera.gouda.foreground_color_estimator_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_hair_matting

    const-string v0, "foreground_color_estimator_v5680_512_512.tflite.uncompressed"

    return-object v0

    :cond_check_gouda_hair_matting
    const-string v1, "camera.gouda.hair_matting_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gouda_cpu_hair_matting

    const-string v1, "camera.gouda.hair_matting_front_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_hair_matting_single_pass

    :gouda_cpu_hair_matting
    const-string v0, "matting_v2_768.f16.tflite.uncompressed"

    return-object v0

    :cond_check_gouda_hair_matting_single_pass
    const-string v1, "camera.gouda.hair_matting_single_pass_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_segmenter_model

    const-string v0, "matting_v2_768.f16.tflite.uncompressed"

    return-object v0

    :cond_check_gouda_segmenter_model
    const-string v1, "camera.gouda.portrait_segmenter_model_name"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_monocular_model

    const-string v0, "1c33c30c31a74d99b66f54c22014a27a/1c33c30c31a74d99b66f54c22014a27a.uncompressed"

    return-object v0

    :cond_check_gouda_monocular_model
    const-string v1, "camera.gouda.monocular_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_rear_pdlearned_model

    const-string v0, "midasnet_mobilenetv2_dptmqn_dec256_sep_082421_384_384_fp16_opt.tflite.uncompressed"

    return-object v0

    :cond_check_gouda_rear_pdlearned_model
    const-string v1, "camera.gouda.rear_pdlearned_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_rear_pdlearned_remosaic_model

    const-string v0, ""

    return-object v0

    :cond_check_gouda_rear_pdlearned_remosaic_model
    const-string v1, "camera.gouda.rear_pdlearned_remosaic_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_front_pdlearned_model

    const-string v0, ""

    return-object v0

    :cond_check_gouda_front_pdlearned_model
    const-string v1, "camera.gouda.front_pdlearned_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_front_rgbpd_v2_model

    const-string v0, ""

    return-object v0

    :cond_check_gouda_front_rgbpd_v2_model
    const-string v1, "camera.gouda.front_rgbpd_v2_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_pdstereo_model

    const-string v0, ""

    return-object v0

    :cond_check_gouda_pdstereo_model
    const-string v1, "camera.gouda.pdstereo_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_pdstereo_remosaic_model

    const-string v0, ""

    return-object v0

    :cond_check_gouda_pdstereo_remosaic_model
    const-string v1, "camera.gouda.pdstereo_remosaic_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_physeter_model

    const-string v0, ""

    return-object v0

    :cond_check_gouda_physeter_model
    const-string v1, "camera.gouda.physeter_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_physeter_v2_model

    const-string v0, ""

    return-object v0

    :cond_check_gouda_physeter_v2_model
    const-string v1, "camera.gouda.physeter_v2_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_physeter_v3_model

    const-string v0, ""

    return-object v0

    :cond_check_gouda_physeter_v3_model
    const-string v1, "camera.gouda.physeter_v3_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_depth_postprocessor_model

    const-string v0, ""

    return-object v0

    :cond_check_gouda_depth_postprocessor_model
    const-string v1, "camera.gouda.depth_postprocessor_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_gouda_portrait_matting_model

    const-string v0, ""

    return-object v0

    :cond_check_gouda_portrait_matting_model
    const-string v1, "camera.gouda.portrait_matting_model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_sauce_grain_model

    const-string v0, "portrait_matting_mask_1024_768.tflite.uncompressed"

    return-object v0

    :cond_check_sauce_grain_model
    const-string v1, "camera.sauce_grain_model_asset_name"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_orig_h

    const-string v0, "3cdbac706c98421a96e16fdbfd97a35f.tflite.uncompressed"

    return-object v0

    :cond_check_orig_h
    """
            content = content[:h_start] + new_h + content[map_idx:]
            print("    [+] ksf.smali: h(Lkps;) routes Gouda portrait models to bundled CPU fallbacks.")

    # qfz reads several portrait model values through b(), which normally
    # returns the raw device-config string and bypasses the CPU routing above.
    # Make that getter use the guarded override table and fall back to the same
    # original map for keys without an override.
    b_start = content.find(".method public final b(Lkps;)Ljava/lang/String;")
    if b_start != -1:
        b_end = content.find(".end method", b_start)
        current_b = content[b_start:b_end]
        replacement_b = """.method public final b(Lkps;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0, p1}, Lksf;->h(Lkps;)Ljava/lang/String;

    move-result-object v0

    return-object v0
"""
        if "invoke-virtual {p0, p1}, Lksf;->h(Lkps;)Ljava/lang/String;" not in current_b:
            content = content[:b_start] + replacement_b + content[b_end:]
            print("    [+] ksf.smali: b(Lkps;) now applies portrait CPU model routes.")

    # 3. Patch r(Lkps;)Lj$/util/Optional;
    r_start = content.find(".method public final r(Lkps;)Lj$/util/Optional;")
    if r_start != -1:
        r_end = content.find(".end method", r_start)
        target_marker = "iget-object v0, p0, Lksf;->b:Ljava/util/Map;"
        map_idx2 = content.find(target_marker, r_start)
        if map_idx2 != -1 and map_idx2 < r_end:
            new_r = """.method public final r(Lkps;)Lj$/util/Optional;
    .locals 6

    if-eqz p1, :cond_check_orig_r

    iget-object v0, p1, Lkpq;->a:Ljava/lang/String;

    if-eqz v0, :cond_check_orig_r

    const-string v1, "camera.boba_jelly_min_active_area_ratio"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_boba_thresh

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v0}, Lj$/util/Optional;->of(Ljava/lang/Object;)Lj$/util/Optional;

    move-result-object v0

    return-object v0

    :cond_check_boba_thresh
    const-string v1, "camera.boba_jelly_threshold"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_boba_ext

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v0}, Lj$/util/Optional;->of(Ljava/lang/Object;)Lj$/util/Optional;

    move-result-object v0

    return-object v0

    :cond_check_boba_ext
    const-string v1, "camera.boba_jelly_ext_threshold"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_smooth_zoom_min_cutoff

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v0}, Lj$/util/Optional;->of(Ljava/lang/Object;)Lj$/util/Optional;

    move-result-object v0

    return-object v0

    :cond_check_smooth_zoom_min_cutoff
    const-string v1, "camera.video_smooth_zoom_min_cutoff"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_smooth_zoom_beta

    const v0, 0x3f99999a    # 1.2f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v0}, Lj$/util/Optional;->of(Ljava/lang/Object;)Lj$/util/Optional;

    move-result-object v0

    return-object v0

    :cond_check_smooth_zoom_beta
    const-string v1, "camera.video_smooth_zoom_beta"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_smooth_zoom_deriv

    const v0, 0x3c03126f    # 0.008f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v0}, Lj$/util/Optional;->of(Ljava/lang/Object;)Lj$/util/Optional;

    move-result-object v0

    return-object v0

    :cond_check_smooth_zoom_deriv
    const-string v1, "camera.video_smooth_zoom_derivative_cutoff"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_orig_r

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v0}, Lj$/util/Optional;->of(Ljava/lang/Object;)Lj$/util/Optional;

    move-result-object v0

    return-object v0

    :cond_check_orig_r
    """
            content = content[:r_start] + new_r + content[map_idx2:]
            print("    [+] klm.smali: r(Lkps;) patched for Gouda max_zoom, mantis, and Boba Jelly flags.")

    # 3b. Patch a(Lkpr;)Lj$/util/Optional;
    a_start = content.find(".method public final a(Lkpr;)Lj$/util/Optional;")
    if a_start != -1:
        a_end = content.find(".end method", a_start)
        target_marker_a = "iget-object v0, p0, Lksf;->b:Ljava/util/Map;"
        map_idx_a = content.find(target_marker_a, a_start)
        if map_idx_a != -1 and map_idx_a < a_end:
            new_a = """.method public final a(Lkpr;)Lj$/util/Optional;
    .locals 7

    if-eqz p1, :cond_check_orig_a

    iget-object v0, p1, Lkpq;->a:Ljava/lang/String;

    if-eqz v0, :cond_check_orig_a

    const-string v1, "camera.video_zoom_animation_duration"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_zoom_curve_preset

    const/16 v0, 0x2bc    # 700 ms for a gentler recorded zoom ramp

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lj$/util/Optional;->of(Ljava/lang/Object;)Lj$/util/Optional;

    move-result-object v0

    return-object v0

    :cond_check_zoom_curve_preset
    const-string v1, "camera.zoom_curve_control_preset"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_orig_a

    const/16 v0, 0x8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lj$/util/Optional;->of(Ljava/lang/Object;)Lj$/util/Optional;

    move-result-object v0

    return-object v0

    :cond_check_orig_a
    """
            content = content[:a_start] + new_a + content[map_idx_a:]
            print("    [+] klm.smali: a(Lkpr;) patched for video zoom animation duration (700ms) and curve preset (8).")

    # 4. Replace missing Lasagna models in klm.smali
    content = content.replace("4af512f87afd43af81a4bbd160034804/4af512f87afd43af81a4bbd160034804.uncompressed", "")
    content = content.replace("883d5b28a96b465dbc777ccfc636f47e/883d5b28a96b465dbc777ccfc636f47e.uncompressed", "")
    content = content.replace("b305f0a853a14d968fb908b514d82a4e/b305f0a853a14d968fb908b514d82a4e.uncompressed", "")
    content = content.replace("3d56a07c1f3440b1a8ee45347e2d166d/3d56a07c1f3440b1a8ee45347e2d166d.uncompressed", "")
    content = content.replace("motion-custom_op-p22.tflite.uncompressed", "motion-custom_op-p23.tflite.uncompressed")
    content = content.replace("saliency-custom_op-p22.tflite.uncompressed", "saliency-custom_op-p23.tflite.uncompressed")
    content = content.replace("motion-custom_op-v6.tflite.uncompressed", "motion-custom_op-p23.tflite.uncompressed")
    content = content.replace("saliency-custom_op-v6.tflite.uncompressed", "saliency-custom_op-p23.tflite.uncompressed")
    content = content.replace("motion-custom_op-p22.tflite.uncompressed", "motion-custom_op-p23.tflite.uncompressed")
    content = content.replace("saliency-custom_op-p22.tflite.uncompressed", "saliency-custom_op-p23.tflite.uncompressed")
    content = content.replace("motion-custom_op-v6.tflite.uncompressed", "motion-custom_op-p23.tflite.uncompressed")
    content = content.replace("saliency-custom_op-v6.tflite.uncompressed", "saliency-custom_op-p23.tflite.uncompressed")

    # 5. Disable darwinn offline compilation kkn.Q in klm.smali
    target_kkn_q = """    sget-object p5, Lkrg;->Q:Lkps;

    invoke-virtual {p0, p5, v7}, Lksf;->n(Lkps;Z)V"""

    repl_kkn_q = """    sget-object p5, Lkrg;->Q:Lkps;

    invoke-virtual {p0, p5, v6}, Lksf;->n(Lkps;Z)V"""
    content = content.replace(target_kkn_q, repl_kkn_q)

    # 6. Disable all camera.lasagna flags in klm.smali initialization (f=lasagna, g=action, h=long_exposure, i=bottom_layer, j=use_darwinn)
    for fld in ["f", "g", "h", "i", "j"]:
        for reg in ["p2", "p5"]:
            old_str = f"""    sget-object {reg}, Lkqt;->{fld}:Lkps;

    invoke-virtual {{p0, {reg}, v7}}, Lksf;->n(Lkps;Z)V"""
            new_str = f"""    sget-object {reg}, Lkqt;->{fld}:Lkps;

    invoke-virtual {{p0, {reg}, v6}}, Lksf;->n(Lkps;Z)V"""
            content = content.replace(old_str, new_str)

    # 7. Neutralize UnsupportedOperationException on unrecognized devices and fallback to full Pro profile (kov.a)
    cond_13_target = """    :cond_13
    sget-object p1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object p3, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    sget-object p4, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-static {p1, p3, p4}, Lvku;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lvku;

    move-result-object p1

    invoke-virtual {p1}, Lvku;->q()Z

    move-result p1

    if-eqz p1, :cond_18"""

    cond_13_repl = """    :cond_13
    sget-object p3, Lksf;->a:Lkrz;

    invoke-static {p0, p0, p2, p3}, Lkov;->a(Lksf;Lksf;Lvku;Lkrz;)V

    goto :goto_2"""

    cond_18_target = """    :cond_18
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Device is not recognized or not supported"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0"""

    cond_18_repl = """    :cond_18
    sget-object p3, Lksf;->a:Lkrz;

    invoke-static {p0, p0, p2, p3}, Lkov;->a(Lksf;Lksf;Lvku;Lkrz;)V

    goto :goto_2"""

    if cond_13_target in content:
        content = content.replace(cond_13_target, cond_13_repl)
        print("    [+] ksf.smali: cond_13 fallback patched to initialize Pro profile via kov.a.")
    elif cond_13_repl in content:
        print("    [+] ksf.smali: cond_13 fallback already patched.")
    else:
        print("    [!] ksf.smali: cond_13 target pattern not found.")

    if cond_18_target in content:
        content = content.replace(cond_18_target, cond_18_repl)
        print("    [+] ksf.smali: cond_18 UnsupportedOperationException neutralized with kov.a.")
    elif cond_18_repl in content:
        print("    [+] ksf.smali: cond_18 already patched.")
    else:
        print("    [!] ksf.smali: cond_18 target pattern not found.")

    with open(ksf_path, "w", encoding="utf-8") as f:
        f.write(content)

def patch_rop_smali():
    print("[*] Patching rop.smali (Device unrecognizable safeguard)...")
    rop_path = os.path.join(APKTOOL_DIR, "smali", "rop.smali")
    if not os.path.exists(rop_path):
        print("    [!] Warning: rop.smali not found.")
        return
    with open(rop_path, "r", encoding="utf-8") as f:
        content = f.read()

    old_abort = """    :cond_4
    new-instance p0, Lyje;

    const-string v0, "Device is not recognizable. Aborting."

    invoke-direct {p0, v0}, Lyje;-><init>(Ljava/lang/String;)V

    throw p0"""

    new_safe = """    :cond_4
    sget-object p0, Lnkt;->b:Lnkt;

    return-object p0"""

    if old_abort in content:
        content = content.replace(old_abort, new_safe)
        with open(rop_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] rop.smali: Lyje abort neutralized, safe fallback to Lnkt.b (Pro tier).")
    else:
        print("    [+] rop.smali: already patched or target pattern not found.")

def patch_hpq_smali():
    print("[*] Patching fue.smali / hpq.smali (Device portrait configuration)...")
    hpq_path = os.path.join(APKTOOL_DIR, "smali", "fue.smali")
    if not os.path.exists(hpq_path):
        hpq_path = os.path.join(APKTOOL_DIR, "smali", "hpq.smali")
    if not os.path.exists(hpq_path):
        print("    [!] Warning: fue.smali / hpq.smali not found.")
        return
    with open(hpq_path, "r", encoding="utf-8") as f:
        content = f.read()

    # Replace all motion/saliency models to p23 (native Tensor G3, valid FlatBuffer)
    content = content.replace("motion-custom_op-p22.tflite.uncompressed", "motion-custom_op-p23.tflite.uncompressed")
    content = content.replace("saliency-custom_op-p22.tflite.uncompressed", "saliency-custom_op-p23.tflite.uncompressed")
    content = content.replace("motion-custom_op-v6.tflite.uncompressed", "motion-custom_op-p23.tflite.uncompressed")
    content = content.replace("saliency-custom_op-v6.tflite.uncompressed", "saliency-custom_op-p23.tflite.uncompressed")

    # 2. Replace missing / TPU models with empty string (Pixel 11, Pixel 10 Pro, Pixel 10)
    content = content.replace("4af5126d40f8452ebbeaa77e2ffeb8fa/4af5126d40f8452ebbeaa77e2ffeb8fa.uncompressed", "")
    content = content.replace("883d5b28a96b465dbc777ccfc636f47e/883d5b28a96b465dbc777ccfc636f47e.uncompressed", "")
    content = content.replace("b305f0a853a14d968fb908b514d82a4e/b305f0a853a14d968fb908b514d82a4e.uncompressed", "")
    content = content.replace("3d56a07c1f3440b1a8ee45347e2d166d/3d56a07c1f3440b1a8ee45347e2d166d.uncompressed", "")
    content = content.replace("2fa01617d50043c798a5457a3473cbd9/2fa01617d50043c798a5457a3473cbd9.uncompressed", "")
    content = content.replace("f4d498c17ff445c395da824c601acbc9/f4d498c17ff445c395da824c601acbc9.uncompressed", "")
    content = content.replace("a8b044b9956f4fea8c40e347223b0447/a8b044b9956f4fea8c40e347223b0447.uncompressed", "")
    content = content.replace("2120a6d71ec64923851163e058d16b77/2120a6d71ec64923851163e058d16b77.uncompressed", "")
    content = content.replace("fceb04ab725e4d5f9b6563865f20ad1b/fceb04ab725e4d5f9b6563865f20ad1b.uncompressed", "")
    missing_milk_hashes = [
        "89be18a9338f4aad957d4fe2ec11b5b5.uncompressed",
        "faa7abeef6904e948ea776355e984161.uncompressed",
        "4631bf31d89bf26dde7c70ea5dedf8a1.uncompressed",
        "26dde7c70ea5dedf8a14631bf31d89bf.uncompressed",
        "70ea5dedf8a14631bf31d89bf26dde7c.uncompressed",
        "c76dccefa6284f11902b8eadee538ca5.uncompressed",
        "1497ad4cfd5b4362804e2f59813e986d.uncompressed",
        "b881ce5aefc948e1a9118dd65eb9f8f1.tflite.uncompressed",
        "8bd5e22b220348078faf705e9f359e3d.tflite.uncompressed",
        "14fd121a077b4304bce9977a3d97a42a.tflite.uncompressed",
        "b933c7da1fa54d36a167d0287af1eb34/b933c7da1fa54d36a167d0287af1eb34.uncompressed",
        "8f8f04c8160444b9994367d3c0863f18/8f8f04c8160444b9994367d3c0863f18.uncompressed",
        "5712d9433c92464496f2668a824dbd3d/5712d9433c92464496f2668a824dbd3d.uncompressed",
        "all_in_film_blender_sharded_512_256-graph-custom_op_tpu_p25.tflite.uncompressed",
        "a598d3b5915840aba93217796ea91a11.uncompressed",
        "e7c70ea5dedf8a14631bf31d89bf26dd.uncompressed",
        "89bf26dde7c70ea5dedf8a14631bf31d.uncompressed",
    ]
    for h in missing_milk_hashes:
        content = content.replace(h, "")

    # Preserve Google's native Pixel-specific portrait model IDs. The matching
    # P23 portrait split is bundled by inject_splits(); substituting Midas or
    # matting fallbacks here breaks the Tensor G3 depth and face masks.

    # 3. Disable use_darwinn_offline_compilation (kkn.Q)
    target_q = """    sget-object v4, Lkrg;->Q:Lkps;

    invoke-virtual {v0, v4, v5}, Lksf;->n(Lkps;Z)V"""

    repl_q = """    sget-object v4, Lkrg;->Q:Lkps;

    invoke-virtual {v0, v4, v7}, Lksf;->n(Lkps;Z)V"""
    content = content.replace(target_q, repl_q)

    # 4. Populate missing khw binned RAW dimensions in Pixel 10 Pro (hpq.aW) and Pixel 10 (hpq.aX)
    target_aw_khw = """    sget-object p1, Lkhw;->a:Lkpr;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lksf;->c(Lkpr;Ljava/lang/Integer;)V"""

    repl_aw_khw = """    sget-object p1, Lkhw;->a:Lkpr;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lksf;->c(Lkpr;Ljava/lang/Integer;)V

    sget-object p1, Lkhw;->d:Lkpr;

    const/16 v0, 0x7f0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lksf;->c(Lkpr;Ljava/lang/Integer;)V

    sget-object p1, Lkhw;->e:Lkpr;

    const/16 v0, 0x600

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lksf;->c(Lkpr;Ljava/lang/Integer;)V

    sget-object p1, Lkhw;->f:Lkpr;

    const/16 v0, 0x7e0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lksf;->c(Lkpr;Ljava/lang/Integer;)V

    sget-object p1, Lkhw;->g:Lkpr;

    const/16 v0, 0x5e8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lksf;->c(Lkpr;Ljava/lang/Integer;)V"""
    if target_aw_khw in content:
        content = content.replace(target_aw_khw, repl_aw_khw)

    target_ax_khw = """    sget-object p1, Lkhw;->a:Lkpr;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0, p1, v4}, Lksf;->c(Lkpr;Ljava/lang/Integer;)V"""

    repl_ax_khw = """    sget-object p1, Lkhw;->a:Lkpr;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0, p1, v4}, Lksf;->c(Lkpr;Ljava/lang/Integer;)V

    sget-object p1, Lkhw;->d:Lkpr;

    const/16 v4, 0x7f0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0, p1, v4}, Lksf;->c(Lkpr;Ljava/lang/Integer;)V

    sget-object p1, Lkhw;->e:Lkpr;

    const/16 v4, 0x600

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0, p1, v4}, Lksf;->c(Lkpr;Ljava/lang/Integer;)V

    sget-object p1, Lkhw;->f:Lkpr;

    const/16 v4, 0x7e0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0, p1, v4}, Lksf;->c(Lkpr;Ljava/lang/Integer;)V

    sget-object p1, Lkhw;->g:Lkpr;

    const/16 v4, 0x5e8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0, p1, v4}, Lksf;->c(Lkpr;Ljava/lang/Integer;)V"""
    if target_ax_khw in content:
        content = content.replace(target_ax_khw, repl_ax_khw)

    # 5. Disable failing Eclipse AE on Pixel 10 (hpq.aX)
    target_ax_bb = """    sget-object v4, Lkqi;->bb:Lkps;

    invoke-virtual {p0, v4, v1}, Lksf;->n(Lkps;Z)V"""

    repl_ax_bb = """    sget-object v4, Lkqi;->bb:Lkps;

    invoke-virtual {p0, v4, v2}, Lksf;->n(Lkps;Z)V"""

    if target_ax_bb in content:
        content = content.replace(target_ax_bb, repl_ax_bb)

    # 6. Unblock Custom / Default Gallery Target (hpq.cD)
    target_gallery = """    const-string p1, "com.google.android.apps.photos"

    invoke-virtual {p0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    return-object p0"""

    repl_gallery = """    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->configureGalleryIntent(Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object p0

    return-object p0"""

    if target_gallery in content:
        content = content.replace(target_gallery, repl_gallery)
        print("    [+] hpq.smali: patched hpq.cD for custom/default gallery targets.")

    with open(hpq_path, "w", encoding="utf-8") as f:
        f.write(content)
    print("    [+] hpq.smali: segmenter model replaced, missing/TPU models nulled, binned RAW dimensions added, camera.use_eclipse disabled on Pixel 10.")

    def _patch_launch_intent_for_photos(smali_text):
        def _repl_method(m):
            block = m.group(0)
            if "getLaunchIntentForPackage" not in block or '"com.google.android.apps.photos"' not in block:
                return block
            return re.sub(
                r'    const-string (v\d+|p\d+), "com\.google\.android\.apps\.photos"',
                r'    invoke-static/range {p0 .. p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->resolvePhotosOrGalleryPackage(Landroid/content/Context;)Ljava/lang/String;\n\n    move-result-object \1',
                block,
            )
        return re.sub(
            r'\.method public static [^\n]+\(Landroid/content/Context;\)[^\n]+[\s\S]*?\.end method',
            _repl_method,
            smali_text,
        )

    with open(hpq_path, "r", encoding="utf-8") as f:
        hpq_after = _patch_launch_intent_for_photos(f.read())
    with open(hpq_path, "w", encoding="utf-8") as f:
        f.write(hpq_after)

    # Also check hwb.smali (11.1 equivalent of hpq)
    hwb_path = os.path.join(APKTOOL_DIR, "smali", "hwb.smali")
    if os.path.exists(hwb_path):
        with open(hwb_path, "r", encoding="utf-8") as f:
            hwb_content = f.read()
        changed_hwb = False
        if target_gallery in hwb_content:
            hwb_content = hwb_content.replace(target_gallery, repl_gallery)
            changed_hwb = True
            print("    [+] hwb.smali: patched hwb.w for custom/default gallery targets.")
        new_hwb = _patch_launch_intent_for_photos(hwb_content)
        if new_hwb != hwb_content:
            hwb_content = new_hwb
            changed_hwb = True
            print("    [+] hwb.smali: patched getLaunchIntentForPackage for patched/cloned Google Photos & custom gallery.")
        if changed_hwb:
            with open(hwb_path, "w", encoding="utf-8") as f:
                f.write(hwb_content)

    # Also patch lys.smali to prevent black screen freeze on gallery launch cancellation
    lys_path = os.path.join(APKTOOL_DIR, "smali", "lys.smali")
    if os.path.exists(lys_path):
        with open(lys_path, "r", encoding="utf-8") as f:
            lys_content = f.read()
        target_lys = """    :cond_4\n    iget-object p0, p0, Llys;->g:Lacnh;"""
        repl_lys = """    :cond_4\n    iget-object v0, p0, Llys;->l:Lqyr;\n\n    if-eqz v0, :cond_skip_resume\n\n    invoke-interface {v0}, Lqyr;->v()V\n\n    :cond_skip_resume\n    iget-object p0, p0, Llys;->g:Lacnh;"""
        if target_lys in lys_content:
            lys_content = lys_content.replace(target_lys, repl_lys)
            print("    [+] lys.smali: added qyr.v() preview resume safeguard on gallery launch cancellation.")

        target_lys_e = """.method public final e(Landroid/content/Intent;Landroid/view/View;Landroid/graphics/Bitmap;)Z
    .locals 5

    iget-object v0, p0, Llys;->o:Landroid/content/Context;"""
        act_match = re.search(r'\.field [^\n]*\s+([A-Za-z0-9_$]+):Landroid/app/Activity;', lys_content)
        film_match = re.search(r'\.field [^\n]*\s+([A-Za-z0-9_$]+):(L[^;\s]*FilmstripTransitionLayout;)', lys_content)
        if act_match:
            act_field = act_match.group(1)
            film_load = (
                f"    iget-object v1, p0, Llys;->{film_match.group(1)}:{film_match.group(2)}"
                if film_match else "    const/4 v1, 0x0"
            )
            repl_lys_e = f""".method public final e(Landroid/content/Intent;Landroid/view/View;Landroid/graphics/Bitmap;)Z
    .locals 5

    iget-object v0, p0, Llys;->{act_field}:Landroid/app/Activity;

{film_load}

    invoke-static {{v0, p1, p2, v1}}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->handleCustomGalleryReview(Landroid/app/Activity;Landroid/content/Intent;Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_tomte_native_review

    const/4 v0, 0x0

    return v0

    :cond_tomte_native_review
    invoke-static {{p1}}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->prepareReviewIntent(Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object p1

    iget-object v0, p0, Llys;->o:Landroid/content/Context;"""
        else:
            repl_lys_e = """.method public final e(Landroid/content/Intent;Landroid/view/View;Landroid/graphics/Bitmap;)Z
    .locals 5

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->prepareReviewIntent(Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object p1

    iget-object v0, p0, Llys;->o:Landroid/content/Context;"""
        if target_lys_e in lys_content and "prepareReviewIntent" not in lys_content:
            lys_content = lys_content.replace(target_lys_e, repl_lys_e)
            print("    [+] lys.smali: hooked lys.e for custom photo viewer + native Google Photos review.")

        with open(lys_path, "w", encoding="utf-8") as f:
            f.write(lys_content)

    # 7. Bypass GoogleSignatureVerifier & hardcoded PackageManager lookups for patched/cloned Google Photos
    patch_photos_signature_and_availability_smali()


def patch_photos_signature_and_availability_smali():
    import glob
    pm_methods = (
        "Landroid/content/pm/PackageManager;->getPackageInfo(",
        "Landroid/content/pm/PackageManager;->getApplicationInfo(",
        "Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(",
        "Landroid/content/pm/PackageManager;->getApplicationEnabledSetting(",
        "Landroid/content/pm/PackageManager;->getPackageUid(",
        "Landroid/content/pm/PackageManager;->isPackageSuspended(",
    )
    verifier_patched = 0
    pm_patched = 0
    for smali_dir in sorted(glob.glob(os.path.join(APKTOOL_DIR, "smali*"))):
        if not os.path.isdir(smali_dir):
            continue
        for dirpath, _, filenames in os.walk(smali_dir):
            if os.path.join("com", "google", "android", "patch") in dirpath:
                continue
            for fn in filenames:
                if not fn.endswith(".smali"):
                    continue
                fpath = os.path.join(dirpath, fn)
                with open(fpath, "r", encoding="utf-8", errors="ignore") as f:
                    text = f.read()

                changed = False
                is_verifier = ("GoogleSignatureVerifier" in fn) or ('"GoogleSignatureVerifier"' in text)
                if is_verifier and "isTrustedGalleryOrPhotosPackage" not in text:
                    def _bypass_verifier_method(m):
                        header = m.group(1)
                        params = m.group(2)
                        locals_line = m.group(3)
                        locals_n = int(m.group(4))
                        body = m.group(5)
                        if locals_n < 1:
                            return m.group(0)
                        is_static = " static " in header
                        preg = "p0" if is_static else "p1"
                        if params.startswith("Ljava/lang/String;"):
                            call = f"    invoke-static/range {{{preg} .. {preg}}}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isTrustedGalleryOrPhotosPackage(Ljava/lang/String;)Z"
                        elif params.startswith("Landroid/content/pm/PackageInfo;"):
                            call = f"    invoke-static/range {{{preg} .. {preg}}}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isTrustedGalleryOrPhotosPackageInfo(Landroid/content/pm/PackageInfo;)Z"
                        else:
                            return m.group(0)
                        inject = (
                            f"\n{call}\n\n"
                            "    move-result v0\n\n"
                            "    if-eqz v0, :cond_tomte_sig_stock\n\n"
                            "    const/4 v0, 0x1\n\n"
                            "    return v0\n\n"
                            "    :cond_tomte_sig_stock\n"
                        )
                        return header + locals_line + inject + body

                    new_text = re.sub(
                        r'(\.method [^\n]*\(([^)]*)\)Z\n)([ \t]*\.locals (\d+)\n)([\s\S]*?\.end method)',
                        _bypass_verifier_method,
                        text,
                    )
                    if new_text != text:
                        text = new_text
                        changed = True
                        verifier_patched += 1

                if '"com.google.android.apps.photos"' in text and any(pm in text for pm in pm_methods):
                    if fn not in ("hwb.smali", "hpq.smali"):
                        def _rebind_pm_method(m):
                            block = m.group(0)
                            if '"com.google.android.apps.photos"' not in block or not any(pm in block for pm in pm_methods):
                                return block
                            return re.sub(
                                r'    const-string (v\d+|p\d+), "com\.google\.android\.apps\.photos"',
                                r'    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->resolvePhotosOrGalleryPackageNoCtx()Ljava/lang/String;\n\n    move-result-object \1',
                                block,
                            )
                        new_text = re.sub(r'\.method [\s\S]*?\.end method', _rebind_pm_method, text)
                        if new_text != text:
                            text = new_text
                            changed = True
                            pm_patched += 1

                if changed:
                    with open(fpath, "w", encoding="utf-8") as f:
                        f.write(text)
    print(f"    [+] Patched {verifier_patched} GoogleSignatureVerifier class(es) and {pm_patched} PackageManager Photos lookup class(es).")

def patch_kic_smali():
    print("[*] Patching kov.smali / kic.smali (Nulling failing TPU PD models)...")
    kic_path = os.path.join(APKTOOL_DIR, "smali_classes2", "kov.smali")
    if not os.path.exists(kic_path):
        kic_path = os.path.join(APKTOOL_DIR, "smali_classes2", "kic.smali")
    if not os.path.exists(kic_path):
        print("    [!] Warning: kov.smali / kic.smali not found.")
        return
    with open(kic_path, "r", encoding="utf-8") as f:
        content = f.read()

    content = content.replace("c757a03ae8d64d1b9375002b75dcdbbc/c757a03ae8d64d1b9375002b75dcdbbc.uncompressed", "")
    content = content.replace("0ea471704af14008b0483bc9b630a85c/0ea471704af14008b0483bc9b630a85c.uncompressed", "")
    # Replace all v6 models with p23 (native Tensor G3, valid FlatBuffer)
    content = content.replace("motion-custom_op-v6.tflite.uncompressed", "motion-custom_op-p23.tflite.uncompressed")
    content = content.replace("saliency-custom_op-v6.tflite.uncompressed", "saliency-custom_op-p23.tflite.uncompressed")
    content = content.replace("motion-custom_op-p23.tflite.uncompressed", "motion-custom_op-p23.tflite.uncompressed")
    content = content.replace("saliency-custom_op-p23.tflite.uncompressed", "saliency-custom_op-p23.tflite.uncompressed")

    # Disable camera.lasagna.use_darwinn in kic.smali
    target_darwinn = """    sget-object v3, Lkqt;->j:Lkps;

    invoke-virtual {p0, v3, v1}, Lksf;->n(Lkps;Z)V"""
    repl_darwinn = """    sget-object v3, Lkqt;->j:Lkps;

    invoke-virtual {p0, v3, v4}, Lksf;->n(Lkps;Z)V"""
    content = content.replace(target_darwinn, repl_darwinn)

    # Disable portrait TPU delegates (kkn.aj / kkn.ak); the re-signed package is not EdgeTPU-allowlisted.

    target_kic_tpu = """    sget-object p1, Lkrg;->aj:Lkps;

    invoke-virtual {p0, p1, v1}, Lksf;->n(Lkps;Z)V

    sget-object p1, Lkrg;->ak:Lkps;

    invoke-virtual {p0, p1, v1}, Lksf;->n(Lkps;Z)V"""
    repl_kic_tpu = """    sget-object p1, Lkrg;->aj:Lkps;

    invoke-virtual {p0, p1, v4}, Lksf;->n(Lkps;Z)V

    sget-object p1, Lkrg;->ak:Lkps;

    invoke-virtual {p0, p1, v4}, Lksf;->n(Lkps;Z)V"""
    content = content.replace(target_kic_tpu, repl_kic_tpu)

    # Disable missing deeprestore_face model
    target_deeprestore = """    sget-object v3, Lkph;->i:Lkps;

    invoke-virtual {p0, v3, v1}, Lksf;->n(Lkps;Z)V

    sget-object v3, Lkph;->c:Lkps;

    const-string v7, "deeprestore_face_float32_512x512_v13_rc2_float-graph-custom_op_p23.tflite.uncompressed"

    invoke-virtual {p0, v3, v7}, Lksf;->i(Lkps;Ljava/lang/String;)V"""
    repl_deeprestore = """    sget-object v3, Lkph;->i:Lkps;

    invoke-virtual {p0, v3, v4}, Lksf;->n(Lkps;Z)V

    sget-object v3, Lkph;->c:Lkps;

    const-string v7, ""

    invoke-virtual {p0, v3, v7}, Lksf;->i(Lkps;Ljava/lang/String;)V"""
    if target_deeprestore in content:
        content = content.replace(target_deeprestore, repl_deeprestore)
        print("    [+] kov.smali: Disabled missing deeprestore_face model.")

    with open(kic_path, "w", encoding="utf-8") as f:
        f.write(content)
    print("    [+] kic.smali: Missing PD models sanitized; portrait TPU delegates disabled for the re-signed package.")

def patch_mwg_smali():
    print("[*] Patching mwg.smali (Force CPU inference for Lasagna / Motion Blur)...")
    mwg_path = os.path.join(APKTOOL_DIR, "smali_classes2", "mwg.smali")
    if not os.path.exists(mwg_path):
        print("    [!] Warning: mwg.smali not found.")
        return
    with open(mwg_path, "r", encoding="utf-8") as f:
        content = f.read()

    target = """    sget-object v7, Lkqt;->j:Lkps;

    invoke-virtual {v6, v7}, Lksf;->q(Lkps;)Z

    move-result v19"""

    repl = """    sget-object v7, Lkqt;->j:Lkps;

    invoke-virtual {v6, v7}, Lksf;->q(Lkps;)Z

    const/16 v19, 0x0"""

    if target in content:
        content = content.replace(target, repl)
        print("    [+] mwg.smali: Forced CPU inference (v19 = false).")

    target_cache = """    move-object v6, v1

    check-cast v6, Lnhx;

    iget-object v6, v6, Lnhx;->k:Lxwg;

    invoke-virtual {v6}, Lxwg;->h()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-virtual {v6}, Lxwg;->c()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_3
    const-string v6, ""

    :goto_1
    move-object v13, v6"""

    repl_cache = """    move-object v6, v1

    check-cast v6, Lnhx;

    iget-object v6, v6, Lnhx;->j:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13"""

    if target_cache in content:
        content = content.replace(target_cache, repl_cache)
        print("    [+] mwg.smali: Redirected cache directory to internal getCacheDir().")

    with open(mwg_path, "w", encoding="utf-8") as f:
        f.write(content)

def patch_aaog_smali():
    print("[*] Patching aaog.smali and installing LasagnaModelLoader...")
    loader_dir = os.path.join(APKTOOL_DIR, "smali_classes2", "app", "morphe", "patches", "pixelcamera")
    os.makedirs(loader_dir, exist_ok=True)
    loader_path = os.path.join(loader_dir, "LasagnaModelLoader.smali")
    
    loader_smali = """.class public Lapp/morphe/patches/pixelcamera/LasagnaModelLoader;
.super Ljava/lang/Object;
.source "LasagnaModelLoader.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static openAsset(Landroid/content/Context;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;
    .locals 8

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_2

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 v3, 0x10000

    new-array v3, v3, [B

    :goto_0
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_1

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_2
    const/high16 v0, 0x10000000

    invoke-static {v1, v0}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    new-instance v2, Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/16 v4, 0x0

    invoke-direct/range {v2 .. v7}, Landroid/content/res/AssetFileDescriptor;-><init>(Landroid/os/ParcelFileDescriptor;JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception v0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    :catchall_1
    move-exception v0

    const/4 p0, 0x0

    return-object p0
.end method
"""
    with open(loader_path, "w", encoding="utf-8") as f:
        f.write(loader_smali)
    print("    [+] LasagnaModelLoader.smali created.")

    aaog_path = os.path.join(APKTOOL_DIR, "smali", "aaog.smali")
    if os.path.exists(aaog_path):
        with open(aaog_path, "r", encoding="utf-8") as f:
            content = f.read()
        target = """.method public final l(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;
    .locals 0

    iget-object p0, p0, Laaog;->a:Ljava/lang/Object;

    check-cast p0, Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p0

    return-object p0
.end method"""
        repl = """.method public final l(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;
    .locals 0

    iget-object p0, p0, Laaog;->a:Ljava/lang/Object;

    check-cast p0, Landroid/content/Context;

    invoke-static {p0, p1}, Lapp/morphe/patches/pixelcamera/LasagnaModelLoader;->openAsset(Landroid/content/Context;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p0

    return-object p0
.end method"""
        # TEMPORARILY DISABLED: Using direct openFd() with logging to debug model loading
        # if target in content:
        #     content = content.replace(target, repl)
        #     with open(aaog_path, "w", encoding="utf-8") as f:
        #         f.write(content)
        #     print("    [+] aaog.smali: Redirected l(String) to LasagnaModelLoader.openAsset().")


def build_propatcher():
    print("[*] Building libpropatcher.so (Dynamic Tuning Engine)...")
    ndk_clang = os.path.expanduser("~/Library/Android/sdk/ndk/28.2.13676358/toolchains/llvm/prebuilt/darwin-x86_64/bin/aarch64-linux-android34-clang")
    if not os.path.exists(ndk_clang):
        sdk = os.environ.get("ANDROID_HOME") or os.environ.get("ANDROID_SDK_ROOT") or os.path.expanduser("~/Library/Android/sdk")
        ndk_dir = os.path.join(sdk, "ndk")
        if os.path.isdir(ndk_dir):
            for v in sorted(os.listdir(ndk_dir), reverse=True):
                cand = os.path.join(ndk_dir, v, "toolchains", "llvm", "prebuilt", "darwin-x86_64", "bin", "aarch64-linux-android34-clang")
                if os.path.exists(cand):
                    ndk_clang = cand
                    break
    src = os.path.join(ROOT_DIR, "jni", "propatcher", "propatcher.c")
    out = os.path.join(APKTOOL_DIR, "lib", "arm64-v8a", "libpropatcher.so")
    os.makedirs(os.path.dirname(out), exist_ok=True)
    if os.path.exists(ndk_clang) and os.path.exists(src):
        cmd = [ndk_clang, "-shared", "-fPIC", "-O3", "-Wall", "-Wextra", "-llog", "-landroid", "-lEGL", "-lGLESv3", "-lm", src, "-o", out]
        res = subprocess.run(cmd)
        if res.returncode == 0:
            print(f"    [+] Compiled libpropatcher.so -> {out}")
            try:
                import base64
                with open(out, "rb") as f_so:
                    so_bytes = f_so.read()
                so_b64 = base64.b64encode(so_bytes).decode("ascii")
                so_size = len(so_bytes)
                loader_smali = os.path.join(ROOT_DIR, "smali_patches", "TomteProPatcherLoader.smali")
                if os.path.exists(loader_smali):
                    with open(loader_smali, "r", encoding="utf-8") as f_loader:
                        c_loader = f_loader.read()
                    c_loader = re.sub(r'\.field private static final EXPECTED_SIZE:I = 0x[0-9a-fA-F]+', f'.field private static final EXPECTED_SIZE:I = {hex(so_size)}', c_loader)
                    c_loader = re.sub(r'\.field private static final SO_BASE64:Ljava/lang/String; = "[^"]+"', f'.field private static final SO_BASE64:Ljava/lang/String; = "{so_b64}"', c_loader)
                    with open(loader_smali, "w", encoding="utf-8") as f_loader:
                        f_loader.write(c_loader)
                    apktool_loader_smali = os.path.join(APKTOOL_DIR, "smali_classes4", "com", "google", "android", "patch", "cameralooks", "TomteProPatcherLoader.smali")
                    if os.path.exists(apktool_loader_smali):
                        with open(apktool_loader_smali, "w", encoding="utf-8") as f_apktool:
                            f_apktool.write(c_loader)
                    print(f"    [+] Updated TomteProPatcherLoader.smali embedded SO_BASE64 ({so_size} bytes)")
            except Exception as e:
                print(f"    [!] Note: could not update SO_BASE64 in TomteProPatcherLoader.smali: {e}")
        else:
            print("    [!] Warning: Failed to compile libpropatcher.so with NDK")
    elif os.path.exists(out):
        print(f"    [+] Using existing precompiled libpropatcher.so -> {out}")
    else:
        print("    [!] Warning: Neither NDK clang nor precompiled libpropatcher.so found!")


def patch_libgcastartup():
    print("[*] Patching libgcastartup.so (Bypassing EdgeTPU Darwinn assertion for Motion Blur / Lasagna)...")
    so_path = os.path.join(APKTOOL_DIR, "lib", "arm64-v8a", "libgcastartup.so")
    bak_path = so_path + ".bak"
    if os.path.exists(bak_path):
        os.remove(bak_path)
    for root, dirs, files in os.walk(os.path.join(APKTOOL_DIR, "lib")):
        for f in files:
            if f.endswith(".bak"):
                try:
                    os.remove(os.path.join(root, f))
                except Exception:
                    pass
    if not os.path.exists(so_path):
        print("    [!] Warning: libgcastartup.so not found, skipping patch.")
        return
    with open(so_path, "r+b") as f:
        # 1. 0x352b5d0: b.ne 0x352b698 (41 06 00 54) -> nop (1f 20 03 d5)
        # Forces standard TFLite interpreter initialization path, bypassing Darwinn TPU delegate
        f.seek(0x352b5d0)
        orig1 = f.read(4)
        if orig1 == bytes.fromhex("41060054"):
            f.seek(0x352b5d0)
            f.write(bytes.fromhex("1f2003d5"))
            print("    [+] Patched 0x352b5d0: b.ne -> nop (force CPU TFLite interpreter)")
        elif orig1 == bytes.fromhex("1f2003d5"):
            print("    [+] 0x352b5d0 already patched.")

        # 2. 0x31db540: cinc w10, w8, ne (0a 05 88 1a) -> mov w10, w8 (ea 03 08 2a)
        # Forces delegate_type to 2 (non-TPU), preventing TPU selection
        f.seek(0x31db540)
        orig2 = f.read(4)
        if orig2 == bytes.fromhex("0a05881a"):
            f.seek(0x31db540)
            f.write(bytes.fromhex("ea03082a"))
            print("    [+] Patched 0x31db540: cinc w10, w8, ne -> mov w10, w8")
        elif orig2 == bytes.fromhex("ea03082a"):
            print("    [+] 0x31db540 already patched.")

        # 3. 0x352b6a0: b.ne 0x352b9a8 (41 18 00 54) -> nop (1f 20 03 d5)
        # Prevents assertion crash if 0x352b698 is ever reached
        f.seek(0x352b6a0)
        orig3 = f.read(4)
        if orig3 == bytes.fromhex("41180054"):
            f.seek(0x352b6a0)
            f.write(bytes.fromhex("1f2003d5"))
            print("    [+] Patched 0x352b6a0: b.ne -> nop")
        elif orig3 == bytes.fromhex("1f2003d5"):
            print("    [+] 0x352b6a0 already patched.")

        # 4. 0x242069c: tbz w0, #0x0, 0x2420640 (20 fd 07 36) -> nop (1f 20 03 d5)
        # Bypasses VerifyModelBuffer rejection in FlatBufferModel::BuildFromBuffer
        f.seek(0x242069c)
        orig4 = f.read(4)
        if orig4 == bytes.fromhex("20fd0736"):
            f.seek(0x242069c)
            f.write(bytes.fromhex("1f2003d5"))
            print("    [+] Patched 0x242069c: tbz -> nop (bypass VerifyModelBuffer)")
        elif orig4 == bytes.fromhex("1f2003d5"):
            print("    [+] 0x242069c already patched.")

        # 5. 0x2420880: ldr x11, [x1] (2b 00 40 f9 2a 60 40 39) -> mov w0, #1; ret (20 00 80 52 c0 03 5f d6)
        # Forces tflite::VerifyModelBuffer to always return true (success)
        f.seek(0x2420880)
        orig5 = f.read(8)
        if orig5 == bytes.fromhex("2b0040f92a604039"):
            f.seek(0x2420880)
            f.write(bytes.fromhex("20008052c0035fd6"))
            print("    [+] Patched 0x2420880: VerifyModelBuffer -> return true")
        elif orig5 == bytes.fromhex("20008052c0035fd6"):
            print("    [+] 0x2420880 already patched.")

        # 6. 0x26f1208: cbz x8, #0x26f1270 (48 03 00 b4) -> b #0x26f1270 (1a 00 00 14)
        # Bypasses ML-based depth postprocessor in Gouda, preventing "INVALID_ARGUMENT: Invalid fd: -1"
        # and ensuring Gouda always uses the Monocular depth map and renders synthetic bokeh
        f.seek(0x26f1208)
        orig6 = f.read(4)
        if orig6 == bytes.fromhex("480300b4"):
            f.seek(0x26f1208)
            f.write(bytes.fromhex("1a000014"))
            print("    [+] Patched 0x26f1208: cbz x8 -> b #0x26f1270 (bypass ML depth postprocessor abort)")
        elif orig6 == bytes.fromhex("1a000014"):
            print("    [+] 0x26f1208 already patched.")
        else:
            print(f"    [!] Warning: 0x26f1208 unexpected bytes: {orig6.hex()}")

        # 7. 0x26fca6c: cbnz w23, #0x2700758 (77 e7 01 35) -> nop (1f 20 03 d5)
        # Bypasses "No face or largest face too small. Not processing..." abort in Gouda,
        # allowing Portrait Mode to work reliably on non-human subjects (objects, pets, flowers, food)
        f.seek(0x26fca6c)
        orig7 = f.read(4)
        if orig7 == bytes.fromhex("77e70135"):
            f.seek(0x26fca6c)
            f.write(bytes.fromhex("1f2003d5"))
            print("    [+] Patched 0x26fca6c: cbnz w23 -> nop (allow non-human portrait subjects)")
        elif orig7 == bytes.fromhex("1f2003d5"):
            print("    [+] 0x26fca6c already patched.")
        else:
            print(f"    [!] Warning: 0x26fca6c unexpected bytes: {orig7.hex()}")

        # 8. Dynamic Tuning Engine:
        # Denoiser kernels, Pecan noise residual scaling, and 70 embedded sharpen tuning curves
        # are handled dynamically at runtime by libpropatcher.so via TomteInitHelper.applyNativeTuning()
        # and in-app Pro Settings UI toggles (Soft 0.0x / Natural 0.5x / Standard 1.0x; Off / Low / Standard).
        # We preserve stock code instructions and stock curve data on disk so runtime scaling works accurately.
        print("    [+] Dynamic tuning enabled: Sharpen & Denoise handled at runtime by libpropatcher.so.")


def patch_embedded_sharpen_tuning(f, scale=0.0):
    """
    Scans the internal asset Table of Contents (TOC) at 0x79f0000 - 0x7a05000 in libgcastartup.so
    and scales all embedded sharpen_*.binarypb frequency band multipliers (field 1 in curve submessages).
    Setting scale=0.0f eliminates artificial unsharp-masking halos and digital ringing on 50MP/12MP shots.
    """
    f.seek(0)
    data = bytearray(f.read())
    toc_start = 0x79f0000
    toc_end = 0x7a05000
    patched_assets = 0
    patched_floats = 0

    for i in range(toc_start, toc_end, 40):
        chunk = data[i:i+40]
        if len(chunk) < 40: break
        p_name, p_data, sz, h1, h2 = struct.unpack('<QQQQQ', chunk)
        if 0x62980 <= p_name < 0x1f00000 and 0x62980 <= p_data < 0x23c6200 and 0 < sz < 500000:
            name_str = data[p_name:p_name+100].split(b'\x00')[0].decode('latin1', errors='ignore')
            if 'sharpen_' in name_str:
                patched_assets += 1
                pb_end = p_data + sz
                idx = p_data
                while idx < pb_end - 7:
                    if data[idx:idx+3] == b'\x0a\x14\x0d':
                        orig_flt = struct.unpack('<f', data[idx+3:idx+7])[0]
                        new_flt = orig_flt * scale
                        data[idx+3:idx+7] = struct.pack('<f', new_flt)
                        patched_floats += 1
                        idx += 7
                    else:
                        idx += 1

    f.seek(0)
    f.write(data)
    f.flush()
    print(f"    [+] Embedded sharpen assets patched: {patched_assets} files, {patched_floats} sharpen multipliers scaled to {scale}x (Zero Halos).")


def patch_msr_smali():
    print("[*] Patching msr.smali (Preserving clean stock bytecode to eliminate ART VerifyError [0xA] Conflict on Android 17 / Pixel 10)...")
    msr_path = os.path.join(APKTOOL_DIR, "smali", "msr.smali")
    if not os.path.exists(msr_path):
        print("    [!] Warning: msr.smali not found.")
        return
    with open(msr_path, "r", encoding="utf-8") as f:
        content = f.read()

    # Revert finish_tomte_grain_enabled hook back to stock if present
    hooked_grain = """    iget-wide v2, v1, Lcom/google/googlex/gcam/InitParams;->a:J

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isGrainEnabled()Z

    move-result v7

    invoke-static {v2, v3, v1, v7}, Lcom/google/googlex/gcam/GcamModuleJNI;->InitParams_finish_tomte_grain_enabled_set(JLcom/google/googlex/gcam/InitParams;Z)V

    const/4 v12, 0x1"""

    stock_grain = """    if-eqz v2, :cond_2c

    iget-wide v2, v1, Lcom/google/googlex/gcam/InitParams;->a:J

    invoke-static {v2, v3, v1, v12}, Lcom/google/googlex/gcam/GcamModuleJNI;->InitParams_finish_tomte_grain_enabled_set(JLcom/google/googlex/gcam/InitParams;Z)V

    :cond_2c"""

    if hooked_grain in content:
        content = content.replace(hooked_grain, stock_grain)
        print("    [+] msr.smali: reverted finish_tomte_grain_enabled hook to stock to prevent ART VerifyError.")

    # Revert initTomteGrain hook back to stock if present
    gcam_create_hook = """    :cond_2e
    new-instance v5, Lcom/google/googlex/gcam/Gcam;

    invoke-direct {v5, v0, v1}, Lcom/google/googlex/gcam/Gcam;-><init>(J)V

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->initTomteGrain(J)V

    :goto_17"""

    gcam_create_stock = """    :cond_2e
    new-instance v5, Lcom/google/googlex/gcam/Gcam;

    invoke-direct {v5, v0, v1}, Lcom/google/googlex/gcam/Gcam;-><init>(J)V

    :goto_17"""

    if gcam_create_hook in content:
        content = content.replace(gcam_create_hook, gcam_create_stock)
        print("    [+] msr.smali: reverted initTomteGrain hook on Gcam creation to stock.")

    # Remove any dangerous applyNativeTuning() hook right before GcamModuleJNI.Gcam_Create to prevent W^X / memory protection crash on GOS / Pixel 10
    gcam_create_jni = "invoke-static/range {v14 .. v19}, Lcom/google/googlex/gcam/GcamModuleJNI;->Gcam_Create(JLcom/google/googlex/gcam/InitParams;JLcom/google/googlex/gcam/StaticMetadataVector;)J"
    if "invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyNativeTuning()V\n\n    " + gcam_create_jni in content:
        content = content.replace("invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyNativeTuning()V\n\n    " + gcam_create_jni, gcam_create_jni)
        print("    [+] msr.smali: removed dangerous applyNativeTuning before Gcam_Create.")

    # Remove any injected cond_gcam_valid to prevent ART VerifyError [0xA] non-reference type Conflict
    for old_guard in [
        """    if-nez v5, :cond_gcam_valid\n\n    new-instance v0, Ljava/lang/IllegalArgumentException;\n\n    const-string v1, \"Gcam instance is null\"\n\n    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V\n\n    throw v0\n\n    :cond_gcam_valid\n    invoke-virtual {v5}, Lcom/google/googlex/gcam/Gcam;->g()Z""",
        """    if-eqz v5, :cond_gcam_valid\n\n    new-instance v0, Ljava/lang/IllegalArgumentException;\n\n    const-string v1, \"Gcam instance is null\"\n\n    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V\n\n    throw v0\n\n    :cond_gcam_valid\n    invoke-virtual {v5}, Lcom/google/googlex/gcam/Gcam;->g()Z"""
    ]:
        if old_guard in content:
            content = content.replace(old_guard, "    invoke-virtual {v5}, Lcom/google/googlex/gcam/Gcam;->g()Z")
            print("    [+] msr.smali: removed cond_gcam_valid guard to avoid ART VerifyError.")

    # Guard khw.c and khw.g in binned static metadata setup
    opt_cg_target = """    sget-object v7, Lkhw;->c:Lkpr;

    invoke-virtual {v6, v7}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v7

    invoke-virtual {v7}, Lj$/util/Optional;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    sget-object v8, Lzoi;->o:Lzoi;

    goto :goto_5

    :cond_8
    const/high16 v8, 0x41200000    # 10.0f

    cmpl-float v7, v7, v8

    if-ltz v7, :cond_9

    sget-object v7, Lkhw;->g:Lkpr;

    invoke-virtual {v6, v7}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v7

    invoke-virtual {v7}, Lj$/util/Optional;->get()Ljava/lang/Object;"""

    opt_cg_repl = """    sget-object v7, Lkhw;->c:Lkpr;

    invoke-virtual {v6, v7}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v7

    const/16 v8, 0x5dc

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Lj$/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    sget-object v8, Lzoi;->o:Lzoi;

    goto :goto_5

    :cond_8
    const/high16 v8, 0x41200000    # 10.0f

    cmpl-float v7, v7, v8

    if-ltz v7, :cond_9

    sget-object v7, Lkhw;->g:Lkpr;

    invoke-virtual {v6, v7}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v7

    const/16 v8, 0x5e8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Lj$/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;"""
    if opt_cg_target in content:
        content = content.replace(opt_cg_target, opt_cg_repl)
        print("    [+] mjy.smali: khw.c and khw.g guarded with orElse().")

    # Guard khw.d and khw.e in binned static metadata setup
    opt_de_target = """    sget-object v7, Lkhw;->d:Lkpr;

    invoke-virtual {v6, v7}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v7

    invoke-virtual {v7}, Lj$/util/Optional;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    add-int/2addr v7, v7

    sget-object v8, Lkhw;->e:Lkpr;

    invoke-virtual {v6, v8}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v28

    invoke-virtual/range {v28 .. v28}, Lj$/util/Optional;->get()Ljava/lang/Object;

    move-result-object v28

    check-cast v28, Ljava/lang/Integer;

    invoke-virtual/range {v28 .. v28}, Ljava/lang/Integer;->intValue()I

    move-result v28

    move/from16 v29, v12

    add-int v12, v28, v28

    move-object/from16 v28, v13

    new-instance v13, Lcom/google/googlex/gcam/PixelRect;

    invoke-direct {v13}, Lcom/google/googlex/gcam/PixelRect;-><init>()V

    move-object/from16 v30, v15

    const/4 v15, 0x0

    invoke-virtual {v13, v15}, Lcom/google/googlex/gcam/PixelRect;->i(I)V

    invoke-virtual {v13, v7}, Lcom/google/googlex/gcam/PixelRect;->j(I)V

    invoke-virtual {v13, v15}, Lcom/google/googlex/gcam/PixelRect;->k(I)V

    invoke-virtual {v13, v12}, Lcom/google/googlex/gcam/PixelRect;->l(I)V

    invoke-virtual {v5, v13}, Lcom/google/googlex/gcam/StaticMetadata;->i(Lcom/google/googlex/gcam/PixelRect;)V

    invoke-virtual {v5, v7}, Lcom/google/googlex/gcam/StaticMetadata;->t(I)V

    invoke-virtual {v5, v12}, Lcom/google/googlex/gcam/StaticMetadata;->s(I)V

    invoke-virtual {v5, v7}, Lcom/google/googlex/gcam/StaticMetadata;->m(I)V

    invoke-virtual {v5, v12}, Lcom/google/googlex/gcam/StaticMetadata;->l(I)V

    invoke-virtual {v6, v8}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v7

    invoke-virtual {v7}, Lj$/util/Optional;->get()Ljava/lang/Object;"""

    opt_de_repl = """    sget-object v7, Lkhw;->d:Lkpr;

    invoke-virtual {v6, v7}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v7

    const/16 v8, 0x7f0

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Lj$/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    add-int/2addr v7, v7

    sget-object v8, Lkhw;->e:Lkpr;

    invoke-virtual {v6, v8}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v28

    const/16 v29, 0x600

    invoke-static/range {v29 .. v29}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    move-object/from16 v0, v28

    move-object/from16 v1, v29

    invoke-virtual {v0, v1}, Lj$/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v28

    check-cast v28, Ljava/lang/Integer;

    invoke-virtual/range {v28 .. v28}, Ljava/lang/Integer;->intValue()I

    move-result v28

    move/from16 v29, v12

    add-int v12, v28, v28

    move-object/from16 v28, v13

    new-instance v13, Lcom/google/googlex/gcam/PixelRect;

    invoke-direct {v13}, Lcom/google/googlex/gcam/PixelRect;-><init>()V

    move-object/from16 v30, v15

    const/4 v15, 0x0

    invoke-virtual {v13, v15}, Lcom/google/googlex/gcam/PixelRect;->i(I)V

    invoke-virtual {v13, v7}, Lcom/google/googlex/gcam/PixelRect;->j(I)V

    invoke-virtual {v13, v15}, Lcom/google/googlex/gcam/PixelRect;->k(I)V

    invoke-virtual {v13, v12}, Lcom/google/googlex/gcam/PixelRect;->l(I)V

    invoke-virtual {v5, v13}, Lcom/google/googlex/gcam/StaticMetadata;->i(Lcom/google/googlex/gcam/PixelRect;)V

    invoke-virtual {v5, v7}, Lcom/google/googlex/gcam/StaticMetadata;->t(I)V

    invoke-virtual {v5, v12}, Lcom/google/googlex/gcam/StaticMetadata;->s(I)V

    invoke-virtual {v5, v7}, Lcom/google/googlex/gcam/StaticMetadata;->m(I)V

    invoke-virtual {v5, v12}, Lcom/google/googlex/gcam/StaticMetadata;->l(I)V

    invoke-virtual {v6, v8}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v7

    const/16 v8, 0x600

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Lj$/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;"""
    if opt_de_target in content:
        content = content.replace(opt_de_target, opt_de_repl)
        print("    [+] mjy.smali: khw.d and khw.e guarded with orElse().")

    # Guard khw.c Optional.get() in ultrawide check
    opt_c_target = """    if-ne v5, v1, :cond_c

    sget-object v5, Lkhw;->c:Lkpr;

    invoke-virtual {v6, v5}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v5

    invoke-virtual {v5}, Lj$/util/Optional;->get()Ljava/lang/Object;

    move-result-object v5

    goto :goto_9"""

    opt_c_repl = """    if-ne v5, v1, :cond_c

    sget-object v5, Lkhw;->c:Lkpr;

    invoke-virtual {v6, v5}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v5

    invoke-virtual {v5}, Lj$/util/Optional;->isPresent()Z

    move-result v7

    if-nez v7, :cond_c_c_has_val

    goto :cond_f

    :cond_c_c_has_val
    invoke-virtual {v5}, Lj$/util/Optional;->get()Ljava/lang/Object;

    move-result-object v5

    goto :goto_9"""
    if opt_c_target in content:
        content = content.replace(opt_c_target, opt_c_repl)
        print("    [+] mjy.smali: khw.c guarded with isPresent().")

    # Guard khw.e Optional.get() against NoSuchElementException on dual-camera devices (Pixel 10 base)
    opt_e_target = """    :cond_c
    sget-object v5, Lkhw;->e:Lkpr;

    invoke-virtual {v6, v5}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v5

    invoke-virtual {v5}, Lj$/util/Optional;->get()Ljava/lang/Object;"""

    opt_e_repl = """    :cond_c
    sget-object v5, Lkhw;->e:Lkpr;

    invoke-virtual {v6, v5}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v5

    invoke-virtual {v5}, Lj$/util/Optional;->isPresent()Z

    move-result v7

    if-nez v7, :cond_c_has_val

    goto :cond_f

    :cond_c_has_val
    invoke-virtual {v5}, Lj$/util/Optional;->get()Ljava/lang/Object;"""

    if opt_e_target in content:
        content = content.replace(opt_e_target, opt_e_repl)
        print("    [+] mjy.smali: khw.e guarded with isPresent().")

    # Guard khw.d Optional.get()
    opt_d_target = """    sget-object v5, Lkhw;->d:Lkpr;

    invoke-virtual {v6, v5}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v5

    invoke-virtual {v5}, Lj$/util/Optional;->get()Ljava/lang/Object;"""

    opt_d_repl = """    sget-object v5, Lkhw;->d:Lkpr;

    invoke-virtual {v6, v5}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v5

    invoke-virtual {v5}, Lj$/util/Optional;->isPresent()Z

    move-result v7

    if-nez v7, :cond_d_has_val

    goto :cond_e

    :cond_d_has_val
    invoke-virtual {v5}, Lj$/util/Optional;->get()Ljava/lang/Object;"""

    if opt_d_target in content:
        content = content.replace(opt_d_target, opt_d_repl)
        print("    [+] mjy.smali: khw.d guarded with isPresent().")

    # Guard SENSOR_INFO_PIXEL_ARRAY_SIZE_MAXIMUM_RESOLUTION in msr.smali
    max_res_target = """    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PIXEL_ARRAY_SIZE_MAXIMUM_RESOLUTION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-interface {v0, v1}, Lvgr;->p(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v7

    invoke-virtual {v5, v7}, Lcom/google/googlex/gcam/StaticMetadata;->t(I)V

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v7

    invoke-virtual {v5, v7}, Lcom/google/googlex/gcam/StaticMetadata;->s(I)V

    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PRE_CORRECTION_ACTIVE_ARRAY_SIZE_MAXIMUM_RESOLUTION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-interface {v0, v7}, Lvgr;->p(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Rect;"""

    max_res_repl = """    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PIXEL_ARRAY_SIZE_MAXIMUM_RESOLUTION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-interface {v0, v1}, Lvgr;->n(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Size;

    if-nez v1, :cond_has_pixel_max

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PIXEL_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-interface {v0, v1}, Lvgr;->p(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Size;

    :cond_has_pixel_max
    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v7

    invoke-virtual {v5, v7}, Lcom/google/googlex/gcam/StaticMetadata;->t(I)V

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v7

    invoke-virtual {v5, v7}, Lcom/google/googlex/gcam/StaticMetadata;->s(I)V

    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PRE_CORRECTION_ACTIVE_ARRAY_SIZE_MAXIMUM_RESOLUTION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-interface {v0, v7}, Lvgr;->n(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Rect;

    if-nez v7, :cond_has_pre_max

    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PRE_CORRECTION_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-interface {v0, v7}, Lvgr;->p(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Rect;

    :cond_has_pre_max"""

    if max_res_target in content:
        content = content.replace(max_res_target, max_res_repl)
        print("    [+] msr.smali: SENSOR_INFO_PIXEL_ARRAY_SIZE_MAXIMUM_RESOLUTION guarded against missing keys.")
    elif "cond_has_pixel_max" in content:
        print("    [+] msr.smali: SENSOR_INFO_PIXEL_ARRAY_SIZE_MAXIMUM_RESOLUTION already guarded.")

    with open(msr_path, "w", encoding="utf-8") as f:
        f.write(content)

def patch_psk_smali():
    print("[*] Patching psk.smali (Guard telephoto streams against NullPointerException)...")
    psk_path = os.path.join(APKTOOL_DIR, "smali", "psk.smali")
    if not os.path.exists(psk_path):
        print("    [!] Warning: psk.smali not found.")
        return
    with open(psk_path, "r", encoding="utf-8") as f:
        content = f.read()

    # Null check for PD_TELE provider
    pd_target = """    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Laeea;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;"""

    pd_repl = """    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Laeea;

    if-eqz v0, :cond_8"""

    if pd_target in content:
        content = content.replace(pd_target, pd_repl)
        print("    [+] psk.smali: PD_TELE provider null check added.")

    # Null check for RAW_TELE provider
    raw_target = """    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Laeea;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;"""

    raw_repl = """    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Laeea;

    if-eqz v0, :cond_b"""

    if raw_target in content:
        content = content.replace(raw_target, raw_repl)
        print("    [+] psk.smali: RAW_TELE provider null check added.")

    with open(psk_path, "w", encoding="utf-8") as f:
        f.write(content)

def patch_psh_smali():
    print("[*] Patching psh.smali (Guard binned RAW stream dimensions with orElse fallbacks)...")
    psh_path = os.path.join(APKTOOL_DIR, "smali", "psh.smali")
    if not os.path.exists(psh_path):
        print("    [!] Warning: psh.smali not found.")
        return
    with open(psh_path, "r", encoding="utf-8") as f:
        content = f.read()

    target_psh = """    if-eqz p5, :cond_2

    sget-object p5, Lkhw;->f:Lkpr;

    invoke-virtual {p4, p5}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object p5

    invoke-virtual {p5}, Lj$/util/Optional;->get()Ljava/lang/Object;

    move-result-object p5

    goto :goto_1

    :cond_2
    sget-object p5, Lkhw;->b:Lkpr;

    invoke-virtual {p4, p5}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object p5

    invoke-virtual {p5}, Lj$/util/Optional;->get()Ljava/lang/Object;

    move-result-object p5

    :goto_1
    check-cast p5, Ljava/lang/Integer;

    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result p5

    invoke-virtual {v0, p3}, Lpsz;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    sget-object p3, Lkhw;->g:Lkpr;

    invoke-virtual {p4, p3}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object p3

    invoke-virtual {p3}, Lj$/util/Optional;->get()Ljava/lang/Object;

    move-result-object p3

    goto :goto_2

    :cond_3
    sget-object p3, Lkhw;->c:Lkpr;

    invoke-virtual {p4, p3}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object p3

    invoke-virtual {p3}, Lj$/util/Optional;->get()Ljava/lang/Object;

    move-result-object p3

    :goto_2
    check-cast p3, Ljava/lang/Integer;"""

    repl_psh = """    if-eqz p5, :cond_2

    sget-object p5, Lkhw;->f:Lkpr;

    invoke-virtual {p4, p5}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object p5

    const/16 v1, 0x7e0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p5, v1}, Lj$/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    goto :goto_1

    :cond_2
    sget-object p5, Lkhw;->b:Lkpr;

    invoke-virtual {p4, p5}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object p5

    const/16 v1, 0x7e0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p5, v1}, Lj$/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    :goto_1
    check-cast p5, Ljava/lang/Integer;

    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result p5

    invoke-virtual {v0, p3}, Lpsz;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    sget-object p3, Lkhw;->g:Lkpr;

    invoke-virtual {p4, p3}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object p3

    const/16 v1, 0x5e8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p3, v1}, Lj$/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    goto :goto_2

    :cond_3
    sget-object p3, Lkhw;->c:Lkpr;

    invoke-virtual {p4, p3}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object p3

    const/16 v1, 0x5e8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p3, v1}, Lj$/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    :goto_2
    check-cast p3, Ljava/lang/Integer;"""

    if target_psh in content:
        content = content.replace(target_psh, repl_psh)
        print("    [+] psh.smali: binned RAW dimensions guarded with orElse().")

    with open(psh_path, "w", encoding="utf-8") as f:
        f.write(content)

def patch_klh_smali():
    print("[*] Patching SpecialTypesProvider authority alignment (klh.smali / ksa.smali)...")
    for smali_name in ["klh.smali", "ksa.smali"]:
        for folder in ["smali", "smali_classes2"]:
            f_path = os.path.join(APKTOOL_DIR, folder, smali_name)
            if not os.path.exists(f_path):
                continue
            with open(f_path, "r", encoding="utf-8") as f:
                content = f.read()

            changed = False
            for old_auth in [
                "com.google.android.apps.camera.specialtypes.SpecialTypesProviderEng",
                "com.google.android.apps.camera.specialtypes.SpecialTypesProviderNext",
                "com.google.android.apps.camera.specialtypes.SpecialTypesProvider",
            ]:
                if old_auth in content:
                    content = content.replace(old_auth, "com.google.android.GoogleCameraEng.specialtypes.SpecialTypesProvider")
                    changed = True

            if changed:
                with open(f_path, "w", encoding="utf-8") as f:
                    f.write(content)
                print(f"    [+] {smali_name}: SpecialTypesProvider authority aligned to cloned package.")
            elif "com.google.android.GoogleCameraEng.specialtypes.SpecialTypesProvider" in content:
                print(f"    [+] {smali_name}: already patched.")

def patch_camera_content_provider():
    print("[*] Patching CameraContentProvider & kso (Enable in-flight processing for Google Photos)...")
    for folder in ["smali", "smali_classes2"]:
        ccp_path = os.path.join(APKTOOL_DIR, folder, "com", "google", "android", "apps", "camera", "contentprovider", "CameraContentProvider.smali")
        if os.path.exists(ccp_path):
            with open(ccp_path, "r", encoding="utf-8") as f:
                c = f.read()
            target_a = """.method protected final a()V
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/camera/contentprovider/CameraContentProvider;->b:Lkso;"""
            if target_a in c:
                idx = c.find(target_a)
                end_idx = c.find(".end method", idx)
                if end_idx != -1:
                    c = c[:idx] + """.method protected final a()V
    .locals 0

    return-void
.end method""" + c[end_idx + len(".end method"):]
                    with open(ccp_path, "w", encoding="utf-8") as f:
                        f.write(c)
                    print("    [+] CameraContentProvider.smali: bypassed signature check in a().")
            elif ".method protected final a()V\n    .locals 0\n\n    return-void\n.end method" in c:
                print("    [+] CameraContentProvider.smali: signature check already bypassed.")

        kso_path = os.path.join(APKTOOL_DIR, folder, "kso.smali")
        if os.path.exists(kso_path):
            with open(kso_path, "r", encoding="utf-8") as f:
                c = f.read()
            target_kso = ".method public final a(Ljava/lang/String;)Z\n    .locals 7"
            if target_kso in c:
                idx = c.find(target_kso)
                end_idx = c.find(".end method", idx)
                if end_idx != -1:
                    c = c[:idx] + """.method public final a(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method""" + c[end_idx + len(".end method"):]
                    with open(kso_path, "w", encoding="utf-8") as f:
                        f.write(c)
                    print("    [+] kso.smali: method a() patched to always trust calling package.")
            elif ".method public final a(Ljava/lang/String;)Z\n    .locals 1\n\n    const/4 v0, 0x1\n\n    return v0\n.end method" in c:
                print("    [+] kso.smali: already patched to always trust calling package.")

        if os.path.exists(ccp_path):
            with open(ccp_path, "r", encoding="utf-8") as f:
                c = f.read()
            # Ensure openFile remains clean stock bytecode
            hook_18 = """:cond_18
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->openProcessingMediaFallback(Landroid/net/Uri;)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    if-eqz v0, :cond_throw_missing

    return-object v0

    :cond_throw_missing
    sget-object p0, Lmhn;->a:Lywm;"""
            stock_18 = """:cond_18
    sget-object p0, Lmhn;->a:Lywm;"""
            if hook_18 in c:
                c = c.replace(hook_18, stock_18, 1)
                with open(ccp_path, "w", encoding="utf-8") as f:
                    f.write(c)
                print("    [+] CameraContentProvider.smali: openFile reverted to clean stock bytecode.")

        # Dual-authority URI support for SpecialTypesProvider in mgw.smali & mha.smali
        mgw_path = os.path.join(APKTOOL_DIR, folder, "mgw.smali")
        if os.path.exists(mgw_path):
            with open(mgw_path, "r", encoding="utf-8") as f:
                c = f.read()
            if '.method public final b()Landroid/content/UriMatcher;\n    .locals 3' in c:
                target_mgw = c[c.find('.method public final b()Landroid/content/UriMatcher;\n    .locals 3'):c.find('.end method', c.find('.method public final b()Landroid/content/UriMatcher;\n    .locals 3')) + len('.end method')]
                repl_mgw = """.method public final b()Landroid/content/UriMatcher;
    .locals 7

    iget-object v0, p0, Lmgw;->a:Lacnw;

    check-cast v0, Lksk;

    invoke-virtual {v0}, Lksk;->b()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/content/UriMatcher;

    const/4 v2, -0x1

    invoke-direct {v1, v2}, Landroid/content/UriMatcher;-><init>(I)V

    const-string v2, ";"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const-string v6, "type/*"

    const/4 v0, 0x1

    invoke-virtual {v1, v5, v6, v0}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v6, "data/*"

    const/4 v0, 0x2

    invoke-virtual {v1, v5, v6, v0}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v6, "icon/#/badge"

    const/4 v0, 0x3

    invoke-virtual {v1, v5, v6, v0}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v6, "icon/#/interact"

    const/4 v0, 0x4

    invoke-virtual {v1, v5, v6, v0}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v6, "icon/#/dialog"

    const/4 v0, 0x5

    invoke-virtual {v1, v5, v6, v0}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v6, "delete/#"

    const/4 v0, 0x6

    invoke-virtual {v1, v5, v6, v0}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v6, "processing"

    const/4 v0, 0x7

    invoke-virtual {v1, v5, v6, v0}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v6, "processing/#"

    const/16 v0, 0x8

    invoke-virtual {v1, v5, v6, v0}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v6, "discover"

    const/16 v0, 0x9

    invoke-virtual {v1, v5, v6, v0}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v6, "discover/*"

    const/16 v0, 0xa

    invoke-virtual {v1, v5, v6, v0}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v6, "update/#"

    const/16 v0, 0xb

    invoke-virtual {v1, v5, v6, v0}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method"""
                c = c.replace(target_mgw, repl_mgw, 1)
                with open(mgw_path, "w", encoding="utf-8") as f:
                    f.write(c)
                print("    [+] mgw.smali: patched UriMatcher to support dual authorities.")
            elif '.method public final b()Landroid/content/UriMatcher;\n    .locals 7' in c:
                print("    [+] mgw.smali: already patched for dual authorities.")

        mha_path = os.path.join(APKTOOL_DIR, folder, "mha.smali")
        if os.path.exists(mha_path):
            with open(mha_path, "r", encoding="utf-8") as f:
                c = f.read()
            if '.method public final b()Lmgz;\n    .locals 2' in c:
                target_mha = """.method public final b()Lmgz;
    .locals 2

    iget-object v0, p0, Lmha;->a:Lacnw;

    check-cast v0, Lrek;

    invoke-virtual {v0}, Lrek;->b()Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lmha;->b:Lacnw;

    check-cast p0, Lksk;

    invoke-virtual {p0}, Lksk;->b()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Lmgz;

    invoke-direct {v1, v0, p0}, Lmgz;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-object v1
.end method"""
                repl_mha = """.method public final b()Lmgz;
    .locals 3

    iget-object v0, p0, Lmha;->a:Lacnw;

    check-cast v0, Lrek;

    invoke-virtual {v0}, Lrek;->b()Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lmha;->b:Lacnw;

    check-cast p0, Lksk;

    invoke-virtual {p0}, Lksk;->b()Ljava/lang/String;

    move-result-object p0

    const-string v1, ";"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    aget-object p0, p0, v1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Lmgz;

    invoke-direct {v1, v0, p0}, Lmgz;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-object v1
.end method"""
                c = c.replace(target_mha, repl_mha, 1)
                with open(mha_path, "w", encoding="utf-8") as f:
                    f.write(c)
                print("    [+] mha.smali: patched authority extraction for clean primary authority.")
            elif '.method public final b()Lmgz;\n    .locals 3' in c:
                print("    [+] mha.smali: already patched for clean primary authority.")

def patch_mgs_smali():
    print("[*] Patching mgs.smali (Guard SpecialTypesProvider query against null projection)...")
    for folder in ["smali", "smali_classes2"]:
        mgs_path = os.path.join(APKTOOL_DIR, folder, "mgs.smali")
        if not os.path.exists(mgs_path):
            continue
        with open(mgs_path, "r", encoding="utf-8") as f:
            c = f.read()
        target = """.method public final a(Landroid/net/Uri;[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 9

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;"""
        repl = """.method public final a(Landroid/net/Uri;[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 9

    invoke-static {p2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureProjection([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;"""
        old_repl = """.method public final a(Landroid/net/Uri;[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 9

    if-nez p2, :cond_has_proj

    const-string v0, "media_store_id"

    const-string v1, "progress_percentage"

    const-string v2, "progress_status"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object p2

    :cond_has_proj"""
        if old_repl in c:
            c = c.replace(old_repl, repl, 1)
            with open(mgs_path, "w", encoding="utf-8") as f:
                f.write(c)
            print("    [+] mgs.smali: replaced branch guard with branchless ensureProjection.")
        elif target in c:
            c = c.replace(target, repl, 1)
            with open(mgs_path, "w", encoding="utf-8") as f:
                f.write(c)
            print("    [+] mgs.smali: guarded null projection with branchless ensureProjection.")
        elif "ensureProjection" in c:
            print("    [+] mgs.smali: already guarded against null projection.")

def patch_num_smali():
    print("[*] Patching num.smali (Guard telephoto portrait sensor against NPE)...")
    num_path = os.path.join(APKTOOL_DIR, "smali", "num.smali")
    if not os.path.exists(num_path):
        print("    [!] Warning: num.smali not found.")
        return
    with open(num_path, "r", encoding="utf-8") as f:
        content = f.read()

    target = """    invoke-virtual {10}, Lssg;->e()Luus;

    move-result-object v0

    goto :goto_3"""

    replacement = """    invoke-virtual {10}, Lssg;->e()Luus;

    move-result-object v0

    if-eqz v0, :cond_6

    goto :goto_3"""

    if target in content:
        content = content.replace(target, replacement)
        with open(num_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] num.smali: guarded ssg.e() against null to prevent non-Pro / dual-cam portrait NPE.")
    elif "if-eqz v0, :cond_6" in content:
        print("    [+] num.smali: already patched.")
    else:
        print("    [!] Warning: num.smali target block not found.")

def patch_tba_smali():
    print("[*] Patching tba.smali (Guard Centaur / Boba Jelly Optional.get() against NoSuchElementException)...")
    tba_path = os.path.join(APKTOOL_DIR, "smali", "tba.smali")
    if not os.path.exists(tba_path):
        print("    [!] Warning: tba.smali not found.")
        return
    with open(tba_path, "r", encoding="utf-8") as f:
        content = f.read()

    # Increase locals from 1 to 2
    content = content.replace(".method public constructor <init>(Lksf;)V\n    .locals 1",
                              ".method public constructor <init>(Lksf;)V\n    .locals 2")

    # Guard klf.f
    target_f = """    sget-object v0, Lklf;->f:Lkps;

    invoke-virtual {p1, v0}, Lksf;->r(Lkps;)Lj$/util/Optional;

    move-result-object v0

    invoke-virtual {v0}, Lj$/util/Optional;->get()Ljava/lang/Object;"""

    repl_f = """    sget-object v0, Lklf;->f:Lkps;

    invoke-virtual {p1, v0}, Lksf;->r(Lkps;)Lj$/util/Optional;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v0, v1}, Lj$/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;"""

    # Guard klf.g
    target_g = """    sget-object v0, Lklf;->g:Lkps;

    invoke-virtual {p1, v0}, Lksf;->r(Lkps;)Lj$/util/Optional;

    move-result-object v0

    invoke-virtual {v0}, Lj$/util/Optional;->get()Ljava/lang/Object;"""

    repl_g = """    sget-object v0, Lklf;->g:Lkps;

    invoke-virtual {p1, v0}, Lksf;->r(Lkps;)Lj$/util/Optional;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v0, v1}, Lj$/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;"""

    # Guard klf.e
    target_e = """    sget-object v0, Lklf;->e:Lkps;

    invoke-virtual {p1, v0}, Lksf;->r(Lkps;)Lj$/util/Optional;

    move-result-object v0

    invoke-virtual {v0}, Lj$/util/Optional;->get()Ljava/lang/Object;"""

    repl_e = """    sget-object v0, Lklf;->e:Lkps;

    invoke-virtual {p1, v0}, Lksf;->r(Lkps;)Lj$/util/Optional;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v0, v1}, Lj$/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;"""

    # Guard klf.b
    target_b = """    sget-object v0, Lklf;->b:Lkpr;

    invoke-virtual {p1, v0}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v0

    invoke-virtual {v0}, Lj$/util/Optional;->get()Ljava/lang/Object;"""

    repl_b = """    sget-object v0, Lklf;->b:Lkpr;

    invoke-virtual {p1, v0}, Lksf;->a(Lkpr;)Lj$/util/Optional;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lj$/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;"""

    changed = False
    for t, r in [(target_f, repl_f), (target_g, repl_g), (target_e, repl_e), (target_b, repl_b)]:
        if t in content:
            content = content.replace(t, r)
            changed = True

    if changed:
        with open(tba_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] tba.smali: guarded Centaur/Boba Jelly Optional.get() calls with orElse().")
    elif "orElse(Ljava/lang/Object;)" in content:
        print("    [+] tba.smali: already guarded.")
    else:
        print("    [!] Warning: tba.smali targets not found.")

def patch_pzs_smali():
    print("[*] Patching pzs.smali (Force Sauce overlay instantiation)...")
    pzs_path = os.path.join(APKTOOL_DIR, "smali", "pzs.smali")
    if not os.path.exists(pzs_path):
        print("    [!] Warning: pzs.smali not found.")
        return
    with open(pzs_path, "r", encoding="utf-8") as f:
        content = f.read()

    target = """    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3

    check-cast p0, Lqnw;

    invoke-virtual {p0}, Lqnw;->b()Lqnv;

    move-result-object p0

    return-object p0

    :cond_3
    sget-object p0, Lspg;->s:Lspg;

    return-object p0"""

    replacement = """    check-cast p0, Lqnw;

    invoke-virtual {p0}, Lqnw;->b()Lqnv;

    move-result-object p0

    return-object p0"""

    if target in content:
        content = content.replace(target, replacement)
        with open(pzs_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] pzs.smali patched: Sauce overlay always instantiated.")
    else:
        print("    [!] Warning: pzs.smali target not found.")

def patch_qko_smali():
    print("[*] Patching qko.smali (Sauce Eligibility Predicate, was qau)...")
    qko_path = os.path.join(APKTOOL_DIR, "smali", "qko.smali")
    if not os.path.exists(qko_path):
        print("    [!] Warning: qko.smali not found.")
        return
    with open(qko_path, "r", encoding="utf-8") as f:
        content = f.read()

    target = """    sget-object v0, Lkqi;->aW:Lkps;

    invoke-virtual {p0, v0}, Lksf;->q(Lkps;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lkqi;->aV:Lkps;

    invoke-virtual {p0, v0}, Lksf;->q(Lkps;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0"""

    replacement = """    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0"""

    if target in content:
        content = content.replace(target, replacement)
        with open(qko_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] qko.smali patched: predicate unconditionally returns Boolean.TRUE.")
    elif "const/4 v2, 0x1\n\n    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;" in content:
        print("    [+] qko.smali: already patched with Boolean.TRUE.")
    else:
        print("    [!] Warning: Exact target block not found in qko.smali, skipping replacement.")

def patch_camera_app_smali():
    print("[*] Patching CameraApp.smali (Saving static context for TomteInitHelper)...")
    camera_app_path = os.path.join(APKTOOL_DIR, "smali", "com", "google", "android", "apps", "camera", "app", "CameraApp.smali")
    with open(camera_app_path, "r", encoding="utf-8") as f:
        content = f.read()

    # In 11.1, gA() is removed — DI component accessed via i()Litb; directly.
    # We only need:
    #   1. Add sAppContext static field
    #   2. Hook onCreate to save sAppContext

    # Add sAppContext field if missing
    if ".field public static sAppContext:Landroid/content/Context;" not in content:
        f_target = ".field private static final q:Ljava/util/concurrent/atomic/AtomicBoolean;"
        content = content.replace(f_target, f_target + "\n\n.field public static sAppContext:Landroid/content/Context;")

    # Hook onCreate to save sAppContext (locals 20 in 11.1)
    on_create_target = ".method public final onCreate()V\n    .locals 20\n\n    move-object/from16 v0, p0"
    on_create_repl = ".method public final onCreate()V\n    .locals 20\n\n    sput-object p0, Lcom/google/android/apps/camera/app/CameraApp;->sAppContext:Landroid/content/Context;\n\n    invoke-static/range {p0 .. p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->setContext(Landroid/content/Context;)V\n\n    move-object/from16 v0, p0"
    if on_create_target in content:
        content = content.replace(on_create_target, on_create_repl)
    elif "TomteInitHelper;->setContext" not in content and "sput-object p0, Lcom/google/android/apps/camera/app/CameraApp;->sAppContext" in content:
        content = content.replace("sput-object p0, Lcom/google/android/apps/camera/app/CameraApp;->sAppContext:Landroid/content/Context;", "sput-object p0, Lcom/google/android/apps/camera/app/CameraApp;->sAppContext:Landroid/content/Context;\n\n    invoke-static/range {p0 .. p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->setContext(Landroid/content/Context;)V")

    with open(camera_app_path, "w", encoding="utf-8") as f:
        f.write(content)
    print("    [+] CameraApp.smali patched successfully.")

def inject_tomte_init_helper():
    print("[*] Injecting TomteInitHelper, TomteProPatcherLoader, and ProSettingsPanel...")
    helper_dst_dir = os.path.join(APKTOOL_DIR, "smali_classes4", "com", "google", "android", "patch", "cameralooks")
    os.makedirs(helper_dst_dir, exist_ok=True)

    import glob
    source_dir = os.path.join(ROOT_DIR, "smali_patches")
    for old_file in glob.glob(os.path.join(helper_dst_dir, "TomteLut*.smali")):
        if not os.path.exists(os.path.join(source_dir, os.path.basename(old_file))):
            os.unlink(old_file)
    for smali_file in glob.glob(os.path.join(source_dir, "Tomte*.smali")):
        dst = os.path.join(helper_dst_dir, os.path.basename(smali_file))
        shutil.copyfile(smali_file, dst)
        print(f"    [+] Injected {os.path.basename(smali_file)}")

def patch_camera_activity_immersive():
    print("[*] Patching CameraActivity & Theme.Camera for immediate immersive fullscreen...")
    # 1. Update Theme.Camera in res/values/styles.xml
    styles_path = os.path.join(APKTOOL_DIR, "res", "values", "styles.xml")
    if os.path.exists(styles_path):
        with open(styles_path, "r", encoding="utf-8") as f:
            styles_content = f.read()
        target_theme = '<style name="Theme.Camera" parent="@style/Theme.GoogleMaterial3.Dark.NoActionBar">'
        if target_theme in styles_content and "android:windowLayoutInDisplayCutoutMode" not in styles_content:
            cutout_items = '        <item name="android:windowLayoutInDisplayCutoutMode">@integer/m3c_window_layout_in_display_cutout_mode</item>\n        <item name="android:windowTranslucentStatus">false</item>\n'
            styles_content = styles_content.replace(target_theme, target_theme + "\n" + cutout_items)
            with open(styles_path, "w", encoding="utf-8") as f:
                f.write(styles_content)
            print("    [+] styles.xml: Added windowLayoutInDisplayCutoutMode to Theme.Camera.")

    # 2. CameraActivity.smali
    ca_path = os.path.join(APKTOOL_DIR, "smali", "com", "google", "android", "apps", "camera", "activity", "main", "CameraActivity.smali")
    if os.path.exists(ca_path):
        with open(ca_path, "r", encoding="utf-8") as f:
            ca_content = f.read()

        # Hook at onCreate entry
        target_on_create = ".method protected onCreate(Landroid/os/Bundle;)V\n    .locals 14\n\n    invoke-super {p0}, Lifi;->s()V"
        repl_on_create = ".method protected onCreate(Landroid/os/Bundle;)V\n    .locals 14\n\n    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->enforceImmersiveFullscreen(Landroid/app/Activity;)V\n\n    invoke-super {p0}, Lifi;->s()V"
        if target_on_create in ca_content:
            ca_content = ca_content.replace(target_on_create, repl_on_create)
            print("    [+] CameraActivity.smali: Hooked enforceImmersiveFullscreen at onCreate entry.")

        # Hook before setContentView
        target_content = "    check-cast p1, Landroid/app/Activity;\n\n    const v2, 0x7f0d001d\n\n    invoke-virtual {p1, v2}, Landroid/app/Activity;->setContentView(I)V"
        repl_content = "    check-cast p1, Landroid/app/Activity;\n\n    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->enforceImmersiveFullscreen(Landroid/app/Activity;)V\n\n    const v2, 0x7f0d001d\n\n    invoke-virtual {p1, v2}, Landroid/app/Activity;->setContentView(I)V"
        if target_content in ca_content:
            ca_content = ca_content.replace(target_content, repl_content)
            print("    [+] CameraActivity.smali: Hooked enforceImmersiveFullscreen before setContentView.")

        # Hook at onResume entry
        target_resume = ".method protected final onResume()V\n    .locals 3\n\n    iget-object v0, p0, Lcom/google/android/apps/camera/activity/main/CameraActivity;->C:Lrpt;"
        repl_resume = ".method protected final onResume()V\n    .locals 3\n\n    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->enforceImmersiveFullscreen(Landroid/app/Activity;)V\n\n    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->refreshLooksIfDirty()V\n\n    iget-object v0, p0, Lcom/google/android/apps/camera/activity/main/CameraActivity;->C:Lrpt;"
        already_resume = ".method protected final onResume()V\n    .locals 3\n\n    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->enforceImmersiveFullscreen(Landroid/app/Activity;)V"
        if target_resume in ca_content:
            ca_content = ca_content.replace(target_resume, repl_resume)
            print("    [+] CameraActivity.smali: Hooked enforceImmersiveFullscreen + refreshLooksIfDirty at onResume entry.")
        elif already_resume in ca_content and "refreshLooksIfDirty" not in ca_content:
            ca_content = ca_content.replace(already_resume, already_resume + "\n\n    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->refreshLooksIfDirty()V")
            print("    [+] CameraActivity.smali: Hooked refreshLooksIfDirty at onResume entry.")

        with open(ca_path, "w", encoding="utf-8") as f:
            f.write(ca_content)

    # 3. nww.smali
    nww_path = os.path.join(APKTOOL_DIR, "smali", "nww.smali")
    if os.path.exists(nww_path):
        with open(nww_path, "r", encoding="utf-8") as f:
            nww_content = f.read()

        # Hook at onAttachedToWindow entry
        target_attached = ".method public final onAttachedToWindow()V\n    .locals 1\n\n    iget-object v0, p0, Lnww;->z:Lnwe;"
        repl_attached = ".method public final onAttachedToWindow()V\n    .locals 1\n\n    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->enforceImmersiveFullscreen(Landroid/app/Activity;)V\n\n    iget-object v0, p0, Lnww;->z:Lnwe;"
        if target_attached in nww_content:
            nww_content = nww_content.replace(target_attached, repl_attached)
            print("    [+] nww.smali: Hooked enforceImmersiveFullscreen at onAttachedToWindow entry.")

        # Hook at onWindowFocusChanged
        target_focus = ".method public final onWindowFocusChanged(Z)V\n    .locals 1\n\n    iget-object v0, p0, Lnww;->z:Lnwe;"
        repl_focus = ".method public final onWindowFocusChanged(Z)V\n    .locals 1\n\n    if-eqz p1, :cond_focus\n\n    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->enforceImmersiveFullscreen(Landroid/app/Activity;)V\n\n    :cond_focus\n    iget-object v0, p0, Lnww;->z:Lnwe;"
        if target_focus in nww_content:
            nww_content = nww_content.replace(target_focus, repl_focus)
            print("    [+] nww.smali: Hooked enforceImmersiveFullscreen at onWindowFocusChanged.")

        with open(nww_path, "w", encoding="utf-8") as f:
            f.write(nww_content)

def patch_mkm_smali():
    print("[*] Patching mkm.smali & mtf.smali (Make Flare Removal a safe no-op to prevent FinishShot crashes on Pixel 10)...")
    for smali_name, method_sig in [("mkm.smali", ".method private final j(Lmnz;Loui;)V"), ("mtf.smali", ".method private final j(Lmwt;Lpeb;)V")]:
        p = os.path.join(APKTOOL_DIR, "smali", smali_name)
        if not os.path.exists(p):
            continue
        with open(p, "r", encoding="utf-8") as f:
            content = f.read()
        if method_sig in content:
            idx = content.find(method_sig)
            locals_idx = content.find(".locals", idx)
            nl = content.find("\n", locals_idx)
            if "return-void" not in content[nl:nl+40]:
                content = content[:nl+1] + "\n    return-void\n" + content[nl+1:]
                with open(p, "w", encoding="utf-8") as f:
                    f.write(content)
                print(f"    [+] {smali_name}: Added return-void to {method_sig}.")
            else:
                print(f"    [+] {smali_name}: already patched with return-void.")

def patch_ejn_smali():
    print("[*] Patching ejn.smali (Disable ceftazidime flags and remove missing asset paths on Pixel 10)...")
    ejn_path = os.path.join(APKTOOL_DIR, "smali", "ejn.smali")
    if not os.path.exists(ejn_path):
        return
    with open(ejn_path, "r", encoding="utf-8") as f:
        content = f.read()

    content = content.replace("ceftazidime_035838eb4ec74fd1ba1dc562d3250bcb.uncompressed", "")
    content = content.replace("ceftazidime_98a4b0297dce495183ba5c126c51eb6b.uncompressed", "")
    content = content.replace("ceftazidime_e32cd107e5b1428b964fff0bedbab700.uncompressed", "")
    with open(ejn_path, "w", encoding="utf-8") as f:
        f.write(content)
    print("    [+] ejn.smali: removed missing ceftazidime models.")

def patch_qur_smali():
    print("[*] Patching qur.smali (Force real qxb Look Manager, was qkp)...")
    qur_path = os.path.join(APKTOOL_DIR, "smali", "qur.smali")
    if not os.path.exists(qur_path):
        print("    [!] Warning: qur.smali not found.")
        return
    with open(qur_path, "r", encoding="utf-8") as f:
        content = f.read()

    b_start = content.find(".method public final b()Lqxb;")
    if b_start != -1:
        b_end = content.find(".end method", b_start) + len(".end method")
        new_b = """.method public final b()Lqxb;
    .locals 1

    iget-object p0, p0, Lqur;->b:Lacnw;

    invoke-interface {p0}, Lacnw;->a()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lqxb;

    return-object p0
.end method"""
        content = content[:b_start] + new_b + content[b_end:]
        with open(qur_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] qur.smali: b() returns real qxb Look Manager unconditionally.")

def patch_qus_smali():
    print("[*] Patching qus.smali (Force real qwj Look State Provider, was qkq)...")
    qus_path = os.path.join(APKTOOL_DIR, "smali", "qus.smali")
    if not os.path.exists(qus_path):
        print("    [!] Warning: qus.smali not found.")
        return
    with open(qus_path, "r", encoding="utf-8") as f:
        content = f.read()

    b_start = content.find(".method public final b()Lqwj;")
    if b_start != -1:
        b_end = content.find(".end method", b_start) + len(".end method")
        new_b = """.method public final b()Lqwj;
    .locals 1

    iget-object p0, p0, Lqus;->b:Lacnw;

    invoke-interface {p0}, Lacnw;->a()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lqwj;

    return-object p0
.end method"""
        content = content[:b_start] + new_b + content[b_end:]
        with open(qus_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] qus.smali: b() returns real qwj Look State Provider unconditionally.")

def patch_qxg_smali():
    print("[*] Patching qxg.smali (Camera Looks selection and persistence)...")
    qxg_path = os.path.join(APKTOOL_DIR, "smali_classes2", "qxg.smali")
    if not os.path.exists(qxg_path):
        print("    [!] Warning: qxg.smali not found.")
        return
    with open(qxg_path, "r", encoding="utf-8") as f:
        content = f.read()

    # Keep the stock six creative presets, including on a previously patched APK.
    removed_presets = ("qvd", "qvg", "qvi")
    for look in removed_presets:
        addition = f"""    sget-object p4, L{look};->a:L{look};

    invoke-interface {{p2, p4}}, Ljava/util/List;->add(Ljava/lang/Object;)Z

"""
        content = content.replace(addition, "")

    # Recover old decoded builds whose creative list was replaced with the base styles.
    old_bad_replacement = """    invoke-static {}, Lqtk;->h()Lyqc;

    move-result-object p2

    iput-object p2, p0, Lqxg;->h:Ljava/util/List;"""
    stock_presets = """    new-instance p2, Ladpp;

    const/16 p4, 0xa

    invoke-direct {p2, p4}, Ladpp;-><init>(I)V

    sget-object p4, Lquz;->a:Lquz;

    invoke-interface {p2, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object p4, Lqvh;->a:Lqvh;

    invoke-interface {p2, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object p4, Lqve;->a:Lqve;

    invoke-interface {p2, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object p4, Lquy;->a:Lquy;

    invoke-interface {p2, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object p4, Lquw;->a:Lquw;

    invoke-interface {p2, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object p4, Lqva;->a:Lqva;

    invoke-interface {p2, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object p4, Lkqi;->a:Lkpr;

    invoke-virtual {p2}, Ladpp;->f()Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lqxg;->h:Ljava/util/List;"""

    content = content.replace(old_bad_replacement, stock_presets)

    # Older stored selections of Flat, Buffalo, or Dijon resolve to Original.
    qtk_path = Path(APKTOOL_DIR) / "smali" / "qtk.smali"
    selection_lookup = qtk_path.read_text(encoding="utf-8")
    for look in removed_presets:
        selection_lookup = selection_lookup.replace(
            f"sget-object p0, L{look};->a:L{look};", "sget-object p0, Lqux;->a:Lqux;"
        )
    qtk_path.write_text(selection_lookup, encoding="utf-8")

    # 2. Force j(Ltbp;)Z and k(Ltbp;)Z to always return 1 so Looks styles and presets are always active
    j_target = """.method private static final j(Ltbp;)Z
    .locals 2

    sget-object v0, Ltbp;->a:Ltbp;

    invoke-virtual {p0}, Ltbp;->ordinal()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    const/4 v1, 0x6

    if-eq p0, v1, :cond_0

    const/16 v1, 0x9

    if-eq p0, v1, :cond_0

    const/16 v1, 0x13

    if-eq p0, v1, :cond_0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :cond_0
    :pswitch_0
    return v0

    :pswitch_data_0
    .packed-switch 0xe
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method"""

    j_replacement = """.method private static final j(Ltbp;)Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method"""

    if j_target in content:
        content = content.replace(j_target, j_replacement)
        print("    [+] qxg.smali: patched j(Ltbp;)Z to return 1 unconditionally.")

    k_target = """.method private static final k(Ltbp;)Z
    .locals 2

    invoke-static {p0}, Lqxg;->j(Ltbp;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Ltbp;->a:Ltbp;

    invoke-virtual {p0}, Ltbp;->ordinal()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    const/4 v1, 0x6

    if-eq p0, v1, :cond_0

    const/16 v1, 0x9

    if-eq p0, v1, :cond_0

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :cond_0
    :pswitch_0
    return v0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0xe
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method"""

    k_replacement = """.method private static final k(Ltbp;)Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method"""

    if k_target in content:
        content = content.replace(k_target, k_replacement)
        print("    [+] qxg.smali: patched k(Ltbp;)Z to return 1 unconditionally.")

    # 3. Notify TomteInitHelper on Look change
    target = """.method private final g(Lqvj;)V
    .locals 2

    iget v0, p1, Lqvj;->d:I"""

    replacement = """.method private final g(Lqvj;)V
    .locals 2

    if-eqz p1, :cond_skip_notify

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onLookObjectSelected(Lqvj;)V

    :cond_skip_notify
    iget v0, p1, Lqvj;->d:I"""

    if target in content:
        content = content.replace(target, replacement)
        print("    [+] qxg.smali: TomteInitHelper.onLookObjectSelected notified on look change (g).")
    elif "onLookObjectSelected" in content:
        print("    [+] qxg.smali: already patched with onLookObjectSelected.")
    else:
        print("    [!] Warning: target in qxg.smali not found or already patched.")

    b_target = """.method public final b(Lqvj;)V
    .locals 1

    iget-object v0, p0, Lqxg;->e:Lurt;"""

    b_repl = """.method public final b(Lqvj;)V
    .locals 1

    if-eqz p1, :cond_skip_b

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onLookObjectSelected(Lqvj;)V

    :cond_skip_b
    iget-object v0, p0, Lqxg;->e:Lurt;"""

    if b_target in content:
        content = content.replace(b_target, b_repl)
        print("    [+] qxg.smali: TomteInitHelper.onLookObjectSelected notified on look change (b).")

    c_target = """.method public final c(Lqvj;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;"""

    c_repl = """.method public final c(Lqvj;)V
    .locals 1

    if-eqz p1, :cond_skip_c

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onLookObjectSelected(Lqvj;)V

    :cond_skip_c
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;"""

    if c_target in content:
        content = content.replace(c_target, c_repl)
        print("    [+] qxg.smali: TomteInitHelper.onLookObjectSelected notified on look change (c).")

    # Keep selected Look & Quick Control state persistent across camera restarts:
    # 1) Sync TomteInitHelper.onLookObjectSelected(p3) in qxg.<init>
    init_d_target = """    check-cast p7, Ltbp;

    invoke-virtual {p0, p3, p4, p7}, Lqxg;->d(Lqvj;Lqvj;Ltbp;)Lqxy;"""
    init_d_repl = """    check-cast p7, Ltbp;

    invoke-static {p3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onLookObjectSelected(Lqvj;)V

    invoke-virtual {p0, p3, p4, p7}, Lqxg;->d(Lqvj;Lqvj;Ltbp;)Lqxy;"""
    if init_d_target in content:
        content = content.replace(init_d_target, init_d_repl, 1)
        print("    [+] qxg.smali: synced TomteInitHelper on startup.")

    # 2) Make qxg.i() a no-op so pref_sauce_stickiness_key=false never resets selected Look
    i_start = content.find(".method private final i()V")
    if i_start != -1:
        i_end = content.find(".end method", i_start) + len(".end method")
        new_i = """.method private final i()V
    .locals 0

    return-void
.end method"""
        content = content[:i_start] + new_i + content[i_end:]
        print("    [+] qxg.smali: i() neutralized to preserve Look state across restarts.")

    # 3) Sync pref_hdr_sauce_key (e()) when selecting an HDR Quick Control Look in c(Lqvj;)
    c_sync_target = """    if-eqz v0, :cond_1

    invoke-direct {p0}, Lqxg;->f()Lusf;"""
    c_sync_repl = """    if-eqz v0, :cond_1

    invoke-static {}, Lqtk;->h()Lyqc;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_skip_hdr_sync

    invoke-direct {p0}, Lqxg;->e()Lusf;

    move-result-object v0

    invoke-interface {v0, p1}, Lusf;->a(Ljava/lang/Object;)V

    :cond_skip_hdr_sync
    invoke-direct {p0}, Lqxg;->f()Lusf;"""
    if c_sync_target in content and "cond_skip_hdr_sync" not in content:
        content = content.replace(c_sync_target, c_sync_repl, 1)
        print("    [+] qxg.smali: synced HDR Quick Control preference in c().")

    with open(qxg_path, "w", encoding="utf-8") as f:
        f.write(content)

def patch_qxj_smali():
    print("[*] Patching qxj.smali (Preventing Quick Control PagerState from restoring stale position 0)...")
    qxj_path = os.path.join(APKTOOL_DIR, "smali_classes2", "qxj.smali")
    if not os.path.exists(qxj_path):
        print("    [!] Warning: qxj.smali not found.")
        return
    with open(qxj_path, "r", encoding="utf-8") as f:
        content = f.read()

    old_block = """    sget-object v3, Lbcd;->a:Lbcc;

    new-array v3, v5, [Ljava/lang/Object;

    sget-object v12, Lbay;->b:Lchb;

    invoke-interface {v7, v2}, Lbya;->A(I)Z

    move-result v13

    const/4 v14, 0x0

    invoke-interface {v7, v14}, Lbya;->z(F)Z

    move-result v15

    or-int/2addr v13, v15

    invoke-interface {v7, v6}, Lbya;->C(Ljava/lang/Object;)Z

    move-result v15

    or-int/2addr v13, v15

    invoke-interface {v7}, Lbya;->g()Ljava/lang/Object;

    move-result-object v15

    if-nez v13, :cond_6

    sget-object v13, Lbxz;->a:Ljava/lang/Object;

    if-ne v15, v13, :cond_7

    :cond_6
    new-instance v15, Lblg;

    invoke-direct {v15, v2, v6, v4}, Lblg;-><init>(ILadrs;I)V

    invoke-interface {v7, v15}, Lbya;->x(Ljava/lang/Object;)V

    :cond_7
    check-cast v15, Ladrs;

    invoke-static {v3, v12, v15, v7, v5}, Lcce;->h([Ljava/lang/Object;Lchb;Ladrs;Lbya;I)Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lbay;"""

    new_block = """    sget-object v3, Lbcd;->a:Lbcc;

    invoke-interface {v7}, Lbya;->g()Ljava/lang/Object;

    move-result-object v15

    sget-object v13, Lbxz;->a:Ljava/lang/Object;

    if-ne v15, v13, :cond_7

    new-instance v15, Lbay;

    const/4 v14, 0x0

    invoke-direct {v15, v2, v14, v6}, Lbay;-><init>(IFLadrs;)V

    invoke-interface {v7, v15}, Lbya;->x(Ljava/lang/Object;)V

    :cond_7
    move-object v12, v15

    check-cast v12, Lbay;"""

    if old_block in content:
        content = content.replace(old_block, new_block, 1)
        with open(qxj_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] qxj.smali: replaced rememberSaveable with remember(Lqyb.a) for PagerState.")
    elif "new-instance v15, Lbay;" in content:
        print("    [+] qxj.smali: already patched.")
    else:
        print("    [!] Warning: target block in qxj.smali not found.")

def patch_qwv_smali():
    print("[*] Patching qwv.smali (Fixing Quick Access Looks slider position m() for all Looks)...")
    qwv_path = os.path.join(APKTOOL_DIR, "smali", "qwv.smali")
    if not os.path.exists(qwv_path):
        print("    [!] Warning: qwv.smali not found.")
        return
    with open(qwv_path, "r", encoding="utf-8") as f:
        content = f.read()

    old_m = """    check-cast v0, Lqvj;

    iget-boolean v1, v0, Lqvj;->e:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lqwv;->s()Ljava/util/List;"""

    new_m = """    check-cast v0, Lqvj;

    invoke-direct {p0}, Lqwv;->s()Ljava/util/List;"""

    if old_m in content:
        content = content.replace(old_m, new_m, 1)
        with open(qwv_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] qwv.smali: bypassed Lqvj.e short-circuit in m() so slider restores exact Look index.")
    else:
        print("    [+] qwv.smali: already patched.")

def patch_qvj_smali():
    print("[*] Patching qvj.smali (Enabling Looks and Kola / UltraHDR GainMap on all Look instances)...")
    qvj_path = os.path.join(APKTOOL_DIR, "smali", "qvj.smali")
    if not os.path.exists(qvj_path):
        print("    [!] Warning: qvj.smali not found.")
        return
    with open(qvj_path, "r", encoding="utf-8") as f:
        content = f.read()

    qvj_init_target = """.method public constructor <init>(IZZZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lqvj;->d:I

    iput-boolean p2, p0, Lqvj;->e:Z

    iput-boolean p3, p0, Lqvj;->f:Z

    iput-boolean p4, p0, Lqvj;->g:Z

    iput-boolean p5, p0, Lqvj;->h:Z

    return-void
.end method"""

    qvj_init_repl = """.method public constructor <init>(IZZZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lqvj;->d:I

    const/4 p2, 0x1

    iput-boolean p2, p0, Lqvj;->e:Z

    iput-boolean p3, p0, Lqvj;->f:Z

    const/4 p4, 0x1

    iput-boolean p4, p0, Lqvj;->g:Z

    iput-boolean p5, p0, Lqvj;->h:Z

    return-void
.end method"""

    if qvj_init_target in content:
        content = content.replace(qvj_init_target, qvj_init_repl, 1)
        with open(qvj_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] qvj.smali: Look enabled and Kola gainmap flags forced true.")
    elif "const/4 p4, 0x1" in content:
        print("    [+] qvj.smali: already patched.")

    # Belt-and-suspenders Kola gate hook in rah.smali and mmh.smali
    rah_path = os.path.join(APKTOOL_DIR, "smali_classes2", "rah.smali")
    if os.path.exists(rah_path):
        with open(rah_path, "r", encoding="utf-8") as f:
            rah_c = f.read()
        rah_t = "    check-cast v0, Lqvj;\n\n    iget-boolean v0, v0, Lqvj;->g:Z\n\n    if-eqz v0, :cond_0"
        rah_r = "    check-cast v0, Lqvj;\n\n    iget-boolean v0, v0, Lqvj;->g:Z\n\n    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->shouldEnableKola(Z)Z\n\n    move-result v0\n\n    if-eqz v0, :cond_0"
        if rah_t in rah_c and "shouldEnableKola" not in rah_c:
            with open(rah_path, "w", encoding="utf-8") as f:
                f.write(rah_c.replace(rah_t, rah_r, 1))
            print("    [+] rah.smali: hooked shouldEnableKola.")

    mmh_path = os.path.join(APKTOOL_DIR, "smali_classes2", "mmh.smali")
    if os.path.exists(mmh_path):
        with open(mmh_path, "r", encoding="utf-8") as f:
            mmh_c = f.read()
        mmh_t = "    if-eqz v5, :cond_7\n\n    iget-boolean v5, v5, Lqvj;->g:Z\n\n    goto :goto_3"
        mmh_r = "    if-eqz v5, :cond_7\n\n    iget-boolean v5, v5, Lqvj;->g:Z\n\n    invoke-static {v5}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->shouldEnableKola(Z)Z\n\n    move-result v5\n\n    goto :goto_3"
        if mmh_t in mmh_c and "shouldEnableKola" not in mmh_c:
            with open(mmh_path, "w", encoding="utf-8") as f:
                f.write(mmh_c.replace(mmh_t, mmh_r, 1))
            print("    [+] mmh.smali: hooked shouldEnableKola.")


def patch_rfx_smali():
    print("[*] Patching rfx.smali (Sauce EXIF metadata fallback via TomteInitHelper)...")
    rfx_path = os.path.join(APKTOOL_DIR, "smali", "rfx.smali")
    if not os.path.exists(rfx_path):
        return
    with open(rfx_path, "r", encoding="utf-8") as f:
        content = f.read()

    # Compose may read the previous Look while the controller publishes a new one.
    # Remove legacy write-backs and let qxg own Look selection.
    content = content.replace(
        "    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onLookObjectSelected(Lqvj;)V\n\n",
        "",
    )

    # Ensure any previous bad hook at :goto_4 in rfx.smali is cleanly removed
    bad_goto_4 = """    :goto_4
    invoke-static {v11}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getEffectiveLookOrFallback(Lqvj;)Lqvj;

    move-result-object v11

    sget-object v12, Lcau;->c:Lcau;"""
    clean_goto_4 = """    :goto_4
    sget-object v12, Lcau;->c:Lcau;"""
    if bad_goto_4 in content:
        content = content.replace(bad_goto_4, clean_goto_4)
        print("    [+] rfx.smali: Removed bad getEffectiveLookOrFallback hook from Compose UI :goto_4.")

    # Fix UnsupportedOperationException in method M for Dijon (qvi), Buffalo (qvg), and Flat (qvd)
    target_m = """    :cond_16
    sget-object v5, Lqvi;->a:Lqvi;

    invoke-static {v15, v5}, Ladtc;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1b

    sget-object v5, Lqvg;->a:Lqvg;

    invoke-static {v15, v5}, Ladtc;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1b

    sget-object v5, Lqvd;->a:Lqvd;

    invoke-static {v15, v5}, Ladtc;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1b

    sget-object v5, Lqve;->a:Lqve;"""

    replacement_m = """    :cond_16
    sget-object v5, Lqvi;->a:Lqvi;

    invoke-static {v15, v5}, Ladtc;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_16_dijon

    const v5, 0x7f130845

    goto :goto_c

    :cond_16_dijon
    sget-object v5, Lqvg;->a:Lqvg;

    invoke-static {v15, v5}, Ladtc;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_16_buffalo

    const v5, 0x7f13084a

    goto :goto_c

    :cond_16_buffalo
    sget-object v5, Lqvd;->a:Lqvd;

    invoke-static {v15, v5}, Ladtc;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_16_cont

    const v5, 0x7f13083d

    goto :goto_c

    :cond_16_cont
    sget-object v5, Lqve;->a:Lqve;"""

    if target_m in content:
        content = content.replace(target_m, replacement_m, 1)
        print("    [+] rfx.smali: Fixed method M description lookup for Dijon, Buffalo, and Flat.")
    elif ":cond_16_dijon" in content:
        print("    [+] rfx.smali: method M already patched for Dijon, Buffalo, and Flat.")

    # Also neutralize :cond_1b throw UnsupportedOperationException
    target_1b = """    :cond_1b
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0"""

    replacement_1b = """    :cond_1b
    const v5, 0x7f130830

    goto :goto_c"""

    if target_1b in content:
        content = content.replace(target_1b, replacement_1b, 1)
        print("    [+] rfx.smali: Neutralized cond_1b UnsupportedOperationException.")
    elif "const v5, 0x7f130830\\n\\n    goto :goto_c" in content or "const v5, 0x7f130830\n\n    goto :goto_c" in content:
        print("    [+] rfx.smali: cond_1b already neutralized.")

    with open(rfx_path, "w", encoding="utf-8") as f:
        f.write(content)

def patch_qui_smali():
    print("[*] Patching qui.smali (Google Photos Sauce metadata look fallback)...")
    qui_path = os.path.join(APKTOOL_DIR, "smali", "qui.smali")
    if not os.path.exists(qui_path):
        return
    with open(qui_path, "r", encoding="utf-8") as f:
        content = f.read()

    target = """    check-cast v0, Lqvj;

    const/4 v1, 0x0

    if-nez v0, :cond_0"""

    replacement = """    check-cast v0, Lqvj;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getEffectiveLookOrFallback(Lqvj;)Lqvj;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0"""

    if target in content and "TomteInitHelper;->getEffectiveLookOrFallback" not in content:
        content = content.replace(target, replacement, 1)
        print("    [+] qui.smali: Hooked qui.e with TomteInitHelper.getEffectiveLookOrFallback.")
    elif "TomteInitHelper;->getEffectiveLookOrFallback" in content:
        print("    [+] qui.smali: already hooked.")
    else:
        print("    [!] Warning: qui.smali target not found.")

    with open(qui_path, "w", encoding="utf-8") as f:
        f.write(content)

def restore_stock_preview_helpers():
    """Remove the legacy GLSL and CPU-write hooks from an already patched tree."""
    smali_dir = os.path.join(APKTOOL_DIR, "smali")
    wlo_path = os.path.join(smali_dir, "wlo.smali")
    if os.path.exists(wlo_path):
        with open(wlo_path, encoding="utf-8") as f:
            content = f.read()
        legacy = ("    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;"
                  "->getViewfinderFragmentShader()Ljava/lang/String;\n\n    move-result-object p1")
        stock = r'    const-string p1, "#extension GL_OES_EGL_image_external : require\nprecision mediump float;\nuniform samplerExternalOES uImgTex;\nvarying vec2 texCoord;\nvoid main() {\n  gl_FragColor = texture2D(uImgTex, texCoord);\n}"'
        if legacy in content:
            with open(wlo_path, "w", encoding="utf-8") as f:
                f.write(content.replace(legacy, stock, 1))

    vhw_path = os.path.join(smali_dir, "vhw.smali")
    if os.path.exists(vhw_path):
        with open(vhw_path, encoding="utf-8") as f:
            content = f.read()
        legacy = ("    invoke-static {v2, v3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;"
                  "->getPreviewBufferUsage(J)J\n\n    move-result-wide v2")
        stock = ("    const-wide/16 v4, -0x1\n\n    cmp-long p0, v2, v4\n\n"
                 "    if-eqz p0, :cond_2")
        if legacy in content:
            with open(vhw_path, "w", encoding="utf-8") as f:
                f.write(content.replace(legacy, stock, 1))


def patch_photo_viewfinder_config():
    print("[*] Enabling the VFE route for Photo, Portrait and Night Sight...")
    smali_path = os.path.join(APKTOOL_DIR, "smali", "mjt.smali")
    with open(smali_path, encoding="utf-8") as f:
        content = f.read()
    vfe_config = ("    invoke-static {v0, p0}, Lthd;->d(Ljava/util/Set;Lksf;)Lthd;\n\n"
                  "    move-result-object p0")
    for anchor in ("    :cond_0\n", "    if-eqz v1, :cond_2\n\n"):
        bypass = anchor + "    sget-object p0, Lthd;->a:Lthd;"
        replacement = anchor + vfe_config
        if replacement in content:
            continue
        if bypass not in content:
            raise ValueError(f"Unexpected VFE configuration in mjt.b() near {anchor.strip()}")
        content = content.replace(bypass, replacement, 1)
    with open(smali_path, "w", encoding="utf-8") as f:
        f.write(content)


def patch_surface_control_buffer_flinger(
    dex_dir="smali",
    package="com/google/android/apps/camera/viewfindereffects/bufferflinger",
):
    print("[*] Hooking GPU Look grading at the final viewfinder display...")
    smali_path = Path(APKTOOL_DIR) / dex_dir / package / "SurfaceControlBufferFlinger.smali"
    with open(smali_path, encoding="utf-8") as f:
        content = f.read()
    helper = "Lcom/google/android/patch/cameralooks/TomteInitHelper;"
    grade_method = f"{helper}->gradePreview(Landroid/hardware/HardwareBuffer;IJ)Landroid/hardware/HardwareBuffer;"
    if grade_method in content:
        return

    legacy = (
        f"    invoke-static/range {{p1 .. p1}}, {helper}->processHardwareBuffer(Landroid/hardware/HardwareBuffer;)V\n\n",
        f"    invoke-static {{v4, v14}}, {helper}->gradePreview(Landroid/hardware/HardwareBuffer;I)Landroid/hardware/HardwareBuffer;\n\n"
        "    move-result-object v4\n\n",
    )
    for old_hook in legacy:
        content = content.replace(old_hook, "", 1)

    target = (
        f"    invoke-static/range {{v2 .. v16}}, L{package}/"
        "SurfaceControlBufferFlinger;->nativeDisplayBuffer(JLandroid/hardware/HardwareBuffer;IIIIIIIIIIJ)Z\n\n"
        "    move-result v0"
    )
    grade = (
        f"    invoke-static {{v4, v14, v2, v3}}, {grade_method}\n\n"
        "    move-result-object v4\n\n"
        "    if-nez v4, :submit_preview\n\n"
        "    const/4 v0, 0x0\n\n"
        "    goto :finish_preview\n\n"
        "    :submit_preview\n"
    )
    release = (
        "\n\n    move-object/from16 v1, p1\n\n"
        f"    invoke-static {{v4, v1}}, {helper}->closeGradedPreview(Landroid/hardware/HardwareBuffer;Landroid/hardware/HardwareBuffer;)V"
    )
    try_end = (
        "\n    :try_end_0\n"
        "    .catchall {:try_start_0 .. :try_end_0} :catchall_0\n\n"
    )
    original = target + try_end + "    monitor-exit p0"
    content = content.replace(target + release + try_end, target + try_end, 1)
    if original not in content:
        raise ValueError("Unexpected nativeDisplayBuffer call in SurfaceControlBufferFlinger.d()")
    updated = grade + target + release + try_end + "    :finish_preview\n    monitor-exit p0"
    with open(smali_path, "w", encoding="utf-8") as f:
        f.write(content.replace(original, updated, 1))


def patch_rvq_smali():
    print("[*] Patching rvq.smali (Force VFE Pipeline Enablement)...")
    smali_path = os.path.join(APKTOOL_DIR, "smali_classes2", "rvq.smali")
    if not os.path.exists(smali_path):
        return
    with open(smali_path, "r", encoding="utf-8") as f:
        content = f.read()

    target = """    :cond_0
    invoke-interface {p0}, Lacnw;->a()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lksf;

    sget-object v0, Lkpk;->r:Lkps;

    invoke-virtual {p0, v0}, Lksf;->q(Lkps;)Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lyuq;->a:Lyuq;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lthd;->c(Ljava/util/Set;Z)Lthd;

    move-result-object p0

    goto :goto_0

    :cond_1
    sget-object p0, Lthd;->a:Lthd;

    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0"""

    replacement = """    :cond_0
    sget-object p0, Lyuq;->a:Lyuq;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lthd;->c(Ljava/util/Set;Z)Lthd;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0"""

    if target in content:
        content = content.replace(target, replacement, 1)
        with open(smali_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] rvq.smali: Forced VFE pipeline enabled (thd.c == false).")
    elif replacement in content:
        print("    [*] rvq.smali already patched.")

def patch_rva_smali():
    # rva is Timelapse Mode ("Cheetah"). Forcing VFE presentation pipeline causes a crash
    # on xum.E(this.as) because this.as is null when kpk.e is false. Ensure it is clean.
    smali_path = os.path.join(APKTOOL_DIR, "smali_classes2", "rva.smali")
    if not os.path.exists(smali_path):
        return
    with open(smali_path, "r", encoding="utf-8") as f:
        content = f.read()

    bad_force = """    iget-object v5, v0, Lrva;->am:Lurt;

    invoke-interface {v5}, Lurt;->d()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    const/4 v5, 0x1

    if-eqz v5, :cond_19"""

    clean_target = """    iget-object v5, v0, Lrva;->am:Lurt;

    invoke-interface {v5}, Lurt;->d()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_19"""

    if bad_force in content:
        content = content.replace(bad_force, clean_target, 1)
        with open(smali_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] rva.smali: Removed forced VFE pipeline (restored Timelapse stability).")

def patch_ozw_smali():
    smali_path = os.path.join(APKTOOL_DIR, "smali_classes2", "ozw.smali")
    if not os.path.exists(smali_path):
        return
    with open(smali_path, "r", encoding="utf-8") as f:
        content = f.read()

    bad_target = """    move-result p1

    goto :cond_0"""

    clean_target = """    move-result p1

    if-nez p1, :cond_0"""

    if bad_target in content:
        content = content.replace(bad_target, clean_target, 1)
        with open(smali_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] ozw.smali: Restored stock viewfinder stream condition for Timelapse.")
        print("    [+] ozw.smali: Updated buffer usage to 0x922 (CPU cacheable).")

    with open(smali_path, "w", encoding="utf-8") as f:
        f.write(content)



def patch_mia_smali():
    print("[*] Patching mia.smali (Force TomteGrain#initialize at app startup)...")
    mia_path = os.path.join(APKTOOL_DIR, "smali", "mia.smali")
    if not os.path.exists(mia_path):
        print("    [!] Warning: mia.smali not found, skipping.")
        return
    with open(mia_path, "r", encoding="utf-8") as f:
        content = f.read()

    target = """    iget-boolean v0, p0, Lmia;->f:Z

    if-nez v0, :cond_0

    goto/16 :goto_4

    :cond_0"""

    replacement = """    const-string v0, "PATCH_LOOKS"

    const-string v1, "mia.run: Unconditionally initializing TomteGrain..."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0"""

    if target in content:
        content = content.replace(target, replacement)
        with open(mia_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] mia.smali patched: TomteGrain initializes unconditionally.")
    else:
        print("    [!] Warning: mia.smali target not found.")

def patch_ndf_smali():
    print("[*] Patching ndf.smali (Force TomteImageFinalizer and ensure TomteGrain initialized, was muh)...")
    ndf_path = os.path.join(APKTOOL_DIR, "smali", "ndf.smali")
    if not os.path.exists(ndf_path):
        print("    [!] Warning: ndf.smali not found, skipping.")
        return
    with open(ndf_path, "r", encoding="utf-8") as f:
        content = f.read()

    # Hook processInterleavedImage at method entry for still photo look & warmth/vibrance grading
    if "TomteInitHelper;->processInterleavedImage(" not in content:
        method_target = """.method public final a(Lcom/google/googlex/gcam/InterleavedWriteViewU8;Lcom/google/googlex/gcam/ShotMetadata;)V
    .locals 9"""
        method_repl = """.method public final a(Lcom/google/googlex/gcam/InterleavedWriteViewU8;Lcom/google/googlex/gcam/ShotMetadata;)V
    .locals 9

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->processInterleavedImage(Lcom/google/googlex/gcam/InterleavedWriteViewU8;)V"""
        if method_target in content:
            content = content.replace(method_target, method_repl)
            print("    [+] ndf.smali: TomteInitHelper.processInterleavedImage hooked for still photo grading.")

    # Hook initTomteGrain before applyTomteImageFinalizer
    finalizer_call_target = """    invoke-static {p0}, Lcom/google/googlex/gcam/Gcam;->a(Lcom/google/googlex/gcam/Gcam;)J

    move-result-wide v3

    invoke-static {p1}, Lcom/google/googlex/gcam/InterleavedWriteViewU8;->a(Lcom/google/googlex/gcam/InterleavedWriteViewU8;)J"""

    finalizer_call_repl = """    invoke-static {p0}, Lcom/google/googlex/gcam/Gcam;->a(Lcom/google/googlex/gcam/Gcam;)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->initTomteGrain(J)V

    invoke-static {p1}, Lcom/google/googlex/gcam/InterleavedWriteViewU8;->a(Lcom/google/googlex/gcam/InterleavedWriteViewU8;)J"""

    if finalizer_call_target in content:
        content = content.replace(finalizer_call_target, finalizer_call_repl)
        print("    [+] ndf.smali: TomteInitHelper.initTomteGrain hooked before applyTomteImageFinalizer.")

    with open(ndf_path, "w", encoding="utf-8") as f:
        f.write(content)

    # Also hook rop.smali S(Lmwt;Lmur;)V for YuvImage / HardwareBuffer captures (e.g. Front Camera)
    rop_path = os.path.join(APKTOOL_DIR, "smali", "rop.smali")
    if os.path.exists(rop_path):
        with open(rop_path, "r", encoding="utf-8") as f:
            rop_content = f.read()
        if "TomteInitHelper;->processYuvImage" not in rop_content:
            rop_target = """    :cond_0
    iget-object p0, p0, Lrop;->b:Ljava/lang/Object;

    iget-object v3, p1, Lmwt;->u:Luec;"""
            rop_repl = """    :cond_0
    iget-object v0, p1, Lmwt;->a:Lcom/google/googlex/gcam/InterleavedImageU8;

    if-nez v0, :cond_after_yuv_grade

    iget-object v0, p1, Lmwt;->b:Lcom/google/googlex/gcam/YuvImage;

    if-eqz v0, :cond_chk_hw_grade

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->processYuvImage(Lcom/google/googlex/gcam/YuvImage;)V

    goto :goto_after_yuv_grade

    :cond_chk_hw_grade
    iget-object v0, p1, Lmwt;->c:Landroid/hardware/HardwareBuffer;

    if-eqz v0, :cond_after_yuv_grade

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->processHardwareBuffer(Landroid/hardware/HardwareBuffer;)V

    :goto_after_yuv_grade
    :cond_after_yuv_grade
    iget-object p0, p0, Lrop;->b:Ljava/lang/Object;

    iget-object v3, p1, Lmwt;->u:Luec;"""
            if rop_target in rop_content:
                rop_content = rop_content.replace(rop_target, rop_repl, 1)
                with open(rop_path, "w", encoding="utf-8") as f:
                    f.write(rop_content)
                print("    [+] rop.smali: TomteInitHelper.processYuvImage / processHardwareBuffer hooked for front camera & YUV captures.")

def patch_capture_look_state():
    """Keep a photo's Look attached to its own request and metadata."""
    decoded = Path(APKTOOL_DIR)
    helper = "Lcom/google/android/patch/cameralooks/TomteInitHelper;"
    metadata = "Lcom/google/googlex/gcam/ShotMetadata;"

    def replace_in_method(relative_path, signature, replacements, field=None):
        path = decoded / relative_path
        content = path.read_text(encoding="utf-8")
        start = content.index(signature)
        end = content.index(".end method", start)
        original = content[start:end]
        code = original
        for target, replacement in replacements:
            if replacement in code:
                continue
            if target not in code:
                raise ValueError(f"Missing capture Look hook in {path.name}: {target}")
            code = code.replace(target, replacement, 1)
        content = content[:start] + code + content[end:]
        if field and ".field public patchCaptureLook:[F" not in content:
            pos = content.index(".method")
            content = content[:pos] + field + "\n\n" + content[pos:]
        path.write_text(content, encoding="utf-8")

    replace_in_method(
        "smali/uec.smali",
        ".method public constructor <init>(Lpcl;Lrbo;Lpjp;Lpjq;)V",
        [
            ("    .locals 0", "    .locals 1"),
            (
                "    iput-object p1, p0, Luec;->b:Ljava/lang/Object;",
                f"""    invoke-static {{p1}}, {helper}->captureLookForPhoto(Lpcl;)[F
    move-result-object v0
    iput-object v0, p0, Luec;->patchCaptureLook:[F

    iput-object p1, p0, Luec;->b:Ljava/lang/Object;""",
            ),
        ],
        ".field public patchCaptureLook:[F",
    )

    replace_in_method(
        "smali_classes3/com/google/googlex/gcam/ShotMetadata.smali",
        f".method public constructor <init>({metadata})V",
        [(
            "    return-void",
            f"""    iget-object v0, p1, {metadata}->patchCaptureLook:[F
    iput-object v0, p0, {metadata}->patchCaptureLook:[F

    return-void""",
        )],
        ".field public patchCaptureLook:[F",
    )

    replace_in_method(
        "smali_classes2/mwb.smali",
        f".method public final a(IJ{metadata}Laaab;)V",
        [(
            "    iget v0, p0, Lmwb;->b:I",
            f"""    iget-object v0, p0, Lmwb;->a:Lmwd;
    iget-object v0, v0, Lmwd;->G:Luec;
    invoke-static {{p4, v0}}, {helper}->attachCaptureLook({metadata}Luec;)V

    iget v0, p0, Lmwb;->b:I""",
        )],
    )

    replace_in_method(
        "smali/ndf.smali",
        f".method public final a(Lcom/google/googlex/gcam/InterleavedWriteViewU8;{metadata})V",
        [(
            f"    invoke-static {{p1}}, {helper}->processInterleavedImage(Lcom/google/googlex/gcam/InterleavedWriteViewU8;)V",
            f"    invoke-static {{p1, p2}}, {helper}->processInterleavedImage(Lcom/google/googlex/gcam/InterleavedWriteViewU8;{metadata})V",
        )],
    )

    saver_refs = [
        (
            "    .locals 13",
            f"""    .locals 13

    iget-object v0, p1, Lmwt;->d:{metadata}
    iget-object v1, p1, Lmwt;->u:Luec;
    invoke-static {{v0, v1}}, {helper}->attachCaptureLook({metadata}Luec;)V""",
        ),
    ]
    for target, image in (
        ("processYuvImage", "Lcom/google/googlex/gcam/YuvImage;"),
        ("processHardwareBuffer", "Landroid/hardware/HardwareBuffer;"),
    ):
        saver_refs.append((
            f"    invoke-static {{v0}}, {helper}->{target}({image})V",
            f"""    iget-object v1, p1, Lmwt;->d:{metadata}
    invoke-static {{v0, v1}}, {helper}->{target}({image}{metadata})V""",
        ))
    replace_in_method("smali/rop.smali", ".method public final S(Lmwt;Lmur;)V", saver_refs)


    metadata_refs = [
        (
            f"    invoke-static {{v8}}, {helper}->getEffectiveQwk(Lqwk;)Lqwk;",
            f"""    iget-object v11, v2, Lmwd;->G:Luec;
    invoke-static {{v8, v11}}, {helper}->captureLookControls(Lqwk;Luec;)Lqwk;""",
        ),
        (
            f"    invoke-static {{v9}}, {helper}->getNativeTomteMetadataType(I)I",
            f"""    iget-object v13, v2, Lmwd;->G:Luec;
    invoke-static {{v9, v13}}, {helper}->captureNativeLookType(ILuec;)I""",
        ),
    ]
    for kind, (register, method) in enumerate((
        ("v10", "applyEffectiveToneVector"),
        ("v11", "applyEffectiveColorVector"),
        ("v8", "applyEffectiveCapsVector"),
    )):
        metadata_refs.append((
            f"    invoke-static {{{register}}}, {helper}->{method}([F)[F",
            f"""    const/4 v12, {kind:#x}
    invoke-static {{{register}, v13, v12}}, {helper}->applyCaptureLookVector([FLuec;I)[F""",
        ))
    replace_in_method("smali/mtt.smali", ".method public final q(Lmwd;", metadata_refs)


def patch_capture_jpeg_edges():
    print("[*] Hooking Edge Sharpness at the still JPEG encoders...")
    helper = "Lcom/google/android/patch/cameralooks/TomteInitHelper;"
    jpg = "Lcom/google/googlex/gcam/imageio/JpgHelper;"
    rgb = "Lcom/google/googlex/gcam/InterleavedReadViewU8;"
    yuv = "Lcom/google/googlex/gcam/YuvReadView;"
    options = "Lcom/google/googlex/gcam/JpgEncodeOptions;"
    locked = "Lcom/google/googlex/gcam/LockedHardwareBuffer;"
    write_view = "Lcom/google/googlex/gcam/InterleavedWriteViewU8;"
    metadata = "Lcom/google/googlex/gcam/ShotMetadata;"
    rgb_encoder = f"    invoke-static/range {{v8 .. v16}}, {jpg}->encodeRgbToJpegAsByteArrayImpl(JJIFFFI)[B"
    yuv_encoder = f"    invoke-static/range {{v0 .. v6}}, {jpg}->b({yuv}{options}Lzzo;FFFI)Lyia;"
    async_encoder = f"    invoke-static {{v0, v10, v7}}, {jpg}->a({rgb}{options}Lzzo;)Lyia;"
    rgb_hook = f"    move-object/from16 v1, p2\n\n    invoke-static {{v0, v1}}, {helper}->processJpegRgbCapture({rgb}{metadata})V"
    yuv_hook = f"    move-object/from16 v8, p2\n\n    invoke-static {{v0, v8}}, {helper}->processJpegYuvCapture({yuv}{metadata})V"
    async_hook = f"""    move-object v3, v10

    move-object v4, v7

    move-object v5, v11

    invoke-static/range {{v0 .. v5}}, {helper}->encodeCaptureRgbJpeg({rgb}{write_view}{locked}{options}Lzzo;{metadata})Lyia;

    move-result-object v1

    const/4 v3, 0x1

    const/4 v4, 0x0"""
    hooks = {
        "smali/mut.smali": (
            (rgb_encoder, f"{rgb_hook}\n\n{rgb_encoder}"),
            (yuv_encoder, f"{yuv_hook}\n\n{yuv_encoder}"),
        ),
        "smali_classes2/mwx.smali": (
            (f"{async_encoder}\n\n    move-result-object v1", async_hook),
        ),
    }
    for relative_path, replacements in hooks.items():
        path = os.path.join(APKTOOL_DIR, relative_path)
        with open(path, encoding="utf-8") as f:
            original = f.read()
        content = original.replace(
            f"    invoke-static {{v0}}, {helper}->processJpegRgbEdges({rgb})V\n\n", ""
        ).replace(
            f"    invoke-static {{v0}}, {helper}->processJpegYuvEdges({yuv})V\n\n", ""
        ).replace(
            f"    invoke-static {{v0, v10, v7, v2, v1}}, {helper}->encodeCaptureRgbJpeg({rgb}{options}Lzzo;{locked}{write_view})Lyia;",
            async_encoder,
        )
        for target, replacement in replacements:
            if replacement in content:
                continue
            if content.count(target) != 1:
                raise ValueError(f"Unexpected still JPEG encoder in {relative_path}")
            content = content.replace(target, replacement, 1)
        if content != original:
            with open(path, "w", encoding="utf-8") as f:
                f.write(content)


def patch_jex_smali():
    print("[*] Patching jex.smali (Bypass catshark check to provide selected Look to Lost.p, was ioy)...")
    jex_path = os.path.join(APKTOOL_DIR, "smali_classes2", "jex.smali")
    if not os.path.exists(jex_path):
        print("    [!] Warning: jex.smali not found, skipping.")
        return
    with open(jex_path, "r", encoding="utf-8") as f:
        content = f.read()

    # Case 14 (:pswitch_5 - Night Sight mode)
    target_5 = """    :pswitch_5
    iget-object v0, p0, Ljex;->a:Lacnw;

    invoke-interface {v0}, Lacnw;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lizk;

    sget-object v1, Ltbp;->g:Ltbp;

    invoke-virtual {v0, v1}, Lizk;->a(Ltbp;)Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object p0, p0, Ljex;->b:Lacnw;

    check-cast p0, Ling;

    invoke-virtual {p0}, Ling;->b()Lxwg;

    move-result-object p0

    return-object p0

    :cond_a
    sget-object p0, Lxuz;->a:Lxuz;

    return-object p0"""

    replacement_5 = """    :pswitch_5
    iget-object p0, p0, Ljex;->b:Lacnw;

    check-cast p0, Ling;

    invoke-virtual {p0}, Ling;->b()Lxwg;

    move-result-object p0

    return-object p0"""

    # Case 13 (:pswitch_6 - 12MP Photo mode)
    target_6 = """    :pswitch_6
    iget-object v0, p0, Ljex;->a:Lacnw;

    invoke-interface {v0}, Lacnw;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lizk;

    sget-object v1, Ltbp;->b:Ltbp;

    invoke-virtual {v0, v1}, Lizk;->a(Ltbp;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object p0, p0, Ljex;->b:Lacnw;

    check-cast p0, Ling;

    invoke-virtual {p0}, Ling;->b()Lxwg;

    move-result-object p0

    return-object p0

    :cond_b
    sget-object p0, Lxuz;->a:Lxuz;

    return-object p0"""

    replacement_6 = """    :pswitch_6
    iget-object p0, p0, Ljex;->b:Lacnw;

    check-cast p0, Ling;

    invoke-virtual {p0}, Ling;->b()Lxwg;

    move-result-object p0

    return-object p0"""

    # Case 12 (:pswitch_7 - Portrait / Other mode)
    target_7 = """    :pswitch_7
    iget-object v0, p0, Ljex;->a:Lacnw;

    invoke-interface {v0}, Lacnw;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lizk;

    iget-boolean v0, v0, Lizk;->a:Z

    if-eqz v0, :cond_c

    iget-object p0, p0, Ljex;->b:Lacnw;

    check-cast p0, Ling;

    invoke-virtual {p0}, Ling;->b()Lxwg;

    move-result-object p0

    return-object p0

    :cond_c
    sget-object p0, Lxuz;->a:Lxuz;

    return-object p0"""

    replacement_7 = """    :pswitch_7
    iget-object p0, p0, Ljex;->b:Lacnw;

    check-cast p0, Ling;

    invoke-virtual {p0}, Ling;->b()Lxwg;

    move-result-object p0

    return-object p0"""

    patched = False
    if target_5 in content:
        content = content.replace(target_5, replacement_5)
        patched = True
    if target_6 in content:
        content = content.replace(target_6, replacement_6)
        patched = True
    if target_7 in content:
        content = content.replace(target_7, replacement_7)
        patched = True

    with open(jex_path, "w", encoding="utf-8") as f:
        f.write(content)
    if patched or (replacement_5 in content and replacement_6 in content and replacement_7 in content):
        print("    [+] jex.smali patched: selected look always provided to Lost.p for Photo (12MP), Night Sight, and Portrait.")
    else:
        print("    [!] Warning: jex.smali targets not found.")

def patch_mtt_smali():
    print("[*] Patching mtt.smali (Applying effective Look ID to ShotParams_tomte_type, was mla)...")
    mtt_path = os.path.join(APKTOOL_DIR, "smali", "mtt.smali")
    if not os.path.exists(mtt_path):
        print("    [!] Warning: mtt.smali not found.")
        return
    with open(mtt_path, "r", encoding="utf-8") as f:
        content = f.read()

    # Hook ShotParams_tomte_type_set with effective look ID
    target_tomte_set = """    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v15

    iget-wide v7, v9, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v7, v8, v9, v15}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_tomte_type_set(JLcom/google/googlex/gcam/ShotParams;I)V"""

    repl_tomte_set = """    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v15

    invoke-static {v15}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getShotParamsTomteType(I)I

    move-result v15

    iget-wide v7, v9, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v7, v8, v9, v15}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_tomte_type_set(JLcom/google/googlex/gcam/ShotParams;I)V"""

    if target_tomte_set in content:
        content = content.replace(target_tomte_set, repl_tomte_set, 1)

    # Hook TomteMetadata with effective look ID
    target_metadata = """    check-cast v9, Lqvj;

    iget v10, v9, Lqvj;->d:I

    new-instance v11, Lqwk;"""

    repl_metadata = """    check-cast v9, Lqvj;

    iget v10, v9, Lqvj;->d:I

    invoke-static {v10}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getEffectiveLookId(I)I

    move-result v10

    new-instance v11, Lqwk;"""

    if target_metadata in content:
        content = content.replace(target_metadata, repl_metadata, 1)

    # Hook TomteMetadata qwk with effective fine-tuning parameters
    target_qwk_e = """    move-result-object v8

    check-cast v8, Lqwk;

    const/4 v11, 0x3"""

    repl_qwk_e = """    move-result-object v8

    check-cast v8, Lqwk;

    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getEffectiveQwk(Lqwk;)Lqwk;

    move-result-object v8

    const/4 v11, 0x3"""

    if target_qwk_e in content:
        content = content.replace(target_qwk_e, repl_qwk_e, 1)

    # Hook TomteMetadata.e(I)V so Looks 2 and 5..12 bypass broken native Pixel-10 LUTs/CLUTs (0)
    # while Default Looks {0, 1, 3, 4} pass through unchanged.
    target_tomte_meta_e = """    invoke-virtual {v15}, Lcom/google/googlex/gcam/FrameMetadata;->w()Lcom/google/googlex/gcam/TomteMetadata;

    move-result-object v12

    invoke-virtual {v12, v9}, Lcom/google/googlex/gcam/TomteMetadata;->e(I)V"""
    repl_tomte_meta_e = """    invoke-virtual {v15}, Lcom/google/googlex/gcam/FrameMetadata;->w()Lcom/google/googlex/gcam/TomteMetadata;

    move-result-object v12

    invoke-static {v9}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getNativeTomteMetadataType(I)I

    move-result v9

    invoke-virtual {v12, v9}, Lcom/google/googlex/gcam/TomteMetadata;->e(I)V"""
    if target_tomte_meta_e in content:
        content = content.replace(target_tomte_meta_e, repl_tomte_meta_e, 1)
        print("    [+] mtt.smali: TomteMetadata.e hooked with getNativeTomteMetadataType.")
    elif "TomteInitHelper;->getNativeTomteMetadataType" in content:
        print("    [+] mtt.smali: TomteMetadata.e getNativeTomteMetadataType already hooked.")

    # Hook TomteMetadata vectors at :goto_c with effective fine-tuning (Pixel 10 Pro native looks)
    target_vectors = """    invoke-virtual {v15}, Lcom/google/googlex/gcam/FrameMetadata;->w()Lcom/google/googlex/gcam/TomteMetadata;

    move-result-object v9

    invoke-static {v10}, Lmtt;->S([F)Lcom/google/googlex/gcam/FloatVector;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/google/googlex/gcam/TomteMetadata;->b(Lcom/google/googlex/gcam/FloatVector;)V

    invoke-virtual {v15}, Lcom/google/googlex/gcam/FrameMetadata;->w()Lcom/google/googlex/gcam/TomteMetadata;

    move-result-object v9

    invoke-static {v11}, Lmtt;->S([F)Lcom/google/googlex/gcam/FloatVector;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/google/googlex/gcam/TomteMetadata;->c(Lcom/google/googlex/gcam/FloatVector;)V

    invoke-virtual {v15}, Lcom/google/googlex/gcam/FrameMetadata;->w()Lcom/google/googlex/gcam/TomteMetadata;

    move-result-object v9

    invoke-static {v8}, Lmtt;->S([F)Lcom/google/googlex/gcam/FloatVector;"""

    repl_vectors = """    invoke-virtual {v15}, Lcom/google/googlex/gcam/FrameMetadata;->w()Lcom/google/googlex/gcam/TomteMetadata;

    move-result-object v9

    invoke-static {v10}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyEffectiveToneVector([F)[F

    move-result-object v10

    invoke-static {v10}, Lmtt;->S([F)Lcom/google/googlex/gcam/FloatVector;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/google/googlex/gcam/TomteMetadata;->b(Lcom/google/googlex/gcam/FloatVector;)V

    invoke-virtual {v15}, Lcom/google/googlex/gcam/FrameMetadata;->w()Lcom/google/googlex/gcam/TomteMetadata;

    move-result-object v9

    invoke-static {v11}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyEffectiveColorVector([F)[F

    move-result-object v11

    invoke-static {v11}, Lmtt;->S([F)Lcom/google/googlex/gcam/FloatVector;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/google/googlex/gcam/TomteMetadata;->c(Lcom/google/googlex/gcam/FloatVector;)V

    invoke-virtual {v15}, Lcom/google/googlex/gcam/FrameMetadata;->w()Lcom/google/googlex/gcam/TomteMetadata;

    move-result-object v9

    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyEffectiveCapsVector([F)[F

    move-result-object v8

    invoke-static {v8}, Lmtt;->S([F)Lcom/google/googlex/gcam/FloatVector;"""

    if target_vectors in content:
        content = content.replace(target_vectors, repl_vectors, 1)
        print("    [+] mtt.smali: TomteMetadata vectors hooked to TomteInitHelper.")
    elif "TomteInitHelper;->applyEffectiveColorVector" in content:
        print("    [+] mtt.smali: TomteMetadata vectors already hooked.")

    # Hook Pecan ML Denoiser in ShotParams
    pecan_target = """    iget-wide v10, v9, Lcom/google/googlex/gcam/ShotParams;->a:J

    iget-boolean v3, v2, Lmvg;->b:Z

    invoke-static {v10, v11, v9, v3}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_force_pecan_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    iget-wide v10, v9, Lcom/google/googlex/gcam/ShotParams;->a:J

    iget-object v2, v2, Lmvg;->a:Laaaa;

    iget v2, v2, Laaaa;->h:I

    invoke-static {v10, v11, v9, v2}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_pecan_model_type_set(JLcom/google/googlex/gcam/ShotParams;I)V"""

    pecan_repl = """    iget-wide v10, v9, Lcom/google/googlex/gcam/ShotParams;->a:J

    iget-boolean v3, v2, Lmvg;->b:Z

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterPecanForce(Z)Z

    move-result v3

    invoke-static {v10, v11, v9, v3}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_force_pecan_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    iget-wide v10, v9, Lcom/google/googlex/gcam/ShotParams;->a:J

    iget-object v2, v2, Lmvg;->a:Laaaa;

    iget v2, v2, Laaaa;->h:I

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterPecanModelType(I)I

    move-result v2

    invoke-static {v10, v11, v9, v2}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_pecan_model_type_set(JLcom/google/googlex/gcam/ShotParams;I)V"""

    if pecan_target in content:
        content = content.replace(pecan_target, pecan_repl, 1)
        print("    [+] mtt.smali: ShotParams Pecan ML denoiser hooked to TomteInitHelper.")
    elif "TomteInitHelper;->filterPecanForce" in content:
        print("    [+] mtt.smali: ShotParams Pecan ML denoiser already hooked.")

    # Hook Sky Denoise Strengthener in ShotParams
    sky_target = """    iget-wide v11, v9, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v11, v12, v9, v10}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_strengthen_denoise_for_sky_set(JLcom/google/googlex/gcam/ShotParams;Z)V"""

    sky_repl = """    iget-wide v11, v9, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v10}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterSkyDenoise(Z)Z

    move-result v10

    invoke-static {v11, v12, v9, v10}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_strengthen_denoise_for_sky_set(JLcom/google/googlex/gcam/ShotParams;Z)V"""

    if sky_target in content:
        content = content.replace(sky_target, sky_repl, 1)
        print("    [+] mtt.smali: ShotParams Sky denoise strengthener hooked to TomteInitHelper.")
    elif "TomteInitHelper;->filterSkyDenoise" in content:
        print("    [+] mtt.smali: ShotParams Sky denoise strengthener already hooked.")

    # Hook Chess in ShotParams
    chess_target = """    iget-wide v3, v9, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v3, v4, v9, v2}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_chess_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V"""

    chess_repl = """    iget-wide v3, v9, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterChessEnabled(Z)Z

    move-result v2

    invoke-static {v3, v4, v9, v2}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_chess_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V"""

    if chess_target in content:
        content = content.replace(chess_target, chess_repl, 1)
        print("    [+] mtt.smali: ShotParams Chess denoiser hooked to TomteInitHelper.")
    elif "TomteInitHelper;->filterChessEnabled" in content:
        print("    [+] mtt.smali: ShotParams Chess denoiser already hooked.")

    # Hook ShotParams return with applyShotParamsDenoiseAndSharpen
    shotparams_ret_target = """    invoke-interface {v6}, Luxt;->g()V

    return-object v9"""

    shotparams_ret_repl = """    invoke-interface {v6}, Luxt;->g()V

    invoke-static {v9}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyShotParamsDenoiseAndSharpen(Lcom/google/googlex/gcam/ShotParams;)V

    return-object v9"""

    if shotparams_ret_target in content:
        content = content.replace(shotparams_ret_target, shotparams_ret_repl, 1)
        print("    [+] mtt.smali: ShotParams applyShotParamsDenoiseAndSharpen hooked before return-object v9.")
    elif "TomteInitHelper;->applyShotParamsDenoiseAndSharpen" in content:
        print("    [+] mtt.smali: ShotParams applyShotParamsDenoiseAndSharpen already hooked.")

    # Hook camera facing in mtt.K
    facing_target = """    invoke-interface/range {p6 .. p6}, Lvgr;->m()Lvhd;

    move-result-object v13

    sget-object v15, Lvhd;->b:Lvhd;"""
    facing_repl = """    invoke-interface/range {p6 .. p6}, Lvgr;->m()Lvhd;

    move-result-object v13

    invoke-static {v13}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onCameraFacingChanged(Ljava/lang/Object;)V

    sget-object v15, Lvhd;->b:Lvhd;"""
    if facing_target in content:
        content = content.replace(facing_target, facing_repl, 1)
        print("    [+] mtt.smali: Camera facing onCameraFacingChanged hooked.")

    # Force Kola / UltraHDR GainMap for all camera looks
    kola_target = """    check-cast v0, Lqvj;

    iget-boolean v0, v0, Lqvj;->g:Z

    if-eqz v0, :cond_0"""
    kola_repl = """    check-cast v0, Lqvj;

    const/4 v0, 0x1

    if-eqz v0, :cond_0"""
    if kola_target in content:
        content = content.replace(kola_target, kola_repl, 1)
        print("    [+] mtt.smali: Kola / UltraHDR GainMap forced enabled for all Looks.")
    elif "const/4 v0, 0x1\n\n    if-eqz v0, :cond_0" in content:
        print("    [+] mtt.smali: Kola / UltraHDR GainMap already enabled.")

    with open(mtt_path, "w", encoding="utf-8") as f:
        f.write(content)
    print("    [+] mtt.smali patched: getEffectiveLookId & denoiser filters hooked.")


def patch_jue_smali():
    print("[*] Patching jue.smali (Tracking camera facing for front backlight fix)...")
    jue_path = os.path.join(APKTOOL_DIR, "smali", "jue.smali")
    if not os.path.exists(jue_path):
        for sdir in [d for d in os.listdir(APKTOOL_DIR) if d.startswith("smali")]:
            p = os.path.join(APKTOOL_DIR, sdir, "jue.smali")
            if os.path.exists(p):
                jue_path = p
                break
    if not os.path.exists(jue_path):
        print("    [!] Warning: jue.smali not found.")
        return

    with open(jue_path, "r", encoding="utf-8") as f:
        content = f.read()

    # Hook jue.g(Lvhd;)V
    g_target = """.method public final g(Lvhd;)V
    .locals 1

    invoke-direct {p0}, Ljue;->n()Z"""
    g_repl = """.method public final g(Lvhd;)V
    .locals 1

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onCameraFacingChanged(Ljava/lang/Object;)V

    invoke-direct {p0}, Ljue;->n()Z"""
    if g_target in content:
        content = content.replace(g_target, g_repl, 1)

    # Hook jue.m(Lvhd;)V
    m_target = """.method private final m(Lvhd;)V
    .locals 2

    iget-object p0, p0, Ljue;->k:Ljava/util/List;"""
    m_repl = """.method private final m(Lvhd;)V
    .locals 2

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onCameraFacingChanged(Ljava/lang/Object;)V

    iget-object p0, p0, Ljue;->k:Ljava/util/List;"""
    if m_target in content:
        content = content.replace(m_target, m_repl, 1)

    with open(jue_path, "w", encoding="utf-8") as f:
        f.write(content)
    print("    [+] jue.smali patched: camera facing tracking hooked.")


def patch_jii_smali():
    print("[*] Patching jii.smali (Applying effective vectors to ACMI P11 frame listener)...")
    jii_path = os.path.join(APKTOOL_DIR, "smali_classes2", "jii.smali")
    if not os.path.exists(jii_path):
        print("    [!] Warning: jii.smali not found.")
        return
    with open(jii_path, "r", encoding="utf-8") as f:
        content = f.read()

    jii_target = """    invoke-virtual/range {v23 .. v23}, Lcom/google/googlex/gcam/FrameMetadata;->w()Lcom/google/googlex/gcam/TomteMetadata;

    move-result-object v4

    invoke-static/range {v25 .. v25}, Lwireless/android/learning/acmi/p11/metadata/P11MetadataSerializer;->a([F)Lcom/google/googlex/gcam/FloatVector;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/google/googlex/gcam/TomteMetadata;->b(Lcom/google/googlex/gcam/FloatVector;)V

    invoke-virtual/range {v23 .. v23}, Lcom/google/googlex/gcam/FrameMetadata;->w()Lcom/google/googlex/gcam/TomteMetadata;

    move-result-object v4

    invoke-static {v6}, Lwireless/android/learning/acmi/p11/metadata/P11MetadataSerializer;->a([F)Lcom/google/googlex/gcam/FloatVector;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/google/googlex/gcam/TomteMetadata;->c(Lcom/google/googlex/gcam/FloatVector;)V

    invoke-virtual/range {v23 .. v23}, Lcom/google/googlex/gcam/FrameMetadata;->w()Lcom/google/googlex/gcam/TomteMetadata;

    move-result-object v4

    invoke-static {v5}, Lwireless/android/learning/acmi/p11/metadata/P11MetadataSerializer;->a([F)Lcom/google/googlex/gcam/FloatVector;"""

    jii_repl = """    invoke-virtual/range {v23 .. v23}, Lcom/google/googlex/gcam/FrameMetadata;->w()Lcom/google/googlex/gcam/TomteMetadata;

    move-result-object v4

    invoke-static/range {v25 .. v25}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyEffectiveToneVector([F)[F

    move-result-object v25

    invoke-static/range {v25 .. v25}, Lwireless/android/learning/acmi/p11/metadata/P11MetadataSerializer;->a([F)Lcom/google/googlex/gcam/FloatVector;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/google/googlex/gcam/TomteMetadata;->b(Lcom/google/googlex/gcam/FloatVector;)V

    invoke-virtual/range {v23 .. v23}, Lcom/google/googlex/gcam/FrameMetadata;->w()Lcom/google/googlex/gcam/TomteMetadata;

    move-result-object v4

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyEffectiveColorVector([F)[F

    move-result-object v6

    invoke-static {v6}, Lwireless/android/learning/acmi/p11/metadata/P11MetadataSerializer;->a([F)Lcom/google/googlex/gcam/FloatVector;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/google/googlex/gcam/TomteMetadata;->c(Lcom/google/googlex/gcam/FloatVector;)V

    invoke-virtual/range {v23 .. v23}, Lcom/google/googlex/gcam/FrameMetadata;->w()Lcom/google/googlex/gcam/TomteMetadata;

    move-result-object v4

    invoke-static {v5}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyEffectiveCapsVector([F)[F

    move-result-object v5

    invoke-static {v5}, Lwireless/android/learning/acmi/p11/metadata/P11MetadataSerializer;->a([F)Lcom/google/googlex/gcam/FloatVector;"""

    if jii_target in content:
        content = content.replace(jii_target, jii_repl, 1)
        print("    [+] jii.smali: P11MetadataSerializer vectors hooked to TomteInitHelper.")
    elif "TomteInitHelper;->applyEffectiveColorVector" in content:
        print("    [+] jii.smali: P11MetadataSerializer vectors already hooked.")

    jii_look_target = """    invoke-virtual/range {v23 .. v23}, Lcom/google/googlex/gcam/FrameMetadata;->w()Lcom/google/googlex/gcam/TomteMetadata;

    move-result-object v7

    invoke-virtual {v7, v4}, Lcom/google/googlex/gcam/TomteMetadata;->e(I)V"""
    jii_look_repl = """    invoke-virtual/range {v23 .. v23}, Lcom/google/googlex/gcam/FrameMetadata;->w()Lcom/google/googlex/gcam/TomteMetadata;

    move-result-object v7

    invoke-static {v4}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getNativeTomteMetadataType(I)I

    move-result v4

    invoke-virtual {v7, v4}, Lcom/google/googlex/gcam/TomteMetadata;->e(I)V"""
    if jii_look_target in content:
        content = content.replace(jii_look_target, jii_look_repl, 1)
        print("    [+] jii.smali: TomteMetadata.e hooked with getNativeTomteMetadataType.")
    elif "TomteInitHelper;->getEffectiveLookId" in content:
        content = content.replace("TomteInitHelper;->getEffectiveLookId", "TomteInitHelper;->getNativeTomteMetadataType")
        print("    [+] jii.smali: updated TomteMetadata.e hook to getNativeTomteMetadataType.")
    elif "TomteInitHelper;->getNativeTomteMetadataType" in content:
        print("    [+] jii.smali: getNativeTomteMetadataType already hooked.")

    with open(jii_path, "w", encoding="utf-8") as f:
        f.write(content)


def patch_pyp_smali():
    print("[*] Patching pyp.smali (ShotParams Walnut, Chess, Edamame, Almond, and Mochi ML models)...")
    pyp_path = os.path.join(APKTOOL_DIR, "smali", "pyp.smali")
    if not os.path.exists(pyp_path):
        print("    [!] Warning: pyp.smali not found.")
        return
    with open(pyp_path, "r", encoding="utf-8") as f:
        content = f.read()

    walnut_target = """    iget-wide v6, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v6, v7, v1, v3}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_walnut_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V"""

    walnut_repl = """    iget-wide v6, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterWalnutEnabled(Z)Z

    move-result v3

    invoke-static {v6, v7, v1, v3}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_walnut_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V"""

    walnut_opt_target = """    iget-wide v7, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    iget v6, v6, Laaam;->c:I

    invoke-static {v7, v8, v1, v6}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_walnut_option_set(JLcom/google/googlex/gcam/ShotParams;I)V"""

    walnut_opt_repl = """    iget-wide v7, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    iget v6, v6, Laaam;->c:I

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterWalnutOption(I)I

    move-result v6

    invoke-static {v7, v8, v1, v6}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_walnut_option_set(JLcom/google/googlex/gcam/ShotParams;I)V"""

    chess_force_target = """    iget-wide v6, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v6, v7, v1, v3}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_force_chess_set(JLcom/google/googlex/gcam/ShotParams;Z)V"""

    chess_force_repl = """    iget-wide v6, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterChessEnabled(Z)Z

    move-result v3

    invoke-static {v6, v7, v1, v3}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_force_chess_set(JLcom/google/googlex/gcam/ShotParams;Z)V"""

    edamame_target = """    iget-wide v6, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v6, v7, v1, v3}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_bento_edamame_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    iget-wide v6, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v6, v7, v1, v5}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_bento_edamame_force_apply_set(JLcom/google/googlex/gcam/ShotParams;Z)V"""

    edamame_repl = """    iget-wide v6, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterEdamameEnabled(Z)Z

    move-result v3

    invoke-static {v6, v7, v1, v3}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_bento_edamame_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    iget-wide v6, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v5}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterEdamameEnabled(Z)Z

    move-result v5

    invoke-static {v6, v7, v1, v5}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_bento_edamame_force_apply_set(JLcom/google/googlex/gcam/ShotParams;Z)V"""

    almond_target = """    iget-wide v6, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v6, v7, v1, v3}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_almond_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    iget-wide v6, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v6, v7, v1, v5}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_almond_force_apply_limited_by_times_set(JLcom/google/googlex/gcam/ShotParams;Z)V"""

    almond_repl = """    iget-wide v6, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterAlmondEnabled(Z)Z

    move-result v3

    invoke-static {v6, v7, v1, v3}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_almond_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    iget-wide v6, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v5}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterAlmondEnabled(Z)Z

    move-result v5

    invoke-static {v6, v7, v1, v5}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_almond_force_apply_limited_by_times_set(JLcom/google/googlex/gcam/ShotParams;Z)V"""

    mochi_target = """    iget-wide v6, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v6, v7, v1, v3}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_mochi_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    iget-wide v6, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v6, v7, v1, v5}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_mochi_force_apply_set(JLcom/google/googlex/gcam/ShotParams;Z)V"""

    mochi_repl = """    iget-wide v6, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterMochiEnabled(Z)Z

    move-result v3

    invoke-static {v6, v7, v1, v3}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_mochi_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    iget-wide v6, v1, Lcom/google/googlex/gcam/ShotParams;->a:J

    invoke-static {v5}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterMochiEnabled(Z)Z

    move-result v5

    invoke-static {v6, v7, v1, v5}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_mochi_force_apply_set(JLcom/google/googlex/gcam/ShotParams;Z)V"""

    modified = False
    if walnut_target in content:
        content = content.replace(walnut_target, walnut_repl, 1)
        modified = True
        print("    [+] pyp.smali: Walnut ML denoiser hooked to TomteInitHelper.")
    elif "TomteInitHelper;->filterWalnutEnabled" in content:
        print("    [+] pyp.smali: Walnut ML denoiser already hooked.")

    if walnut_opt_target in content:
        content = content.replace(walnut_opt_target, walnut_opt_repl, 1)
        modified = True
        print("    [+] pyp.smali: Walnut option hooked to TomteInitHelper.")
    elif "TomteInitHelper;->filterWalnutOption" in content:
        print("    [+] pyp.smali: Walnut option already hooked.")

    if chess_force_target in content:
        content = content.replace(chess_force_target, chess_force_repl, 1)
        modified = True
        print("    [+] pyp.smali: Force Chess denoiser hooked to TomteInitHelper.")
    elif "TomteInitHelper;->filterChessEnabled" in content:
        print("    [+] pyp.smali: Force Chess denoiser already hooked.")

    if edamame_target in content:
        content = content.replace(edamame_target, edamame_repl, 1)
        modified = True
        print("    [+] pyp.smali: Bento Edamame hooked to TomteInitHelper.")
    elif "TomteInitHelper;->filterEdamameEnabled" in content:
        print("    [+] pyp.smali: Bento Edamame already hooked.")

    if almond_target in content:
        content = content.replace(almond_target, almond_repl, 1)
        modified = True
        print("    [+] pyp.smali: Almond texture filter hooked to TomteInitHelper.")
    elif "TomteInitHelper;->filterAlmondEnabled" in content:
        print("    [+] pyp.smali: Almond texture filter already hooked.")

    if mochi_target in content:
        content = content.replace(mochi_target, mochi_repl, 1)
        modified = True
        print("    [+] pyp.smali: Mochi filter hooked to TomteInitHelper.")
    elif "TomteInitHelper;->filterMochiEnabled" in content:
        print("    [+] pyp.smali: Mochi filter already hooked.")

    dng_target = """    const/4 v4, 0x1

    invoke-static {v2, v3, v1, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_compress_merged_dng_set(JLcom/google/googlex/gcam/ShotParams;Z)V"""

    dng_repl = """    const/4 v4, 0x1

    invoke-static {v4}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterCompressDng(Z)Z

    move-result v4

    invoke-static {v2, v3, v1, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_compress_merged_dng_set(JLcom/google/googlex/gcam/ShotParams;Z)V"""

    if dng_target in content:
        content = content.replace(dng_target, dng_repl, 1)
        modified = True
        print("    [+] pyp.smali: ShotParams compress_merged_dng hooked to TomteInitHelper.")
    elif "TomteInitHelper;->filterCompressDng" in content:
        print("    [+] pyp.smali: ShotParams compress_merged_dng already hooked.")

    if modified:
        with open(pyp_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] pyp.smali patched successfully.")

def patch_rdb_smali():
    print("[*] Patching rdb.smali (Enforce stock 12MP resolution downgrade)...")
    rdb_path = os.path.join(APKTOOL_DIR, "smali", "rdb.smali")
    if not os.path.exists(rdb_path):
        print("    [!] Warning: rdb.smali not found.")
        return
    with open(rdb_path, "r", encoding="utf-8") as f:
        content = f.read()

    stock_c = """.method public static C(Lusf;Lppk;)V
    .locals 1

    sget-object v0, Lppp;->ax:Lppp;

    invoke-interface {p0, v0}, Lusf;->a(Ljava/lang/Object;)V

    const/4 p0, 0x0

    sget-object v0, Lpph;->m:Lpph;

    invoke-interface {p1, p0, v0}, Lppk;->q(ZLpph;)V

    return-void
.end method"""

    # Gated C: on Pro devices, do not force reset to 12MP
    target_c = """.method public static C(Lusf;Lppk;)V
    .locals 1

    sget-object v0, Lppp;->ax:Lppp;

    invoke-interface {p0, v0}, Lusf;->a(Ljava/lang/Object;)V

    const/4 p0, 0x0

    sget-object v0, Lpph;->m:Lpph;

    invoke-interface {p1, p0, v0}, Lppk;->q(ZLpph;)V

    return-void
.end method"""

    nop_c = """.method public static C(Lusf;Lppk;)V
    .locals 0

    return-void
.end method"""

    repl_c = """.method public static C(Lusf;Lppk;)V
    .locals 1

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isProDevice()Z

    move-result v0

    if-eqz v0, :cond_non_pro

    return-void

    :cond_non_pro
    sget-object v0, Lppp;->ax:Lppp;

    invoke-interface {p0, v0}, Lusf;->a(Ljava/lang/Object;)V

    const/4 p0, 0x0

    sget-object v0, Lpph;->m:Lpph;

    invoke-interface {p1, p0, v0}, Lppk;->q(ZLpph;)V

    return-void
.end method"""

    if target_c in content:
        content = content.replace(target_c, repl_c)
    elif nop_c in content:
        content = content.replace(nop_c, repl_c)

    target_d = """.method public static D(ZLusf;Lppk;Lnhz;Lyia;)V
    .locals 1

    if-nez p0, :cond_0

    invoke-interface {p1}, Lusf;->d()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lppp;

    sget-object v0, Lppp;->ay:Lppp;

    invoke-virtual {p0, v0}, Lppp;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p1, p2}, Lrdb;->C(Lusf;Lppk;)V

    check-cast p4, Lyig;

    iget-object p0, p4, Lyig;->a:Ljava/lang/Object;

    check-cast p0, Lnib;

    invoke-virtual {p3, p0}, Lnhz;->a(Lnib;)Luww;

    :cond_0
    return-void
.end method"""

    nop_d = """.method public static D(ZLusf;Lppk;Lnhz;Lyia;)V
    .locals 0

    return-void
.end method"""

    repl_d = """.method public static D(ZLusf;Lppk;Lnhz;Lyia;)V
    .locals 1

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isProDevice()Z

    move-result v0

    if-eqz v0, :cond_non_pro

    return-void

    :cond_non_pro
    if-nez p0, :cond_0

    invoke-interface {p1}, Lusf;->d()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lppp;

    sget-object v0, Lppp;->ay:Lppp;

    invoke-virtual {p0, v0}, Lppp;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p1, p2}, Lrdb;->C(Lusf;Lppk;)V

    check-cast p4, Lyig;

    iget-object p0, p4, Lyig;->a:Ljava/lang/Object;

    check-cast p0, Lnib;

    invoke-virtual {p3, p0}, Lnhz;->a(Lnib;)Luww;

    :cond_0
    return-void
.end method"""

    if target_d in content:
        content = content.replace(target_d, repl_d)
    elif nop_d in content:
        content = content.replace(nop_d, repl_d)

    with open(rdb_path, "w", encoding="utf-8") as f:
        f.write(content)
    print("    [+] rdb.smali: C() and D() gated via isProDevice().")

def patch_ons_smali():
    print("[*] Patching ons.smali (50MP CAPTURE_RESOLUTION visibility based on Pro device)...")
    ons_path = os.path.join(APKTOOL_DIR, "smali", "ons.smali")
    if not os.path.exists(ons_path):
        print("    [!] Warning: ons.smali not found.")
        return
    with open(ons_path, "r", encoding="utf-8") as f:
        content = f.read()

    target = """    iget-object p0, p0, Looa;->j:Lppk;

    const/4 v0, 0x1

    sget-object v1, Lpph;->m:Lpph;

    invoke-interface {p0, v0, v1}, Lppk;->q(ZLpph;)V"""

    target_v0 = """    iget-object p0, p0, Looa;->j:Lppk;

    const/4 v0, 0x0

    sget-object v1, Lpph;->m:Lpph;

    invoke-interface {p0, v0, v1}, Lppk;->q(ZLpph;)V"""

    repl = """    iget-object p0, p0, Looa;->j:Lppk;

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isProDevice()Z

    move-result v0

    sget-object v1, Lpph;->m:Lpph;

    invoke-interface {p0, v0, v1}, Lppk;->q(ZLpph;)V"""

    if repl in content:
        print("    [+] ons.smali: already uses isProDevice().")
    elif target in content:
        content = content.replace(target, repl)
        with open(ons_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] ons.smali: e() patched to use isProDevice() for CAPTURE_RESOLUTION.")
    elif target_v0 in content:
        content = content.replace(target_v0, repl)
        with open(ons_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] ons.smali: e() patched from v0=0 to isProDevice().")

def patch_moo_smali():
    print("[*] Patching moo.smali (Resolution 12MP/50MP row shown on Pro devices, hidden on non-Pro)...")
    moo_path = os.path.join(APKTOOL_DIR, "smali", "moo.smali")
    if not os.path.exists(moo_path):
        print("    [!] Warning: moo.smali not found.")
        return
    with open(moo_path, "r", encoding="utf-8") as f:
        content = f.read()

    target_stock = """    if-nez v8, :cond_0

    sget-object v0, Lyuq;->a:Lyuq;

    goto/16 :goto_0

    :cond_0"""

    target_patched = """    sget-object v0, Lyuq;->a:Lyuq;

    goto/16 :goto_0

    :cond_0"""

    repl = """    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isProDevice()Z

    move-result v8

    if-nez v8, :cond_0

    sget-object v0, Lyuq;->a:Lyuq;

    goto/16 :goto_0

    :cond_0"""

    if repl in content:
        print("    [+] moo.smali: Resolution row already uses isProDevice().")
    elif target_stock in content:
        content = content.replace(target_stock, repl, 1)
        with open(moo_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] moo.smali: Resolution row conditionally gated via isProDevice().")
    elif target_patched in content:
        content = content.replace(target_patched, repl, 1)
        with open(moo_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] moo.smali: Resolution row restored for Pro devices via isProDevice().")
    else:
        print("    [!] Warning: moo.smali target not found.")

def patch_high_resolution_metadata():
    print("[*] Patching 50MP High Resolution XMP and MediaProvider metadata...")

    # 1. Clean up / revert any erroneous pck->g(Z) overrides (pck->g controls LONG_SHOT video!)
    revert_g_targets = [
        (os.path.join(APKTOOL_DIR, "smali", "oms.smali"),
         "    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isHighResShot(Lomw;)Z\\n\\n    move-result v3\\n\\n    invoke-virtual {11, v3}, Lpck;->g(Z)V",
         "    iget-boolean v3, v0, Lomw;->e:Z\\n\\n    invoke-virtual {11, v3}, Lpck;->g(Z)V"),
        (os.path.join(APKTOOL_DIR, "smali_classes2", "omo.smali"),
         "    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isHighResShot(Lomw;)Z\\n\\n    move-result v2\\n\\n    invoke-virtual {6, v2}, Lpck;->g(Z)V",
         "    iget-boolean v2, v0, Lomw;->e:Z\\n\\n    invoke-virtual {6, v2}, Lpck;->g(Z)V"),
        (os.path.join(APKTOOL_DIR, "smali_classes2", "oml.smali"),
         "    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isHighResShot(Lomw;)Z\\n\\n    move-result v6\\n\\n    invoke-virtual {4, v6}, Lpck;->g(Z)V",
         "    iget-boolean v6, v0, Lomw;->e:Z\\n\\n    invoke-virtual {4, v6}, Lpck;->g(Z)V"),
    ]
    for smali_path, bad_str, good_str in revert_g_targets:
        if not os.path.exists(smali_path):
            continue
        with open(smali_path, "r", encoding="utf-8") as f:
            c = f.read()
        bad = bad_str.replace("\\n", "\n")
        good = good_str.replace("\\n", "\n")
        if bad in c:
            c = c.replace(bad, good, 1)
            with open(smali_path, "w", encoding="utf-8") as f:
                f.write(c)
            print(f"    [+] {os.path.basename(smali_path)}: restored pck->g(Z) to omw->e (reverted video trigger).")

    # 1b. Capture session high-res shot flag (pck->f(Z) controls HI_RES / pcl.k) in oms.smali & oml.smali
    session_f_targets = [
        (os.path.join(APKTOOL_DIR, "smali", "oms.smali"),
         "    iget-object v3, v1, Loms;->F:Lurt;\\n\\n    invoke-interface {v3}, Lurt;->d()Ljava/lang/Object;\\n\\n    move-result-object v3\\n\\n    check-cast v3, Ljava/lang/Boolean;\\n\\n    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z\\n\\n    move-result v3\\n\\n    invoke-virtual {11, v3}, Lpck;->f(Z)V",
         "    iget-object v3, v1, Loms;->F:Lurt;\\n\\n    invoke-interface {v3}, Lurt;->d()Ljava/lang/Object;\\n\\n    move-result-object v3\\n\\n    check-cast v3, Ljava/lang/Boolean;\\n\\n    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z\\n\\n    move-result v3\\n\\n    if-nez v3, :cond_f_hi_res\\n\\n    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isHighResShot(Lomw;)Z\\n\\n    move-result v3\\n\\n    :cond_f_hi_res\\n    invoke-virtual {11, v3}, Lpck;->f(Z)V"),
        (os.path.join(APKTOOL_DIR, "smali_classes2", "oml.smali"),
         "    invoke-virtual {4, v2}, Lpck;->f(Z)V",
         "    if-nez v2, :cond_f_hi_res_oml\\n\\n    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isHighResShot(Lomw;)Z\\n\\n    move-result v2\\n\\n    :cond_f_hi_res_oml\\n    invoke-virtual {4, v2}, Lpck;->f(Z)V"),
    ]

    for smali_path, target, repl in session_f_targets:
        if not os.path.exists(smali_path):
            continue
        with open(smali_path, "r", encoding="utf-8") as f:
            c = f.read()
        target_str = target.replace("\\n", "\n")
        repl_str = repl.replace("\\n", "\n")
        if repl_str in c:
            print(f"    [+] {os.path.basename(smali_path)}: already patched pck->f(Z) for isHighResShot.")
        elif target_str in c:
            c = c.replace(target_str, repl_str, 1)
            with open(smali_path, "w", encoding="utf-8") as f:
                f.write(c)
            print(f"    [+] {os.path.basename(smali_path)}: patched pck->f(Z) for isHighResShot.")
        else:
            print(f"    [!] Warning: {os.path.basename(smali_path)} f(Z) target not found.")

    # 1c. Photo capture session Night Sight & High-Res routing (createPhotoCaptureSession) in oms.smali
    oms_path = os.path.join(APKTOOL_DIR, "smali", "oms.smali")
    if os.path.exists(oms_path):
        with open(oms_path, "r", encoding="utf-8") as f:
            oms_content = f.read()
        if "createPhotoCaptureSession" in oms_content:
            print("    [+] oms.smali: already patched for createPhotoCaptureSession.")
        else:
            target_oms_session = (
                "    :cond_12\n"
                "    iget-boolean v4, v7, Lpcl;->k:Z\n\n"
                "    if-eqz v4, :cond_13\n\n"
                "    iget-object v3, v1, Loms;->x:Lrbu;\n\n"
                "    invoke-virtual {v3, v12, v13, v15}, Lrbu;->c(JZ)Lrbs;\n\n"
                "    move-result-object v3\n\n"
                "    goto :goto_4\n\n"
                "    :cond_13"
            )
            repl_oms_session = (
                "    :cond_12\n"
                "    invoke-static {v7}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isAutoNightOrHiRes(Ljava/lang/Object;)Z\n\n"
                "    move-result v4\n\n"
                "    if-eqz v4, :cond_13\n\n"
                "    iget-object v3, v1, Loms;->x:Lrbu;\n\n"
                "    invoke-static {v3, v12, v13, v7, v15}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->createPhotoCaptureSession(Lrbu;JLjava/lang/Object;Z)Lrbs;\n\n"
                "    move-result-object v3\n\n"
                "    goto :goto_4\n\n"
                "    :cond_13"
            )
            if target_oms_session in oms_content:
                oms_content = oms_content.replace(target_oms_session, repl_oms_session, 1)
                with open(oms_path, "w", encoding="utf-8") as f:
                    f.write(oms_content)
                print("    [+] oms.smali: patched for createPhotoCaptureSession.")
            else:
                import re
                m = re.search(r'(:cond_12\s+iget-boolean\s+\w+,\s+\w+,\s+Lpcl;->k:Z[\s\S]*?:cond_13)', oms_content)
                if m:
                    oms_content = oms_content[:m.start()] + repl_oms_session + oms_content[m.end():]
                    with open(oms_path, "w", encoding="utf-8") as f:
                        f.write(oms_content)
                    print("    [+] oms.smali: regex patched for createPhotoCaptureSession.")
                else:
                    print("    [!] Warning: oms.smali capture session target not found.")

    # 2. rae.smali (JPEG saver metadata and XMP tag injection)
    rae_path = os.path.join(APKTOOL_DIR, "smali_classes2", "rae.smali")
    if os.path.exists(rae_path):
        with open(rae_path, "r", encoding="utf-8") as f:
            content = f.read()

        target_rae_a = "    iget-object v1, p1, Lrbq;->c:Lmhb;\\n\\n    invoke-virtual {v1}, Lmhb;->d()Ljava/lang/String;".replace("\\n", "\n")
        repl_rae_a = "    iget-object v1, p1, Lrbq;->c:Lmhb;\\n\\n    iget v2, p0, Lrae;->a:I\\n\\n    iget v3, p0, Lrae;->b:I\\n\\n    invoke-static {v1, v2, v3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getEffectiveSpecialType(Lmhb;II)Lmhb;\\n\\n    move-result-object v1\\n\\n    invoke-virtual {v1}, Lmhb;->d()Ljava/lang/String;".replace("\\n", "\n")

        target_rae_b = ".method public final b(Lyia;Lyia;ZLjava/lang/String;Ljava/io/OutputStream;)V\\n    .locals 19\\n\\n    move-object/from16 v1, p0\\n\\n    iget-object v0, v1, Lrae;->k:Lcom/google/android/libraries/camera/exif/ExifInterface;".replace("\\n", "\n")
        repl_rae_b = ".method public final b(Lyia;Lyia;ZLjava/lang/String;Ljava/io/OutputStream;)V\\n    .locals 19\\n\\n    move-object/from16 v1, p0\\n\\n    iget v0, v1, Lrae;->a:I\\n\\n    iget v2, v1, Lrae;->b:I\\n\\n    move-object/from16 v3, p4\\n\\n    invoke-static {v3, v0, v2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getEffectiveSpecialTypeId(Ljava/lang/String;II)Ljava/lang/String;\\n\\n    move-result-object p4\\n\\n    iget-object v0, v1, Lrae;->k:Lcom/google/android/libraries/camera/exif/ExifInterface;".replace("\\n", "\n")

        rae_changed = False
        if repl_rae_a in content:
            print("    [+] rae.smali: method a already patched for getEffectiveSpecialType.")
        elif target_rae_a in content:
            content = content.replace(target_rae_a, repl_rae_a, 1)
            rae_changed = True
            print("    [+] rae.smali: method a patched for getEffectiveSpecialType.")

        if repl_rae_b in content:
            print("    [+] rae.smali: method b already patched for getEffectiveSpecialTypeId.")
        elif target_rae_b in content:
            content = content.replace(target_rae_b, repl_rae_b, 1)
            rae_changed = True
            print("    [+] rae.smali: method b patched for getEffectiveSpecialTypeId.")

        if rae_changed:
            with open(rae_path, "w", encoding="utf-8") as f:
                f.write(content)

    # 3. mww.smali (Post-processing saver SpecialType injection)
    mww_path = os.path.join(APKTOOL_DIR, "smali_classes2", "mww.smali")
    if os.path.exists(mww_path):
        with open(mww_path, "r", encoding="utf-8") as f:
            content = f.read()
        target_mww = "    iget-object v3, v2, Lrbq;->c:Lmhb;\n\n    invoke-virtual {v3}, Lmhb;->d()Ljava/lang/String;"
        old_repl_mww = "    iget-object v3, v2, Lrbq;->c:Lmhb;\n\n    move-object/from16 v1, v16\n\n    iget v5, v1, Lrae;->a:I\n\n    iget v1, v1, Lrae;->b:I\n\n    invoke-static {v3, v5, v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getEffectiveSpecialType(Lmhb;II)Lmhb;\n\n    move-result-object v3\n\n    invoke-virtual {v3}, Lmhb;->d()Ljava/lang/String;"
        repl_mww = "    iget-object v3, v2, Lrbq;->c:Lmhb;\n\n    move-object/from16 v6, v16\n\n    iget v5, v6, Lrae;->a:I\n\n    iget v7, v6, Lrae;->b:I\n\n    invoke-static {v3, v5, v7}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getEffectiveSpecialType(Lmhb;II)Lmhb;\n\n    move-result-object v3\n\n    invoke-virtual {v3}, Lmhb;->d()Ljava/lang/String;"
        if repl_mww in content:
            print("    [+] mww.smali: already patched for getEffectiveSpecialType (using scratch registers v6/v7).")
        elif old_repl_mww in content:
            content = content.replace(old_repl_mww, repl_mww, 1)
            with open(mww_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] mww.smali: updated getEffectiveSpecialType to use scratch registers v6/v7.")
        elif target_mww in content:
            content = content.replace(target_mww, repl_mww, 1)
            with open(mww_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] mww.smali: patched for getEffectiveSpecialType (using scratch registers v6/v7).")

    # 4. mtf.smali (Post-processing finisher MediaProvider special_type_id update)
    mtf_path = os.path.join(APKTOOL_DIR, "smali", "mtf.smali")
    if os.path.exists(mtf_path):
        with open(mtf_path, "r", encoding="utf-8") as f:
            content = f.read()
        target_mtf = "    invoke-interface {v1}, Lmwp;->c()Z\\n\\n    move-result v1\\n\\n    if-eqz v1, :cond_2".replace("\\n", "\n")
        repl_mtf = "    invoke-interface {v1}, Lmwp;->c()Z\\n\\n    move-result v1\\n\\n    invoke-static {v1, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isHighResolutionFinisher(ZLjava/lang/Object;)Z\\n\\n    move-result v1\\n\\n    if-eqz v1, :cond_2".replace("\\n", "\n")
        if repl_mtf in content:
            print("    [+] mtf.smali: already patched for isHighResolutionFinisher.")
        elif target_mtf in content:
            content = content.replace(target_mtf, repl_mtf, 1)
            with open(mtf_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] mtf.smali: patched for isHighResolutionFinisher.")

    # 5. ocw.smali (Primary JPEG serialization stream SpecialTypeID XMP injection)
    ocw_path = os.path.join(APKTOOL_DIR, "smali", "ocw.smali")
    if os.path.exists(ocw_path):
        with open(ocw_path, "r", encoding="utf-8") as f:
            content = f.read()
        target_ocw = "    :cond_6\n    :goto_3\n    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z"
        repl_ocw = "    :cond_6\n    :goto_3\n    invoke-static {p0, v6, v7}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->injectSpecialTypeToXmp([BLgyn;Ljava/util/concurrent/atomic/AtomicBoolean;)V\n\n    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z"
        if repl_ocw in content:
            print("    [+] ocw.smali: already patched for injectSpecialTypeToXmp.")
        elif target_ocw in content:
            content = content.replace(target_ocw, repl_ocw, 1)
            with open(ocw_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] ocw.smali: patched for injectSpecialTypeToXmp.")

    # 6. qui.smali (Ultra HDR Gainmap packaging stream SpecialTypeID XMP injection)
    qui_path = os.path.join(APKTOOL_DIR, "smali", "qui.smali")
    if os.path.exists(qui_path):
        with open(qui_path, "r", encoding="utf-8") as f:
            content = f.read()
        target_qui = "    check-cast p0, [B\n\n    invoke-static {p0, p4, p1, p2}, Lvoc;->p([BLjava/io/OutputStream;Lgyn;Lgyn;)V"
        repl_qui = "    check-cast p0, [B\n\n    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->injectSpecialTypeToXmpDirect([BLgyn;)V\n\n    invoke-static {p0, p4, p1, p2}, Lvoc;->p([BLjava/io/OutputStream;Lgyn;Lgyn;)V"
        if repl_qui in content:
            print("    [+] qui.smali: already patched for injectSpecialTypeToXmpDirect.")
        elif target_qui in content:
            content = content.replace(target_qui, repl_qui, 1)
            with open(qui_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] qui.smali: patched for injectSpecialTypeToXmpDirect.")

    # 7. fp.smali (GFileMetadata / SpecialType saver injection)
    fp_path = os.path.join(APKTOOL_DIR, "smali", "fp.smali")
    if os.path.exists(fp_path):
        with open(fp_path, "r", encoding="utf-8") as f:
            content = f.read()
        target_fp = "    iget-object v0, v3, Lrbq;->c:Lmhb;\n\n    invoke-virtual {v0}, Lmhb;->d()Ljava/lang/String;"
        repl_fp = "    iget-object v0, v3, Lrbq;->c:Lmhb;\n\n    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getEffectiveSpecialTypeForJpegBytes(Lmhb;Ljava/lang/Object;)Lmhb;\n\n    move-result-object v0\n\n    invoke-virtual {v0}, Lmhb;->d()Ljava/lang/String;"
        if repl_fp in content:
            print("    [+] fp.smali: already patched for getEffectiveSpecialTypeForJpegBytes.")
        elif target_fp in content:
            content = content.replace(target_fp, repl_fp, 1)
            with open(fp_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] fp.smali: patched for getEffectiveSpecialTypeForJpegBytes.")

    # 8. mgx.smali (CameraContentProvider / SpecialTypesProvider media resolution)
    mgx_path = os.path.join(APKTOOL_DIR, "smali_classes2", "mgx.smali")
    if os.path.exists(mgx_path):
        with open(mgx_path, "r", encoding="utf-8") as f:
            content = f.read()
        target_mgx = "    invoke-virtual {p0, p1, p2}, Lmhi;->a(J)Lyia;\n\n    move-result-object p0"
        repl_mgx = "    invoke-virtual {p0, p1, p2}, Lmhi;->a(J)Lyia;\n\n    move-result-object p0\n\n    invoke-static {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->resolveSpecialTypeForMediaId(Lyia;J)Lyia;\n\n    move-result-object p0"
        if repl_mgx in content:
            print("    [+] mgx.smali: already patched for resolveSpecialTypeForMediaId.")
        elif target_mgx in content:
            content = content.replace(target_mgx, repl_mgx, 1)
            with open(mgx_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] mgx.smali: patched for resolveSpecialTypeForMediaId.")

    # 9. rbu.smali (Night Sight capture session hook to track timestamp & force NIGHT SpecialType)
    rbu_path = os.path.join(APKTOOL_DIR, "smali", "rbu.smali")
    if os.path.exists(rbu_path):
        with open(rbu_path, "r", encoding="utf-8") as f:
            content = f.read()
        target_rbu = """.method public final j(JZZ)Lrbs;
    .locals 2

    if-eqz p4, :cond_0

    sget-object p4, Lmhb;->p:Lmhb;"""
        repl_rbu = """.method public final j(JZZ)Lrbs;
    .locals 2

    invoke-static {p1, p2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onNightSightSession(J)V

    if-eqz p4, :cond_0

    sget-object p4, Lmhb;->f:Lmhb;"""
        if repl_rbu in content:
            print("    [+] rbu.smali: already patched for onNightSightSession.")
        elif target_rbu in content:
            content = content.replace(target_rbu, repl_rbu, 1)
            with open(rbu_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] rbu.smali: patched for onNightSightSession.")

def patch_poy_smali():
    print("[*] Patching poy.smali (Inject TomteProSettingsPanel in bottomsheet M(I))...")
    poy_path = os.path.join(APKTOOL_DIR, "smali", "poy.smali")
    if not os.path.exists(poy_path):
        print("    [!] Warning: poy.smali not found.")
        return
    with open(poy_path, "r", encoding="utf-8") as f:
        content = f.read()

    target = """.method public final M(I)V
    .locals 3

    iget-object v0, p0, Lpoy;->B:Lusf;"""
    replacement = """.method public final M(I)V
    .locals 3

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteProSettingsPanel;->injectProSettings(Ljava/lang/Object;)V

    iget-object v0, p0, Lpoy;->B:Lusf;"""

    if target in content and "invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteProSettingsPanel;->injectProSettings" not in content[:content.find(target) + 200]:
        content = content.replace(target, replacement)
        print("    [+] poy.smali patched M(I) with TomteProSettingsPanel.injectProSettings.")

    target_r = """.method public final r(I)V
    .locals 1

    iget-boolean v0, p0, Lpoy;->U:Z"""
    replacement_r = """.method public final r(I)V
    .locals 1

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteProSettingsPanel;->injectProSettings(Ljava/lang/Object;)V

    iget-boolean v0, p0, Lpoy;->U:Z"""

    if target_r in content:
        content = content.replace(target_r, replacement_r)
        print("    [+] poy.smali patched r(I) with TomteProSettingsPanel.injectProSettings.")

    with open(poy_path, "w", encoding="utf-8") as f:
        f.write(content)

def patch_pji_smali():
    print("[*] Patching pji.smali (Inject TomteProSettingsPanel at end of wire loop)...")
    pji_path = os.path.join(APKTOOL_DIR, "smali", "pji.smali")
    if not os.path.exists(pji_path):
        print("    [!] Warning: pji.smali not found.")
        return
    with open(pji_path, "r", encoding="utf-8") as f:
        content = f.read()

    target = """    :cond_6
    if-eqz v5, :cond_7"""
    replacement = """    :cond_6
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteProSettingsPanel;->injectProSettings(Ljava/lang/Object;)V

    if-eqz v5, :cond_7"""

    if "TomteProSettingsPanel;->injectProSettings" not in content:
        if target in content:
            content = content.replace(target, replacement)
            with open(pji_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] pji.smali patched with TomteProSettingsPanel.injectProSettings.")
        else:
            print("    [!] Warning: target not found in pji.smali")
    else:
        print("    [+] pji.smali already contains TomteProSettingsPanel.")

def patch_stock_raw_mode():
    # Preserved as clean no-op: RAW mode output is managed natively or via TomteProSettingsPanel
    pass

def patch_autobahn_viewpager():
    print("[*] Patching AutobahnViewPager.smali (onMeasure height expansion)...")
    tab_xml_path = os.path.join(APKTOOL_DIR, "res", "layout", "options_bottomsheet_tab.xml")
    if os.path.exists(tab_xml_path):
        with open(tab_xml_path, "r", encoding="utf-8") as f:
            tab_content = f.read()
        if 'android:layout_marginBottom="48.0dp"' in tab_content:
            tab_content = tab_content.replace('android:layout_marginBottom="48.0dp"', 'android:layout_marginBottom="0.0dp"')
            with open(tab_xml_path, "w", encoding="utf-8") as f:
                f.write(tab_content)
            print("    [+] options_bottomsheet_tab.xml: removed 48dp bottom margin on AutobahnViewPager.")

    vp_path = os.path.join(APKTOOL_DIR, "smali", "com", "google", "android", "apps", "camera", "optionsbar", "view", "AutobahnViewPager.smali")
    if not os.path.exists(vp_path):
        print("    [!] Warning: AutobahnViewPager.smali not found.")
        return
    with open(vp_path, "r", encoding="utf-8") as f:
        vp_content = f.read()

    repl_loop = """    :goto_0
    invoke-virtual {p0}, Lcom/google/android/apps/camera/optionsbar/view/AutobahnViewPager;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_1

    invoke-virtual {p0, v0}, Lcom/google/android/apps/camera/optionsbar/view/AutobahnViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Landroid/view/View;->measure(II)V

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0"""

    if repl_loop in vp_content:
        print("    [+] AutobahnViewPager.smali: already patched with Math.max.")
        return

    orig_pattern = re.compile(r'    :goto_0\s+invoke-virtual \{p0\}, Lcom/google/android/apps/camera/optionsbar/view/AutobahnViewPager;->getChildCount\(\)I.*?goto :goto_0', re.DOTALL)
    if orig_pattern.search(vp_content):
        vp_content = orig_pattern.sub(repl_loop, vp_content, count=1)
        with open(vp_path, "w", encoding="utf-8") as f:
            f.write(vp_content)
        print("    [+] AutobahnViewPager.smali: patched onMeasure to use Math.max height.")
    else:
        print("    [!] Warning: Could not match onMeasure loop in AutobahnViewPager.smali.")

def patch_qfr_smali():
    print("[*] Patching qfr.smali (Gouda TPU configuration, was pvz)...")
    qfr_path = os.path.join(APKTOOL_DIR, "smali", "qfr.smali")
    if not os.path.exists(qfr_path):
        print("    [!] Warning: qfr.smali not found.")
        return
    with open(qfr_path, "r", encoding="utf-8") as f:
        content = f.read()

    target_tpu = """    sget-object v0, Lkrg;->aj:Lkps;

    invoke-virtual {p1, v0}, Lksf;->q(Lkps;)Z

    move-result v0

    iput-boolean v0, p0, Lqfr;->n:Z

    sget-object v0, Lkrg;->ak:Lkps;

    invoke-virtual {p1, v0}, Lksf;->q(Lkps;)Z

    move-result v0

    iput-boolean v0, p0, Lqfr;->o:Z

    sget-object v0, Lkrg;->am:Lkps;

    invoke-virtual {p1, v0}, Lksf;->q(Lkps;)Z

    move-result v0

    iput-boolean v0, p0, Lqfr;->p:Z

    sget-object v0, Lkrg;->al:Lkps;

    invoke-virtual {p1, v0}, Lksf;->q(Lkps;)Z

    move-result v0

    iput-boolean v0, p0, Lqfr;->q:Z

    sget-object v0, Lkrg;->ar:Lkps;

    invoke-virtual {p1, v0}, Lksf;->q(Lkps;)Z

    move-result v0

    iput-boolean v0, p0, Lqfr;->r:Z"""

    repl_tpu = """    const/4 v0, 0x0

    iput-boolean v0, p0, Lqfr;->n:Z

    iput-boolean v0, p0, Lqfr;->o:Z

    iput-boolean v0, p0, Lqfr;->p:Z

    iput-boolean v0, p0, Lqfr;->q:Z

    iput-boolean v0, p0, Lqfr;->r:Z"""

    if target_tpu in content:
        content = content.replace(target_tpu, repl_tpu, 1)
        print("    [+] qfr.smali: Disabled TPU flags (n, o, p, q, r = false).")
    elif "const/4 v0, 0x0\n\n    iput-boolean v0, p0, Lqfr;->n:Z" in content:
        print("    [+] qfr.smali: TPU flags already disabled.")
    else:
        print("    [!] Warning: qfr.smali TPU target block not found.")

    # In qfr.e(Z)Z: Force return false (0) for Gouda TPU delegate
    target_e = """.method public final e(Z)Z
    .locals 0

    if-eqz p1, :cond_0

    iget-boolean p0, p0, Lqfr;->g:Z

    return p0

    :cond_0
    iget-boolean p0, p0, Lqfr;->f:Z

    return p0
.end method"""

    repl_e = """.method public final e(Z)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method"""

    if target_e in content:
        content = content.replace(target_e, repl_e, 1)
        print("    [+] qfr.smali: Forced e(Z)Z to return false (0).")
    elif repl_e in content:
        print("    [+] qfr.smali: e(Z)Z already returns false (0).")

    with open(qfr_path, "w", encoding="utf-8") as f:
        f.write(content)


def patch_qfz_smali():
    print("[*] Patching qfz.smali (Portrait monocular depth loader, was pwh)...")
    qfz_path = os.path.join(APKTOOL_DIR, "smali_classes2", "qfz.smali")
    if not os.path.exists(qfz_path):
        print("    [!] Warning: qfz.smali not found.")
        return
    with open(qfz_path, "r", encoding="utf-8") as f:
        content = f.read()

    target_mono = """    if-eqz v14, :cond_2

    :try_start_3
    invoke-virtual {v5}, Lvhe;->m()Lvhd;

    move-result-object v14

    move-object/from16 v16, v5

    sget-object v5, Lvhd;->a:Lvhd;

    invoke-virtual {v14, v5}, Lvhd;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    sget-object v5, Lkrg;->u:Lkps;

    invoke-virtual {v13, v5}, Lksf;->h(Lkps;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lxum;->ag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_2
    move-object/from16 v16, v5

    :cond_3
    const-string v5, \"\""""

    repl_mono = """    move-object/from16 v16, v5

    :try_start_3
    sget-object v5, Lkrg;->u:Lkps;

    invoke-virtual {v13, v5}, Lksf;->h(Lkps;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lxum;->ag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5"""

    if target_mono in content:
        content = content.replace(target_mono, repl_mono, 1)
        print("    [+] qfz.smali: Monocular depth model loading enabled for all cameras.")
    elif "sget-object v5, Lkrg;->u:Lkps;\n\n    invoke-virtual {v13, v5}, Lksf;->h(Lkps;)Ljava/lang/String;" in content:
        print("    [+] qfz.smali: Monocular model loading already enabled.")
    else:
        print("    [!] Warning: qfz.smali monocular target block not found.")

    # Bypass depth_postprocessor_model_set (goto :cond_16) to prevent Invalid fd: -1 Gouda aborts
    target_post = """    :goto_c
    if-eqz v5, :cond_16"""
    repl_post = """    :goto_c
    goto :cond_16

    if-eqz v5, :cond_16"""
    if target_post in content:
        content = content.replace(target_post, repl_post, 1)
        print("    [+] qfz.smali: Bypassed depth_postprocessor_model_set (goto :cond_16) to prevent Invalid fd: -1.")
    elif "goto :cond_16\n\n    if-eqz v5, :cond_16" in content:
        print("    [+] qfz.smali: depth_postprocessor_model_set already bypassed.")
    else:
        target_post_alt = """    :goto_b
    if-eqz v5, :cond_14"""
        repl_post_alt = """    :goto_b
    goto :cond_14

    if-eqz v5, :cond_14"""
        if target_post_alt in content:
            content = content.replace(target_post_alt, repl_post_alt, 1)
            print("    [+] qfz.smali: Bypassed depth_postprocessor_model_set (goto :cond_14).")
        elif "goto :cond_14\n\n    if-eqz v5, :cond_14" in content:
            print("    [+] qfz.smali: depth_postprocessor_model_set already bypassed.")
        else:
            print("    [!] Warning: qfz.smali depth_postprocessor target block not found.")

    with open(qfz_path, "w", encoding="utf-8") as f:
        f.write(content)


def patch_qge_smali():
    print("[*] Patching qge.smali (PortraitRequest dispatch, was pwm)...")
    qge_path = os.path.join(APKTOOL_DIR, "smali_classes2", "qge.smali")
    if not os.path.exists(qge_path):
        print("    [!] Warning: qge.smali not found.")
        return
    with open(qge_path, "r", encoding="utf-8") as f:
        content = f.read()

    start_marker = "    if-eqz v6, :cond_3"
    end_marker = "    :goto_2"

    idx1 = content.find(start_marker)
    idx2 = content.find(end_marker)

    if idx1 != -1 and idx2 != -1 and idx1 < idx2:
        repl_dispatch = """    sget-object v6, Lzzd;->e:Lzzd;

    invoke-virtual {v4, v6}, Lcom/google/googlex/gcam/PortraitRequest;->d(Lzzd;)V

"""
        content = content[:idx1] + repl_dispatch + content[idx2:]
        print("    [+] qge.smali: Dispatched kMonocular depth for all portrait captures.")
    elif "sget-object v6, Lzzd;->e:Lzzd;\n\n    invoke-virtual {v4, v6}, Lcom/google/googlex/gcam/PortraitRequest;->d(Lzzd;)V\n\n    :goto_2" in content:
        print("    [+] qge.smali: kMonocular depth dispatch already active.")
    else:
        print("    [!] Warning: qge.smali dispatch target block not found.")

    # Force apply_portrait_matting_set = true for both front and rear captures
    target_matting = """    :cond_11
    :goto_7
    const/4 v6, 0x1

    goto :goto_8

    :cond_12
    const/4 v6, 0x0"""

    repl_matting = """    :cond_11
    :goto_7
    :cond_12
    const/4 v6, 0x1"""

    if target_matting in content:
        content = content.replace(target_matting, repl_matting, 1)
        print("    [+] qge.smali: Forced apply_portrait_matting_set = true for all cameras.")
    elif ":cond_12\n    const/4 v6, 0x1" in content or "PortraitRequest_apply_portrait_matting_set" in content:
        print("    [+] qge.smali: Matting already forced to true.")
    else:
        print("    [!] Warning: qge.smali matting target block not found.")

    # Enable Lancet upscaler (enable_lancet_upscaler_set = true) for AI super-resolution detail
    target_lancet = """    iget-boolean v6, v8, Lqfr;->A:Z

    iget-wide v10, v4, Lcom/google/googlex/gcam/PortraitRequest;->a:J

    invoke-static {v10, v11, v4, v6}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_enable_lancet_upscaler_set(JLcom/google/googlex/gcam/PortraitRequest;Z)V"""

    repl_lancet = """    const/4 v6, 0x1

    iget-wide v10, v4, Lcom/google/googlex/gcam/PortraitRequest;->a:J

    invoke-static {v10, v11, v4, v6}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_enable_lancet_upscaler_set(JLcom/google/googlex/gcam/PortraitRequest;Z)V"""

    target_lancet_disabled = """    const/4 v6, 0x0

    iget-wide v10, v4, Lcom/google/googlex/gcam/PortraitRequest;->a:J

    invoke-static {v10, v11, v4, v6}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_enable_lancet_upscaler_set(JLcom/google/googlex/gcam/PortraitRequest;Z)V"""

    if target_lancet in content:
        content = content.replace(target_lancet, repl_lancet, 1)
        print("    [+] qge.smali: Enabled TPU Lancet upscaler.")
    elif target_lancet_disabled in content:
        content = content.replace(target_lancet_disabled, repl_lancet, 1)
        print("    [+] qge.smali: Enabled TPU Lancet upscaler (updated).")
    elif "const/4 v6, 0x1\n\n    iget-wide v10, v4, Lcom/google/googlex/gcam/PortraitRequest;->a:J\n\n    invoke-static {v10, v11, v4, v6}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_enable_lancet_upscaler_set" in content:
        print("    [+] qge.smali: Lancet upscaler already enabled.")
    else:
        print("    [!] Warning: qge.smali lancet target block not found.")

    # Force use_opencl_depth_set = false to prevent Mali GPU OpenCL PowerHAL 5-second binder hang
    target_opencl = """    sget-object v6, Lkrg;->R:Lkps;

    invoke-virtual {v5, v6}, Lksf;->q(Lkps;)Z

    move-result v6

    iget-wide v11, v4, Lcom/google/googlex/gcam/PortraitRequest;->a:J

    invoke-static {v11, v12, v4, v6}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_use_opencl_depth_set(JLcom/google/googlex/gcam/PortraitRequest;Z)V"""

    repl_opencl = """    const/4 v6, 0x0

    iget-wide v11, v4, Lcom/google/googlex/gcam/PortraitRequest;->a:J

    invoke-static {v11, v12, v4, v6}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_use_opencl_depth_set(JLcom/google/googlex/gcam/PortraitRequest;Z)V"""

    if target_opencl in content:
        content = content.replace(target_opencl, repl_opencl, 1)
        print("    [+] qge.smali: Forced PortraitRequest_use_opencl_depth_set = false (avoids 5s PowerHAL hang).")
    elif "const/4 v6, 0x0\n\n    iget-wide v11, v4, Lcom/google/googlex/gcam/PortraitRequest;->a:J\n\n    invoke-static {v11, v12, v4, v6}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_use_opencl_depth_set" in content:
        print("    [+] qge.smali: PortraitRequest_use_opencl_depth_set already forced to false.")
    else:
        print("    [!] Warning: qge.smali opencl target block not found.")

    # Neutralize cache directory collision in PortraitRequest (inference_engine_tf_lite directory open failure)
    target_cache = """    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    iget-wide v6, v4, Lcom/google/googlex/gcam/PortraitRequest;->a:J

    invoke-static {v6, v7, v4, v2}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_cache_directory_set(JLcom/google/googlex/gcam/PortraitRequest;Ljava/lang/String;)V"""

    repl_cache = """    const-string v2, ""

    iget-wide v6, v4, Lcom/google/googlex/gcam/PortraitRequest;->a:J

    invoke-static {v6, v7, v4, v2}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_cache_directory_set(JLcom/google/googlex/gcam/PortraitRequest;Ljava/lang/String;)V"""

    if target_cache in content:
        content = content.replace(target_cache, repl_cache, 1)
        print("    [+] qge.smali: Neutralized cache directory to avoid inference engine directory collision.")
    elif 'const-string v2, ""\n\n    iget-wide v6, v4, Lcom/google/googlex/gcam/PortraitRequest;->a:J\n\n    invoke-static {v6, v7, v4, v2}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_cache_directory_set' in content:
        print("    [+] qge.smali: Cache directory already neutralized.")
    else:
        print("    [!] Warning: qge.smali cache directory target block not found.")

    with open(qge_path, "w", encoding="utf-8") as f:
        f.write(content)


def patch_qgh_smali():
    print("[*] Patching qgh.smali (PortraitSegmenterManager, was pwp)...")
    qgh_path = os.path.join(APKTOOL_DIR, "smali", "qgh.smali")
    if not os.path.exists(qgh_path):
        print("    [!] Warning: qgh.smali not found.")
        return
    with open(qgh_path, "r", encoding="utf-8") as f:
        content = f.read()

    # 1. In qgh.a(): If !this.e, invoke this.b() synchronously before returning handle
    target_a = """    iget-boolean v1, p0, Lqgh;->e:Z

    if-nez v1, :cond_0

    monitor-exit v0

    const-wide/16 v0, 0x0

    return-wide v0"""

    repl_a = """    iget-boolean v1, p0, Lqgh;->e:Z

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lqgh;->b()V

    iget-boolean v1, p0, Lqgh;->e:Z

    if-nez v1, :cond_0

    monitor-exit v0

    const-wide/16 v0, 0x0

    return-wide v0"""

    # 1. In qgh.a(): Ensure asynchronous initialization (do NOT invoke this.b() synchronously on UI thread)
    # Fixes Issues #94 & #96 (Portrait mode freeze on mode switch)
    if repl_a in content:
        content = content.replace(repl_a, target_a)
        print("    [+] qgh.smali: Reverted synchronous b() in a() to prevent UI thread freeze.")
    else:
        print("    [+] qgh.smali: Asynchronous a() check verified.")

    # 2. In qgh.b(): Default model name to 1c33 stock model if null or empty
    target_b_model = """    iget-object v0, v1, Lqgh;->g:Landroid/content/Context;

    iget-object v3, v1, Lqgh;->b:Ljava/lang/String;

    iget-object v4, v1, Lqgh;->f:Luxt;"""

    repl_b_model = """    iget-object v0, v1, Lqgh;->g:Landroid/content/Context;

    iget-object v3, v1, Lqgh;->b:Ljava/lang/String;

    if-eqz v3, :cond_qgh_default_model

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_qgh_default_model

    goto :cond_qgh_model_ok

    :cond_qgh_default_model
    const-string v3, "1c33c30c31a74d99b66f54c22014a27a/1c33c30c31a74d99b66f54c22014a27a.uncompressed"

    iput-object v3, v1, Lqgh;->b:Ljava/lang/String;

    :cond_qgh_model_ok

    iget-object v4, v1, Lqgh;->f:Luxt;"""

    if target_b_model in content:
        content = content.replace(target_b_model, repl_b_model, 1)
        print("    [+] qgh.smali: Added 1c33 stock model fallback in b().")

    # 3. In qgh.b(): CPU/GPU retry
    target_init = """    invoke-interface/range {v6 .. v17}, Laadw;->initSegmenter(JJLjava/lang/String;Ljava/lang/String;ZZZZZ)Z

    move-result v0

    if-eqz v0, :cond_5

    if-nez v13, :cond_5"""

    repl_init = """    invoke-interface/range {v6 .. v17}, Laadw;->initSegmenter(JJLjava/lang/String;Ljava/lang/String;ZZZZZ)Z

    move-result v0

    if-nez v0, :cond_check_mask_reasonable

    invoke-interface {v6}, Laadw;->release()V

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    iput-boolean v0, v1, Lqgh;->n:Z

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v13, 0x0

    invoke-interface/range {v6 .. v17}, Laadw;->initSegmenter(JJLjava/lang/String;Ljava/lang/String;ZZZZZ)Z

    move-result v0

    goto :cond_5

    :cond_check_mask_reasonable
    if-nez v13, :cond_5"""

    if target_init in content:
        content = content.replace(target_init, repl_init, 1)
        print("    [+] qgh.smali: Added CPU/GPU fallback retry in b().")

    with open(qgh_path, "w", encoding="utf-8") as f:
        f.write(content)
    print("    [+] qgh.smali: Hardened PortraitSegmenterManager applied.")


def patch_mqs_smali():
    print("[*] Checking mqs.smali (TomteGrain startup initialization)...")
    mqs_path = os.path.join(APKTOOL_DIR, "smali", "mqs.smali")
    if not os.path.exists(mqs_path):
        print("    [!] Warning: mqs.smali not found.")
        return
    with open(mqs_path, "r", encoding="utf-8") as f:
        content = f.read()

    # Ensure TomteGrain is NOT forced unconditionally at startup to prevent synthetic grain/noise
    if "goto :cond_0\n\n    :cond_0\n    iget-object v0, p0, Lmqs;->g:Lksf;" in content:
        stock_grain = """    iget-boolean v0, p0, Lmqs;->f:Z

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, p0, Lmqs;->g:Lksf;"""
        content = content.replace("    goto :cond_0\n\n    :cond_0\n    iget-object v0, p0, Lmqs;->g:Lksf;", stock_grain)
        with open(mqs_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] mqs.smali: Reverted forced TomteGrain startup (preserves pristine HDR+ denoising).")
    else:
        print("    [+] mqs.smali: TomteGrain not forced at startup (clean).")


def patch_nzr_and_mpd_smali():
    print("[*] Patching nzr.smali and mpd.smali (Fine-Tuning sliders visibility)...")
    nzr_path = os.path.join(APKTOOL_DIR, "smali", "nzr.smali")
    if os.path.exists(nzr_path):
        with open(nzr_path, "r", encoding="utf-8") as f:
            content = f.read()

        # Update I(Lnzx;)Z to recognize nzx.n
        target_i = """    sget-object v0, Lnzx;->m:Lnzx;

    if-ne p0, v0, :cond_0

    goto :goto_0"""
        repl_i = """    sget-object v0, Lnzx;->m:Lnzx;

    if-eq p0, v0, :cond_1

    sget-object v0, Lnzx;->n:Lnzx;

    if-ne p0, v0, :cond_0

    goto :goto_0"""
        if target_i in content:
            content = content.replace(target_i, repl_i, 1)

        # Remove suppression in v(Lnzx;Z)V
        target_v = """.method public final declared-synchronized v(Lnzx;Z)V
    .locals 2

    monitor-enter p0

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    :try_start_0
    iget-object p2, p0, Lnzr;->n:Lusf;

    invoke-interface {p2}, Lusf;->d()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-static {p1}, Lnzr;->I(Lnzx;)Z

    move-result v1

    if-ne p2, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    iget-object p2, p0, Lnzr;->k:Loba;

    invoke-virtual {p2, p1, v0}, Loba;->g(Lnzx;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method"""

        repl_v = """.method public final declared-synchronized v(Lnzx;Z)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lnzr;->k:Loba;

    invoke-virtual {v0, p1, p2}, Loba;->g(Lnzx;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method"""

        if target_v in content:
            content = content.replace(target_v, repl_v, 1)

        with open(nzr_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] nzr.smali: Fine-tuning sliders visibility unsuppressed.")

    # mpd.smali
    mpd_path = os.path.join(APKTOOL_DIR, "smali", "mpd.smali")
    if os.path.exists(mpd_path):
        with open(mpd_path, "r", encoding="utf-8") as f:
            content = f.read()

        target_mpd = """    iget-object p1, p0, Lnzr;->n:Lusf;

    invoke-interface {p1}, Lusf;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_e

    invoke-virtual {p0}, Lnzr;->m()V

    invoke-virtual {p0}, Lnzr;->C()V

    return-void"""

        repl_mpd = """    invoke-virtual {p0}, Lnzr;->m()V

    invoke-virtual {p0}, Lnzr;->C()V

    return-void"""

        if target_mpd in content:
            content = content.replace(target_mpd, repl_mpd, 1)
            with open(mpd_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] mpd.smali: Controls tray refresh hooked on Look selection.")

def patch_kgy_smali():
    print("[*] Patching kgy.smali (Pixel 8 Pro: 10x button across Photo, Night Sight, Video)...")
    kgy_path = os.path.join(APKTOOL_DIR, "smali_classes2", "kgy.smali")
    if not os.path.exists(kgy_path):
        print("    [!] Warning: kgy.smali not found.")
        return
    with open(kgy_path, "r", encoding="utf-8") as f:
        content = f.read()

    # 1. 10x Photo mode button
    photo_target = """    const/high16 v9, 0x40a00000    # 5.0f

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    invoke-static {v6, v7, v8, v9}, Lyeh;->o(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;

    move-result-object v10

    invoke-virtual {v3, v10}, Laaxk;->v(Ljava/lang/Iterable;)V

    invoke-static {v3}, Letp;->l(Laaxk;)Labae;

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    const/high16 v11, 0x41f00000    # 30.0f

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-static/range {v6 .. v11}, Lyeh;->q(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"""

    photo_repl = """    const/high16 v9, 0x40a00000    # 5.0f

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-static/range {v6 .. v10}, Lyeh;->p(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;

    move-result-object v11

    invoke-virtual {v3, v11}, Laaxk;->v(Ljava/lang/Iterable;)V

    invoke-static {v3}, Letp;->l(Laaxk;)Labae;

    const/high16 v11, 0x41f00000    # 30.0f

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-static/range {v6 .. v11}, Lyeh;->q(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"""

    if photo_target in content:
        content = content.replace(photo_target, photo_repl)
        print("    [+] kgy.smali: 10x button added to Photo mode.")

    # 2. Night Sight & Video mode buttons
    ns_target = """    sget-object v5, Lyri;->g:Lyri;

    invoke-static {v5, v3}, Letp;->n(Lyri;Laaxk;)V

    invoke-static {v3}, Letp;->m(Laaxk;)Labae;

    invoke-static {v6, v7, v8, v9}, Lyeh;->o(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"""

    ns_repl = """    sget-object v5, Lyri;->g:Lyri;

    invoke-static {v5, v3}, Letp;->n(Lyri;Laaxk;)V

    invoke-static {v3}, Letp;->m(Laaxk;)Labae;

    invoke-static/range {v6 .. v10}, Lyeh;->p(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"""

    if ns_target in content:
        content = content.replace(ns_target, ns_repl)
        print("    [+] kgy.smali: 10x button added to Night Sight mode.")

    v_target1 = """    sget-object v5, Lyri;->K:Lyri;

    invoke-static {v5, v3}, Letp;->n(Lyri;Laaxk;)V

    invoke-static {v3}, Letp;->m(Laaxk;)Labae;

    invoke-static {v6, v7, v8, v9}, Lyeh;->o(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"""

    v_repl1 = """    sget-object v5, Lyri;->K:Lyri;

    invoke-static {v5, v3}, Letp;->n(Lyri;Laaxk;)V

    invoke-static {v3}, Letp;->m(Laaxk;)Labae;

    invoke-static/range {v6 .. v10}, Lyeh;->p(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"""

    if v_target1 in content:
        content = content.replace(v_target1, v_repl1)

    v_target2 = """    sget-object v5, Lyri;->i:Lyri;

    invoke-static {v5, v3}, Letp;->n(Lyri;Laaxk;)V

    invoke-static {v3}, Letp;->m(Laaxk;)Labae;

    invoke-static {v6, v7, v8, v9}, Lyeh;->o(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"""

    v_repl2 = """    sget-object v5, Lyri;->i:Lyri;

    invoke-static {v5, v3}, Letp;->n(Lyri;Laaxk;)V

    invoke-static {v3}, Letp;->m(Laaxk;)Labae;

    invoke-static/range {v6 .. v10}, Lyeh;->p(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"""

    if v_target2 in content:
        content = content.replace(v_target2, v_repl2)

    with open(kgy_path, "w", encoding="utf-8") as f:
        f.write(content)

def patch_kgx_smali():
    print("[*] Patching kgx.smali (Pixel 9 Pro: 10x button across Night Sight & Video)...")
    kgx_path = os.path.join(APKTOOL_DIR, "smali_classes2", "kgx.smali")
    if not os.path.exists(kgx_path):
        return
    with open(kgx_path, "r", encoding="utf-8") as f:
        content = f.read()

    replacements = [
        ("""    sget-object v5, Lyri;->g:Lyri;

    invoke-static {v5, v3}, Letp;->n(Lyri;Laaxk;)V

    invoke-static {v3}, Letp;->m(Laaxk;)Labae;

    invoke-static {v6, v7, v8, v9}, Lyeh;->o(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;""",
         """    sget-object v5, Lyri;->g:Lyri;

    invoke-static {v5, v3}, Letp;->n(Lyri;Laaxk;)V

    invoke-static {v3}, Letp;->m(Laaxk;)Labae;

    invoke-static/range {v6 .. v10}, Lyeh;->p(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"""),

        ("""    sget-object v5, Lyri;->R:Lyri;

    invoke-static {v5, v3}, Letp;->n(Lyri;Laaxk;)V

    invoke-static {v3}, Letp;->m(Laaxk;)Labae;

    invoke-static {v6, v7, v8, v9}, Lyeh;->o(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;""",
         """    sget-object v5, Lyri;->R:Lyri;

    invoke-static {v5, v3}, Letp;->n(Lyri;Laaxk;)V

    invoke-static {v3}, Letp;->m(Laaxk;)Labae;

    invoke-static/range {v6 .. v10}, Lyeh;->p(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"""),

        ("""    sget-object v5, Lyri;->K:Lyri;

    invoke-static {v5, v3}, Letp;->n(Lyri;Laaxk;)V

    invoke-static {v3}, Letp;->m(Laaxk;)Labae;

    invoke-static {v6, v7, v8, v9}, Lyeh;->o(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;""",
         """    sget-object v5, Lyri;->K:Lyri;

    invoke-static {v5, v3}, Letp;->n(Lyri;Laaxk;)V

    invoke-static {v3}, Letp;->m(Laaxk;)Labae;

    invoke-static/range {v6 .. v10}, Lyeh;->p(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"""),

        ("""    sget-object v5, Lyri;->i:Lyri;

    invoke-static {v5, v3}, Letp;->n(Lyri;Laaxk;)V

    invoke-static {v3}, Letp;->m(Laaxk;)Labae;

    invoke-static {v6, v7, v8, v9}, Lyeh;->o(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;""",
         """    sget-object v5, Lyri;->i:Lyri;

    invoke-static {v5, v3}, Letp;->n(Lyri;Laaxk;)V

    invoke-static {v3}, Letp;->m(Laaxk;)Labae;

    invoke-static/range {v6 .. v10}, Lyeh;->p(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;""")
    ]

    for t, r in replacements:
        if t in content:
            content = content.replace(t, r)

    with open(kgx_path, "w", encoding="utf-8") as f:
        f.write(content)
    print("    [+] kgx.smali: 10x button added across all modes.")

def patch_khk_smali():
    print("[*] Patching khk.smali (Pixel 10 Pro: 10x button across all modes)...")
    khk_path = os.path.join(APKTOOL_DIR, "smali_classes2", "khk.smali")
    if not os.path.exists(khk_path):
        return
    with open(khk_path, "r", encoding="utf-8") as f:
        content = f.read()

    photo_t = """    invoke-static {v6, v7, v8, v9}, Lyeh;->o(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;

    move-result-object v10

    invoke-virtual {v3, v10}, Laaxk;->v(Ljava/lang/Iterable;)V

    invoke-static {v3}, Letp;->l(Laaxk;)Labae;

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    const/high16 v11, 0x41f00000    # 30.0f

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-static/range {v6 .. v11}, Lyeh;->q(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"""

    photo_r = """    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-static/range {v6 .. v10}, Lyeh;->p(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;

    move-result-object v11

    invoke-virtual {v3, v11}, Laaxk;->v(Ljava/lang/Iterable;)V

    invoke-static {v3}, Letp;->l(Laaxk;)Labae;

    const/high16 v11, 0x41f00000    # 30.0f

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-static/range {v6 .. v11}, Lyeh;->q(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"""

    if photo_t in content:
        content = content.replace(photo_t, photo_r)

    modes_t = "invoke-static {v6, v7, v8, v9}, Lyeh;->o(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"
    modes_r = "invoke-static/range {v6 .. v10}, Lyeh;->p(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"
    content = content.replace(modes_t, modes_r)

    with open(khk_path, "w", encoding="utf-8") as f:
        f.write(content)
    print("    [+] khk.smali: 10x button added for Pixel 10 Pro across all modes.")

def patch_kgs_smali():
    print("[*] Patching kgs.smali (Pixel 9 Pro Fold: 10x button across all modes)...")
    kgs_path = os.path.join(APKTOOL_DIR, "smali_classes2", "kgs.smali")
    if not os.path.exists(kgs_path):
        return
    with open(kgs_path, "r", encoding="utf-8") as f:
        content = f.read()

    photo_t = """    invoke-static {v6, v7, v8, v9}, Lyeh;->o(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;

    move-result-object v10

    invoke-virtual {v3, v10}, Laaxk;->v(Ljava/lang/Iterable;)V

    invoke-static {v3}, Letp;->l(Laaxk;)Labae;

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    const/high16 v11, 0x41f00000    # 30.0f

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-static/range {v6 .. v11}, Lyeh;->q(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"""

    photo_r = """    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-static/range {v6 .. v10}, Lyeh;->p(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;

    move-result-object v11

    invoke-virtual {v3, v11}, Laaxk;->v(Ljava/lang/Iterable;)V

    invoke-static {v3}, Letp;->l(Laaxk;)Labae;

    const/high16 v11, 0x41f00000    # 30.0f

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-static/range {v6 .. v11}, Lyeh;->q(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"""

    if photo_t in content:
        content = content.replace(photo_t, photo_r)

    modes_t = "invoke-static {v6, v7, v8, v9}, Lyeh;->o(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"
    modes_r = "invoke-static/range {v6 .. v10}, Lyeh;->p(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyeh;"
    content = content.replace(modes_t, modes_r)

    with open(kgs_path, "w", encoding="utf-8") as f:
        f.write(content)
    print("    [+] kgs.smali: 10x button added for Pixel 9 Pro Fold across all modes.")

def patch_front_photo_hdr_burst():
    path = os.path.join(APKTOOL_DIR, "smali", "pjs.smali")
    with open(path, encoding="utf-8") as f:
        source = f.read()

    legacy_hook = """    iget-object v0, p0, Lpjs;->d:Lpkg;

    invoke-static {p1, v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->selectFrontPhotoCapture(Lpfl;Lpkg;)Lpfl;

    move-result-object p1

"""
    if "tomteHasBufferedSelfies:Z" in source:
        return
    source = source.replace(legacy_hook, "", 1)
    hook = """    iget-boolean v0, p0, Lpjs;->tomteHasBufferedSelfies:Z

    if-nez v0, :tomte_capture_mode_selected

""" + legacy_hook + "    :tomte_capture_mode_selected\n"
    target = """    check-cast p1, Lpfl;

    invoke-virtual {p1}, Lpfl;->ordinal()I"""
    if source.count(target) != 1:
        raise ValueError("Unexpected Photo capture mode selection in pjs.smali")
    with open(path, "w", encoding="utf-8") as f:
        source = source.replace("# instance fields\n", "# instance fields\n.field public tomteHasBufferedSelfies:Z\n\n", 1)
        f.write(source.replace(target, target.replace("    invoke-virtual", hook + "    invoke-virtual"), 1))


def patch_buffered_selfie_capture():
    smali_dir = Path(APKTOOL_DIR) / "smali"
    factory = smali_dir / "jvk.smali"
    factory_source = factory.read_text(encoding="utf-8")
    classic_method = "tomteClassicZsl(Ljava/util/Set;Lpkg;)Lpkg;"
    if classic_method not in factory_source:
        start = factory_source.index(".method public final e(Ljava/util/Set;Lpkg;)Lpkg;")
        end = factory_source.index(".end method", start)
        method = factory_source[start:end]
        classic_start = method.index("    :cond_0\n    move-object v1, p1\n")
        classic_body = method[classic_start + len("    :cond_0\n"):]
        call = f"""    :cond_0
    invoke-virtual {{p0, p1, p2}}, Ljvk;->{classic_method}
    move-result-object v0
    return-object v0
"""
        classic = f".method public final {classic_method}\n    .locals 11\n\n{classic_body}"
        factory_source = factory_source[:start] + method[:classic_start] + call + ".end method\n\n" + classic + factory_source[end:]
        factory.write_text(factory_source, encoding="utf-8")

    graph = smali_dir / "plw.smali"
    graph_source = graph.read_text(encoding="utf-8")
    if classic_method in graph_source:
        return
    construct_burst = """    invoke-virtual {v2, v15, v9, v4}, Lpwq;->a(Lpsy;Lpuy;Lqex;)Lpwp;

    move-result-object v4

"""
    construct_zsl = """    invoke-virtual {v3, v0, v6}, Ljvk;->e(Ljava/util/Set;Lpkg;)Lpkg;

    move-result-object v0"""
    selector = "    invoke-direct/range {v3 .. v10}, Lpjs;-><init>(Lurt;Lpkg;Lpkg;Lpkg;Lpkg;Lpkg;Lpkg;)V"
    if any(graph_source.count(anchor) != 1 for anchor in (construct_burst, construct_zsl, selector)):
        raise ValueError("Unexpected Photo capture command construction in plw.smali")
    wrap = f"""    invoke-virtual {{v3, v0, v6}}, Ljvk;->e(Ljava/util/Set;Lpkg;)Lpkg;
    move-result-object v6

    invoke-virtual {{v3, v0, v4}}, Ljvk;->{classic_method}
    move-result-object v0

    invoke-static {{v6, v0}}, Lcom/google/android/patch/cameralooks/TomteFrontPhotoZsl;->wrap(Lpkg;Lpkg;)Lpkg;
    move-result-object v0"""
    graph_source = graph_source.replace(construct_burst, "", 1).replace(construct_zsl, construct_burst + wrap, 1)
    graph_source = graph_source.replace(selector, selector + "\n\n    const/4 v5, 0x1\n    iput-boolean v5, v3, Lpjs;->tomteHasBufferedSelfies:Z", 1)
    graph.write_text(graph_source, encoding="utf-8")


def patch_front_photo_burst_timing():
    path = os.path.join(APKTOOL_DIR, "smali", "mtt.smali")
    with open(path, encoding="utf-8") as f:
        source = f.read()
    hook = "    invoke-static {v6, v8}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->shortenFrontPhotoBurst(Lcom/google/googlex/gcam/BuildPayloadBurstSpecOptions;Lmqj;)V"
    if hook in source:
        return
    target = """    invoke-virtual {v8}, Lmqj;->a()Lcom/google/googlex/gcam/BuildPayloadBurstSpecOptions;

    move-result-object v6"""
    if source.count(target) != 1:
        raise ValueError("Unexpected still capture burst options in mtt.smali")
    with open(path, "w", encoding="utf-8") as f:
        f.write(source.replace(target, f"{target}\n\n{hook}", 1))


def patch_fixed_video_frame_rate():
    path = os.path.join(APKTOOL_DIR, "smali_classes2", "jbw.smali")
    with open(path, encoding="utf-8") as f:
        source = f.read()
    hook = "Lcom/google/android/patch/cameralooks/TomteInitHelper;->resolveFixed60FpsRange"
    target = """    new-instance v4, Ljfm;

    invoke-virtual {v3}, Lusv;->b()Landroid/util/Range;

    move-result-object v5

    invoke-direct {v4, v5, v1, v2}, Ljfm;-><init>(Landroid/util/Range;Lyia;Z)V"""
    updated = f"""    invoke-virtual {{v3}}, Lusv;->b()Landroid/util/Range;

    move-result-object v5

    move-object/from16 v4, v39

    invoke-static {{v3, v5, v4}}, {hook}(Lusv;Landroid/util/Range;Lvhe;)Landroid/util/Range;

    move-result-object v5

    new-instance v4, Ljfm;

    invoke-direct {{v4, v5, v1, v2}}, Ljfm;-><init>(Landroid/util/Range;Lyia;Z)V"""
    if hook not in source:
        if source.count(target) != 1:
            raise ValueError("Unexpected fixed video frame-rate configuration in jbw.smali")
        source = source.replace(target, updated, 1)

    preview_hook = """    move-object/from16 v4, v39

    invoke-static {v3, v1, v4}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->resolve60FpsPreviewRange(Lusv;Landroid/util/Range;Lvhe;)Landroid/util/Range;

    move-result-object v1

"""
    # Leave the session and recording ranges fixed so the HAL can enter its
    # 60 fps sensor mode when recording starts.
    target = "    iput-object v1, v5, Ljfy;->o:Landroid/util/Range;"
    if preview_hook + target not in source:
        if source.count(target) != 1:
            raise ValueError("Unexpected video preview frame-rate field in jbw.smali")
        source = source.replace(target, preview_hook + target, 1)
    with open(path, "w", encoding="utf-8") as f:
        f.write(source)


def patch_video_zoom_animation():
    path = os.path.join(APKTOOL_DIR, "smali", "kmn.smali")
    with open(path, encoding="utf-8") as f:
        source = f.read()
    hook = "Lcom/google/android/patch/cameralooks/TomteVideoZoom;->configure"
    if hook in source:
        return
    target = """    :goto_3
    int-to-long v6, p1

    invoke-virtual {v5, v6, v7}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;"""
    if source.count(target) != 1:
        raise ValueError("Unexpected video zoom animator in kmn.smali")
    replacement = target.replace(
        "    int-to-long v6, p1",
        f"    invoke-static {{v2, v5, v0, v3, p1}}, {hook}(Lkmo;Landroid/animation/ValueAnimator;FFI)I"
        "\n\n    move-result p1\n\n    int-to-long v6, p1",
    )
    with open(path, "w", encoding="utf-8") as f:
        f.write(source.replace(target, replacement, 1))


def patch_zoom_controllers():
    print("[*] Patching 10x Quick Zoom button controllers (knq, knk, kmd, kmo)...")

    target_photo = """    invoke-static {v6, v7, v8, v9}, Lyqc;->o(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyqc;

    move-result-object v10

    invoke-virtual {v3, v10}, Labjo;->w(Ljava/lang/Iterable;)V

    invoke-static {v3}, Lgei;->l(Labjo;)Labmi;

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10"""

    repl_photo = """    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-static/range {v6 .. v10}, Lyqc;->p(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyqc;

    move-result-object v11

    invoke-virtual {v3, v11}, Labjo;->w(Ljava/lang/Iterable;)V

    invoke-static {v3}, Lgei;->l(Labjo;)Labmi;

    const/high16 v5, 0x40000000    # 2.0f"""

    target_other = """    invoke-static {v6, v7, v8, v9}, Lyqc;->o(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyqc;

    move-result-object v3

    invoke-virtual {v1, v3}, Labjo;->w(Ljava/lang/Iterable;)V"""

    repl_other = """    invoke-static {v6, v7, v8, v9, v10}, Lyqc;->p(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyqc;

    move-result-object v3

    invoke-virtual {v1, v3}, Labjo;->w(Ljava/lang/Iterable;)V"""

    # 1. knq.smali (Pixel 8 Pro zoom configuration)
    knq_path = os.path.join(APKTOOL_DIR, "smali_classes2", "knq.smali")
    if os.path.exists(knq_path):
        with open(knq_path, "r", encoding="utf-8") as f:
            content = f.read()

        if target_photo in content:
            content = content.replace(target_photo, repl_photo)
            print("    [+] knq.smali: 10x Quick Zoom added to Pixel 8 Pro Photo mode.")
        elif "invoke-static/range {v6 .. v10}, Lyqc;->p" in content:
            print("    [+] knq.smali: already patched for Photo mode.")
        else:
            print("    [!] Warning: knq.smali Photo mode target not found.")

        if target_other in content:
            content = content.replace(target_other, repl_other)
            print("    [+] knq.smali: 10x Quick Zoom added to Pixel 8 Pro Night Sight, Video, and Slow-mo modes.")

        with open(knq_path, "w", encoding="utf-8") as f:
            f.write(content)

    # 2. knk.smali (Pixel 7 Pro zoom configuration)
    knk_path = os.path.join(APKTOOL_DIR, "smali_classes2", "knk.smali")
    if os.path.exists(knk_path):
        with open(knk_path, "r", encoding="utf-8") as f:
            content = f.read()

        if target_photo in content:
            content = content.replace(target_photo, repl_photo)
            print("    [+] knk.smali: 10x Quick Zoom added to Pixel 7 Pro Photo mode.")
        if target_other in content:
            content = content.replace(target_other, repl_other)
            print("    [+] knk.smali: 10x Quick Zoom added to Pixel 7 Pro Night Sight, Video, and Slow-mo modes.")

        with open(knk_path, "w", encoding="utf-8") as f:
            f.write(content)

    # 3. kmd.smali (Dynamic zoom stops listener, was kfl)
    kmd_path = os.path.join(APKTOOL_DIR, "smali_classes2", "kmd.smali")
    if os.path.exists(kmd_path):
        with open(kmd_path, "r", encoding="utf-8") as f:
            content = f.read()

        kmd_target = """    :cond_b
    :goto_6
    invoke-virtual {v1, v6}, Labjo;->w(Ljava/lang/Iterable;)V"""

        kmd_repl = """    :cond_b
    :goto_6
    if-eqz v3, :cond_check_5x_kmd

    iget v2, v3, Lkof;->c:I

    sget-object v5, Lzde;->s:Lzde;

    iget v5, v5, Lzde;->X:I

    if-ne v2, v5, :cond_check_video_portrait_kmd

    goto :cond_skip_10x_kmd

    :cond_check_video_portrait_kmd
    sget-object v5, Lzde;->H:Lzde;

    iget v5, v5, Lzde;->X:I

    if-ne v2, v5, :cond_check_video_portrait_still_kmd

    goto :cond_skip_10x_kmd

    :cond_check_video_portrait_still_kmd
    sget-object v5, Lzde;->I:Lzde;

    iget v5, v5, Lzde;->X:I

    if-ne v2, v5, :cond_check_5x_kmd

    goto :cond_skip_10x_kmd

    :cond_check_5x_kmd
    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v6, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_skip_10x_kmd

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v2, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v2

    if-gtz v2, :cond_skip_10x_kmd

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v6, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_skip_10x_kmd

    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_skip_10x_kmd
    invoke-virtual {v1, v6}, Labjo;->w(Ljava/lang/Iterable;)V"""

        old_kmd_repl = """    :cond_b
    :goto_6
    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v6, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_skip_10x_kmd

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v2, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v2

    if-gtz v2, :cond_skip_10x_kmd

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v6, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_skip_10x_kmd

    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_skip_10x_kmd
    invoke-virtual {v1, v6}, Labjo;->w(Ljava/lang/Iterable;)V"""

        if old_kmd_repl in content:
            content = content.replace(old_kmd_repl, kmd_repl)
            print("    [+] kmd.smali: updated with portrait mode exclusion for 10x hook.")
        elif kmd_target in content:
            content = content.replace(kmd_target, kmd_repl)
            print("    [+] kmd.smali: 10x Quick Zoom button dynamically generated when 5x is present and max zoom >= 10x (excluding portrait).")
        elif ":cond_check_5x_kmd" in content:
            print("    [+] kmd.smali: already patched with portrait-excluded dynamic 10x hook.")
        else:
            print("    [!] Warning: kmd.smali target not found.")

        with open(kmd_path, "w", encoding="utf-8") as f:
            f.write(content)

    # 4. kmo.smali (Viewfinder zoom toggle button row manager, was kfw)
    kmo_path = os.path.join(APKTOOL_DIR, "smali", "kmo.smali")
    if os.path.exists(kmo_path):
        with open(kmo_path, "r", encoding="utf-8") as f:
            content = f.read()

        kmo_target = """    invoke-interface {v4, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :goto_a
    const/4 v4, 0x1"""

        kmo_repl = """    invoke-interface {v4, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :goto_a
    if-eqz v10, :cond_check_5x_kmo

    iget v8, v10, Lkof;->c:I

    sget-object v6, Lzde;->s:Lzde;

    iget v6, v6, Lzde;->X:I

    if-ne v8, v6, :cond_check_video_portrait_kmo

    goto :cond_purge_portrait_5x_kmo

    :cond_check_video_portrait_kmo
    sget-object v6, Lzde;->H:Lzde;

    iget v6, v6, Lzde;->X:I

    if-ne v8, v6, :cond_check_video_portrait_still_kmo

    goto :cond_purge_portrait_5x_kmo

    :cond_check_video_portrait_still_kmo
    sget-object v6, Lzde;->I:Lzde;

    iget v6, v6, Lzde;->X:I

    if-ne v8, v6, :cond_check_5x_kmo

    goto :cond_purge_portrait_5x_kmo

    :cond_purge_portrait_5x_kmo
    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    iget-object v8, v0, Lkmo;->S:Ljava/util/List;

    invoke-interface {v8, v6}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v6

    if-ltz v6, :cond_skip_10x_kmo

    iget-object v8, v0, Lkmo;->S:Ljava/util/List;

    invoke-interface {v8, v6}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    iget-object v8, v0, Lkmo;->R:Lchy;

    invoke-virtual {v8}, Lchy;->size()I

    move-result v8

    if-ge v6, v8, :cond_skip_10x_kmo

    iget-object v8, v0, Lkmo;->R:Lchy;

    invoke-virtual {v8, v6}, Lchy;->remove(I)Ljava/lang/Object;

    goto :cond_skip_10x_kmo

    :cond_check_5x_kmo
    iget-object v6, v0, Lkmo;->S:Ljava/util/List;

    const/high16 v8, 0x40a00000    # 5.0f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_skip_10x_kmo

    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_skip_10x_kmo

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v6, Lkkl;

    const-string v8, "10"

    const/4 v11, 0x0

    invoke-direct {v6, v8, v11}, Lkkl;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v8, v0, Lkmo;->R:Lchy;

    invoke-virtual {v8, v6}, Lchy;->add(Ljava/lang/Object;)Z

    :cond_skip_10x_kmo
    const/4 v4, 0x1"""

        old_kmo_repl = """    invoke-interface {v4, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :goto_a
    iget-object v6, v0, Lkmo;->S:Ljava/util/List;

    const/high16 v8, 0x40a00000    # 5.0f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_skip_10x_kmo

    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_skip_10x_kmo

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v6, Lkkl;

    const-string v8, "10"

    const/4 v11, 0x0

    invoke-direct {v6, v8, v11}, Lkkl;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v8, v0, Lkmo;->R:Lchy;

    invoke-virtual {v8, v6}, Lchy;->add(Ljava/lang/Object;)Z

    :cond_skip_10x_kmo
    const/4 v4, 0x1"""

        if old_kmo_repl in content:
            content = content.replace(old_kmo_repl, kmo_repl)
            print("    [+] kmo.smali: updated with portrait mode exclusion for 10x hook.")
        elif kmo_target in content:
            content = content.replace(kmo_target, kmo_repl)
            print("    [+] kmo.smali: 10x Quick Zoom button dynamically hooked in UI toggle row (excluding portrait).")
        elif ":cond_check_5x_kmo" in content:
            print("    [+] kmo.smali: already patched with portrait-excluded dynamic 10x hook.")
        else:
            print("    [!] Warning: kmo.smali target not found.")

        with open(kmo_path, "w", encoding="utf-8") as f:
            f.write(content)

    # 5. guh.smali (1x Main Camera Focal Length Cycling & Manual Lens Mode Zoom Resolver)
    guh_path = os.path.join(APKTOOL_DIR, "smali", "guh.smali")
    smali_patch = os.path.join(ROOT_DIR, "smali_patches", "guh.smali")
    if os.path.exists(smali_patch) and os.path.exists(os.path.dirname(guh_path)):
        shutil.copyfile(smali_patch, guh_path)
        print("    [+] guh.smali: Synchronized from smali_patches/guh.smali.")
    elif os.path.exists(guh_path):
        with open(guh_path, "r", encoding="utf-8") as f:
            guh_content = f.read()

        if "isManualLensActive" in guh_content and ":cond_apply_focal_zoom_guh" in guh_content:
            print("    [+] guh.smali: already patched with manual lens target zoom and focal length cycling.")
        else:
            guh_target = """    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iget-object p0, v0, Lkmo;->h:Lusf;

    invoke-interface {p0}, Lusf;->d()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-static {p0, v2}, Ladtc;->e(Ljava/lang/Float;F)Z

    move-result p1

    if-nez p1, :cond_3"""

            guh_repl = """    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iget-object p0, v0, Lkmo;->h:Lusf;

    invoke-interface {p0}, Lusf;->d()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v2, v1

    if-nez v1, :cond_std_zoom_guh

    if-nez p0, :cond_check_cur_zoom_guh

    const/high16 v2, 0x3f800000    # 1.0f

    goto :cond_apply_focal_zoom_guh

    :cond_check_cur_zoom_guh
    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const v3, 0x3f733333    # 0.95f

    cmpg-float v3, v1, v3

    if-gez v3, :cond_focal_check_1_0x_guh

    const/high16 v2, 0x3f800000    # 1.0f

    goto :cond_apply_focal_zoom_guh

    :cond_focal_check_1_0x_guh
    const v3, 0x3f933333    # 1.15f

    cmpg-float v3, v1, v3

    if-gez v3, :cond_focal_check_1_2x_guh

    const v2, 0x3f99999a    # 1.2f (28mm)

    goto :cond_apply_focal_zoom_guh

    :cond_focal_check_1_2x_guh
    const v3, 0x3faccccd    # 1.35f

    cmpg-float v3, v1, v3

    if-gez v3, :cond_focal_check_1_5x_guh

    const/high16 v2, 0x3fc00000    # 1.5f (35mm)

    goto :cond_apply_focal_zoom_guh

    :cond_focal_check_1_5x_guh
    const v3, 0x3feccccd    # 1.85f

    cmpg-float v3, v1, v3

    if-gez v3, :cond_focal_outside_guh

    const/high16 v2, 0x3f800000    # 1.0f (24mm)

    goto :cond_apply_focal_zoom_guh

    :cond_focal_outside_guh
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getSavedFocalLength(F)F

    move-result v2

    :cond_apply_focal_zoom_guh
    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->saveFocalLength(F)V

    invoke-static {p0, v2}, Ladtc;->e(Ljava/lang/Float;F)Z

    move-result p1

    if-nez p1, :cond_3

    goto :cond_exec_zoom_guh

    :cond_std_zoom_guh
    invoke-static {p0, v2}, Ladtc;->e(Ljava/lang/Float;F)Z

    move-result p1

    if-nez p1, :cond_3

    :cond_exec_zoom_guh"""

            if guh_target in guh_content:
                guh_content = guh_content.replace(guh_target, guh_repl)
                print("    [+] guh.smali: 1x Focal Length Cycling (1.0x -> 1.2x -> 1.5x) successfully hooked.")
            else:
                print("    [!] Warning: guh.smali target not found.")

            with open(guh_path, "w", encoding="utf-8") as f:
                f.write(guh_content)

def patch_telephoto_portrait_5x():
    # Disabled on Pixel 8 Pro (husky) / Tensor G3:
    # Camera HAL 11.1 (Lyric) does not support telephoto portrait (cam4 in Gouda mode), causing HAL lockup, preview drops, and shutter failure.
    pass

def patch_qhm_smali():
    print("[*] Patching qhm.smali (Bypassing capability checks for Quick Access sliders)...")
    qhm_path = os.path.join(APKTOOL_DIR, "smali_classes2", "qhm.smali")
    if not os.path.exists(qhm_path):
        print("    [!] Warning: qhm.smali not found.")
        return
    with open(qhm_path, "r", encoding="utf-8") as f:
        content = f.read()

    target = """    invoke-virtual {v6, v7}, Lnqj;->G(Lnqp;)Z

    move-result v6

    if-nez v6, :cond_2"""

    replacement = """    invoke-virtual {v6, v7}, Lnqj;->G(Lnqp;)Z

    move-result v6

    goto :cond_2"""

    if target in content:
        content = content.replace(target, replacement)
        print("    [+] qhm.smali: G(Lnqp;)Z capability check bypassed.")
    elif "goto :cond_2" in content:
        print("    [+] qhm.smali: G(Lnqp;)Z already patched.")

    target_clinit = """    sget-object v2, Lnqq;->j:Lnqq;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lnqq;->i:Lnqq;"""

    replacement_clinit = """    sget-object v2, Lnqq;->h:Lnqq;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lnqq;->b:Lnqq;"""

    if target_clinit in content:
        content = content.replace(target_clinit, replacement_clinit)
        print("    [+] qhm.smali: Quick Access slider list set to [h, b] (Brightness, Shadows).")
    elif "sget-object v2, Lnqq;->h:Lnqq;" in content:
        print("    [+] qhm.smali: clinit already patched.")

    target_h = """.method public final h(Lnqq;)Z
    .locals 0

    invoke-direct {p0}, Lqhm;->n()Ljava/util/Map;"""

    replacement_h = """.method public final h(Lnqq;)Z
    .locals 1

    sget-object v0, Lnqq;->h:Lnqq;

    if-ne p1, v0, :cond_qa_b

    const/4 p0, 0x1

    return p0

    :cond_qa_b
    sget-object v0, Lnqq;->b:Lnqq;

    if-ne p1, v0, :cond_qa_i

    const/4 p0, 0x1

    return p0

    :cond_qa_i
    sget-object v0, Lnqq;->i:Lnqq;

    if-ne p1, v0, :cond_qa_j

    const/4 p0, 0x1

    return p0

    :cond_qa_j
    sget-object v0, Lnqq;->j:Lnqq;

    if-ne p1, v0, :cond_orig_h

    const/4 p0, 0x1

    return p0

    :cond_orig_h
    invoke-direct {p0}, Lqhm;->n()Ljava/util/Map;"""

    if target_h in content:
        content = content.replace(target_h, replacement_h)
        print("    [+] qhm.smali: h(Lnqq;)Z patched to return true for Brightness and Shadows.")
    elif "cond_qa_b" not in content and "cond_ret_true" in content:
        old_patch = """.method public final h(Lnqq;)Z
    .locals 1

    sget-object v0, Lnqq;->h:Lnqq;

    if-eq p1, v0, :cond_ret_true

    sget-object v0, Lnqq;->b:Lnqq;

    if-ne p1, v0, :cond_orig_h

    :cond_ret_true
    const/4 p0, 0x1

    return p0

    :cond_orig_h
    invoke-direct {p0}, Lqhm;->n()Ljava/util/Map;"""
        content = content.replace(old_patch, replacement_h)
        print("    [+] qhm.smali: h(Lnqq;)Z upgraded to support all 4 enums.")
    else:
        print("    [+] qhm.smali: h(Lnqq;)Z already patched.")

    with open(qhm_path, "w", encoding="utf-8") as f:
        f.write(content)

    # Also patch nqj.smali
    nqj_path = os.path.join(APKTOOL_DIR, "smali", "nqj.smali")
    if os.path.exists(nqj_path):
        with open(nqj_path, "r", encoding="utf-8") as f:
            nqj_content = f.read()

        target_nqj = """.method public final declared-synchronized G(Lnqp;)Z
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lnqj;->k:Lnrs;"""

        replacement_nqj = """.method public final declared-synchronized G(Lnqp;)Z
    .locals 2

    monitor-enter p0

    :try_start_0
    sget-object v0, Lnqp;->a:Lnqp;

    if-eq p1, v0, :cond_ret_true

    sget-object v0, Lnqp;->b:Lnqp;

    if-ne p1, v0, :cond_check_orig

    :cond_ret_true
    const/4 v0, 0x1

    monitor-exit p0

    return v0

    :cond_check_orig
    iget-object v0, p0, Lnqj;->k:Lnrs;"""

        if target_nqj in nqj_content:
            nqj_content = nqj_content.replace(target_nqj, replacement_nqj)
            with open(nqj_path, "w", encoding="utf-8") as f:
                f.write(nqj_content)
            print("    [+] nqj.smali: G(Lnqp;) bypassed for DUAL_EXPOSURE and SINGLE_EXPOSURE.")
        elif "cond_check_orig" in nqj_content:
            print("    [+] nqj.smali: G(Lnqp;) already bypassed.")

    # Also patch nqp.smali: a()Z returns true for DUAL_EXPOSURE and SINGLE_EXPOSURE
    nqp_path = os.path.join(APKTOOL_DIR, "smali", "nqp.smali")
    if os.path.exists(nqp_path):
        with open(nqp_path, "r", encoding="utf-8") as f:
            nqp_content = f.read()

        target_nqp = """    sget-object v0, Lnqp;->e:Lnqp;

    invoke-virtual {p0, v0}, Lnqp;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0"""

        replacement_nqp = """    sget-object v0, Lnqp;->e:Lnqp;

    invoke-virtual {p0, v0}, Lnqp;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lnqp;->a:Lnqp;

    invoke-virtual {p0, v0}, Lnqp;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lnqp;->b:Lnqp;

    invoke-virtual {p0, v0}, Lnqp;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0"""

        if target_nqp in nqp_content:
            nqp_content = nqp_content.replace(target_nqp, replacement_nqp)
            with open(nqp_path, "w", encoding="utf-8") as f:
                f.write(nqp_content)
            print("    [+] nqp.smali: a() updated for DUAL_EXPOSURE and SINGLE_EXPOSURE.")
        else:
            print("    [+] nqp.smali: a() already updated.")

def patch_brightness_shadows_controllers():
    print("[*] Patching 11.1 active Brightness and Shadows controllers (oak, oau, oaj, pco, plh)...")

    # 1. Patch 11.1 active Brightness and Shadow slider handler: oaj.smali
    oaj_path = os.path.join(APKTOOL_DIR, "smali_classes2", "oaj.smali")
    if os.path.exists(oaj_path):
        with open(oaj_path, "r", encoding="utf-8") as f:
            oaj_c = f.read()
        
        # Shadow slider: :pswitch_3
        target_oaj_p3 = """:pswitch_3
    iget-object p0, p0, Loaj;->a:Loac;

    iget-object v0, p0, Loac;->a:Lsxy;

    if-eqz v0, :cond_2

    invoke-static {p1, v5, v4}, Lokq;->o(FII)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lsxy;->f(Ljava/lang/String;)V

    :cond_2
    if-nez p2, :cond_3

    goto/16 :goto_2

    :cond_3
    check-cast p0, Loau;

    iget-object p2, p0, Loau;->r:Loam;

    invoke-virtual {p2, v6}, Loam;->c(Z)V

    iget-object p2, p0, Loau;->k:Lusf;

    invoke-interface {p2, v7}, Lusf;->a(Ljava/lang/Object;)V"""
        
        repl_oaj_p3 = """:pswitch_3
    iget-object p0, p0, Loaj;->a:Loac;

    iget-object v0, p0, Loac;->a:Lsxy;

    if-eqz v0, :cond_2

    invoke-static {p1, v5, v4}, Lokq;->o(FII)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lsxy;->f(Ljava/lang/String;)V

    :cond_2
    check-cast p0, Loau;

    iget-object p2, p0, Loau;->r:Loam;

    invoke-virtual {p2, v6}, Loam;->c(Z)V

    iget-object p2, p0, Loau;->k:Lusf;

    invoke-interface {p2, v7}, Lusf;->a(Ljava/lang/Object;)V"""
        if target_oaj_p3 in oaj_c:
            oaj_c = oaj_c.replace(target_oaj_p3, repl_oaj_p3)
            print("    [+] oaj.smali: Shadow live dragging & capture sync patched.")
        elif ":cond_2\n    check-cast p0, Loau;" in oaj_c:
            print("    [+] oaj.smali: Shadow live dragging & capture sync already patched.")

        # Brightness slider: :pswitch_8
        target_oaj_p8 = """:pswitch_8
    if-eqz p2, :cond_e

    iget-object p0, p0, Loaj;->a:Loac;

    check-cast p0, Loak;

    iget-object p2, p0, Loak;->n:Loam;

    invoke-virtual {p2, v6}, Loam;->c(Z)V

    iget-object p2, p0, Loak;->h:Lusf;

    invoke-interface {p2, v7}, Lusf;->a(Ljava/lang/Object;)V"""

        repl_oaj_p8 = """:pswitch_8
    iget-object p0, p0, Loaj;->a:Loac;

    iget-object v0, p0, Loac;->a:Lsxy;

    if-eqz v0, :cond_8_label

    invoke-static {p1, v5, v4}, Lokq;->o(FII)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lsxy;->f(Ljava/lang/String;)V

    :cond_8_label
    check-cast p0, Loak;

    iget-object p2, p0, Loak;->n:Loam;

    invoke-virtual {p2, v6}, Loam;->c(Z)V

    iget-object p2, p0, Loak;->h:Lusf;

    invoke-interface {p2, v7}, Lusf;->a(Ljava/lang/Object;)V"""
        if target_oaj_p8 in oaj_c:
            oaj_c = oaj_c.replace(target_oaj_p8, repl_oaj_p8)
            print("    [+] oaj.smali: Brightness live dragging & capture sync patched.")
        elif ":cond_8_label" in oaj_c:
            print("    [+] oaj.smali: Brightness live dragging & capture sync already patched.")

        # Drag suppression removal for fine-tuning sliders in oaj.smali
        target_drag = """    packed-switch v0, :pswitch_data_0

    if-nez p2, :cond_a

    goto/16 :goto_2"""
        repl_drag = """    packed-switch v0, :pswitch_data_0

    goto :cond_a"""
        if target_drag in oaj_c:
            oaj_c = oaj_c.replace(target_drag, repl_drag)
            print("    [+] oaj.smali: Drag suppression for fine-tuning sliders removed.")
        elif "goto :cond_a\n\n    :pswitch_0" in oaj_c:
            print("    [+] oaj.smali: Drag suppression already removed.")

        # Remove rigid AE lock on Shadow slider
        target_lock_s = """    iget-object p2, p0, Loau;->k:Lusf;

    invoke-interface {p2, v7}, Lusf;->a(Ljava/lang/Object;)V"""
        repl_lock_s = """    iget-object p2, p0, Loau;->k:Lusf;

    nop"""
        if target_lock_s in oaj_c:
            oaj_c = oaj_c.replace(target_lock_s, repl_lock_s)
            print("    [+] oaj.smali: Rigid AE lock on Shadow slider removed.")
        elif "iget-object p2, p0, Loau;->k:Lusf;\n\n    nop" in oaj_c:
            print("    [+] oaj.smali: Shadow rigid AE lock already removed.")

        # Remove rigid AE lock on Brightness slider
        target_lock_b = """    iget-object p2, p0, Loak;->h:Lusf;

    invoke-interface {p2, v7}, Lusf;->a(Ljava/lang/Object;)V"""
        repl_lock_b = """    iget-object p2, p0, Loak;->h:Lusf;

    nop"""
        if target_lock_b in oaj_c:
            oaj_c = oaj_c.replace(target_lock_b, repl_lock_b)
            print("    [+] oaj.smali: Rigid AE lock on Brightness slider removed.")
        elif "iget-object p2, p0, Loak;->h:Lusf;\n\n    nop" in oaj_c:
            print("    [+] oaj.smali: Brightness rigid AE lock already removed.")

        with open(oaj_path, "w", encoding="utf-8") as f:
            f.write(oaj_c)

    # 2. Patch pco.smali: Initialize pco.c and pco.d to 0.5f neutral baseline
    pco_path = os.path.join(APKTOOL_DIR, "smali", "pco.smali")
    if os.path.exists(pco_path):
        with open(pco_path, "r", encoding="utf-8") as f:
            pco_c = f.read()
        target_pco_init = """    const/high16 v1, -0x40800000    # -1.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-direct {v0, v1}, Lurl;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lpco;->c:Lusf;"""
        repl_pco_init = """    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-direct {v0, v1}, Lurl;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lpco;->c:Lusf;"""
        if target_pco_init in pco_c:
            pco_c = pco_c.replace(target_pco_init, repl_pco_init)
            print("    [+] pco.smali: Initialized pco.c & pco.d to 0.5f neutral.")

        target_pco_reset = """    iget-object v0, p0, Lpco;->c:Lusf;

    const/high16 v2, -0x40800000    # -1.0f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v0, v2}, Lusf;->a(Ljava/lang/Object;)V"""
        repl_pco_reset = """    iget-object v0, p0, Lpco;->c:Lusf;

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v0, v2}, Lusf;->a(Ljava/lang/Object;)V"""
        if target_pco_reset in pco_c:
            pco_c = pco_c.replace(target_pco_reset, repl_pco_reset)
            print("    [+] pco.smali: Reset method initialized to 0.5f neutral.")

        with open(pco_path, "w", encoding="utf-8") as f:
            f.write(pco_c)

    # 3. Patch oak.smali: Loak.l initialized to 0.5f
    oak_path = os.path.join(APKTOOL_DIR, "smali", "oak.smali")
    if os.path.exists(oak_path):
        with open(oak_path, "r", encoding="utf-8") as f:
            oak_c = f.read()
        target_oak_l = """    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Loak;->l:F"""
        repl_oak_l = """    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p0, Loak;->l:F"""
        if target_oak_l in oak_c:
            oak_c = oak_c.replace(target_oak_l, repl_oak_l)
            with open(oak_path, "w", encoding="utf-8") as f:
                f.write(oak_c)
            print("    [+] oak.smali: Loak.l initialized to 0.5f neutral.")

        bad_oak_f = """    iget-object v0, v0, Lpco;->f:Lusf;\n\n    invoke-interface {v0, v1}, Lusf;->a(Ljava/lang/Object;)\n\n    :cond_res_f"""
        good_oak_f = """    iget-object v0, v0, Lpco;->f:Lusf;\n\n    const/high16 v1, 0x3f000000    # 0.5f\n\n    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;\n\n    move-result-object v1\n\n    invoke-interface {v0, v1}, Lusf;->a(Ljava/lang/Object;)\n\n    :cond_res_f"""
        if bad_oak_f in oak_c:
            oak_c = oak_c.replace(bad_oak_f, good_oak_f)
            with open(oak_path, "w", encoding="utf-8") as f:
                f.write(oak_c)
            print("    [+] oak.smali: pco.f reset fixed to 0.5f neutral.")

    # 4. Patch oau.smali: Loau.o initialized to 0.5f
    oau_path = os.path.join(APKTOOL_DIR, "smali", "oau.smali")
    if os.path.exists(oau_path):
        with open(oau_path, "r", encoding="utf-8") as f:
            oau_c = f.read()
        target_oau_o = """    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Loau;->o:F"""
        repl_oau_o = """    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p0, Loau;->o:F"""
        if target_oau_o in oau_c:
            oau_c = oau_c.replace(target_oau_o, repl_oau_o)
            with open(oau_path, "w", encoding="utf-8") as f:
                f.write(oau_c)
            print("    [+] oau.smali: Loau.o initialized to 0.5f neutral.")

    # 5. Patch plh.smali: Route NOISE_REDUCTION_MODE / EDGE_MODE and preserve v7=1 for poc/pjz
    plh_path = os.path.join(APKTOOL_DIR, "smali", "plh.smali")
    if os.path.exists(plh_path):
        with open(plh_path, "r", encoding="utf-8") as f:
            plh_c = f.read()

        # Critical fix: Ensure register v7 is initialized to 1 at method start (line 192)
        target_v7_2 = "    const/4 v7, 0x2\n\n    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;"
        repl_v7_1 = "    const/4 v7, 0x1\n\n    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;"
        if target_v7_2 in plh_c:
            plh_c = plh_c.replace(target_v7_2, repl_v7_1)
            print("    [+] plh.smali: Restored primitive int v7=1 at method start.")

        # Critical fix: poc constructor discriminator for zoom stream MUST be 1 (Float -> List<CaptureRequest.Key, Float>).
        # If v7 is 2, poc.apply attempts check-cast p1, List, crashing OneCamera on Pixel 9 / 9 Pro.
        poc_call_target = "    new-instance v4, Lpoc;\n\n    invoke-direct {v4, v1, v3, v2, v7}, Lpoc;-><init>(Lvgr;Ltmu;Lj$/util/Optional;I)V"
        poc_call_repl = "    const/4 v7, 0x1\n\n    new-instance v4, Lpoc;\n\n    invoke-direct {v4, v1, v3, v2, v7}, Lpoc;-><init>(Lvgr;Ltmu;Lj$/util/Optional;I)V"
        if poc_call_target in plh_c:
            plh_c = plh_c.replace(poc_call_target, poc_call_repl)
            print("    [+] plh.smali: Guarded poc constructor call with explicit v7=1.")

        # Ensure primitive int v7=1 at goto_4 for pjz constructor
        if "const/4 v7, 0x2\n    move-object/from16 v18, v3" in plh_c:
            plh_c = plh_c.replace("const/4 v7, 0x2\n    move-object/from16 v18, v3", "const/4 v7, 0x1\n    move-object/from16 v18, v3")
            print("    [+] plh.smali: Corrected v7=1 at goto_4.")
        elif ":goto_4\n    move-object/from16 v18, v3" in plh_c:
            plh_c = plh_c.replace(":goto_4\n    move-object/from16 v18, v3", ":goto_4\n    const/4 v7, 0x1\n\n    move-object/from16 v18, v3")
            print("    [+] plh.smali: Restored primitive int v7=1 at goto_4.")

        with open(plh_path, "w", encoding="utf-8") as f:
            f.write(plh_c)

        # Ensure Camera2 continuous requests in plh.smali use getCamera2NoiseReductionMode and getCamera2EdgeMode
        if "TomteInitHelper;->getNoiseReductionMode" in plh_c:
            plh_c = plh_c.replace("TomteInitHelper;->getNoiseReductionMode", "TomteInitHelper;->getCamera2NoiseReductionMode")
            print("    [+] plh.smali: Updated to TomteInitHelper.getCamera2NoiseReductionMode().")
        if "TomteInitHelper;->getEdgeMode" in plh_c:
            plh_c = plh_c.replace("TomteInitHelper;->getEdgeMode", "TomteInitHelper;->getCamera2EdgeMode")
            print("    [+] plh.smali: Updated to TomteInitHelper.getCamera2EdgeMode().")

        if "TomteInitHelper;->getCamera2EdgeMode" not in plh_c and "TomteInitHelper;->getCamera2NoiseReductionMode" in plh_c:
            edge_target = """    move-result-object v8

    sget-object v3, Ltpb;->a:Landroid/hardware/camera2/CaptureRequest$Key;

    if-eqz v3, :cond_a

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->EDGE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    new-instance v12, Lvaz;

    invoke-direct {v12, v4, v8}, Lvaz;-><init>(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V"""
            edge_repl = """    move-result-object v8

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getCamera2EdgeMode()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    sget-object v3, Ltpb;->a:Landroid/hardware/camera2/CaptureRequest$Key;

    if-eqz v3, :cond_a

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->EDGE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    new-instance v12, Lvaz;

    invoke-direct {v12, v4, v7}, Lvaz;-><init>(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V"""
            cond_a_target = """:cond_a
    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->EDGE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    new-instance v4, Lvaz;

    invoke-direct {v4, v3, v8}, Lvaz;-><init>(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V"""
            cond_a_repl = """:cond_a
    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->EDGE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    new-instance v4, Lvaz;

    invoke-direct {v4, v3, v7}, Lvaz;-><init>(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V"""
            if edge_target in plh_c:
                plh_c = plh_c.replace(edge_target, edge_repl)
            if cond_a_target in plh_c:
                plh_c = plh_c.replace(cond_a_target, cond_a_repl)
            print("    [+] plh.smali: EDGE_MODE hooked to TomteInitHelper.getCamera2EdgeMode().")

        with open(plh_path, "w", encoding="utf-8") as f:
            f.write(plh_c)

    # 6. Patch pin.smali: Bypass jsn fallback overwrite loop so dual-EV settings persist
    pin_path = os.path.join(APKTOOL_DIR, "smali", "pin.smali")
    if os.path.exists(pin_path):
        with open(pin_path, "r", encoding="utf-8") as f:
            pin_c = f.read()
        target_pin = """    iget-boolean v1, v0, Lptm;->g:Z

    if-nez v1, :cond_a

    iget-boolean v1, v0, Lptm;->h:Z

    if-eqz v1, :cond_b"""
        repl_pin = """    goto :cond_b"""
        if target_pin in pin_c:
            pin_c = pin_c.replace(target_pin, repl_pin)
            with open(pin_path, "w", encoding="utf-8") as f:
                f.write(pin_c)
            print("    [+] pin.smali: jsn continuous overwrite loop bypassed.")
        elif "goto :cond_b\\n\\n    :cond_a" in pin_c:
            print("    [+] pin.smali: jsn overwrite loop already bypassed.")

    # 7. Patch qdi.smali: Enable Camera Looks & Pro sliders (Highlights & Shadows) in Photo mode
    qdi_path = os.path.join(APKTOOL_DIR, "smali", "qdi.smali")
    if os.path.exists(qdi_path):
        with open(qdi_path, "r", encoding="utf-8") as f:
            qdi_c = f.read()
        target_qdi = """    invoke-virtual {v9}, Ltbp;->f()Z

    move-result v5

    if-eqz v5, :cond_6

    if-eqz v2, :cond_6"""
        if target_qdi in qdi_c:
            qdi_c = qdi_c.replace(target_qdi, "")
            with open(qdi_path, "w", encoding="utf-8") as f:
                f.write(qdi_c)
            print("    [+] qdi.smali: Pro controls (Highlights & Shadows) enabled in Photo mode.")
        elif ":cond_1\\n\\n    new-instance v2, Ladqa;" in qdi_c:
            print("    [+] qdi.smali: Pro controls in Photo mode already enabled.")

    # 8. Patch 11.1 Autofocus Session Listeners (puu, puo, pua, pul) to stop resetting pzj and pco to auto
    for cls_name in ["puu.smali", "puo.smali", "pua.smali", "pul.smali"]:
        cls_path = os.path.join(APKTOOL_DIR, "smali_classes2", cls_name)
        if os.path.exists(cls_path):
            with open(cls_path, "r", encoding="utf-8") as f:
                c = f.read()
            c_mod = re.sub(r'invoke-virtual \{[vp0-9]+\}, Lpzj;->f\(\)V', 'nop', c)
            c_mod = re.sub(r'invoke-virtual \{[vp0-9]+\}, Lpco;->a\(\)V', 'nop', c_mod)
            if c_mod != c:
                with open(cls_path, "w", encoding="utf-8") as f:
                    f.write(c_mod)
                print(f"    [+] {cls_name}: Autofocus exposure and tone curve reset calls eliminated.")
            else:
                print(f"    [+] {cls_name}: Autofocus resets already eliminated.")

    # 9. Patch Slider Timeout & UI Dismissal (kfc.smali, lts.smali) so manual EV does not snap back
    kfc_path = os.path.join(APKTOOL_DIR, "smali", "kfc.smali")
    if os.path.exists(kfc_path):
        with open(kfc_path, "r", encoding="utf-8") as f:
            c = f.read()
        target_kfc = """    check-cast p0, Lpzj;

    invoke-virtual {p0}, Lpzj;->f()V

    return-void"""
        repl_kfc = """    check-cast p0, Lpzj;

    nop

    return-void"""
        if target_kfc in c:
            c = c.replace(target_kfc, repl_kfc)
            with open(kfc_path, "w", encoding="utf-8") as f:
                f.write(c)
            print("    [+] kfc.smali: Slider timeout reset to auto eliminated.")
        elif "check-cast p0, Lpzj;\n\n    nop\n\n    return-void" in c:
            print("    [+] kfc.smali: Slider timeout reset already eliminated.")

    lts_path = os.path.join(APKTOOL_DIR, "smali", "lts.smali")
    if os.path.exists(lts_path):
        with open(lts_path, "r", encoding="utf-8") as f:
            c = f.read()
        target_lts_k = """    check-cast v0, Lpzj;

    invoke-virtual {v0}, Lpzj;->f()V

    :goto_0"""
        repl_lts_k = """    check-cast v0, Lpzj;

    nop

    :goto_0"""
        if target_lts_k in c:
            c = c.replace(target_lts_k, repl_lts_k)
            with open(lts_path, "w", encoding="utf-8") as f:
                f.write(c)
            print("    [+] lts.smali: lts.k() reset eliminated.")
        elif "check-cast v0, Lpzj;\n\n    nop\n\n    :goto_0" in c:
            print("    [+] lts.smali: lts.k() reset already eliminated.")

    # 10. Sync Looks fine-tuning without routing its tone sliders to Dual EV.
    qwh_path = os.path.join(APKTOOL_DIR, "smali_classes2", "qwh.smali")
    if os.path.exists(qwh_path):
        with open(qwh_path, "r", encoding="utf-8") as f:
            c = f.read()

        tone_entry = """.method public final l(IFZ)V
    .locals 5

    """
        tone_sync = "invoke-static {p1, p2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->updateToneFineTuning(IF)V"
        stock_tone = "iget-object v0, p0, Lqwh;->e:Lurt;"
        # Restore the stock method entry on trees with either old Dual EV bridge.
        legacy_tone = r"(?:invoke-static [^\n]+->updateToneFineTuning\(IF\)V\n\n    )?const/4 v0, 0x1\n.*?    :cond_qwh_hook_done\n    "
        c = re.sub(
            re.escape(tone_entry) + r"(?:" + legacy_tone + r")?" + re.escape(stock_tone),
            tone_entry + tone_sync + "\n\n    " + stock_tone,
            c, count=1, flags=re.DOTALL,
        )

        # 10b. Hook qwh.i (Color: Vibrance=0, Tint=1, Warmth=2)
        orig_qwh_i = """.method public final i(IFZ)V
    .locals 5

    iget-object v0, p0, Lqwh;->e:Lurt;"""
        repl_qwh_i = """.method public final i(IFZ)V
    .locals 5

    invoke-static {p1, p2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->updateColorFineTuning(IF)V

    iget-object v0, p0, Lqwh;->e:Lurt;"""
        if orig_qwh_i in c:
            c = c.replace(orig_qwh_i, repl_qwh_i, 1)

        # 10c. Connect qwh.j (Detail: Sharpness=0, Grain=1) to TomteInitHelper.updateDetailFineTuning
        orig_qwh_j = """.method public final j(IFZ)V
    .locals 5

    iget-object v0, p0, Lqwh;->e:Lurt;"""
        repl_qwh_j = """.method public final j(IFZ)V
    .locals 5

    invoke-static {p1, p2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->updateDetailFineTuning(IF)V

    iget-object v0, p0, Lqwh;->e:Lurt;"""
        if orig_qwh_j in c:
            c = c.replace(orig_qwh_j, repl_qwh_j, 1)

        with open(qwh_path, "w", encoding="utf-8") as f:
            f.write(c)
        print("    [+] qwh.smali: Tone, Color, and Detail fine-tuning sliders connected to TomteInitHelper.")

    # 10d. Patch izt.smali: Hook Reset All to TomteInitHelper.resetFineTuning()
    izt_path = os.path.join(APKTOOL_DIR, "smali", "izt.smali")
    if os.path.exists(izt_path):
        with open(izt_path, "r", encoding="utf-8") as f:
            c = f.read()
        orig_izt = """:pswitch_5
    iget-object p0, p0, Lizt;->a:Ljava/lang/Object;"""
        repl_izt = """:pswitch_5
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->resetFineTuning()V

    iget-object p0, p0, Lizt;->a:Ljava/lang/Object;"""
        if orig_izt in c:
            c = c.replace(orig_izt, repl_izt, 1)
            with open(izt_path, "w", encoding="utf-8") as f:
                f.write(c)
            print("    [+] izt.smali: Hooked Reset All to TomteInitHelper.resetFineTuning().")

    # 10e. Relabel Look 3 (sauce_shadows_label) to "Deep Shadows" to eliminate collision with Tone Shadows slider
    strings_path = os.path.join(APKTOOL_DIR, "res", "values", "strings.xml")
    if os.path.exists(strings_path):
        with open(strings_path, "r", encoding="utf-8") as f:
            c_str = f.read()
        if '<string name="sauce_shadows_label">Shadows</string>' in c_str:
            c_str = c_str.replace('<string name="sauce_shadows_label">Shadows</string>', '<string name="sauce_shadows_label">Deep Shadows</string>')
            with open(strings_path, "w", encoding="utf-8") as f:
                f.write(c_str)
            print("    [+] strings.xml: Relabeled sauce_shadows_label to 'Deep Shadows'.")

    # 11. Ensure pzq.smali preserves standard pzq.c initialization (twilight mode disabled by default)
    pzq_path = os.path.join(APKTOOL_DIR, "smali", "pzq.smali")
    if os.path.exists(pzq_path):
        with open(pzq_path, "r", encoding="utf-8") as f:
            c = f.read()
        forced_pzq = """    sget-object p4, Lkpf;->f:Lkps;

    invoke-virtual {p2, p4}, Lksf;->q(Lkps;)Z

    const/4 p4, 0x1

    iput-boolean p4, p0, Lpzq;->c:Z"""
        orig_pzq = """    sget-object p4, Lkpf;->f:Lkps;

    invoke-virtual {p2, p4}, Lksf;->q(Lkps;)Z

    move-result p4

    iput-boolean p4, p0, Lpzq;->c:Z"""
        if forced_pzq in c:
            c = c.replace(forced_pzq, orig_pzq)
            with open(pzq_path, "w", encoding="utf-8") as f:
                f.write(c)
            print("    [+] pzq.smali: pzq.c restored to feature flag (twilight AE bias eliminated).")
        else:
            print("    [+] pzq.smali: standard pzq.c preserved.")


patch_mzc_smali = patch_brightness_shadows_controllers

def patch_pro_controls_live():
    """Remove ISO/Shutter/Focus drag suppression for live response."""
    print("[*] Patching Pro Controls for live viewfinder response...")

    # 2. qaa.smali (ISO): Remove dragging suppression
    qaa_path = os.path.join(APKTOOL_DIR, "smali", "qaa.smali")
    if os.path.exists(qaa_path):
        with open(qaa_path, "r", encoding="utf-8") as f:
            c = f.read()
        target = """.method public final v(IZLsnw;)V
    .locals 2

    if-nez p2, :cond_0

    return-void

    :cond_0"""
        repl = """.method public final v(IZLsnw;)V
    .locals 2

    :cond_0"""
        if target in c:
            c = c.replace(target, repl, 1)
            with open(qaa_path, "w", encoding="utf-8") as f:
                f.write(c)
            print("    [+] qaa.smali (ISO): Removed dragging suppression (live ISO enabled)")
        else:
            print("    [+] qaa.smali (ISO): already patched")

    # 3. qbb.smali (Shutter Speed): Remove dragging suppression
    qbb_path = os.path.join(APKTOOL_DIR, "smali", "qbb.smali")
    if os.path.exists(qbb_path):
        with open(qbb_path, "r", encoding="utf-8") as f:
            c = f.read()
        target = """.method public final v(JZLsnw;)V
    .locals 1

    if-nez p3, :cond_0

    return-void

    :cond_0"""
        repl = """.method public final v(JZLsnw;)V
    .locals 1

    :cond_0"""
        if target in c:
            c = c.replace(target, repl, 1)
            with open(qbb_path, "w", encoding="utf-8") as f:
                f.write(c)
            print("    [+] qbb.smali (Shutter Speed): Removed dragging suppression (live Shutter enabled)")
        else:
            print("    [+] qbb.smali (Shutter Speed): already patched")

    # Show the shutter Auto reset as soon as the user sets a manual duration.
    qkv_path = os.path.join(APKTOOL_DIR, "smali", "qkv.smali")
    if os.path.exists(qkv_path):
        with open(qkv_path, "r", encoding="utf-8") as f:
            c = f.read()
        target = """    iput-object p1, v1, Lnzt;->g:Lj$/util/Optional;

    invoke-interface {v0, v1}, Lusf;->a(Ljava/lang/Object;)V

    iget-object p0, p0, Lqkv;->h:Lusf;"""
        replacement = target.replace(
            "    iget-object p0, p0, Lqkv;->h:Lusf;",
            "    const/4 v0, 0x0\n\n    invoke-virtual {p0, v0}, Lqkv;->A(Z)V\n\n"
            "    iget-object p0, p0, Lqkv;->h:Lusf;",
        )
        if target in c:
            with open(qkv_path, "w", encoding="utf-8") as f:
                f.write(c.replace(target, replacement, 1))

    # 4. nrn.smali (Manual Focus): Remove dragging suppression
    nrn_path = os.path.join(APKTOOL_DIR, "smali", "nrn.smali")
    if os.path.exists(nrn_path):
        with open(nrn_path, "r", encoding="utf-8") as f:
            c = f.read()
        target = """.method public final t(FZLsnw;)V
    .locals 4

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0"""
        repl = """.method public final t(FZLsnw;)V
    .locals 4

    :cond_0"""
        if target in c:
            c = c.replace(target, repl, 1)
            with open(nrn_path, "w", encoding="utf-8") as f:
                f.write(c)
            print("    [+] nrn.smali (Focus): Removed dragging suppression (live Focus enabled)")
        else:
            print("    [+] nrn.smali (Focus): already patched")

    # 5. wqz.smali (Manual White Balance / Temperature): Unblock wqz.J to unconditionally return Ling.b()
    wqz_path = os.path.join(APKTOOL_DIR, "smali", "wqz.smali")
    if os.path.exists(wqz_path):
        with open(wqz_path, "r", encoding="utf-8") as f:
            c = f.read()
        target = """.method public static synthetic J(Laeea;Lksf;)Lxwg;
    .locals 1

    sget-object v0, Lkld;->a:Lkps;

    invoke-virtual {p1, v0}, Lksf;->q(Lkps;)Z

    move-result p1

    if-eqz p1, :cond_0

    check-cast p0, Ling;

    invoke-virtual {p0}, Ling;->b()Lxwg;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object p0, Lxuz;->a:Lxuz;

    return-object p0
.end method"""
        repl = """.method public static synthetic J(Laeea;Lksf;)Lxwg;
    .locals 0

    check-cast p0, Ling;

    invoke-virtual {p0}, Ling;->b()Lxwg;

    move-result-object p0

    return-object p0
.end method"""
        if target in c:
            c = c.replace(target, repl, 1)
            with open(wqz_path, "w", encoding="utf-8") as f:
                f.write(c)
            print("    [+] wqz.smali: Unblocked wqz.J for Manual White Balance / Temperature slider")
        else:
            print("    [+] wqz.smali: already patched or target not found")

    # 6. odr.smali (Manual White Balance HAL Dispatch): Null-guard tdn.a and tdn.b
    odr_path = os.path.join(APKTOOL_DIR, "smali", "odr.smali")
    if os.path.exists(odr_path):
        with open(odr_path, "r", encoding="utf-8") as f:
            c = f.read()
        target = """    packed-switch v0, :pswitch_data_0

    check-cast p1, Lpqg;

    iget v0, p1, Lpqg;->a:I

    sget-object v1, Ltdn;->a:Landroid/hardware/camera2/CaptureRequest$Key;"""
        repl = """    packed-switch v0, :pswitch_data_0

    check-cast p1, Lpqg;

    sget-object v1, Ltdn;->a:Landroid/hardware/camera2/CaptureRequest$Key;

    if-eqz v1, :cond_skip_wb

    sget-object v0, Ltdn;->b:Landroid/hardware/camera2/CaptureRequest$Key;

    if-eqz v0, :cond_skip_wb

    iget v0, p1, Lpqg;->a:I"""
        if target in c and ":cond_skip_wb" not in c:
            c = c.replace(target, repl, 1)
            c = c.replace("invoke-interface {p0, p1}, Luoi;->t(Ljava/util/Set;)V\n\n    return-void\n\n    :pswitch_0",
                          "invoke-interface {p0, p1}, Luoi;->t(Ljava/util/Set;)V\n\n    :cond_skip_wb\n    return-void\n\n    :pswitch_0", 1)
            with open(odr_path, "w", encoding="utf-8") as f:
                f.write(c)
            print("    [+] odr.smali: Null-guarded tdn.a and tdn.b in manual AWB dispatch")
        else:
            print("    [+] odr.smali: already patched or target not found")

def patch_pro_iso_and_shutter_exposure():
    """Fix manual ISO slider ignored by Camera2 HAL until shutter speed is touched.
    Root cause:
    1. In psk.smali, CONTROL_AE_MODE was calculated by ORing shutter.isAuto and iso.isAuto.
       When ISO is manual but shutter is auto, CONTROL_AE_MODE remained 1 (ON), causing
       the HAL to ignore SENSOR_SENSITIVITY.
    2. In nku.smali, nku.o checked if BOTH ISO and shutter were present before setting
       CONTROL_AE_MODE = 0 (OFF).
    3. In qdy.smali, when shutter is auto, qef.b is 0L, which HAL rejects when AE is OFF.
       We fallback to TomteInitHelper.getLastExposureTime() which tracks real-time preview shutter.
    4. In qkw.smali, we hook qkw.is(Lvli;)V to cache non-zero preview exposure times in TomteInitHelper.
    """
    print("[*] Patching Pro ISO and Shutter exposure control (fixing manual ISO without touching shutter)...")

    def get_smali_path(name):
        for sub in ["smali", "smali_classes2", "smali_classes3", "smali_classes4"]:
            p = os.path.join(APKTOOL_DIR, sub, name)
            if os.path.exists(p):
                return p
        return None

    # 1. qkw.smali: Cache preview exposure time into TomteInitHelper
    qkw_path = get_smali_path("qkw.smali")
    if qkw_path and os.path.exists(qkw_path):
        with open(qkw_path, "r", encoding="utf-8") as f:
            c = f.read()
        target = "    invoke-virtual {v4, v6, v7}, Lqlb;->b(J)V\\n\\n    :cond_3"
        repl = "    invoke-virtual {v4, v6, v7}, Lqlb;->b(J)V\\n\\n    invoke-static {v6, v7}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->updateLastExposureTime(J)V\\n\\n    :cond_3"
        if "TomteInitHelper;->updateLastExposureTime" in c:
            print("    [+] qkw.smali: already hooked with updateLastExposureTime")
        elif "invoke-virtual {v4, v6, v7}, Lqlb;->b(J)V\n\n    :cond_3" in c:
            c = c.replace("invoke-virtual {v4, v6, v7}, Lqlb;->b(J)V\n\n    :cond_3",
                          "invoke-virtual {v4, v6, v7}, Lqlb;->b(J)V\n\n    invoke-static {v6, v7}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->updateLastExposureTime(J)V\n\n    :cond_3", 1)
            with open(qkw_path, "w", encoding="utf-8") as f:
                f.write(c)
            print("    [+] qkw.smali: hooked updateLastExposureTime")
        else:
            print("    [!] Warning: qkw.smali target not found")

    # 2. qdy.smali: Fallback to cached exposure time when qef.b <= 0L
    qdy_path = get_smali_path("qdy.smali")
    if qdy_path and os.path.exists(qdy_path):
        with open(qdy_path, "r", encoding="utf-8") as f:
            c = f.read()
        target = """    :pswitch_13
    check-cast p1, Lqef;

    iget-wide p0, p1, Lqef;->b:J

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;"""
        repl = """    :pswitch_13
    check-cast p1, Lqef;

    iget-wide p0, p1, Lqef;->b:J

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sanitizeExposureTime(J)Ljava/lang/Long;"""
        if "TomteInitHelper;->sanitizeExposureTime" in c or "TomteInitHelper;->getLastExposureTime" in c:
            print("    [+] qdy.smali: already hooked with sanitizeExposureTime fallback")
        elif target in c:
            c = c.replace(target, repl, 1)
            with open(qdy_path, "w", encoding="utf-8") as f:
                f.write(c)
            print("    [+] qdy.smali: hooked getLastExposureTime fallback")
        else:
            print("    [!] Warning: qdy.smali target not found")

    # 3. psk.smali: Map CONTROL_AE_MODE to iso.isAuto (OFF when ISO is manual)
    psk_path = get_smali_path("psk.smali")
    if psk_path and os.path.exists(psk_path):
        with open(psk_path, "r", encoding="utf-8") as f:
            c = f.read()
        target = """    invoke-static {v7}, Lurp;->a(Lurt;)Lurt;

    move-result-object v7

    new-instance v8, Lqdy;"""
        repl = """    invoke-static {v7}, Lurp;->a(Lurt;)Lurt;

    move-result-object v7

    move-object v7, v8

    new-instance v8, Lqdy;"""
        if "move-object v7, v8\n\n    new-instance v8, Lqdy;" in c:
            print("    [+] psk.smali: already patched to bind AE mode to iso.isAuto")
        elif target in c:
            c = c.replace(target, repl, 1)
            with open(psk_path, "w", encoding="utf-8") as f:
                f.write(c)
            print("    [+] psk.smali: bound AE mode to iso.isAuto (CONTROL_AE_MODE_OFF when ISO manual)")
        else:
            print("    [!] Warning: psk.smali target not found")

    # 4. nku.smali: Set CONTROL_AE_MODE = 0 whenever ISO is manual (remove secondary shutter check)
    nku_path = get_smali_path("nku.smali")
    if nku_path and os.path.exists(nku_path):
        with open(nku_path, "r", encoding="utf-8") as f:
            c = f.read()
        target = """    if-eqz v8, :cond_3

    iget-object v3, p2, Lnzu;->f:Lj$/util/Optional;

    invoke-virtual {v3}, Lj$/util/Optional;->isPresent()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p2, Lnzu;->g:Lj$/util/Optional;

    invoke-virtual {v3}, Lj$/util/Optional;->isPresent()Z

    move-result v3

    if-eqz v3, :cond_2

    move-object v3, v1

    check-cast v3, Lvef;

    iput-object v4, v3, Lvef;->e:Ljava/lang/Integer;"""
        repl = """    if-eqz v8, :cond_3

    iget-object v3, p2, Lnzu;->f:Lj$/util/Optional;

    invoke-virtual {v3}, Lj$/util/Optional;->isPresent()Z

    move-result v3

    if-eqz v3, :cond_2

    move-object v3, v1

    check-cast v3, Lvef;

    iput-object v4, v3, Lvef;->e:Ljava/lang/Integer;"""
        if "Lnzu;->g:Lj$/util/Optional;" not in c and "Lnzu;->f:Lj$/util/Optional;" in c:
            print("    [+] nku.smali: already patched (AE mode OFF on ISO manual)")
        elif target in c:
            c = c.replace(target, repl, 1)
            with open(nku_path, "w", encoding="utf-8") as f:
                f.write(c)
            print("    [+] nku.smali: removed secondary shutter check in nku.o")
        else:
            print("    [!] Warning: nku.smali target not found")

def patch_sauce_onboarding():
    print("[*] Patching Sauce Onboarding & Pixel Looks Tutorial...")

    # 1. Patch qvw.smali (was qlr): Force qvw.d = true so "Choose a Camera Look" preference is created
    qvw_path = os.path.join(APKTOOL_DIR, "smali_classes2", "qvw.smali")
    if os.path.exists(qvw_path):
        with open(qvw_path, "r", encoding="utf-8") as f:
            content = f.read()
        target = "iput-boolean p1, p0, Lqvw;->d:Z"
        replacement = "const/4 p1, 0x1\n\n    iput-boolean p1, p0, Lqvw;->d:Z"
        if target in content and "const/4 p1, 0x1\n\n    iput-boolean p1, p0, Lqvw;->d:Z" not in content:
            content = content.replace(target, replacement, 1)
            with open(qvw_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] qvw.smali: Forced qvw.d = true (unlocking 'Choose a Camera Look' preference).")
        elif "const/4 p1, 0x1\n\n    iput-boolean p1, p0, Lqvw;->d:Z" in content:
            print("    [+] qvw.smali: already patched.")
        else:
            print("    [!] Warning: qvw.smali target not found.")

    # 2. Patch rxh.smali (was rmn): Force rxh.p = true so device eligibility check passes in first-run getting-started flow
    rxh_path = os.path.join(APKTOOL_DIR, "smali", "rxh.smali")
    if os.path.exists(rxh_path):
        with open(rxh_path, "r", encoding="utf-8") as f:
            content = f.read()
        target = "iput-boolean p1, p0, Lrxh;->p:Z"
        replacement = "const/4 p1, 0x1\n\n    iput-boolean p1, p0, Lrxh;->p:Z"
        if target in content and "const/4 p1, 0x1\n\n    iput-boolean p1, p0, Lrxh;->p:Z" not in content:
            content = content.replace(target, replacement, 1)
            with open(rxh_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] rxh.smali: Forced rxh.p = true (enabling onboarding prompt).")
        elif "const/4 p1, 0x1\n\n    iput-boolean p1, p0, Lrxh;->p:Z" in content:
            print("    [+] rxh.smali: already patched.")
        else:
            print("    [!] Warning: rxh.smali target not found.")

    # The Camera Looks help button lives in izt.onClick on this base version.
    help_path = Path(APKTOOL_DIR) / "smali" / "izt.smali"
    content = help_path.read_text(encoding="utf-8")
    original = r'(?m)^    :pswitch_2\n    new-instance p1, Landroid/content/Intent;\n\n    const-string v0, "https://g.co/pixeltips/tips_camera_looks"\n.*?^    return-void'
    local_help = """    :pswitch_2
    iget-object p0, p0, Lizt;->a:Ljava/lang/Object;

    check-cast p0, Landroid/content/Context;

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->showCameraLooksHelp(Landroid/content/Context;)V

    return-void"""
    if "->showCameraLooksHelp(" not in content:
        content, count = re.subn(original, local_help, content, count=1, flags=re.DOTALL)
        if count != 1:
            raise ValueError("Camera Looks help button was not found in izt.smali")
        help_path.write_text(content, encoding="utf-8")


def patch_creator_suite_smali():
    print("[*] Patching Creator Suite (Granite, Biotite, Mica, Slate, Basalt, Project Album)...")
    # 1. kow.smali (was kid.smali)
    kow_path = os.path.join(APKTOOL_DIR, "smali", "kow.smali")
    if os.path.exists(kow_path):
        with open(kow_path, "r", encoding="utf-8") as f:
            content = f.read()

        def replace_static_method(src, name):
            m_start = src.find(f".method public static final {name}(Lksf;)Z")
            if m_start == -1:
                return src
            m_end = src.find(".end method", m_start) + len(".end method")
            new_m = f""".method public static final {name}(Lksf;)Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method"""
            return src[:m_start] + new_m + src[m_end:]

        for m in ["a", "b", "c", "d", "e", "f", "g"]:
            content = replace_static_method(content, m)

        with open(kow_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] kow.smali: enabled all Creator Suite feature getters (a-g -> true).")

    # 2. kww.smali (was kqc.smali) - Hide and disable "Save to a project" (pa_/pam_) to prevent gRPC errors with Photos
    kww_path = os.path.join(APKTOOL_DIR, "smali", "kww.smali")
    if os.path.exists(kww_path):
        with open(kww_path, "r", encoding="utf-8") as f:
            content = f.read()

        def replace_method(src, decl, body):
            m_start = src.find(decl)
            if m_start == -1:
                return src
            m_end = src.find(".end method", m_start) + len(".end method")
            new_m = f"""{decl}
{body}
.end method"""
            return src[:m_start] + new_m + src[m_end:]

        content = replace_method(content, ".method public final q(Lppk;)Z", "    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0")
        content = replace_method(content, ".method public final u(Lppk;)Z", "    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0")
        content = replace_method(content, ".method public final l(Lppk;)V", "    .locals 0\n\n    return-void")
        content = replace_method(content, ".method public final k(Lppk;)V", "    .locals 0\n\n    return-void")

        with open(kww_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] kww.smali: hid and neutralized 'Save to a project' button (q/u -> false, l/k -> no-op).")

    # 3. ksf.smali (was klm.smali) - Ensure Creator Suite flags intercepted in q(Lkps;)Z and x(Lkps;)Z
    ksf_path = os.path.join(APKTOOL_DIR, "smali_classes2", "ksf.smali")
    if os.path.exists(ksf_path):
        with open(ksf_path, "r", encoding="utf-8") as f:
            content = f.read()

        flags = [
            "camera.enable_granite",
            "camera.enable_biotite",
            "camera.enable_mica",
            "camera.enable_slate",
            "camera.enable_basalt",
            "camera.biotite_auto_scroll",
            "camera.enable_macro_focus_badging",
            "camera.enable_boba_jelly",
            "camera.boba_jelly_eligible",
            "camera.ark_enabled",
            "camera.ark_focus_available",
            "camera.ark_edge_hex",
            "camera.ark_shutter_speed_available",
            "camera.ark_ISO_available",
            "camera.ark_lens_selector_available",
            "camera.ark_lens_selector",
            "camera.crawfish",
            "camera.raw_mode",
            "camera.enable_raw_setting",
        ]

        q_start = content.find(".method public final q(Lkps;)Z")
        if q_start != -1:
            q_end = content.find(".end method", q_start)
            q_body = content[q_start:q_end]
            if "camera.enable_granite" not in q_body:
                chain = ""
                for idx, flag in enumerate(flags):
                    next_label = f"cond_check_creator_{idx+1}" if idx+1 < len(flags) else "cond_check_orig"
                    chain += f"""    const-string v1, "{flag}"

    invoke-virtual {{v0, v1}}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :{next_label}

    const/4 v0, 0x1

    return v0

    :{next_label}
"""
                target_marker = "iget-object v0, p0, Lksf;->b:Ljava/util/Map;"
                t_idx = content.find(target_marker, q_start)
                if t_idx != -1 and t_idx < q_end:
                    content = content[:t_idx] + chain + content[t_idx:]

        x_start = content.find(".method public final x(Lkps;)Z")
        if x_start != -1:
            x_end = content.find(".end method", x_start)
            x_body = content[x_start:x_end]
            if "camera.lasagna" not in x_body:
                chain = ""
                for idx, flag in enumerate(flags):
                    next_label = f"cond_check_creator_x_{idx+1}" if idx+1 < len(flags) else "cond_check_orig_x"
                    chain += f"""    const-string v1, "{flag}"

    invoke-virtual {{v0, v1}}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :{next_label}

    const/4 v0, 0x1

    return v0

    :{next_label}
"""
                new_x = f""".method public final x(Lkps;)Z
    .locals 3

    if-eqz p1, :cond_check_orig_x

    iget-object v0, p1, Lkpq;->a:Ljava/lang/String;

    if-eqz v0, :cond_check_orig_x

    const-string v1, "camera.lasagna"

    invoke-virtual {{v0, v1}}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_creator_x_0

    const/4 v0, 0x0

    return v0

    :cond_check_creator_x_0
{chain}"""
                target_marker_x = "iget-object p0, p0, Lksf;->b:Ljava/util/Map;"
                t_idx_x = content.find(target_marker_x, x_start)
                if t_idx_x != -1 and t_idx_x < x_end:
                    content = content[:x_start] + new_x + content[t_idx_x:]

        with open(ksf_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] ksf.smali: Creator Suite flags intercepted in q(Lkps;) and x(Lkps;).")

def patch_sof_smali():
    print("[*] Patching sof.smali (Mode change hook for Looks scoping, was sdo)...")
    sof_path = os.path.join(APKTOOL_DIR, "smali", "sof.smali")
    if not os.path.exists(sof_path):
        print("    [!] Warning: sof.smali not found.")
        return
    with open(sof_path, "r", encoding="utf-8") as f:
        content = f.read()

    # Hook sof.P(Ltbp;)V — the mode setter method
    target = """.method private final P(Ltbp;)V
    .locals 4

    iget-object v0, p0, Lsof;->f:Ltbp;

    iput-object v0, p0, Lsof;->x:Ltbp;

    iput-object p1, p0, Lsof;->f:Ltbp;"""

    replacement = """.method private final P(Ltbp;)V
    .locals 4

    iget-object v0, p0, Lsof;->f:Ltbp;

    iput-object v0, p0, Lsof;->x:Ltbp;

    iput-object p1, p0, Lsof;->f:Ltbp;

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->setCurrentMode(I)V"""

    if target in content:
        content = content.replace(target, replacement)
        with open(sof_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] sof.smali: Mode change hook injected for TomteInitHelper.")
    elif "setCurrentMode" in content:
        print("    [+] sof.smali: already patched with setCurrentMode.")
    else:
        print("    [!] Warning: sof.smali target block not found.")

def patch_izk_smali():
    print("[*] Patching izk.smali (Unlocking Camera Looks and Quick Access across all photo modes, was isk)...")
    izk_path = os.path.join(APKTOOL_DIR, "smali", "izk.smali")
    if not os.path.exists(izk_path):
        print("    [!] Warning: izk.smali not found.")
        return
    with open(izk_path, "r", encoding="utf-8") as f:
        content = f.read()
    m_start = content.find(".method public final a(Ltbp;)Z")
    if m_start != -1:
        m_end = content.find(".end method", m_start) + len(".end method")
        new_m = """.method public final a(Ltbp;)Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method"""
        content = content[:m_start] + new_m + content[m_end:]

    b_start = content.find(".method public final b(Ltbp;)Z")
    if b_start != -1:
        b_end = content.find(".end method", b_start) + len(".end method")
        new_b = """.method public final b(Ltbp;)Z
    .locals 0

    sget-object p0, Ltbp;->h:Ltbp;

    if-eq p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method"""
        content = content[:b_start] + new_b + content[b_end:]

    with open(izk_path, "w", encoding="utf-8") as f:
        f.write(content)
    print("    [+] izk.smali: a() and b() patched successfully.")

def patch_dual_exposure_viewfinder():
    print("[*] Patching Dual Exposure & Shadows sliders for viewfinder (nzx, nzr, nia)...")
    
    # 1. Patch nzx.smali: Make a()Z return true unconditionally (isDisplayable)
    nzx_path = os.path.join(APKTOOL_DIR, "smali", "nzx.smali")
    if os.path.exists(nzx_path):
        with open(nzx_path, "r", encoding="utf-8") as f:
            content = f.read()
        target = """.method public final a()Z
    .locals 1

    sget-object v0, Lnzx;->d:Lnzx;

    invoke-virtual {p0, v0}, Lnzx;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lnzx;->e:Lnzx;

    invoke-virtual {p0, v0}, Lnzx;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method"""
        replacement = """.method public final a()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method"""
        if target in content:
            content = content.replace(target, replacement)
            with open(nzx_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] nzx.smali: a() patched to return true (displayable on viewfinder).")
        elif "const/4 v0, 0x1\n\n    return v0\n.end method" in content:
            print("    [+] nzx.smali: a() already patched.")
        else:
            print("    [!] Warning: nzx.smali target not found.")

    # 2. Patch nzr.smali: G(Lnzx;)Z bypass for DUAL_EXPOSURE, SINGLE_EXPOSURE, WHITEBALANCE, TOMTE
    nzr_path = os.path.join(APKTOOL_DIR, "smali", "nzr.smali")
    if os.path.exists(nzr_path):
        with open(nzr_path, "r", encoding="utf-8") as f:
            content = f.read()
        target_g = """.method public final declared-synchronized G(Lnzx;)Z
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lnzr;->k:Loba;

    invoke-virtual {v0, p1}, Loba;->n(Lnzx;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1"""
        replacement_g = """.method public final declared-synchronized G(Lnzx;)Z
    .locals 2

    monitor-enter p0

    :try_start_0
    sget-object v0, Lnzx;->a:Lnzx;

    if-eq p1, v0, :cond_ret_true

    sget-object v0, Lnzx;->b:Lnzx;

    if-eq p1, v0, :cond_ret_true

    sget-object v0, Lnzx;->c:Lnzx;

    if-eq p1, v0, :cond_ret_true

    sget-object v0, Lnzx;->j:Lnzx;

    if-eq p1, v0, :cond_ret_true

    sget-object v0, Lnzx;->k:Lnzx;

    if-eq p1, v0, :cond_ret_true

    sget-object v0, Lnzx;->l:Lnzx;

    if-eq p1, v0, :cond_ret_true

    sget-object v0, Lnzx;->m:Lnzx;

    if-eq p1, v0, :cond_ret_true

    sget-object v0, Lnzx;->n:Lnzx;

    if-ne p1, v0, :cond_check_orig

    :cond_ret_true
    const/4 v0, 0x1

    monitor-exit p0

    return v0

    :cond_check_orig
    iget-object v0, p0, Lnzr;->k:Loba;

    invoke-virtual {v0, p1}, Loba;->n(Lnzx;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1"""
        if target_g in content:
            content = content.replace(target_g, replacement_g)
            print("    [+] nzr.smali: G(Lnzx;)Z hooked for EXPOSURE, WB, and TOMTE.")
        elif "sget-object v0, Lnzx;->j:Lnzx;" not in content and "sget-object v0, Lnzx;->c:Lnzx;" in content:
            content = content.replace("sget-object v0, Lnzx;->c:Lnzx;\n\n    if-ne p1, v0, :cond_check_orig",
                                      "sget-object v0, Lnzx;->c:Lnzx;\n\n    if-eq p1, v0, :cond_ret_true\n\n    sget-object v0, Lnzx;->j:Lnzx;\n\n    if-eq p1, v0, :cond_ret_true\n\n    sget-object v0, Lnzx;->k:Lnzx;\n\n    if-eq p1, v0, :cond_ret_true\n\n    sget-object v0, Lnzx;->l:Lnzx;\n\n    if-eq p1, v0, :cond_ret_true\n\n    sget-object v0, Lnzx;->m:Lnzx;\n\n    if-eq p1, v0, :cond_ret_true\n\n    sget-object v0, Lnzx;->n:Lnzx;\n\n    if-ne p1, v0, :cond_check_orig")
            print("    [+] nzr.smali: G(Lnzx;)Z updated with TOMTE controls.")
        elif "cond_ret_true" in content:
            print("    [+] nzr.smali: G(Lnzx;)Z already hooked.")

        # Also patch nzr.smali: e(Llsx;)V to support both DUAL and DUAL_INDEPENDENT
        target_e = """    sget-object v1, Llsx;->c:Llsx;

    invoke-virtual {p1, v1}, Llsx;->equals(Ljava/lang/Object;)Z

    move-result p1

    sget-object v1, Lnzx;->b:Lnzx;

    invoke-virtual {p0, v1, v0}, Lnzr;->v(Lnzx;Z)V

    sget-object v0, Lnzx;->a:Lnzx;

    invoke-virtual {p0, v0, p1}, Lnzr;->v(Lnzx;Z)V"""

        replacement_e = """    sget-object v1, Llsx;->c:Llsx;

    invoke-virtual {p1, v1}, Llsx;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_dual_mode

    sget-object v1, Llsx;->b:Llsx;

    invoke-virtual {p1, v1}, Llsx;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_not_dual_mode

    :cond_dual_mode
    const/4 p1, 0x1

    goto :goto_dual_mode

    :cond_not_dual_mode
    const/4 p1, 0x0

    :goto_dual_mode
    sget-object v1, Lnzx;->b:Lnzx;

    invoke-virtual {p0, v1, v0}, Lnzr;->v(Lnzx;Z)V

    sget-object v0, Lnzx;->a:Lnzx;

    invoke-virtual {p0, v0, p1}, Lnzr;->v(Lnzx;Z)V"""

        if target_e in content:
            content = content.replace(target_e, replacement_e)
            print("    [+] nzr.smali: e(Llsx;)V updated to enable dual sliders on DUAL and DUAL_INDEPENDENT.")
        elif "goto_dual_mode" in content:
            print("    [+] nzr.smali: e(Llsx;)V already updated.")

        with open(nzr_path, "w", encoding="utf-8") as f:
            f.write(content)

    # 3. Patch nia.smali: Force dual exposure sliders (register Exposure, omit duplicate Shadows)
    nia_path = os.path.join(APKTOOL_DIR, "smali", "nia.smali")
    if os.path.exists(nia_path):
        with open(nia_path, "r", encoding="utf-8") as f:
            content = f.read()

        target_nia = """    sget-object v3, Lkpf;->f:Lkps;

    invoke-virtual {v1, v3}, Lksf;->q(Lkps;)Z

    move-result v3

    const v10, 0x7f13049c"""

        replacement_nia = """    sget-object v3, Lkpf;->f:Lkps;

    invoke-virtual {v1, v3}, Lksf;->q(Lkps;)Z

    const/4 v3, 0x1

    const v10, 0x7f13049c"""

        if target_nia in content:
            content = content.replace(target_nia, replacement_nia)
            print("    [+] nia.smali: Dual exposure branch forced.")

        with open(nia_path, "w", encoding="utf-8") as f:
            f.write(content)

def patch_dual_ev_ctrl_and_slider_sync():
    print("[*] Patching DualEvCtrl (ptm, pzj) and Slider Sync (lts) for full dynamic exposure range & sync...")
    
    # Use Camera's session flag to select one exposure path. Older sessions
    # with Twilight disabled can still use the legacy controller.
    ptm_path = Path(APKTOOL_DIR) / "smali" / "ptm.smali"
    ptm = ptm_path.read_text(encoding="utf-8")
    forced_legacy = "    const/4 p1, 0x0\n\n    iput-boolean p1, p0, Lptm;->g:Z"
    stock_selection = "    move-result p1\n\n    iput-boolean p1, p0, Lptm;->g:Z"
    ptm_path.write_text(ptm.replace(forced_legacy, stock_selection, 1), encoding="utf-8")

    # 2. pzj.smali: Linear shadow exponent (1.0f), forced i()Z return true, and g()V unconditional set
    pzj_path = os.path.join(APKTOOL_DIR, "smali", "pzj.smali")
    if os.path.exists(pzj_path):
        with open(pzj_path, "r", encoding="utf-8") as f:
            content = f.read()
        
        # 2a. Linear shadow exponent r = 1.0f in pzj.n
        target_r = """    iget p1, p0, Lpzj;->i:F

    invoke-static {p1, p3, p2}, Lyzu;->bn(FFF)F

    move-result p1

    float-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->log(D)D

    move-result-wide p1

    div-double/2addr v0, p1

    double-to-float p1, v0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lpzj;->r:Ljava/lang/Float;"""
        repl_r = """    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lpzj;->r:Ljava/lang/Float;"""
        if target_r in content:
            content = content.replace(target_r, repl_r)
            print("    [+] pzj.smali: Linear shadow exponent (1.0f) injected.")
        elif "const/high16 p1, 0x3f800000" in content:
            print("    [+] pzj.smali: shadow exponent already linearized.")

        # Ensure field f in pzj.smali is public
        content = content.replace(".field private final f:Lpco;", ".field public final f:Lpco;")

        # 2b. pzj.i()Z return true
        target_i = """.method public final declared-synchronized i()Z
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lpzj;->t:Lurt;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lurt;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lpzm;

    iget-boolean v0, v0, Lpzm;->a:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lpzj;->t:Lurt;

    invoke-interface {v0}, Lurt;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lpzm;

    iget-boolean v0, v0, Lpzm;->b:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :cond_0
    monitor-exit p0

    const/4 p0, 0x0

    return p0
.end method"""
        replacement_i = """.method public final declared-synchronized i()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method"""
        if target_i in content:
            content = content.replace(target_i, replacement_i)
            print("    [+] pzj.smali: i()Z forced to return true.")
        elif ".method public final declared-synchronized i()Z\\n    .locals 1\\n\\n    const/4 v0, 0x1\\n\\n    return v0\\n.end method" in content:
            print("    [+] pzj.smali: i()Z already returns true.")

        # 2c. pzj.g()V remove goto bypass
        target_g = """    iget-boolean v0, p0, Lpzj;->e:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0"""
        replacement_g = """    nop

    nop

    nop

    :cond_0"""
        if target_g in content:
            content = content.replace(target_g, replacement_g)
            print("    [+] pzj.smali: g()V early exit bypassed.")
        elif "nop\\n\\n    nop\\n\\n    nop\\n\\n    :cond_0" in content:
            print("    [+] pzj.smali: g()V already patched.")

        # 2d. pzj.a(FF)Lpzi: normalize p1, p2 < 0.0f to 0.5f neutral baseline
        target_a_norm = """    invoke-static {p1}, Lpzj;->p(F)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-static {p2}, Lpzj;->p(F)Z

    move-result v1

    if-eqz v1, :cond_7"""
        repl_a_norm = """    invoke-static {p1}, Lpzj;->p(F)Z

    move-result v1

    if-nez v1, :cond_p1_ok

    const/high16 p1, 0x3f000000    # 0.5f

    :cond_p1_ok
    invoke-static {p2}, Lpzj;->p(F)Z

    move-result v1

    if-nez v1, :cond_p2_ok

    const/high16 p2, 0x3f000000    # 0.5f

    :cond_p2_ok"""
        if target_a_norm in content:
            content = content.replace(target_a_norm, repl_a_norm)
            print("    [+] pzj.smali: p1 & p2 input normalization to 0.5f injected.")
        elif ":cond_p1_ok" in content:
            print("    [+] pzj.smali: p1 & p2 input normalization already injected.")

        # 2d_fallback. pzj.s (Lvgr;) null fallback
        target_vgr = """    iget-object v0, p0, Lpzj;->s:Lvgr;

    if-eqz v0, :cond_7"""
        repl_vgr = """    iget-object v0, p0, Lpzj;->s:Lvgr;

    if-nez v0, :cond_vgr_ok

    const v0, 0x3e2aaaab    # 0.16666667f

    const/high16 v1, -0x40000000    # -2.0f

    const/high16 v2, 0x40000000    # 2.0f

    goto :cond_vgr_done

    :cond_vgr_ok"""
        if target_vgr in content:
            content = content.replace(target_vgr, repl_vgr)
            content = content.replace("mul-float/2addr v2, v0\\n\\n    iget-object v3, p0, Lpzj;->o:Ljava/lang/Float;",
                                      "mul-float/2addr v2, v0\\n\\n    :cond_vgr_done\\n    iget-object v3, p0, Lpzj;->o:Ljava/lang/Float;")
            print("    [+] pzj.smali: Lvgr fallback injected for Dual EV when vgr is null.")
        elif ":cond_vgr_done" in content:
            print("    [+] pzj.smali: Lvgr fallback already injected.")

        # 2e. pzj.a(FF)Lpzi: force dual-EV branch goto :cond_2
        target_a_single = """    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    if-eqz p1, :cond_2"""
        repl_a_single = """    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    goto :cond_2"""
        if target_a_single in content:
            content = content.replace(target_a_single, repl_a_single)
            print("    [+] pzj.smali: forced dual-EV branch goto :cond_2.")
        elif "goto :cond_2" in content:
            print("    [+] pzj.smali: dual-EV branch already forced.")

        # 2f. pzj.a(FF)Lpzi: remove 0 EV corruption to -1
        target_a_ev0 = """    if-nez p2, :cond_3

    const/4 p2, -0x1

    :cond_3
    move v6, p2"""
        repl_a_ev0 = """    move v6, p2"""
        if target_a_ev0 in content:
            content = content.replace(target_a_ev0, repl_a_ev0)
            print("    [+] pzj.smali: removed 0 EV corruption to -1.")

        # 2g. pzj.a(FF)Lpzi: bypass u.get() early exit to ensure sliders always compute dual EV
        target_a_u = """    iget-object v0, p0, Lpzj;->u:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2"""
        if target_a_u in content:
            content = content.replace(target_a_u, "")
            print("    [+] pzj.smali: u check bypassed in a(FF).")

        # 2h. pzj.a(FF)Lpzi: bypass baseline computation when sliders are neutral (0.5f, 0.5f) to ensure full HAL Auto-Exposure on startup
        target_a_baseline = """:cond_vgr_done

    iget-object v3, p0, Lpzj;->o:Ljava/lang/Float;"""
        repl_a_baseline = """:cond_vgr_done

    const/high16 v3, 0x3f000000    # 0.5f

    cmpl-float v3, p1, v3

    if-nez v3, :cond_check_baseline

    const/high16 v3, 0x3f000000    # 0.5f

    cmpl-float v3, p2, v3

    if-nez v3, :cond_check_baseline

    const/4 v3, 0x0

    iput-object v3, p0, Lpzj;->o:Ljava/lang/Float;

    iput-object v3, p0, Lpzj;->p:Ljava/lang/Float;

    iput-object v3, p0, Lpzj;->q:Ljava/lang/Float;

    iput-object v3, p0, Lpzj;->r:Ljava/lang/Float;

    goto/16 :goto_1

    :cond_check_baseline
    iget-object v3, p0, Lpzj;->o:Ljava/lang/Float;"""
        if target_a_baseline in content and ":cond_check_baseline" not in content:
            content = content.replace(target_a_baseline, repl_a_baseline)
            print("    [+] pzj.smali: Neutral slider bypass injected (full Auto-Exposure on startup).")

        # Eliminate fallback 1.0f that freezes dark underexposure on startup
        fallback_target = """:cond_init_baseline
    iget-object v3, p0, Lpzj;->l:Ljava/lang/Float;

    if-eqz v3, :cond_fallback_lmn

    iget-object v3, p0, Lpzj;->m:Ljava/lang/Float;

    if-eqz v3, :cond_fallback_lmn

    iget-object v3, p0, Lpzj;->n:Ljava/lang/Float;

    if-nez v3, :cond_copy_lmn

    :cond_fallback_lmn
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iput-object v3, p0, Lpzj;->l:Ljava/lang/Float;

    iput-object v3, p0, Lpzj;->m:Ljava/lang/Float;

    iput-object v3, p0, Lpzj;->n:Ljava/lang/Float;

    :cond_copy_lmn"""
        fallback_repl = """:cond_init_baseline
    iget-object v3, p0, Lpzj;->l:Ljava/lang/Float;

    if-nez v3, :cond_check_m

    goto/16 :goto_1

    :cond_check_m
    iget-object v3, p0, Lpzj;->m:Ljava/lang/Float;

    if-nez v3, :cond_check_n

    goto/16 :goto_1

    :cond_check_n
    iget-object v3, p0, Lpzj;->n:Ljava/lang/Float;

    if-nez v3, :cond_copy_lmn

    goto/16 :goto_1

    :cond_copy_lmn"""
        if fallback_target in content:
            content = content.replace(fallback_target, fallback_repl)
            print("    [+] pzj.smali: 1.0f underexposure fallback removed and replaced with null-safe HAL check.")
        elif ":cond_check_m" in content:
            print("    [+] pzj.smali: null-safe HAL check already present.")

        with open(pzj_path, "w", encoding="utf-8") as f:
            f.write(content)

    # 2i. pqs.smali: Gate vae.t submission on Lpzi.b > 0.0f and clear repeating overrides on neutral/startup via vae.n
    pqs_path = os.path.join(APKTOOL_DIR, "smali", "pqs.smali")
    if os.path.exists(pqs_path):
        with open(pqs_path, "r", encoding="utf-8") as f:
            content = f.read()

        target_pqs_vae = """    check-cast p0, Landroid/hardware/camera2/CaptureRequest$Key;

    iget v2, v1, Lpzi;->e:I"""
        repl_pqs_vae = """    check-cast p0, Landroid/hardware/camera2/CaptureRequest$Key;

    iget v2, v1, Lpzi;->b:F

    const/4 v5, 0x0

    cmpl-float v2, v2, v5

    if-lez v2, :cond_clear_ae

    iget v2, v1, Lpzi;->e:I"""

        target_pqs_tail = """    invoke-interface {v0, p0}, Lvae;->t(Ljava/util/Set;)V

    return-void"""
        repl_pqs_tail = """    invoke-interface {v0, p0}, Lvae;->t(Ljava/util/Set;)V

    return-void

    :cond_clear_ae
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onVideoExposureSliderReset(Lvae;)V

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0, v1}, Lyrh;->I(Ljava/lang/Object;Ljava/lang/Object;)Lyrh;

    move-result-object p0

    invoke-interface {v0, p0}, Lvae;->n(Ljava/util/Set;)V

    return-void"""
        if target_pqs_vae in content and ":cond_clear_ae" not in content:
            content = content.replace(target_pqs_vae, repl_pqs_vae)
            content = content.replace(target_pqs_tail, repl_pqs_tail)
            print("    [+] pqs.smali: Repeating request submission gated on Lpzi.b > 0.0f with vae.n AE clearance.")
            with open(pqs_path, "w", encoding="utf-8") as f:
                f.write(content)

    # 3. lts.smali: Modulo-2 enum mapping & dual slider synchronization
    lts_path = os.path.join(APKTOOL_DIR, "smali", "lts.smali")
    if os.path.exists(lts_path):
        with open(lts_path, "r", encoding="utf-8") as f:
            content = f.read()

        # Twilight EVC and brightness-bias are separate enum cases.
        content = content.replace("    rem-int/lit8 v0, v0, 0x2\n\n", "", 1)

        # Reset baseline in h()
        target_lts_reset = """    iget-object v2, p0, Llts;->v:Lusf;

    const/high16 v3, -0x40800000    # -1.0f"""
        repl_lts_reset = """    iget-object v2, p0, Llts;->v:Lusf;

    const/high16 v3, 0x3f000000    # 0.5f"""
        if target_lts_reset in content:
            content = content.replace(target_lts_reset, repl_lts_reset)
            print("    [+] lts.smali: Reset baseline set to 0.5f.")

        # Remove the extra Twilight writes previously added to the legacy branches.
        start_dual = content.index("    :cond_6\n", content.index(".method public final n(FLlsz;)V"))
        end_dual = content.index("    :goto_0\n", start_dual)
        legacy_dual = content[start_dual:end_dual]
        legacy_dual = re.sub(
            r"    iget-object ([vp]\d+), p0, Llts;->[fg]:Lusf;\n\n"
            r"    invoke-interface \{\1, [vp]\d+\}, Lusf;->a\(Ljava/lang/Object;\)V\n\n",
            "",
            legacy_dual,
        )
        content = content[:start_dual] + legacy_dual + content[end_dual:]

        target_single = """    invoke-direct {p0}, Llts;->i()Z

    move-result p2

    if-eqz p2, :cond_2"""
        repl_single = """    goto :cond_2"""
        if target_single in content:
            content = content.replace(target_single, repl_single)
            print("    [+] lts.smali: single slider forced to :cond_2 (Video AE compensation enabled).")

        with open(lts_path, "w", encoding="utf-8") as f:
            f.write(content)

    # 4. poo.smali (11.1) & pfh.smali (11.0): Unblock Camera2 AE compensation dispatch for Video mode
    for rel_p in [os.path.join("smali_classes2", "poo.smali"), os.path.join("smali_classes2", "pfh.smali")]:
        p_path = os.path.join(APKTOOL_DIR, rel_p)
        if os.path.exists(p_path):
            with open(p_path, "r", encoding="utf-8") as f:
                c = f.read()

            target_poo = """    iget-object v0, p0, Lptm;->d:Lpzj;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {v0}, Lpzj;->i()Z

    move-result v0

    if-eqz v0, :cond_4

    goto/16 :goto_2

    :cond_4
    iget-object p0, p0, Lptm;->b:Lvae;"""
            repl_poo = """    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_skip_poo

    iget-object p0, p0, Lptm;->b:Lvae;"""
            if target_poo in c:
                c = c.replace(target_poo, repl_poo)
                c = c.replace("    invoke-interface {p0, p1}, Lvae;->r(Lvaz;)V\n\n    return-void",
                              "    invoke-interface {p0, p1}, Lvae;->r(Lvaz;)V\n\n    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onVideoExposureSliderActive(Lvae;)V\n\n    :cond_skip_poo\n    return-void")
                print(f"    [+] {rel_p}: AE compensation dispatch unblocked (Video mode enabled with AE lock).")

            target_pfh = """    iget-object v0, p0, Lpjo;->d:Lppn;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {v0}, Lppn;->i()Z

    move-result v0

    if-eqz v0, :cond_5

    goto/16 :goto_3

    :cond_5
    iget-object p0, p0, Lpjo;->b:Luoi;"""
            repl_pfh = """    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_skip_pfh

    iget-object p0, p0, Lpjo;->b:Luoi;"""
            if target_pfh in c:
                c = c.replace(target_pfh, repl_pfh)
                c = c.replace("    invoke-interface {p0, p1}, Luoi;->r(Lupd;)V\n\n    return-void",
                              "    invoke-interface {p0, p1}, Luoi;->r(Lupd;)V\n\n    :cond_skip_pfh\n    return-void")
                print(f"    [+] {rel_p}: AE compensation dispatch unblocked (Video mode enabled).")

            with open(p_path, "w", encoding="utf-8") as f:
                f.write(c)

    # 4b. pzq.smali: Auto-lock AE on video exposure slider adjustment and unlock on reset
    pzq_path = os.path.join(APKTOOL_DIR, "smali", "pzq.smali")
    if os.path.exists(pzq_path):
        with open(pzq_path, "r", encoding="utf-8") as f:
            pzq_c = f.read()

        # Register capture session in <init>
        target_pzq_vae = """    iput-object p1, p0, Lpzq;->a:Lvae;"""
        repl_pzq_vae = """    iput-object p1, p0, Lpzq;->a:Lvae;

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->registerCaptureSession(Lvae;)V"""
        if target_pzq_vae in pzq_c and "registerCaptureSession" not in pzq_c:
            pzq_c = pzq_c.replace(target_pzq_vae, repl_pzq_vae)

        # Add CONTROL_AE_LOCK to tracked keys in <init>
        target_pzq_init = """    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1"""
        repl_pzq_init = """    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1"""
        if target_pzq_init in pzq_c:
            pzq_c = pzq_c.replace(target_pzq_init, repl_pzq_init)

        # Hook a() to unlock on reset
        target_pzq_a = """    iget-object v0, p0, Lpzq;->a:Lvae;

    iget-object v1, p0, Lpzq;->g:Ljava/util/Set;"""
        repl_pzq_a = """    iget-object v0, p0, Lpzq;->a:Lvae;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onVideoExposureSliderReset(Lvae;)V

    iget-object v1, p0, Lpzq;->g:Ljava/util/Set;"""
        if target_pzq_a in pzq_c and "onVideoExposureSliderReset" not in pzq_c:
            pzq_c = pzq_c.replace(target_pzq_a, repl_pzq_a)

        # Hook b(Lpzs;) to lock AE when exposure compensation updated
        target_pzq_b = """    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_5"""
        repl_pzq_b = """    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lpzq;->a:Lvae;

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onVideoExposureSliderActive(Lvae;)V

    :cond_5"""
        if target_pzq_b in pzq_c and "onVideoExposureSliderActive" not in pzq_c:
            pzq_c = pzq_c.replace(target_pzq_b, repl_pzq_b)

        with open(pzq_path, "w", encoding="utf-8") as f:
            f.write(pzq_c)
        print("    [+] pzq.smali: Video exposure slider AE lock and unlock hooks registered.")

    # 4c. FocusIndicatorView.smali: Synchronize AF Lock with AE Lock in Video mode
    focus_ind_path = os.path.join(APKTOOL_DIR, "smali", "com", "google", "android", "apps", "camera", "focusindicator", "FocusIndicatorView.smali")
    if os.path.exists(focus_ind_path):
        with open(focus_ind_path, "r", encoding="utf-8") as f:
            fiv_c = f.read()
        target_fiv = """.method public final s(Z)V
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/camera/focusindicator/FocusIndicatorView;->j:Lusf;"""
        repl_fiv = """.method public final s(Z)V
    .locals 2

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onFocusLockStateChanged(Z)V

    iget-object v0, p0, Lcom/google/android/apps/camera/focusindicator/FocusIndicatorView;->j:Lusf;"""
        if target_fiv in fiv_c and "onFocusLockStateChanged" not in fiv_c:
            fiv_c = fiv_c.replace(target_fiv, repl_fiv)
            with open(focus_ind_path, "w", encoding="utf-8") as f:
                f.write(fiv_c)
            print("    [+] FocusIndicatorView.smali: AF/AE lock synchronization hook registered.")

    # 4d. thz.smali: Release AE lock on tap elsewhere in Video mode
    thz_path = os.path.join(APKTOOL_DIR, "smali", "thz.smali")
    if os.path.exists(thz_path):
        with open(thz_path, "r", encoding="utf-8") as f:
            thz_c = f.read()
        target_thz_tap = """.method public final onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 2

    new-instance v0, Landroid/graphics/PointF;"""
        repl_thz_tap = """.method public final onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 2

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onViewfinderTapped()V

    new-instance v0, Landroid/graphics/PointF;"""
        if target_thz_tap in thz_c and "onViewfinderTapped" not in thz_c:
            thz_c = thz_c.replace(target_thz_tap, repl_thz_tap)

        target_thz_up = """.method public final onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 2

    new-instance v0, Landroid/graphics/PointF;"""
        repl_thz_up = """.method public final onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 2

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onViewfinderTapped()V

    new-instance v0, Landroid/graphics/PointF;"""
        if target_thz_up in thz_c and "onViewfinderTapped" not in thz_c:
            thz_c = thz_c.replace(target_thz_up, repl_thz_up)

        with open(thz_path, "w", encoding="utf-8") as f:
            f.write(thz_c)
        print("    [+] thz.smali: Tap-to-unlock AE hooks registered in viewfinder gesture detector.")

    # 5. ksf.smali: Intercept camera.dualev.* to return false
    ksf_path = os.path.join(APKTOOL_DIR, "smali_classes2", "ksf.smali")
    if os.path.exists(ksf_path):
        with open(ksf_path, "r", encoding="utf-8") as f:
            ksf_c = f.read()
        target_dualev = """    if-eqz v0, :cond_check_orig

    const-string v1, "camera.lasagna\""""
        repl_dualev = """    if-eqz v0, :cond_check_orig

    const-string v1, "camera.dualev"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_lasagna

    const/4 v0, 0x0

    return v0

    :cond_check_lasagna
    const-string v1, "camera.lasagna\""""
        if target_dualev in ksf_c:
            ksf_c = ksf_c.replace(target_dualev, repl_dualev)
            with open(ksf_path, "w", encoding="utf-8") as f:
                f.write(ksf_c)
            print("    [+] ksf.smali: camera.dualev flags intercepted to return false.")
        elif "camera.dualev" in ksf_c:
            print("    [+] ksf.smali: camera.dualev flags already intercepted.")

def patch_viewfinder_qac_exposure_and_shadows():
    print("[*] Patching Viewfinder QuickAccessControls (qrg, scy, pin, nia, oar, oal) for Exposure, Shadows & Look...")

    # Honor the master switch with the patched photo and video modes.
    qrg_path = os.path.join(APKTOOL_DIR, "smali_classes2", "qrg.smali")
    if os.path.exists(qrg_path):
        with open(qrg_path, "r", encoding="utf-8") as f:
            content = f.read()

        visibility = """.method public static final i(ZLkne;ZZ)Z
    .locals 0

    xor-int/lit8 p0, p3, 0x1

    return p0
.end method"""
        content = re.sub(r"\.method public static final i\(ZLkne;ZZ\)Z\n.*?\.end method",
                         visibility, content, count=1, flags=re.DOTALL)

        # Honor user quick access slot preferences from Settings UI
        target_qrg_goto = """    sget-object v3, Lkra;->b:Lkps;

    invoke-virtual {v2, v3}, Lksf;->q(Lkps;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    goto :cond_3

    invoke-virtual {v1}, Ltbp;->f()Z

    move-result v1

    if-eqz v1, :cond_3"""
        target_qrg_orig = """    sget-object v3, Lkra;->b:Lkps;

    invoke-virtual {v2, v3}, Lksf;->q(Lkps;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Ltbp;->f()Z

    move-result v1

    if-eqz v1, :cond_3"""
        repl_qrg_honor = """    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-virtual {v1}, Ltbp;->f()Z

    move-result v1

    if-eqz v1, :cond_3"""
        if target_qrg_goto in content:
            content = content.replace(target_qrg_goto, repl_qrg_honor)
            print("    [+] qrg.smali: restored user slot preferences (honoring Quick Access Controls settings).")
        elif target_qrg_orig in content:
            content = content.replace(target_qrg_orig, repl_qrg_honor)
            print("    [+] qrg.smali: enabled user slot preferences across all modes.")

        # Before setup initializes the slots, show defaults for unassigned sides.
        target_qrg_goto0 = """    invoke-static {v1}, Laamv;->bU([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    goto :goto_0"""
        legacy_fallback = """    invoke-static {v1}, Laamv;->bU([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_chk_v2

    sget-object v1, Lqrg;->n:Ljava/util/List;

    :cond_chk_v2
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_slots_done

    sget-object v2, Lqrg;->m:Ljava/util/List;

    :cond_slots_done
    goto :goto_0"""
        configured_fallback = """    invoke-static {v1}, Laamv;->bU([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iget-object v5, p0, Lqrg;->D:Lrdo;

    sget-object v6, Lrdj;->bH:Lrdx;

    invoke-virtual {v5, v6}, Lrdo;->b(Lrdg;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-nez v5, :cond_slots_done

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_chk_v2

    sget-object v1, Lqrg;->n:Ljava/util/List;

    :cond_chk_v2
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_slots_done

    sget-object v2, Lqrg;->m:Ljava/util/List;

    :cond_slots_done
    goto :goto_0"""
        if legacy_fallback in content:
            content = content.replace(legacy_fallback, configured_fallback, 1)
        elif configured_fallback not in content and target_qrg_goto0 in content:
            content = content.replace(target_qrg_goto0, configured_fallback, 1)

        # In Video mode (:cond_3), show strictly 2 controls: White Balance on Left and Exposure on Right
        target_video_cond3 = """    :cond_3
    iget-object v1, p0, Lqrg;->c:Lusf;

    sget-object v2, Lqrg;->m:Ljava/util/List;

    invoke-interface {v1}, Lusf;->d()Ljava/lang/Object;

    move-result-object v1

    sget-object v5, Llsx;->a:Llsx;

    if-ne v1, v5, :cond_4

    sget-object v1, Lqrg;->o:Ljava/util/List;

    goto :goto_0

    :cond_4
    sget-object v1, Lqrg;->n:Ljava/util/List;"""

        repl_video_cond3 = """    :cond_3
    sget-object v2, Lnzy;->c:Lnzy;

    invoke-static {v2}, Laamv;->az(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    sget-object v1, Lnzy;->m:Lnzy;

    invoke-static {v1}, Laamv;->az(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1"""

        if target_video_cond3 in content:
            content = content.replace(target_video_cond3, repl_video_cond3)
            print("    [+] qrg.smali: Video mode controls configured to 2 only (Left=[WB], Right=[EXPOSURE]).")
        elif "sget-object v2, Lnzy;->c:Lnzy;" in content and ":cond_3" in content:
            print("    [+] qrg.smali: Video mode 2 controls already configured.")

        # Replace <clinit> fallback: Row 1 = [LOOK, WB] (2 items), Row 2 = [EXPOSURE, SHADOWS] (2 items)
        clinit_match = re.search(
            r'(\.method static constructor <clinit>\(\)V\s*\n\s*\.locals \d+\s*\n)(.*?)(\.end method)',
            content, re.DOTALL
        )
        if clinit_match:
            new_clinit = """.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Lnzy;

    const/4 v1, 0x0

    sget-object v2, Lnzy;->A:Lnzy;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lnzy;->c:Lnzy;

    aput-object v2, v0, v1

    invoke-static {v0}, Laamv;->bC([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lqrg;->m:Ljava/util/List;

    const/4 v0, 0x2

    new-array v0, v0, [Lnzy;

    const/4 v1, 0x0

    sget-object v2, Lnzy;->m:Lnzy;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lnzy;->i:Lnzy;

    aput-object v2, v0, v1

    invoke-static {v0}, Laamv;->bC([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lqrg;->n:Ljava/util/List;

    sput-object v0, Lqrg;->o:Ljava/util/List;

    return-void
.end method"""
            content = content[:clinit_match.start()] + new_clinit + content[clinit_match.end():]
            print("    [+] qrg.smali: QuickAccessControls default fallbacks configured with Row 1=[LOOK, WB] and Row 2=[EXPOSURE, SHADOWS].")

        with open(qrg_path, "w", encoding="utf-8") as f:
            f.write(content)

    # 2. Patch nia.smali: Make White Balance (Lnzy.c) unconditionally registered in controller map
    nia_path = os.path.join(APKTOOL_DIR, "smali", "nia.smali")
    if os.path.exists(nia_path):
        with open(nia_path, "r", encoding="utf-8") as f:
            content = f.read()

        target_nia_wb = """    sget-object v2, Lkrw;->a:Lkps;

    invoke-virtual {v1, v2}, Lksf;->q(Lkps;)Z

    move-result v1

    if-eqz v1, :cond_3"""
        repl_nia_wb = """    sget-object v2, Lkrw;->a:Lkps;

    invoke-virtual {v1, v2}, Lksf;->q(Lkps;)Z

    move-result v1

    nop"""
        if target_nia_wb in content:
            content = content.replace(target_nia_wb, repl_nia_wb)
            with open(nia_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] nia.smali: White Balance (Lnzy.c) unblocked unconditionally.")

    # Route focus events to qrg, which reads the master switch itself.
    scy_path = os.path.join(APKTOOL_DIR, "smali", "scy.smali")
    if os.path.exists(scy_path):
        with open(scy_path, "r", encoding="utf-8") as f:
            content = f.read()

        target_scy = """    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object p0, p0, Lsda;->h:Lryx;"""

        repl_scy = """    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    nop

    iget-object p0, p0, Lsda;->h:Lryx;"""

        if target_scy in content:
            content = content.replace(target_scy, repl_scy)
            with open(scy_path, "w", encoding="utf-8") as f:
                f.write(content)

    # 4. Patch pin.smali: Unblock poo(15) registration on pco.b so Camera2 HAL AE updates live
    pin_path = os.path.join(APKTOOL_DIR, "smali", "pin.smali")
    if os.path.exists(pin_path):
        with open(pin_path, "r", encoding="utf-8") as f:
            content = f.read()

        target_pin_ae = """    :cond_b
    iget-boolean v1, v0, Lptm;->g:Z

    if-nez v1, :cond_c

    iget-object v1, v0, Lptm;->a:Lpco;"""

        repl_pin_ae = """    :cond_b
    iget-boolean v1, v0, Lptm;->g:Z

    nop

    iget-object v1, v0, Lptm;->a:Lpco;"""

        if target_pin_ae in content:
            content = content.replace(target_pin_ae, repl_pin_ae)
            with open(pin_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] pin.smali: poo(15) AE compensation dispatch unblocked for pco.b.")

    # 5. Patch oar.smali (Exposure slider): Bridge to pco.c so both legacy and modern pipelines react
    oar_path = os.path.join(APKTOOL_DIR, "smali", "oar.smali")
    if os.path.exists(oar_path):
        with open(oar_path, "r", encoding="utf-8") as f:
            content = f.read()

        # Add pco field if not present
        if ".field public pco:Lpco;" not in content:
            content = content.replace(".field private final v:Lrpr;", ".field private final v:Lrpr;\n\n.field public pco:Lpco;")

        # Save pco in constructor
        target_oar_ctor = """    iput-object p2, p0, Loar;->u:Loam;

    iget-object p2, p1, Lpco;->a:Lusf;"""
        repl_oar_ctor = """    iput-object p2, p0, Loar;->u:Loam;

    iput-object p1, p0, Loar;->pco:Lpco;

    iget-object p2, p1, Lpco;->a:Lusf;"""
        if target_oar_ctor in content and "iput-object p1, p0, Loar;->pco:Lpco;" not in content:
            content = content.replace(target_oar_ctor, repl_oar_ctor)

        # Hook Loar.u(FZLsyz;)V: write (p1 + 1.0f) * 0.5f to pco.c immediately after :cond_1 when p1 is still a float!
        target_oar_u = """    if-nez p2, :cond_1

    return-void

    :cond_1
    iget-object p2, p0, Loar;->u:Loam;"""

        repl_oar_u = """    if-nez p2, :cond_1

    return-void

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr v0, p1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v0, v2

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-gez v3, :cond_clamp_l

    move v0, v2

    :cond_clamp_l
    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v3, v0, v2

    if-lez v3, :cond_clamp_h

    move v0, v2

    :cond_clamp_h
    iget-object v2, p0, Loar;->pco:Lpco;

    if-eqz v2, :cond_skip_pcoc

    iget-object v2, v2, Lpco;->c:Lusf;

    if-eqz v2, :cond_skip_pcoc

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v2, v0}, Lusf;->a(Ljava/lang/Object;)V

    :cond_skip_pcoc
    iget-object p2, p0, Loar;->u:Loam;"""

        # Increase .locals from 3 to 4 in u(FZLsyz;)V
        target_oar_locals = """.method public final u(FZLsyz;)V
    .locals 3"""
        repl_oar_locals = """.method public final u(FZLsyz;)V
    .locals 4"""

        if target_oar_locals in content:
            content = content.replace(target_oar_locals, repl_oar_locals)

        if target_oar_u in content and ":cond_clamp_l" not in content:
            content = content.replace(target_oar_u, repl_oar_u)
            print("    [+] oar.smali: Exposure slider hooked to update pco.c.")

        # Hook Loar.e() (reset) to reset pco.c to 0.5f
        target_oar_e = """    iget-object v0, p0, Loar;->p:Lusf;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Lusf;->a(Ljava/lang/Object;)V"""

        repl_oar_e = """    iget-object v0, p0, Loar;->p:Lusf;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Lusf;->a(Ljava/lang/Object;)V

    iget-object v0, p0, Loar;->pco:Lpco;

    if-eqz v0, :cond_res_pcoc

    iget-object v0, v0, Lpco;->c:Lusf;

    if-eqz v0, :cond_res_pcoc

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v0, v1}, Lusf;->a(Ljava/lang/Object;)V

    :cond_res_pcoc"""

        if target_oar_e in content and ":cond_res_pcoc" not in content:
            content = content.replace(target_oar_e, repl_oar_e)

        with open(oar_path, "w", encoding="utf-8") as f:
            f.write(content)

    # Use the stock Twilight inputs for Shadows (pco.f) and Exposure (pco.g).
    # Keep live dragging and remove the cross-writes from existing decoded trees.
    for controller, end_labels in (
        ("oal", ("cond_skip_pcod", "cond_res_pcod")),
        ("oao", ("cond_skip_pco", "cond_skip_pco_res")),
    ):
        path = Path(APKTOOL_DIR) / "smali" / f"{controller}.smali"
        content = path.read_text(encoding="utf-8")
        owner = f"L{controller};->pco:Lpco;"
        content = content.replace(".field public pco:Lpco;\n\n", "")
        content = content.replace(f"    iput-object p1, p0, {owner}\n\n", "")
        for end_label in end_labels:
            content = re.sub(
                rf"    iget-object v\d+, p0, {re.escape(owner)}\n"
                rf"(?:(?!^\.end method).)*?    :{end_label}\n\n",
                "",
                content,
                count=1,
                flags=re.DOTALL | re.MULTILINE,
            )
        content = re.sub(
            r"(\.method public final s\(FZLsyz;\)V\n    \.locals \d+\n\n)"
            r"    if-nez p2, :cond_0\n\n    return-void\n\n",
            r"\1",
            content,
            count=1,
        )
        path.write_text(content, encoding="utf-8")


def inject_splits():
    print("[*] Injecting dynamic native libraries and neural assets from feature splits...")
    
    # 1. Native libraries from all split modules (arm64-v8a)
    target_lib_dir = os.path.join(APKTOOL_DIR, "lib", "arm64-v8a")
    os.makedirs(target_lib_dir, exist_ok=True)
    for f in os.listdir(os.path.join(ROOT_DIR, "extracted_apkm")):
        if f.endswith(".apk"):
            apk_path = os.path.join(ROOT_DIR, "extracted_apkm", f)
            with zipfile.ZipFile(apk_path, "r") as zf:
                for item in zf.namelist():
                    if item.startswith("lib/arm64-v8a/") and item.endswith(".so"):
                        target_file = os.path.join(target_lib_dir, os.path.basename(item))
                        if not os.path.exists(target_file):
                            print(f"    [+] Extracting {item} -> {target_file}...")
                            with zf.open(item) as src, open(target_file, "wb") as dst:
                                shutil.copyfileobj(src, dst)

    # 2. neural models from split_all_in_feature_module_p26.apk
    split_all_in = os.path.join(ROOT_DIR, "extracted_apkm", "split_all_in_feature_module_p26.apk")
    target_assets_dir = os.path.join(APKTOOL_DIR, "assets")
    os.makedirs(target_assets_dir, exist_ok=True)

    with zipfile.ZipFile(split_all_in, "r") as zf:
        for item in zf.namelist():
            if item.startswith("assets/") and not item.endswith("/"):
                rel_path = item[len("assets/"):]
                out_path = os.path.join(target_assets_dir, rel_path)
                os.makedirs(os.path.dirname(out_path), exist_ok=True)
                if not os.path.exists(out_path):
                    with zf.open(item) as src, open(out_path, "wb") as dst:
                        shutil.copyfileobj(src, dst)

    # 2b. Tomte Film Grain neural model from split_hdrplus_asset_module_p26.apk
    split_hdrplus = os.path.join(ROOT_DIR, "extracted_apkm", "split_hdrplus_asset_module_p26.apk")
    if os.path.exists(split_hdrplus):
        with zipfile.ZipFile(split_hdrplus, "r") as zf:
            for item in zf.namelist():
                if "3cdbac706c98421a96e16fdbfd97a35f" in item:
                    rel_path = item[len("assets/"):] if item.startswith("assets/") else item
                    out_path = os.path.join(target_assets_dir, rel_path)
                    os.makedirs(os.path.dirname(out_path), exist_ok=True)
                    with zf.open(item) as src, open(out_path, "wb") as dst:
                        shutil.copyfileobj(src, dst)
                    print(f"    [+] Injected Tomte grain model -> {out_path}")

    # 3. camera_vkp assets from split_camera_vkp_asset_module.apk
    split_vkp = os.path.join(ROOT_DIR, "extracted_apkm", "split_camera_vkp_asset_module.apk")
    if os.path.exists(split_vkp):
        with zipfile.ZipFile(split_vkp, "r") as zf:
            for item in zf.namelist():
                if item.startswith("assets/") and not item.endswith("/"):
                    rel_path = item[len("assets/"):]
                    out_path = os.path.join(target_assets_dir, rel_path)
                    os.makedirs(os.path.dirname(out_path), exist_ok=True)
                    if not os.path.exists(out_path):
                        with zf.open(item) as src, open(out_path, "wb") as dst:
                            shutil.copyfileobj(src, dst)

    # 3b. Remove Pro Zoom (Centaur) manifest to prevent Google MDD download loop
    centaur_pb = os.path.join(target_assets_dir, "centaur_p26_manifest_config_default_variant.pb")
    if os.path.exists(centaur_pb):
        os.remove(centaur_pb)
        print("    [+] Removed Pro Zoom (Centaur) MDD manifest from assets.")

    # 4. other split modules with assets
    for f in os.listdir(os.path.join(ROOT_DIR, "extracted_apkm")):
        if f.endswith(".apk") and f not in ["split_all_in_feature_module_p26.apk", "split_camera_vkp_asset_module.apk", "split_mdd_zoomplus_manifest_assets_module_p26.apk"]:
            with zipfile.ZipFile(os.path.join(ROOT_DIR, "extracted_apkm", f), "r") as zf:
                for item in zf.namelist():
                    if item.endswith(".tflite.uncompressed") or item.endswith(".binarypb.uncompressed") or item.endswith(".uncompressed") or item.endswith(".tflite") or item.endswith(".fb") or item.endswith(".binarypb") or item.endswith(".pb"):
                        if item.startswith("assets/") and not item.endswith("/"):
                            rel_path = item[len("assets/"):]
                            out_path = os.path.join(target_assets_dir, rel_path)
                            os.makedirs(os.path.dirname(out_path), exist_ok=True)
                            if not os.path.exists(out_path):
                                with zf.open(item) as src, open(out_path, "wb") as dst:
                                    shutil.copyfileobj(src, dst)

    # 5. Dedicated Pixel 8 Pro Portrait neural models from split_portrait_asset_module_p26.apk
    portrait_p26 = os.path.join(ROOT_DIR, "extracted_apkm", "split_portrait_asset_module_p26.apk")
    if os.path.exists(portrait_p26):
        with zipfile.ZipFile(portrait_p26, "r") as zf:
            for item in zf.namelist():
                if item.startswith("assets/") and not item.endswith("/"):
                    rel_path = item[len("assets/"):]
                    out_path = os.path.join(target_assets_dir, rel_path)
                    os.makedirs(os.path.dirname(out_path), exist_ok=True)
                    if not os.path.exists(out_path):
                        with zf.open(item) as src, open(out_path, "wb") as dst:
                            shutil.copyfileobj(src, dst)
        print("    [+] Merged Pixel 8 Pro (P26) portrait models from split_portrait_asset_module_p26.apk.")

    # 5b. Portrait models from extracted_apkm split_portrait_asset_module.apk
    portrait_base = os.path.join(ROOT_DIR, "extracted_apkm", "split_portrait_asset_module.apk")
    if os.path.exists(portrait_base):
        with zipfile.ZipFile(portrait_base, "r") as zf:
            for item in zf.namelist():
                if item.startswith("assets/") and not item.endswith("/"):
                    rel_path = item[len("assets/"):]
                    out_path = os.path.join(target_assets_dir, rel_path)
                    os.makedirs(os.path.dirname(out_path), exist_ok=True)
                    if not os.path.exists(out_path):
                        with zf.open(item) as src, open(out_path, "wb") as dst:
                            shutil.copyfileobj(src, dst)
        print("    [+] Merged base portrait models from split_portrait_asset_module.apk.")

    # 5c. Portrait models from extracted_pixel8pro (split_portrait_asset_module_p23.apk)
    p8p_portrait = os.path.join(ROOT_DIR, "extracted_pixel8pro", "installed_bundle", "split_portrait_asset_module_p23.apk")
    if os.path.exists(p8p_portrait):
        with zipfile.ZipFile(p8p_portrait, "r") as zf:
            for item in zf.namelist():
                if item.startswith("assets/") and not item.endswith("/"):
                    rel_path = item[len("assets/"):]
                    out_path = os.path.join(target_assets_dir, rel_path)
                    os.makedirs(os.path.dirname(out_path), exist_ok=True)
                    if not os.path.exists(out_path):
                        with zf.open(item) as src, open(out_path, "wb") as dst:
                            shutil.copyfileobj(src, dst)
        print("    [+] Merged Pixel 8 Pro portrait assets from split_portrait_asset_module_p23.apk.")

    # 5d. Mirror neural models for Pixel 10 / Pixel 10 Pro (p25 / Buenos) compatibility
    model_mirrors = [
        ("almond-p26-v2-custom_op.tflite.uncompressed", "almond-p25-v2-custom_op.tflite.uncompressed"),
        ("almond-p26-v2-custom_op.tflite.uncompressed", "almond-p24-custom_op-transformed.tflite.uncompressed"),
        ("pecan-p26-custom_op.tflite.uncompressed", "pecan-p25-custom_op.tflite.uncompressed"),
        ("pecan-p26-custom_op.tflite.uncompressed", "pecan-p25-pie-custom_op.tflite.uncompressed"),
        ("pecan-p26-custom_op.tflite.uncompressed", "pecan-p24-pie-custom_op.tflite.uncompressed"),
        ("pecan-p26-custom_op.tflite.uncompressed", "pecan-p26-pie-custom_op.tflite.uncompressed"),
        ("pecan-p26-v2-custom_op.tflite.uncompressed", "pecan-p25-v2-custom_op.tflite.uncompressed"),
        ("pecan-p25-custom_op.tflite.uncompressed", "pecan-p25-luma-hybrid-custom_op.tflite.uncompressed"),
        ("walnut-p26-custom_op.tflite.uncompressed", "walnut-p25-custom_op.tflite.uncompressed"),
        ("lancet_alpha_v2-p26.tflite.uncompressed", "lancet_alpha_v2-p25.tflite.uncompressed"),
        ("lancet_alpha_v2-p26.tflite.uncompressed", "lancet_alpha_v2-p24.tflite.uncompressed"),
        ("cyclops_tpu_26.tflite.uncompressed", "cyclops_tpu.tflite.uncompressed"),
        ("cyclops_tpu_26.tflite.uncompressed", "cyclops_tpu_25.tflite.uncompressed"),
        ("cyclops_tpu_25.tflite.uncompressed", "cyclops_tpu_p25.tflite.uncompressed"),
        ("avenh-model0-p26.tflite.uncompressed", "avenh-model0-buenos.tflite.uncompressed"),
        ("avenh-model0-p26.tflite.uncompressed", "avenh-model0-janeiro.tflite.uncompressed"),
        ("avenh-model0-p26.tflite.uncompressed", "avenh-model0-abrolhos.tflite.uncompressed"),
        ("avenh-model0-p26.tflite.uncompressed", "avenh-model0-rio.tflite.uncompressed"),
        ("siamese_fe_darwinn_custom_op_yooto_a0.tflite.uncompressed", "siamese_fe_darwinn_custom_op_buenos_b0.tflite.uncompressed"),
        ("siamese_fe_darwinn_custom_op_yooto_a0.tflite.uncompressed", "siamese_fe_darwinn_custom_op_abrolhos_b0.tflite.uncompressed"),
        ("siamese_fe_darwinn_custom_op_yooto_a0.tflite.uncompressed", "siamese_fe_darwinn_custom_op_janeiro_a0.tflite.uncompressed"),
        ("siamese_fe_darwinn_custom_op_yooto_a0.tflite.uncompressed", "siamese_fe_darwinn_custom_op_rio_a0.tflite.uncompressed"),
        ("siamese_end2end_darwinn_custom_op_yooto_a0.tflite.uncompressed", "siamese_end2end_darwinn_custom_op_buenos_b0.tflite.uncompressed"),
        ("siamese_end2end_darwinn_custom_op_yooto_a0.tflite.uncompressed", "siamese_end2end_darwinn_custom_op_abrolhos_b0.tflite.uncompressed"),
        ("siamese_end2end_darwinn_custom_op_yooto_a0.tflite.uncompressed", "siamese_end2end_darwinn_custom_op_janeiro_a0.tflite.uncompressed"),
        ("siamese_end2end_darwinn_custom_op_yooto_a0.tflite.uncompressed", "siamese_end2end_darwinn_custom_op_rio_a0.tflite.uncompressed"),
        ("fssd_custom-op_tpu_26.tflite.uncompressed", "fssd_custom-op_tpu_25.tflite.uncompressed"),
        ("raid_person_segmenter_from_face_detection_with_occlusions-graph-custom_op_tpu_26.tflite.uncompressed", "raid_person_segmenter_from_face_detection_with_occlusions-graph-custom_op_tpu_25.tflite.uncompressed"),
        ("matting_v2_768_custom-op_tpu_26.tflite.uncompressed", "matting_v2_768_custom-op_tpu_25.tflite.uncompressed"),
        ("raid_foreground_mosaic_512_qat_tpu_26.tflite.uncompressed", "raid_foreground_mosaic_512_qat_tpu_25.tflite.uncompressed"),
        ("shadow_segmenter_finetuned_ptq_Dec2024_batch1-graph-custom_op_26.tflite.uncompressed", "shadow_segmenter_finetuned_ptq_Dec2024_batch1-graph-custom_op_p25.tflite.uncompressed"),
        ("hoi_classifier_256x256_rgb_and_boxes-graph-custom_op_tpu_26.tflite.uncompressed", "hoi_classifier_256x256_rgb_and_boxes-graph-custom_op_tpu_p25.tflite.uncompressed"),
        ("raid_instance_segmenter_with_objects_no_people-graph-custom_op_tpu_26.tflite.uncompressed", "raid_instance_segmenter_with_objects_no_people-graph-custom_op_tpu_p25.tflite.uncompressed"),
        ("mobile_raid_v26_640_qat_u8_attached_objects_trained_no_post-graph-custom_op_tpu_26.tflite.uncompressed", "mobile_raid_v26_640_qat_u8_attached_objects_trained_no_post-graph-custom_op_tpu_p25.tflite.uncompressed"),
        ("mobile_raid_v21_640_qat_u8-graph-custom_op_tpu_26.tflite.uncompressed", "mobile_raid_v21_640_qat_u8-graph-custom_op_tpu_25.tflite.uncompressed"),
        ("movenet_256_26.tflite.uncompressed", "movenet_256_25.tflite.uncompressed"),
        ("midasnet_mobilenetv2_dptmqn_dec256_sep_082421_384_384_fp16_opt-graph-custom_op_tpu_26.tflite.uncompressed", "midasnet_mobilenetv2_dptmqn_dec256_sep_082421_384_384_fp16_opt-graph-custom_op_tpu_p25.tflite.uncompressed"),
        ("panoptic_segmenter_61586074_fp16_custom-op_tpu_26_meta.tflite.uncompressed", "panoptic_segmenter_61586074_fp16_custom-op_tpu_25_meta.tflite.uncompressed"),
        ("pssd_large_8bit_v2_300x300-graph-custom_op_tpu_26.tflite.uncompressed", "pssd_large_8bit_v2_300x300-graph-custom_op_tpu_25.tflite.uncompressed"),
        ("motion-custom_op-v6.tflite.uncompressed", "motion-custom_op-v4.tflite.uncompressed"),
        ("motion-custom_op-v6.tflite.uncompressed", "motion-custom_op-p23.tflite.uncompressed"),
        ("saliency-custom_op-v6.tflite.uncompressed", "saliency-custom_op-v4.tflite.uncompressed"),
        ("saliency-custom_op-v6.tflite.uncompressed", "saliency-custom_op-p23.tflite.uncompressed"),
        ("hawk_full_fov_custom-op-2.tflite.uncompressed", "hawk_full_fov_custom-op-p25.tflite.uncompressed"),
        ("hawk_full_fov_custom-op-p25.tflite.uncompressed", "hawk_full_fov_custom-op-p23.tflite.uncompressed"),
        ("lancet_alpha_v2-p24.tflite.uncompressed", "lancet_alpha_v2-p23.tflite.uncompressed"),
        ("pecan-p25-custom_op.tflite.uncompressed", "pecan-p23-custom_op.tflite.uncompressed"),
        ("pecan-p25-luma-hybrid-custom_op.tflite.uncompressed", "pecan-p23-luma-hybrid-custom_op.tflite.uncompressed"),
        ("walnut-p25-custom_op.tflite.uncompressed", "walnut-p23-custom_op.tflite.uncompressed"),
        ("edamame_0521-p26.tflite.uncompressed", "edamame_0521-p25.tflite.uncompressed"),
        ("all_in_film_blender.tflite.uncompressed", "all_in_film_blender_sharded_512_256-graph-custom_op_tpu_p25.tflite.uncompressed"),
    ]
    for src_name, dst_name in model_mirrors:
        src_file = os.path.join(target_assets_dir, src_name)
        dst_file = os.path.join(target_assets_dir, dst_name)
        if os.path.exists(src_file) and not os.path.exists(dst_file):
            shutil.copy2(src_file, dst_file)

    # Mirror kepler model directory for p25/p24
    kepler_src = os.path.join(target_assets_dir, "kepler_v3", "p26", "base.tflite.uncompressed")
    if os.path.exists(kepler_src):
        for k_dst in [
            os.path.join(target_assets_dir, "kepler_v2", "p25", "base.tflite.uncompressed"),
            os.path.join(target_assets_dir, "kepler_v2", "p24", "base.tflite.uncompressed"),
        ]:
            if not os.path.exists(k_dst):
                os.makedirs(os.path.dirname(k_dst), exist_ok=True)
                shutil.copy2(kepler_src, k_dst)
    print("    [+] Mirrored neural models for Pixel 10 (p25 / Buenos) compatibility.")

    print("    [+] Neural models, calibration tables, and feature assets merged successfully.")

def build_and_sign():
    os.makedirs(BUILD_DIR, exist_ok=True)
    destination = os.path.join(BUILD_DIR, "PixelCamera_signed.apk")
    with tempfile.TemporaryDirectory(prefix=".apk-build-", dir=BUILD_DIR) as staging_dir:
        signed_apk = _build_signed_apk(staging_dir)
        # Remove any incremental-install sidecar left by an older build.
        sidecar = destination + ".idsig"
        if os.path.exists(sidecar):
            os.unlink(sidecar)
        os.replace(signed_apk, destination)
    print(f"    [+] Signed APK ready at {destination}")
    return destination

def _build_signed_apk(staging_dir):
    unsigned_apk = os.path.join(staging_dir, "PixelCamera_unsigned.apk")
    aligned_apk = os.path.join(staging_dir, "PixelCamera_aligned.apk")
    signed_apk = os.path.join(staging_dir, "PixelCamera_signed.apk")

    print("[*] Recompiling APK with apktool...")
    apktool_cmd = ["java", "-jar", os.path.join(ROOT_DIR, "tools", "apktool.jar"), "b", APKTOOL_DIR, "-o", unsigned_apk]
    res = subprocess.run(apktool_cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    if res.returncode != 0:
        print(f"[-] Apktool build failed:\n{res.stdout}")
        sys.exit(1)
    print("    [+] Apktool build succeeded.")

    print("[*] Aligning APK with zipalign...")
    zipalign_cmd = [ZIPALIGN, "-p", "-f", "4", unsigned_apk, aligned_apk]
    res = subprocess.run(zipalign_cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    if res.returncode != 0:
        print(f"[-] zipalign failed:\n{res.stdout}")
        sys.exit(1)
    print("    [+] zipalign succeeded.")

    print("[*] Signing APK with apksigner (v1, v2, v3 schemes, min-sdk-version 30)...")
    sign_cmd = [
        APKSIGNER, "sign",
        "--ks", KEYSTORE,
        "--ks-pass", "pass:android",
        "--key-pass", "pass:android",
        "--ks-key-alias", "androiddebugkey",
        "--min-sdk-version", "30",
        "--v1-signing-enabled", "true",
        "--v2-signing-enabled", "true",
        "--v3-signing-enabled", "true",
        # Avoid startup timeouts while ART reads DEX from an incremental install.
        "--v4-signing-enabled", "false",
        "--out", signed_apk,
        aligned_apk
    ]
    res = subprocess.run(sign_cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    if res.returncode != 0:
        print(f"[-] apksigner failed:\n{res.stdout}")
        sys.exit(1)
    print("    [+] apksigner succeeded.")

    # Post-build verification: ensure critical assets are stored uncompressed
    print("[*] Verifying asset compression in signed APK...")
    critical_assets = [
        "3cdbac706c98421a96e16fdbfd97a35f.tflite.uncompressed",  # Film Grain TFLite model
        "midasnet_mobilenetv2_dptmqn_dec256_sep_082421_384_384_fp16_opt.tflite.uncompressed",  # Monocular depth
        "portrait_matting_mask_1024_768.tflite.uncompressed",  # Portrait matting
        "1c33c30c31a74d99b66f54c22014a27a.uncompressed",  # Portrait segmenter
        "pecan-p23-custom_op.tflite.uncompressed",  # Gcam RAW Denoising
        "pecan-p23-luma-hybrid-custom_op.tflite.uncompressed",  # Gcam Hybrid Denoising
        "lancet_alpha_v2-p23.tflite.uncompressed",  # Lancet super-res upscaler
        "walnut-p23-custom_op.tflite.uncompressed",  # Walnut detail synthesis & skin reconstruction
        "hawk_full_fov_custom-op-p23.tflite.uncompressed",  # Optical flow alignment
    ]
    with zipfile.ZipFile(signed_apk, 'r') as zf:
        defl_count = 0
        stored_count = 0
        for info in zf.infolist():
            if info.filename.endswith('.uncompressed') or info.filename.endswith('.tflite'):
                if info.compress_type == zipfile.ZIP_STORED:
                    stored_count += 1
                else:
                    defl_count += 1
                    # Check if it's a critical asset
                    for ca in critical_assets:
                        if ca in info.filename:
                            print(f"    [!] CRITICAL: {info.filename} is Deflate-compressed! AssetManager.openFd() will fail!")
        print(f"    [+] Asset compression: {stored_count} Stored (correct), {defl_count} Deflated (wrong)")
        if defl_count > 0:
            print(f"    [!] WARNING: {defl_count} model assets are Deflate-compressed. Film Grain and Portrait may fail!")
        else:
            print(f"    [+] All model assets are correctly stored uncompressed.")
    return signed_apk

def balance_dex_limits():
    import glob
    z_files = glob.glob(os.path.join(APKTOOL_DIR, "smali", "z*.smali"))
    if z_files:
        target_dir = os.path.join(APKTOOL_DIR, "smali_classes4")
        os.makedirs(target_dir, exist_ok=True)
        for f in z_files:
            shutil.move(f, os.path.join(target_dir, os.path.basename(f)))
        print(f"    [+] Moved {len(z_files)} z*.smali classes to smali_classes4 to respect dex limits.")

def clear_apktool_build_cache():
    # Reassemble all DEX files after the patcher moves classes between them.
    apktool_build = os.path.join(APKTOOL_DIR, "build")
    if os.path.exists(apktool_build):
        shutil.rmtree(apktool_build)
        print("    [+] Removed apktool build cache directory.")

def copy_to_desktop(signed_apk):
    print("[*] Copying single APK and single Morphe patch to Desktop...")
    desktop_dir = os.path.expanduser("~/Desktop")
    if os.path.isdir(desktop_dir):
        # Remove redundant duplicate APK and patch files from Desktop so only 1 APK and 1 patch exist
        for old_file in [
            "PixelCamera_signed.apk",
            "Camera-v11.1.040.982810059.19-patches-v1.1.3.apk",
            "Camera-v11.1.040.982810059.19-patches-v1.1.4.apk",
            "PixelCamera-1.1.3.apk",
            "PixelCamera-1.1.4.apk",
            "patches-1.1.3.mpp",
            "patches-1.1.4.mpp",
            "morphe-patches-pixelcamera-1.1.3.mpp",
            "morphe-patches-pixelcamera-1.1.4.mpp"
        ]:
            old_path = os.path.join(desktop_dir, old_file)
            if os.path.exists(old_path):
                try:
                    os.remove(old_path)
                except Exception:
                    pass

        # Copy APK to Desktop: PixelCamera-1.1.4.apk and SourceForge release name
        dest_apk = os.path.join(desktop_dir, "PixelCamera-1.1.4.apk")
        shutil.copy2(signed_apk, dest_apk)
        dest_sf_apk = os.path.join(desktop_dir, "Camera-v11.1.040.982810059.19-patches-v1.1.4.apk")
        shutil.copy2(signed_apk, dest_sf_apk)
        size_mb = os.path.getsize(dest_apk) / (1024 * 1024)
        print(f"    [+] Successfully copied APK to Desktop: {dest_apk} and {dest_sf_apk} ({size_mb:.2f} MB)")

        # Exactly ONE Morphe .mpp patch file on Desktop: morphe-patches-pixelcamera-1.1.4.mpp
        mpp_src = os.path.join(ROOT_DIR, "morphe-patches-pixelcamera-1.1.4.mpp")
        if not os.path.exists(mpp_src):
            built_mpp = os.path.join(ROOT_DIR, "morphe-patches", "patches", "build", "libs", "patches-1.1.4.mpp")
            if os.path.exists(built_mpp):
                mpp_src = built_mpp
        if os.path.exists(mpp_src):
            dest_mpp = os.path.join(desktop_dir, "morphe-patches-pixelcamera-1.1.4.mpp")
            shutil.copy2(mpp_src, dest_mpp)
            print(f"    [+] Successfully copied single patch to Desktop: {dest_mpp}")
        
        pixelcam_dir = os.path.join(desktop_dir, "PixelCam")
        if os.path.isdir(pixelcam_dir):
            for old_file in [
                "PixelCamera_signed.apk",
                "Camera-v11.1.040.982810059.19-patches-v1.1.3.apk",
                "Camera-v11.1.040.982810059.19-patches-v1.1.4.apk",
                "PixelCamera-1.1.3.apk",
                "PixelCamera-1.1.4.apk",
                "patches-1.1.3.mpp",
                "patches-1.1.4.mpp",
                "morphe-patches-pixelcamera-1.1.3.mpp",
                "morphe-patches-pixelcamera-1.1.4.mpp"
            ]:
                old_path = os.path.join(pixelcam_dir, old_file)
                if os.path.exists(old_path):
                    try:
                        os.remove(old_path)
                    except Exception:
                        pass
            shutil.copy2(signed_apk, os.path.join(pixelcam_dir, "PixelCamera-1.1.4.apk"))
            if os.path.exists(mpp_src):
                shutil.copy2(mpp_src, os.path.join(pixelcam_dir, "morphe-patches-pixelcamera-1.1.4.mpp"))
            print(f"    [+] Also copied to {pixelcam_dir}/PixelCamera-1.1.4.apk")
        return dest_apk
    else:
        print("    [!] Warning: Desktop directory not found, skipping Desktop copy.")
        return None

def install_and_launch(signed_apk):
    res = subprocess.run(["adb", "devices"], stdout=subprocess.PIPE, text=True)
    lines = [line.split()[0] for line in res.stdout.splitlines() if line.strip() and not line.startswith("List of") and "device" in line]
    if not lines:
        print("[!] No ADB devices connected, skipping install.")
        return

    target_device = os.environ.get("TARGET_DEVICE")
    if target_device and target_device in lines:
        pass
    elif os.environ.get("USE_EMULATOR") == "1":
        emulators = [d for d in lines if d.startswith("emulator-")]
        target_device = emulators[0] if emulators else lines[0]
    else:
        # Pick physical device first
        physical_devices = [d for d in lines if not d.startswith("emulator-")]
        if physical_devices:
            target_device = physical_devices[0]
        elif lines:
            target_device = lines[0]
        else:
            print("[!] No physical phone connected yet (only emulators detected). Skipping auto-install.")
            return
    print(f"[*] Installing {signed_apk} on connected device {target_device}...")
    res = subprocess.run(["adb", "-s", target_device, "install", "--no-incremental", "-r", "-d", "-g", signed_apk], stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    print(f"    {res.stdout.strip()}")
    if "Success" in res.stdout:
        # Also copy release APK and Morphe .mpp patch to device Download directory
        mpp_file = os.path.join(ROOT_DIR, "morphe-patches-pixelcamera-1.1.4.mpp")
        if not os.path.exists(mpp_file):
            mpp_file = os.path.join(ROOT_DIR, "morphe-patches", "patches", "build", "libs", "patches-1.1.4.mpp")
        if os.path.exists(mpp_file):
            print(f"[*] Copying {os.path.basename(mpp_file)} to device /sdcard/Download/...")
            subprocess.run(["adb", "-s", target_device, "push", mpp_file, "/sdcard/Download/morphe-patches-pixelcamera-1.1.4.mpp"], stdout=subprocess.DEVNULL)
            print("    [+] Successfully copied Morphe patch to /sdcard/Download/ on device!")
        # Skip copying APK to /sdcard/Download/ per user request ("copy only patch in the device")
        print(f"[*] Launching PixelCamera on {target_device} (com.google.android.GoogleCameraEng)...")
        subprocess.run(["adb", "-s", target_device, "shell", "am", "force-stop", "com.google.android.GoogleCameraEng"])
        subprocess.run(["adb", "-s", target_device, "shell", "am", "start", "-n", "com.google.android.GoogleCameraEng/com.android.camera.CameraLauncher"])
        print("    [+] App launched successfully!")

def patch_looks_fine_tuning_and_grain():
    print("[*] Patching Looks Fine-Tuning controls (gated on device support)...")
    # 1. Patch qut.smali to expose fine-tuning sliders on viewfinder unconditionally
    qut_path = os.path.join(APKTOOL_DIR, "smali", "qut.smali")
    if os.path.exists(qut_path):
        with open(qut_path, "r", encoding="utf-8") as f:
            content = f.read()
        target = """    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lj$/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0"""
        if target in content:
            content = content.replace(target, "    goto :cond_0")
        gate_target = """    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isFineTuningSupported()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0"""
        if gate_target in content:
            content = content.replace(gate_target, "    goto :cond_0")

        # Restore the per-Look Grain control in previously patched builds.
        grain_target = """    new-instance v0, Lnzw;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0, v1}, Lnzw;->b(Z)V

    sget-object v3, Lnzy;->z:Lnzy;"""
        grain_hidden = """    new-instance v0, Lnzw;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lnzw;->b(Z)V

    sget-object v3, Lnzy;->z:Lnzy;"""
        if grain_hidden in content:
            content = content.replace(grain_hidden, grain_target)
            print("    [+] qut.smali: Restored the per-Look Grain control.")
        with open(qut_path, "w", encoding="utf-8") as f:
            f.write(content)

    # 2. Inject Film Grain strings into strings.xml
    strings_path = os.path.join(APKTOOL_DIR, "res", "values", "strings.xml")
    if os.path.exists(strings_path):
        with open(strings_path, "r", encoding="utf-8") as f:
            content = f.read()
        if "pref_camera_looks_film_grain_title" not in content:
            content = content.replace("<resources>",
                '<resources>\n    <string name="pref_camera_looks_film_grain_title">Film Grain</string>\n    <string name="pref_camera_looks_film_grain_summary">Add subtle analog film texture to Camera Looks photos</string>')
            with open(strings_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] strings.xml: Film Grain title and summary strings added.")
        else:
            print("    [+] strings.xml: Film Grain strings already present.")

    # 3. Ensure Film Grain toggle is stripped from camera_gm3_preferences.xml and camera_preferences.xml
    # (since the neural film grain model relies on DarwiNN TPU /dev/gxp unavailable on non-platform apps)
    for xml_path in [os.path.join(APKTOOL_DIR, "res", "xml", "camera_gm3_preferences.xml"),
                     os.path.join(APKTOOL_DIR, "res", "xml", "camera_preferences.xml")]:
        if os.path.exists(xml_path):
            with open(xml_path, "r", encoding="utf-8") as f:
                content = f.read()
            if "pref_camera_looks_film_grain_key" in content:
                lines = [line for line in content.splitlines() if "pref_camera_looks_film_grain_key" not in line]
                with open(xml_path, "w", encoding="utf-8") as f:
                    f.write("\n".join(lines))
                print(f"    [+] {os.path.basename(xml_path)}: Film Grain toggle removed.")

def patch_user_3d_luts():
    print("[*] Patching User 3D LUTs (.cube) support across Looks registry, previews, carousel & settings...")
    helper = "Lcom/google/android/patch/cameralooks/TomteInitHelper;"

    def edit_file_once(rel_path, target, replacement, label):
        p = Path(APKTOOL_DIR) / rel_path
        if not p.exists():
            print(f"    [!] Missing {rel_path}")
            return
        text = p.read_text(encoding="utf-8")
        if replacement in text:
            return
        if target not in text:
            print(f"    [!] Target not found in {rel_path}: {label}")
            return
        p.write_text(text.replace(target, replacement, 1), encoding="utf-8")
        print(f"    [+] {rel_path}: {label}")

    # 1. qtk.smali: custom look ID resolution (leave Lqtk.h Default look list stock)
    edit_file_once(
        "smali/qtk.smali",
        "    new-instance p0, Ljava/lang/IllegalArgumentException;\n\n    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V\n\n    throw p0",
        f"    invoke-static {{p0}}, {helper}->getOrCreateCustomLook(I)Lqvj;\n\n    move-result-object p0\n\n    return-object p0",
        "qtk.g() custom LUT lookup",
    )

    # 2. qxg.smali: register LookManager instance & include user LUTs in slider preset list
    edit_file_once(
        "smali_classes2/qxg.smali",
        "    invoke-virtual {p11, p1}, Luqp;->c(Ljava/lang/Runnable;)V\n\n    return-void",
        f"    invoke-virtual {{p11, p1}}, Luqp;->c(Ljava/lang/Runnable;)V\n\n    invoke-static {{p0}}, {helper}->registerLookManager(Ljava/lang/Object;)V\n\n    return-void",
        "qxg.<init>() registerLookManager",
    )
    edit_file_once(
        "smali_classes2/qxg.smali",
        "    :cond_1\n    iget-object p0, p0, Lqxg;->h:Ljava/util/List;",
        f"    :cond_1\n    iget-object p0, p0, Lqxg;->h:Ljava/util/List;\n\n    invoke-static {{p0}}, {helper}->appendCustomLooksToList(Ljava/util/List;)Ljava/util/List;\n\n    move-result-object p0",
        "qxg.d() append user LUTs to slider list",
    )

    # 3. rfx.smali: Compose titles, safe fallback, Looks preview gallery URI expansion
    edit_file_once(
        "smali/rfx.smali",
        "    :cond_c\n    new-instance p0, Ladnw;\n\n    invoke-direct {p0}, Ladnw;-><init>()V\n\n    throw p0",
        "    :cond_c\n    const p0, 0x7f130831\n\n    return p0",
        "rfx.C() safe fallback title resource",
    )
    edit_file_once(
        "smali/rfx.smali",
        ".method public static final x(Lqvj;Lbya;)Ljava/lang/String;\n    .locals 0\n\n    invoke-static {p0}, Lrfx;->C(Lqvj;)I",
        f".method public static final x(Lqvj;Lbya;)Ljava/lang/String;\n    .locals 1\n\n    invoke-static {{p0}}, {helper}->getCustomLookDisplayName(Lqvj;)Ljava/lang/String;\n\n    move-result-object v0\n\n    if-eqz v0, :cond_stock_x\n\n    return-object v0\n\n    :cond_stock_x\n    invoke-static {{p0}}, Lrfx;->C(Lqvj;)I",
        "rfx.x() custom LUT Compose name",
    )
    rfx_p = Path(APKTOOL_DIR) / "smali/rfx.smali"
    if rfx_p.exists():
        rfx_txt = rfx_p.read_text(encoding="utf-8")
        if "appendCustomPreviewUris" not in rfx_txt:
            new_txt = rfx_txt.replace(
                "    sget-object v7, Lqvo;->a:Lyqc;\n",
                f"    sget-object v7, Lqvo;->a:Lyqc;\n\n    invoke-static {{v7}}, {helper}->appendCustomPreviewUris(Lyqc;)Lyqc;\n\n    move-result-object v7\n",
            )
            if new_txt != rfx_txt:
                rfx_p.write_text(new_txt, encoding="utf-8")
                print("    [+] rfx.smali: rfx.I() custom LUT Looks preview URIs")

    # 4. qvw.smali, qvu.smali, qvt.smali, kvs.smali, qwv.smali, qwn.smali: Settings row + preview URIs + display names
    edit_file_once(
        "smali_classes2/qvw.smali",
        "    invoke-virtual {v1, p1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V\n\n    iput-object p1, p0, Lqvw;->b:Landroidx/preference/Preference;",
        f"    invoke-virtual {{v1, p1}}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V\n\n    invoke-static {{v1}}, {helper}->addLutManagerPreference(Landroidx/preference/PreferenceCategory;)V\n\n    iput-object p1, p0, Lqvw;->b:Landroidx/preference/Preference;",
        "qvw.b() Custom 3D LUTs settings row",
    )
    edit_file_once(
        "smali_classes2/qvw.smali",
        "    sget-object v2, Lqvo;->a:Lyqc;\n\n    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()",
        f"    sget-object v2, Lqvo;->a:Lyqc;\n\n    invoke-static {{v2}}, {helper}->appendCustomPreviewUris(Lyqc;)Lyqc;\n\n    move-result-object v2\n\n    invoke-interface {{v2}}, Ljava/lang/Iterable;->iterator()",
        "qvw preload custom LUT preview URIs",
    )
    edit_file_once(
        "smali_classes2/qvu.smali",
        ".method public final a(Ljava/lang/String;Landroid/os/Bundle;)V\n    .locals 0",
        ".method public final a(Ljava/lang/String;Landroid/os/Bundle;)V\n    .locals 1",
        "qvu.a() locals",
    )
    edit_file_once(
        "smali_classes2/qvu.smali",
        "    invoke-static {p1}, Lrfx;->C(Lqvj;)I\n\n    move-result p1\n\n    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->M(I)V",
        f"    move-object v0, p1\n\n    invoke-static {{p1}}, Lrfx;->C(Lqvj;)I\n\n    move-result p1\n\n    invoke-static {{p0, v0, p1}}, {helper}->applyLookSummary(Landroidx/preference/Preference;Lqvj;I)V",
        "qvu.a() custom LUT summary",
    )
    edit_file_once(
        "smali_classes2/qvt.smali",
        "    invoke-static {v0}, Lrfx;->C(Lqvj;)I\n\n    move-result v0\n\n    invoke-static {v0, v2}, Lddn;->d(ILbya;)Ljava/lang/String;\n\n    move-result-object v0",
        f"    invoke-static {{v0}}, {helper}->getCustomLookDisplayName(Lqvj;)Ljava/lang/String;\n\n    move-result-object v3\n\n    if-eqz v3, :cond_stock_qvt\n\n    move-object v0, v3\n\n    goto :goto_got_qvt\n\n    :cond_stock_qvt\n    invoke-static {{v0}}, Lrfx;->C(Lqvj;)I\n\n    move-result v0\n\n    invoke-static {{v0, v2}}, Lddn;->d(ILbya;)Ljava/lang/String;\n\n    move-result-object v0\n\n    :goto_got_qvt",
        "qvt custom LUT button label",
    )
    edit_file_once(
        "smali_classes2/kvs.smali",
        "    invoke-static {v0}, Lrfx;->C(Lqvj;)I\n\n    move-result v0\n\n    invoke-static {v0, v2}, Lddn;->d(ILbya;)Ljava/lang/String;\n\n    move-result-object v6",
        f"    invoke-static {{v0}}, {helper}->getCustomLookDisplayName(Lqvj;)Ljava/lang/String;\n\n    move-result-object v6\n\n    if-nez v6, :cond_got_kvs\n\n    invoke-static {{v0}}, Lrfx;->C(Lqvj;)I\n\n    move-result v0\n\n    invoke-static {{v0, v2}}, Lddn;->d(ILbya;)Ljava/lang/String;\n\n    move-result-object v6\n\n    :cond_got_kvs",
        "kvs custom LUT Compose label",
    )
    edit_file_once(
        "smali/qwv.smali",
        "    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;",
        f"    invoke-static {{p2, p1, p3}}, {helper}->resolveLookDisplayName(Landroid/content/res/Resources;Lqvj;I)Ljava/lang/String;",
        "qwv slider custom LUT label",
    )
    for target_qwn, repl_qwn, lbl in (
        (
            "    invoke-static {v10}, Lrfx;->C(Lqvj;)I\n\n    move-result v10\n\n    invoke-virtual {v1, v10}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;",
            f"    move-object v11, v10\n\n    invoke-static {{v10}}, Lrfx;->C(Lqvj;)I\n\n    move-result v10\n\n    invoke-static {{v1, v11, v10}}, {helper}->resolveLookDisplayName(Landroid/content/res/Resources;Lqvj;I)Ljava/lang/String;",
            "qwn.1 custom LUT label",
        ),
        (
            "    invoke-static {v8}, Lrfx;->C(Lqvj;)I\n\n    move-result v8\n\n    invoke-virtual {v1, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;",
            f"    move-object v9, v8\n\n    invoke-static {{v8}}, Lrfx;->C(Lqvj;)I\n\n    move-result v8\n\n    invoke-static {{v1, v9, v8}}, {helper}->resolveLookDisplayName(Landroid/content/res/Resources;Lqvj;I)Ljava/lang/String;",
            "qwn.2 custom LUT label",
        ),
        (
            "    invoke-static {p1}, Lrfx;->C(Lqvj;)I\n\n    move-result p1\n\n    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;",
            f"    move-object v2, p1\n\n    invoke-static {{p1}}, Lrfx;->C(Lqvj;)I\n\n    move-result p1\n\n    invoke-static {{v1, v2, p1}}, {helper}->resolveLookDisplayName(Landroid/content/res/Resources;Lqvj;I)Ljava/lang/String;",
            "qwn.G custom LUT label",
        ),
        (
            "    invoke-static {v1}, Lrfx;->C(Lqvj;)I\n\n    move-result v1\n\n    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;",
            f"    move-object v6, v1\n\n    invoke-static {{v1}}, Lrfx;->C(Lqvj;)I\n\n    move-result v1\n\n    invoke-static {{v0, v6, v1}}, {helper}->resolveLookDisplayName(Landroid/content/res/Resources;Lqvj;I)Ljava/lang/String;",
            "qwn.4 custom LUT label",
        ),
    ):
        edit_file_once("smali/qwn.smali", target_qwn, repl_qwn, lbl)

    for rel_map_file in ("smali_classes2/okp.smali", "smali_classes2/qwh.smali"):
        map_path = os.path.join(APKTOOL_DIR, rel_map_file)
        if os.path.exists(map_path):
            with open(map_path, "r", encoding="utf-8") as f:
                map_src = f.read()
            if "->safeLookMapGet(" not in map_src:
                patched_src, n_sub = re.subn(
                    r"invoke-interface \{([^}]+)\}, Ljava/util/Map;->get\(Ljava/lang/Object;\)Ljava/lang/Object;",
                    f"invoke-static {{\\1}}, {helper}->safeLookMapGet(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;",
                    map_src,
                )
                if n_sub == 0:
                    raise RuntimeError(f"Expected Map;->get call sites in {map_path}")
                with open(map_path, "w", encoding="utf-8") as f:
                    f.write(patched_src)
                print(f"    [+] {rel_map_file}: safeLookMapGet ({n_sub} sites)")


def patch_display_max_brightness():
    print("[*] Patching 100% Display Backlight / Max Screen Brightness toggle...")
    # 1. Inject strings into strings.xml
    strings_path = os.path.join(APKTOOL_DIR, "res", "values", "strings.xml")
    if os.path.exists(strings_path):
        with open(strings_path, "r", encoding="utf-8") as f:
            content = f.read()
        if "pref_camera_max_brightness_title" not in content:
            content = content.replace("<resources>",
                '<resources>\n    <string name="pref_camera_max_brightness_title">Max display brightness</string>\n    <string name="pref_camera_max_brightness_summary">Set display backlight to 100% in viewfinder for accurate low-light exposure preview</string>')
            with open(strings_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] strings.xml: Max display brightness strings added.")
        else:
            print("    [+] strings.xml: Max display brightness strings already present.")

    # 2. Inject toggle into camera_gm3_preferences.xml
    gm3_path = os.path.join(APKTOOL_DIR, "res", "xml", "camera_gm3_preferences.xml")
    if os.path.exists(gm3_path):
        with open(gm3_path, "r", encoding="utf-8") as f:
            content = f.read()
        if "pref_camera_max_brightness_key" not in content:
            gm3_pref = '    <com.google.android.apps.camera.ui.preference.ManagedSwitchPreferenceCompat android:icon="@drawable/gs_brightness_7_vd_theme_24" android:title="@string/pref_camera_max_brightness_title" android:key="pref_camera_max_brightness_key" android:summary="@string/pref_camera_max_brightness_summary" android:order="3" android:defaultValue="false" />'
            cat_match = re.search(r'(android:key="pref_advanced_capture"[^>]*>[\s\S]*?)(</androidx\.preference\.PreferenceCategory>)', content)
            if not cat_match:
                cat_match = re.search(r'(android:key="pref_category_general"[^>]*>[\s\S]*?)(</androidx\.preference\.PreferenceCategory>)', content)
            if cat_match:
                content = content[:cat_match.start()] + cat_match.group(1) + '\n    ' + gm3_pref + '\n  ' + cat_match.group(2) + content[cat_match.end():]
            else:
                content = content.replace("</androidx.preference.PreferenceScreen>", f"    {gm3_pref}\n</androidx.preference.PreferenceScreen>")
            with open(gm3_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] camera_gm3_preferences.xml: Max display brightness toggle injected into Advanced category.")
        else:
            print("    [+] camera_gm3_preferences.xml: Max display brightness preference already present.")

    # 3. Inject toggle into camera_preferences.xml
    cam_pref_path = os.path.join(APKTOOL_DIR, "res", "xml", "camera_preferences.xml")
    if os.path.exists(cam_pref_path):
        with open(cam_pref_path, "r", encoding="utf-8") as f:
            content = f.read()
        if "pref_camera_max_brightness_key" not in content:
            cam_pref = '    <com.google.android.apps.camera.ui.preference.ManagedSwitchPreference android:icon="@drawable/gs_brightness_7_vd_theme_24" android:layout="@layout/preference_with_margin" android:title="@string/pref_camera_max_brightness_title" android:key="pref_camera_max_brightness_key" android:summary="@string/pref_camera_max_brightness_summary" android:order="3" android:defaultValue="false" />'
            cat_match = re.search(r'(android:key="pref_category_advanced"[^>]*>[\s\S]*?)(</PreferenceScreen>)', content)
            if not cat_match:
                cat_match = re.search(r'(android:key="pref_category_general"[^>]*>[\s\S]*?)(</PreferenceCategory>)', content)
            if cat_match:
                content = content[:cat_match.start()] + cat_match.group(1) + '\n    ' + cam_pref + '\n  ' + cat_match.group(2) + content[cat_match.end():]
            else:
                content = content.replace("</PreferenceScreen>", f"    {cam_pref}\n</PreferenceScreen>")
            with open(cam_pref_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] camera_preferences.xml: Max display brightness toggle injected into Advanced category.")
        else:
            print("    [+] camera_preferences.xml: Max display brightness preference already present.")

    # 4. Patch tcc.smali f(F)V to filter brightness
    tcc_path = os.path.join(APKTOOL_DIR, "smali", "tcc.smali")
    if os.path.exists(tcc_path):
        with open(tcc_path, "r", encoding="utf-8") as f:
            content = f.read()

        # Clean up any old <init> or b() hooks
        content = re.sub(r'invoke-static \{\}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isMaxBrightnessEnabled\(\)Z\s+move-result v0\s+if-eqz v0, :cond_init_end\s+const/high16 v0, 0x3f800000\s+invoke-virtual \{p0, v0\}, Ltcc;->f\(F\)V\s+:cond_init_end\s+', '', content)
        content = re.sub(r'invoke-static \{\}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isMaxBrightnessEnabled\(\)Z\s+move-result v0\s+if-eqz v0, :cond_reset_sys\s+const/high16 v0, 0x3f800000\s+invoke-virtual \{p0, v0\}, Ltcc;->f\(F\)V\s+goto :cond_1\s+:cond_reset_sys\s+', '', content)

        # Patch f(F)V central funnel to enforce 1.0f when max brightness is enabled via filterBrightness
        tcc_f_target = """.method public final f(F)V
    .locals 1

    iget-object p0, p0, Ltcc;->b:Ljava/lang/Object;"""
        tcc_f_repl = """.method public final f(F)V
    .locals 1

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterBrightness(F)F

    move-result p1

    iget-object p0, p0, Ltcc;->b:Ljava/lang/Object;"""
        if tcc_f_target in content:
            content = content.replace(tcc_f_target, tcc_f_repl)
            print("    [+] tcc.smali: f(F)V patched with filterBrightness.")
        elif "filterBrightness" in content:
            print("    [+] tcc.smali: f(F)V already patched with filterBrightness.")

        with open(tcc_path, "w", encoding="utf-8") as f:
            f.write(content)

    # 4b. Patch rds.smali j(Ljava/lang/String;Z)V to immediately notify TomteInitHelper on preference change
    rds_path = os.path.join(APKTOOL_DIR, "smali", "rds.smali")
    if os.path.exists(rds_path):
        with open(rds_path, "r", encoding="utf-8") as f:
            content = f.read()
        rds_j_target = """.method public final j(Ljava/lang/String;Z)V
    .locals 4

    iget-object v0, p0, Lrds;->b:Ljava/lang/Object;"""
        rds_j_repl = """.method public final j(Ljava/lang/String;Z)V
    .locals 4

    const-string v0, "pref_camera_max_brightness_key"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_skip_bright

    invoke-static {p2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onBrightnessPrefChanged(Z)V

    :cond_skip_bright
    iget-object v0, p0, Lrds;->b:Ljava/lang/Object;"""
        if rds_j_target in content:
            content = content.replace(rds_j_target, rds_j_repl)
            with open(rds_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] rds.smali: j() hooked to notify TomteInitHelper on max brightness toggle.")
        elif "onBrightnessPrefChanged" in content:
            print("    [+] rds.smali: already hooked with onBrightnessPrefChanged.")

    # 4c. Patch CameraGm3SettingsActivity.smali onResume() to ensure default system brightness in settings UI
    settings_act_path = os.path.join(APKTOOL_DIR, "smali_classes2", "com", "google", "android", "apps", "camera", "settings", "activity", "CameraGm3SettingsActivity.smali")
    if os.path.exists(settings_act_path):
        with open(settings_act_path, "r", encoding="utf-8") as f:
            content = f.read()
        gm3_target = """    invoke-super {p0}, Lhjg;->onResume()V

    return-void"""
        gm3_repl = """    invoke-super {p0}, Lhjg;->onResume()V

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyScreenBrightness(Landroid/app/Activity;)V

    return-void"""
        if gm3_target in content:
            content = content.replace(gm3_target, gm3_repl)
            with open(settings_act_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] CameraGm3SettingsActivity.smali: onResume() patched to invoke applyScreenBrightness (enforcing system brightness).")
        elif "applyScreenBrightness" in content:
            print("    [+] CameraGm3SettingsActivity.smali: already hooked with applyScreenBrightness.")

    # 5. Patch CameraActivity.smali onResume()
    cam_act_path = os.path.join(APKTOOL_DIR, "smali", "com", "google", "android", "apps", "camera", "activity", "main", "CameraActivity.smali")
    if os.path.exists(cam_act_path):
        with open(cam_act_path, "r", encoding="utf-8") as f:
            content = f.read()

        act_target = """    invoke-virtual {v0}, Llcz;->a()V

    invoke-super {p0}, Lifi;->onResume()V

    iget-object v0, p0, Lcom/google/android/apps/camera/activity/main/CameraActivity;->B:Lcom/google/android/apps/camera/stats/timing/CameraActivityTiming;"""

        act_repl = """    invoke-virtual {v0}, Llcz;->a()V

    invoke-super {p0}, Lifi;->onResume()V

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyScreenBrightness(Landroid/app/Activity;)V

    iget-object v0, p0, Lcom/google/android/apps/camera/activity/main/CameraActivity;->B:Lcom/google/android/apps/camera/stats/timing/CameraActivityTiming;"""

        if act_target in content:
            content = content.replace(act_target, act_repl)
            with open(cam_act_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] CameraActivity.smali: onResume() patched to invoke applyScreenBrightness.")
        elif "applyScreenBrightness" in content:
            print("    [+] CameraActivity.smali: already hooked with applyScreenBrightness.")

def patch_photo_timestamp_preferences():
    strings_path = os.path.join(APKTOOL_DIR, "res", "values", "strings.xml")
    with open(strings_path, encoding="utf-8") as source:
        strings = source.read()
    if 'name="pref_camera_timestamp_title"' not in strings:
        entries = """    <string name="pref_camera_timestamp_title">Photo timestamp</string>
    <string name="pref_camera_timestamp_summary">Stamp saved photos with the details you choose</string>
    <string name="pref_camera_timestamp_model">Phone model</string>
    <string name="pref_camera_timestamp_date">Date</string>
    <string name="pref_camera_timestamp_time">Time</string>"""
        with open(strings_path, "w", encoding="utf-8") as target:
            target.write(strings.replace("</resources>", f"{entries}\n</resources>", 1))

    key = "pref_camera_timestamp_enabled_key"
    icon_path = os.path.join(APKTOOL_DIR, "res", "drawable", "tomte_timestamp_calendar.xml")
    with open(icon_path, "w", encoding="utf-8") as target:
        target.write("""<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp" android:height="24dp" android:viewportWidth="24" android:viewportHeight="24"
    android:tint="?android:attr/colorControlNormal">
    <path android:fillColor="@android:color/white"
        android:pathData="M19,4h-1V2h-2v2H8V2H6v2H5c-1.1,0 -2,0.9 -2,2v14c0,1.1 0.9,2 2,2h14c1.1,0 2,-0.9 2,-2V6c0,-1.1 -0.9,-2 -2,-2zM19,20H5V10h14zM19,8H5V6h14zM7,12h4v4H7z"/>
</vector>
""")
    drawable_dir = os.path.dirname(icon_path)
    with open(os.path.join(drawable_dir, "gs_timer_vd_24.xml"), encoding="utf-8") as source:
        timer = source.read()
    with open(os.path.join(drawable_dir, "tomte_timestamp_time.xml"), "w", encoding="utf-8") as target:
        target.write(timer.replace("<vector ", '<vector android:tint="?android:attr/colorControlNormal" ', 1))

    for filename, prefix, widget in (
        ("camera_gm3_preferences.xml", "androidx.preference.", "androidx.preference.SwitchPreferenceCompat"),
        ("camera_preferences.xml", "", "SwitchPreference"),
    ):
        path = os.path.join(APKTOOL_DIR, "res", "xml", filename)
        with open(path, encoding="utf-8") as source:
            content = source.read()
        if 'android:key="pref_category_photo_timestamp"' in content:
            updated = re.sub(
                r'<[^<>]+android:key="pref_camera_timestamp_time_key"[^<>]*/>',
                lambda row: row[0].replace("@drawable/gs_timer_vd_24", "@drawable/tomte_timestamp_time"),
                content,
            )
            if updated != content:
                with open(path, "w", encoding="utf-8") as target:
                    target.write(updated)
            continue
        content = re.sub(r'^ *<[^>]+android:key="pref_camera_timestamp_(?:enabled|model|date|time)_key"[^>]*/>\n', "", content, flags=re.M)
        master = widget if prefix else "com.google.android.patch.cameralooks.TomteLegacyTimestampSwitch"
        rows = f'        <{master} android:icon="@drawable/gs_photo_camera_vd_theme_24" android:key="{key}" android:title="@string/pref_camera_timestamp_title" android:summary="@string/pref_camera_timestamp_summary" android:order="1" android:defaultValue="false" />\n'
        visibility = f' android:dependency="{key}" app:isPreferenceVisible="false"' if prefix else ""
        for order, (part, icon) in enumerate((
            ("model", "quantum_gm_ic_phone_android_vd_theme_24"),
            ("date", "tomte_timestamp_calendar"),
            ("time", "tomte_timestamp_time"),
        ), start=2):
            default = "false" if part == "time" else "true"
            rows += f'        <{widget} android:icon="@drawable/{icon}" android:key="pref_camera_timestamp_{part}_key" android:title="@string/pref_camera_timestamp_{part}" android:order="{order}" android:defaultValue="{default}"{visibility} />\n'
        category = re.search(
            rf'<{re.escape(prefix)}PreferenceCategory\b[^>]*android:key="pref_category_advanced_settings"[^>]*>.*?</{re.escape(prefix)}PreferenceCategory>',
            content, re.S,
        )
        if category is None:
            raise ValueError(f"Missing Advanced settings category in {filename}")
        group = f'\n    <{prefix}PreferenceCategory android:key="pref_category_photo_timestamp">\n{rows}    </{prefix}PreferenceCategory>'
        with open(path, "w", encoding="utf-8") as target:
            target.write(content[:category.end()] + group + content[category.end():])

    path = os.path.join(APKTOOL_DIR, "smali_classes2", "androidx", "preference", "Preference.smali")
    with open(path, encoding="utf-8") as source:
        content = source.read()
    hook = """    iget-object v0, p0, Landroidx/preference/Preference;->h:Ljava/lang/String;

    invoke-static {p0, v0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->updateTimestampVisibility(Landroidx/preference/Preference;Ljava/lang/String;Z)V"""
    if hook not in content:
        dependency = ".method public final Y(Z)V\n    .locals 1\n"
        if content.count(dependency) != 1:
            raise ValueError("Unexpected AndroidX preference dependency handler")
        with open(path, "w", encoding="utf-8") as target:
            target.write(content.replace(dependency, f"{dependency}\n{hook}\n", 1))


def patch_image_quality_strings():
    strings_path = os.path.join(APKTOOL_DIR, "res", "values", "strings.xml")
    if os.path.exists(strings_path):
        with open(strings_path, "r", encoding="utf-8") as f:
            content = f.read()
        quality_strings = """    <string name="pref_camera_jpeg_quality_title">JPEG Quality</string>
    <string name="pref_camera_jpeg_quality_entry_100">Maximum (100%)</string>
    <string name="pref_camera_jpeg_quality_entry_100_desc">Keeps the most detail and uses the most storage.</string>
    <string name="pref_camera_jpeg_quality_entry_98">High (98%)</string>
    <string name="pref_camera_jpeg_quality_entry_98_desc">Keeps more detail with a smaller file than Maximum.</string>
    <string name="pref_camera_jpeg_quality_entry_95">Camera default (95%)</string>
    <string name="pref_camera_jpeg_quality_entry_95_desc">Uses the camera’s usual JPEG settings.</string>
    <string name="pref_camera_noise_reduction_title">Photo noise reduction</string>
    <string name="pref_camera_noise_reduction_entry_stock">Camera default</string>
    <string name="pref_camera_noise_reduction_entry_stock_desc">Uses the camera’s usual smoothing.</string>
    <string name="pref_camera_noise_reduction_entry_minimal">Light</string>
    <string name="pref_camera_noise_reduction_entry_minimal_desc">Smooths lightly to keep more fine detail.</string>
    <string name="pref_camera_noise_reduction_entry_off">Off</string>
    <string name="pref_camera_noise_reduction_entry_off_desc">Keeps more texture. Grain may be more visible, especially in low light.</string>
    <string name="pref_camera_raw_compression_title">Uncompressed RAW</string>
    <string name="pref_camera_raw_compression_summary">Saves larger, uncompressed DNG files when on and smaller, compressed files when off. Applies when RAW capture is enabled.</string>
    <string name="pref_camera_sharpness_title">Photo sharpness</string>
    <string name="pref_camera_sharpness_entry_soft">Soft</string>
    <string name="pref_camera_sharpness_entry_soft_desc">Softens hard outlines for a gentler look.</string>
    <string name="pref_camera_sharpness_entry_natural">Natural</string>
    <string name="pref_camera_sharpness_entry_natural_desc">Softens hard outlines slightly.</string>
    <string name="pref_camera_sharpness_entry_standard">Camera default</string>
    <string name="pref_camera_sharpness_entry_standard_desc">Uses the camera’s usual sharpening.</string>
    <string name="pref_camera_raw_separate_folder_title">Separate folder for RAW photos</string>
    <string name="pref_camera_raw_separate_folder_summary">Saves RAW photos in Pictures/Raw so you can manage them separately.</string>
    <string name="pref_category_advanced_video_title">Advanced video settings</string>
    <string name="pref_video_sharpness_title">Video sharpness</string>
    <string name="pref_video_sharpness_entry_stock">Camera default</string>
    <string name="pref_video_sharpness_entry_stock_desc">Uses the camera’s usual sharpening.</string>
    <string name="pref_video_sharpness_entry_reduced">Fast</string>
    <string name="pref_video_sharpness_entry_reduced_desc">Uses the camera’s faster sharpening mode.</string>
    <string name="pref_video_sharpness_entry_off">Off</string>
    <string name="pref_video_sharpness_entry_off_desc">Turns off added sharpening where supported.</string>
    <string name="pref_video_noise_reduction_title">Video noise reduction</string>
    <string name="pref_video_noise_reduction_entry_stock">Camera default</string>
    <string name="pref_video_noise_reduction_entry_stock_desc">Uses the camera’s usual smoothing.</string>
    <string name="pref_video_noise_reduction_entry_minimal">Fast</string>
    <string name="pref_video_noise_reduction_entry_minimal_desc">Uses the camera’s faster smoothing mode.</string>
    <string name="pref_video_noise_reduction_entry_off">Off</string>
    <string name="pref_video_noise_reduction_entry_off_desc">Turns off added smoothing where supported. Grain may be more visible.</string>
    <string name="pref_video_bitrate_title">Video quality</string>
    <string name="pref_video_bitrate_entry_stock">Camera default</string>
    <string name="pref_video_bitrate_entry_stock_desc">Uses the camera’s usual recording quality and file size.</string>
    <string name="pref_video_bitrate_entry_high">High</string>
    <string name="pref_video_bitrate_entry_high_desc">Keeps more detail in motion and uses more storage.</string>
    <string name="pref_video_bitrate_entry_ultra">Ultra</string>
    <string name="pref_video_bitrate_entry_ultra_desc">Uses the highest available quality setting and the most storage.</string>
    <string name="pref_video_stabilization_mode_title">Video stabilization</string>
    <string name="pref_video_stabilization_mode_entry_standard">Camera default</string>
    <string name="pref_video_stabilization_mode_entry_standard_desc">Uses the stabilization mode selected in the camera.</string>
    <string name="pref_video_stabilization_mode_entry_ois_only">Lens only</string>
    <string name="pref_video_stabilization_mode_entry_ois_only_desc">Uses the lens to reduce shake where supported.</string>
    <string name="pref_video_stabilization_mode_entry_off">Off</string>
    <string name="pref_video_stabilization_mode_entry_off_desc">Turns off shake reduction where supported.</string>
    <string name="pref_category_advanced_settings_title">Advanced photo settings</string>
    <string name="pref_camera_focal_length_cycling_title">More zoom choices at 1×</string>
    <string name="pref_camera_focal_length_cycling_summary">Tap 1× again to switch between three framings (24, 28, and 35 mm).</string>"""
        missing_strings = []
        for entry in quality_strings.splitlines():
            name = re.search(r'name="([^"]+)"', entry)[1]
            pattern = rf'<string name="{re.escape(name)}">[^<]*</string>'
            content, count = re.subn(pattern, lambda _: entry.strip(), content)
            if not count:
                missing_strings.append(entry)
        if missing_strings:
            content = content.replace("<resources>", "<resources>\n" + "\n".join(missing_strings), 1)
        with open(strings_path, "w", encoding="utf-8") as f:
            f.write(content)

        if "pref_about_version_summary" in content:
            content = re.sub(r'<string name="pref_about_version_summary">.*?</string>', '<string name="pref_about_version_summary">version 11.1.040.982810059.19 (v1.1.4)</string>', content)
            with open(strings_path, "w", encoding="utf-8") as f:
                f.write(content)
        elif "pref_category_about_title" not in content:
            about_strings = """    <string name="pref_category_about_title">About</string>
    <string name="pref_about_title">Pixel Camera</string>
    <string name="pref_about_version_summary">version 11.1.040.982810059.19 (v1.1.4)</string>"""
            content = content.replace("<resources>", f"<resources>\n{about_strings}")
            with open(strings_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] strings.xml: About category and version strings added.")


def patch_option_descriptions():
    path = os.path.join(APKTOOL_DIR, "smali_classes2", "rfl.smali")
    with open(path, encoding="utf-8") as f:
        source = f.read()
    widget = "Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;"
    hook = f"    invoke-static {{v0}}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->loadOptionDescriptions({widget})V"
    if hook in source:
        return
    source = source.replace(
        f"    invoke-static {{v0}}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->loadVideoOptionDescriptions({widget})V\n\n",
        "",
    )
    target = f"    check-cast v0, {widget}\n\n    iget-object v1, v0, Landroidx/preference/Preference;->r:Ljava/lang/String;"
    if source.count(target) != 1:
        raise ValueError("Unexpected option dialog in rfl.smali")
    with open(path, "w", encoding="utf-8") as f:
        f.write(source.replace(target, target.replace("\n\n", f"\n\n{hook}\n\n", 1), 1))


def patch_raw_format_switch():
    # Both managed switch styles use rds. Keep the existing string values used by DNG saving.
    path = os.path.join(APKTOOL_DIR, "smali", "rds.smali")
    with open(path, encoding="utf-8") as f:
        source = f.read()
    if ":cond_stock_raw_format" in source:
        return

    raw_key = """    const-string v0, "pref_camera_raw_compression_key"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_stock_raw_format

"""
    helper = "Lcom/google/android/patch/cameralooks/TomteInitHelper;"
    for method, instructions in (
        ("j(Ljava/lang/String;Z)V\n    .locals 4", f"""    invoke-static {{p2}}, {helper}->setUncompressedRaw(Z)V

    return-void"""),
        ("k(Ljava/lang/String;)Z\n    .locals 1", f"""    const/4 v0, 0x1

    invoke-static {{v0}}, {helper}->filterCompressDng(Z)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0"""),
    ):
        target = f".method public final {method}\n\n"
        if source.count(target) != 1:
            raise ValueError(f"Unexpected RAW format switch method in rds.smali: {method}")
        source = source.replace(target, f"{target}{raw_key}{instructions}\n\n    :cond_stock_raw_format\n", 1)
    with open(path, "w", encoding="utf-8") as f:
        f.write(source)


def patch_image_quality_preferences():
    print("[*] Patching advanced photo and video preferences...")
    patch_image_quality_strings()
    patch_option_descriptions()
    patch_raw_format_switch()

    # 2. Inject arrays into arrays.xml
    arrays_path = os.path.join(APKTOOL_DIR, "res", "values", "arrays.xml")
    if os.path.exists(arrays_path):
        with open(arrays_path, "r", encoding="utf-8") as f:
            content = f.read()
        photo_arrays = """    <string-array name="pref_camera_jpeg_quality_entries">
        <item>@string/pref_camera_jpeg_quality_entry_100</item>
        <item>@string/pref_camera_jpeg_quality_entry_98</item>
        <item>@string/pref_camera_jpeg_quality_entry_95</item>
    </string-array>
    <string-array name="pref_camera_jpeg_quality_entrydescriptions">
        <item>@string/pref_camera_jpeg_quality_entry_100_desc</item>
        <item>@string/pref_camera_jpeg_quality_entry_98_desc</item>
        <item>@string/pref_camera_jpeg_quality_entry_95_desc</item>
    </string-array>
    <string-array name="pref_camera_jpeg_quality_entryvalues">
        <item>100</item>
        <item>98</item>
        <item>95</item>
    </string-array>
    <string-array name="pref_camera_noise_reduction_entries">
        <item>@string/pref_camera_noise_reduction_entry_stock</item>
        <item>@string/pref_camera_noise_reduction_entry_minimal</item>
        <item>@string/pref_camera_noise_reduction_entry_off</item>
    </string-array>
    <string-array name="pref_camera_noise_reduction_entrydescriptions">
        <item>@string/pref_camera_noise_reduction_entry_stock_desc</item>
        <item>@string/pref_camera_noise_reduction_entry_minimal_desc</item>
        <item>@string/pref_camera_noise_reduction_entry_off_desc</item>
    </string-array>
    <string-array name="pref_camera_noise_reduction_entryvalues">
        <item>stock</item>
        <item>minimal</item>
        <item>off</item>
    </string-array>
    <string-array name="pref_camera_sharpness_entries">
        <item>@string/pref_camera_sharpness_entry_standard</item>
        <item>@string/pref_camera_sharpness_entry_natural</item>
        <item>@string/pref_camera_sharpness_entry_soft</item>
    </string-array>
    <string-array name="pref_camera_sharpness_entrydescriptions">
        <item>@string/pref_camera_sharpness_entry_standard_desc</item>
        <item>@string/pref_camera_sharpness_entry_natural_desc</item>
        <item>@string/pref_camera_sharpness_entry_soft_desc</item>
    </string-array>
    <string-array name="pref_camera_sharpness_entryvalues">
        <item>standard</item>
        <item>natural</item>
        <item>soft</item>
    </string-array>"""
        for array in re.findall(r'<string-array name="[^"]+">[\s\S]*?</string-array>', photo_arrays):
            name = re.search(r'name="([^"]+)"', array)[1]
            pattern = rf'<string-array name="{re.escape(name)}">[\s\S]*?</string-array>'
            content, count = re.subn(pattern, lambda _: array, content, count=1)
            if not count:
                content = content.replace("<resources>", f"<resources>\n    {array}", 1)
        with open(arrays_path, "w", encoding="utf-8") as f:
            f.write(content)

        if "pref_video_sharpness_entries" not in content:
            video_arrays = """    <string-array name="pref_video_sharpness_entries">
        <item>@string/pref_video_sharpness_entry_stock</item>
        <item>@string/pref_video_sharpness_entry_reduced</item>
        <item>@string/pref_video_sharpness_entry_off</item>
    </string-array>
    <string-array name="pref_video_sharpness_entrydescriptions">
        <item>@string/pref_video_sharpness_entry_stock_desc</item>
        <item>@string/pref_video_sharpness_entry_reduced_desc</item>
        <item>@string/pref_video_sharpness_entry_off_desc</item>
    </string-array>
    <string-array name="pref_video_sharpness_entryvalues">
        <item>stock</item>
        <item>reduced</item>
        <item>off</item>
    </string-array>
    <string-array name="pref_video_noise_reduction_entries">
        <item>@string/pref_video_noise_reduction_entry_stock</item>
        <item>@string/pref_video_noise_reduction_entry_minimal</item>
        <item>@string/pref_video_noise_reduction_entry_off</item>
    </string-array>
    <string-array name="pref_video_noise_reduction_entrydescriptions">
        <item>@string/pref_video_noise_reduction_entry_stock_desc</item>
        <item>@string/pref_video_noise_reduction_entry_minimal_desc</item>
        <item>@string/pref_video_noise_reduction_entry_off_desc</item>
    </string-array>
    <string-array name="pref_video_noise_reduction_entryvalues">
        <item>stock</item>
        <item>minimal</item>
        <item>off</item>
    </string-array>
    <string-array name="pref_video_bitrate_entries">
        <item>@string/pref_video_bitrate_entry_stock</item>
        <item>@string/pref_video_bitrate_entry_high</item>
        <item>@string/pref_video_bitrate_entry_ultra</item>
    </string-array>
    <string-array name="pref_video_bitrate_entrydescriptions">
        <item>@string/pref_video_bitrate_entry_stock_desc</item>
        <item>@string/pref_video_bitrate_entry_high_desc</item>
        <item>@string/pref_video_bitrate_entry_ultra_desc</item>
    </string-array>
    <string-array name="pref_video_bitrate_entryvalues">
        <item>stock</item>
        <item>high</item>
        <item>ultra</item>
    </string-array>
    <string-array name="pref_video_stabilization_mode_entries">
        <item>@string/pref_video_stabilization_mode_entry_standard</item>
        <item>@string/pref_video_stabilization_mode_entry_ois_only</item>
        <item>@string/pref_video_stabilization_mode_entry_off</item>
    </string-array>
    <string-array name="pref_video_stabilization_mode_entrydescriptions">
        <item>@string/pref_video_stabilization_mode_entry_standard_desc</item>
        <item>@string/pref_video_stabilization_mode_entry_ois_only_desc</item>
        <item>@string/pref_video_stabilization_mode_entry_off_desc</item>
    </string-array>
    <string-array name="pref_video_stabilization_mode_entryvalues">
        <item>standard</item>
        <item>ois_only</item>
        <item>off</item>
    </string-array>"""
            content = content.replace("<resources>", f"<resources>\n{video_arrays}")
            with open(arrays_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] arrays.xml: Video Sharpness and Noise Reduction arrays added.")
        else:
            print("    [+] arrays.xml: Video Sharpness arrays already present.")

    # Update defaults in previously decoded layouts without writing user preferences.
    for layout in ("camera_gm3_preferences.xml", "camera_preferences.xml"):
        path = os.path.join(APKTOOL_DIR, "res", "xml", layout)
        if not os.path.exists(path):
            continue
        with open(path, encoding="utf-8") as f:
            content = f.read()
        updated = content
        for key, value in (
            ("pref_camera_jpeg_quality_key", "100"),
            ("pref_camera_sharpness_key", "standard"),
            ("pref_camera_raw_separate_folder_key", "false"),
            ("pref_video_sharpness_key", "stock"),
            ("pref_video_noise_reduction_key", "stock"),
            ("pref_video_bitrate_key", "stock"),
            ("pref_video_stabilization_mode_key", "standard"),
        ):
            updated = re.sub(
                rf'(android:key="{key}"[^>]*?android:defaultValue=")[^"]+(")',
                lambda match: match[1] + value + match[2],
                updated,
            )
        if layout == "camera_gm3_preferences.xml":
            widget = "ManagedSwitchPreferenceCompat"
            layout_attr = ""
        else:
            widget = "ManagedSwitchPreference"
            layout_attr = ' android:layout="@layout/preference_with_margin"'
        raw_switch = (
            f'<com.google.android.apps.camera.ui.preference.{widget} '
            f'android:icon="@drawable/gs_raw_on_vd_theme_24"{layout_attr} '
            'android:title="@string/pref_camera_raw_compression_title" android:key="pref_camera_raw_compression_key" '
            'android:summary="@string/pref_camera_raw_compression_summary" android:order="5" android:defaultValue="false" />'
        )
        updated = re.sub(r'<[^<>]+android:key="pref_camera_raw_compression_key"[^<>]*/>', raw_switch, updated)
        if updated != content:
            with open(path, "w", encoding="utf-8") as f:
                f.write(updated)

    # 3. Inject into camera_gm3_preferences.xml
    gm3_path = os.path.join(APKTOOL_DIR, "res", "xml", "camera_gm3_preferences.xml")
    if os.path.exists(gm3_path):
        with open(gm3_path, "r", encoding="utf-8") as f:
            content = f.read()
        if "pref_category_advanced_settings" not in content:
            extra_gm3 = """    <androidx.preference.PreferenceCategory android:title="@string/pref_category_advanced_settings_title" android:key="pref_category_advanced_settings">
        <com.google.android.apps.camera.ui.preference.ManagedSwitchPreferenceCompat android:icon="@drawable/gs_photo_camera_vd_theme_24" android:title="@string/pref_camera_focal_length_cycling_title" android:key="pref_camera_focal_length_cycling_key" android:summary="@string/pref_camera_focal_length_cycling_summary" android:order="1" android:defaultValue="false" />
        <com.google.android.apps.camera.ui.preference.ListWithDescriptionsPreferenceCompat android:icon="@drawable/gs_high_res_vd_theme_24" android:entries="@array/pref_camera_jpeg_quality_entries" android:title="@string/pref_camera_jpeg_quality_title" android:key="pref_camera_jpeg_quality_key" android:summary="%s" android:order="2" android:defaultValue="100" android:entryValues="@array/pref_camera_jpeg_quality_entryvalues" />
        <com.google.android.apps.camera.ui.preference.ListWithDescriptionsPreferenceCompat android:icon="@drawable/gs_texture_vd_theme_24" android:entries="@array/pref_camera_noise_reduction_entries" android:title="@string/pref_camera_noise_reduction_title" android:key="pref_camera_noise_reduction_key" android:summary="%s" android:order="3" android:defaultValue="stock" android:entryValues="@array/pref_camera_noise_reduction_entryvalues" />
        <com.google.android.apps.camera.ui.preference.ListWithDescriptionsPreferenceCompat android:icon="@drawable/gs_details_vd_theme_24" android:entries="@array/pref_camera_sharpness_entries" android:title="@string/pref_camera_sharpness_title" android:key="pref_camera_sharpness_key" android:summary="%s" android:order="4" android:defaultValue="standard" android:entryValues="@array/pref_camera_sharpness_entryvalues" />
        <com.google.android.apps.camera.ui.preference.ManagedSwitchPreferenceCompat android:icon="@drawable/gs_raw_on_vd_theme_24" android:title="@string/pref_camera_raw_compression_title" android:key="pref_camera_raw_compression_key" android:summary="@string/pref_camera_raw_compression_summary" android:order="5" android:defaultValue="false" />
        <com.google.android.apps.camera.ui.preference.ManagedSwitchPreferenceCompat android:icon="@drawable/gs_raw_on_vd_theme_24" android:title="@string/pref_camera_raw_separate_folder_title" android:key="pref_camera_raw_separate_folder_key" android:summary="@string/pref_camera_raw_separate_folder_summary" android:order="6" android:defaultValue="false" />
    </androidx.preference.PreferenceCategory>"""
            content = content.replace('<androidx.preference.PreferenceCategory android:title="@string/mode_video"', f'{extra_gm3}\n    <androidx.preference.PreferenceCategory android:title="@string/mode_video"')
            with open(gm3_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] camera_gm3_preferences.xml: Advanced settings category injected.")
        else:
            if "pref_camera_raw_separate_folder_key" not in content:
                raw_folder_pref = '        <com.google.android.apps.camera.ui.preference.ManagedSwitchPreferenceCompat android:icon="@drawable/gs_raw_on_vd_theme_24" android:title="@string/pref_camera_raw_separate_folder_title" android:key="pref_camera_raw_separate_folder_key" android:summary="@string/pref_camera_raw_separate_folder_summary" android:order="6" android:defaultValue="false" />\n    </androidx.preference.PreferenceCategory>'
                content = content.replace("    </androidx.preference.PreferenceCategory>", raw_folder_pref, 1)
                with open(gm3_path, "w", encoding="utf-8") as f:
                    f.write(content)
                print("    [+] camera_gm3_preferences.xml: RAW separate folder switch injected.")
            else:
                print("    [+] camera_gm3_preferences.xml: Advanced settings category already present.")

        if "pref_category_help_and_feedback" in content:
            about_gm3 = """    <androidx.preference.PreferenceCategory android:title="@string/pref_category_about_title" android:key="pref_category_about">
        <androidx.preference.Preference android:icon="@drawable/settingslib_ic_info_outline_24" android:title="@string/pref_about_title" android:key="pref_about_key" android:summary="@string/pref_about_version_summary" />
        <androidx.preference.Preference android:icon="@drawable/gs_developer_mode_vd_theme_24" android:key="pref_category_developer" app:title="@string/pref_developer_settings" />
    </androidx.preference.PreferenceCategory>"""
            content = re.sub(r'<androidx\.preference\.PreferenceCategory[^>]*key="pref_category_help_and_feedback"[^>]*>[\s\S]*?</androidx\.preference\.PreferenceCategory>', about_gm3, content)
            with open(gm3_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] camera_gm3_preferences.xml: Help and feedback replaced with About category.")

        if "pref_category_advanced_video" not in content:
            video_gm3 = """    <androidx.preference.PreferenceCategory android:title="@string/pref_category_advanced_video_title" android:key="pref_category_advanced_video">
        <com.google.android.apps.camera.ui.preference.ListWithDescriptionsPreferenceCompat android:icon="@drawable/gs_details_vd_theme_24" android:entries="@array/pref_video_sharpness_entries" android:title="@string/pref_video_sharpness_title" android:key="pref_video_sharpness_key" android:summary="%s" android:order="1" android:defaultValue="stock" android:entryValues="@array/pref_video_sharpness_entryvalues" />
        <com.google.android.apps.camera.ui.preference.ListWithDescriptionsPreferenceCompat android:icon="@drawable/gs_texture_vd_theme_24" android:entries="@array/pref_video_noise_reduction_entries" android:title="@string/pref_video_noise_reduction_title" android:key="pref_video_noise_reduction_key" android:summary="%s" android:order="2" android:defaultValue="stock" android:entryValues="@array/pref_video_noise_reduction_entryvalues" />
        <com.google.android.apps.camera.ui.preference.ListWithDescriptionsPreferenceCompat android:icon="@drawable/gs_videocam_vd_theme_24" android:entries="@array/pref_video_bitrate_entries" android:title="@string/pref_video_bitrate_title" android:key="pref_video_bitrate_key" android:summary="%s" android:order="3" android:defaultValue="stock" android:entryValues="@array/pref_video_bitrate_entryvalues" />
        <com.google.android.apps.camera.ui.preference.ListWithDescriptionsPreferenceCompat android:icon="@drawable/gs_video_stable_vd_theme_24" android:entries="@array/pref_video_stabilization_mode_entries" android:title="@string/pref_video_stabilization_mode_title" android:key="pref_video_stabilization_mode_key" android:summary="%s" android:order="4" android:defaultValue="standard" android:entryValues="@array/pref_video_stabilization_mode_entryvalues" />
    </androidx.preference.PreferenceCategory>"""
            match = re.search(r'(<androidx\.preference\.PreferenceCategory[^>]*key="pref_category_resolution_video"[^>]*>[\s\S]*?</androidx\.preference\.PreferenceCategory>)', content)
            if match:
                content = content.replace(match.group(1), f"{match.group(1)}\n{video_gm3}")
            else:
                content = content.replace("</androidx.preference.PreferenceScreen>", f"{video_gm3}\n</androidx.preference.PreferenceScreen>")
            with open(gm3_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] camera_gm3_preferences.xml: Advanced video settings category injected.")

    # 4. Inject into camera_preferences.xml
    cam_pref_path = os.path.join(APKTOOL_DIR, "res", "xml", "camera_preferences.xml")
    if os.path.exists(cam_pref_path):
        with open(cam_pref_path, "r", encoding="utf-8") as f:
            content = f.read()
        if "pref_category_advanced_settings" not in content:
            extra_cam = """    <PreferenceCategory android:title="@string/pref_category_advanced_settings_title" android:key="pref_category_advanced_settings">
        <com.google.android.apps.camera.ui.preference.ManagedSwitchPreference android:icon="@drawable/gs_photo_camera_vd_theme_24" android:layout="@layout/preference_with_margin" android:title="@string/pref_camera_focal_length_cycling_title" android:key="pref_camera_focal_length_cycling_key" android:summary="@string/pref_camera_focal_length_cycling_summary" android:order="1" android:defaultValue="false" />
        <ListPreference android:icon="@drawable/gs_high_res_vd_theme_24" android:entries="@array/pref_camera_jpeg_quality_entries" android:layout="@layout/preference_with_margin" android:title="@string/pref_camera_jpeg_quality_title" android:key="pref_camera_jpeg_quality_key" android:summary="%s" android:order="2" android:defaultValue="100" android:entryValues="@array/pref_camera_jpeg_quality_entryvalues" />
        <ListPreference android:icon="@drawable/gs_texture_vd_theme_24" android:entries="@array/pref_camera_noise_reduction_entries" android:title="@string/pref_camera_noise_reduction_title" android:key="pref_camera_noise_reduction_key" android:summary="%s" android:order="3" android:defaultValue="stock" android:entryValues="@array/pref_camera_noise_reduction_entryvalues" />
        <ListPreference android:icon="@drawable/gs_details_vd_theme_24" android:entries="@array/pref_camera_sharpness_entries" android:layout="@layout/preference_with_margin" android:title="@string/pref_camera_sharpness_title" android:key="pref_camera_sharpness_key" android:summary="%s" android:order="4" android:defaultValue="standard" android:entryValues="@array/pref_camera_sharpness_entryvalues" />
        <com.google.android.apps.camera.ui.preference.ManagedSwitchPreference android:icon="@drawable/gs_raw_on_vd_theme_24" android:layout="@layout/preference_with_margin" android:title="@string/pref_camera_raw_compression_title" android:key="pref_camera_raw_compression_key" android:summary="@string/pref_camera_raw_compression_summary" android:order="5" android:defaultValue="false" />
        <com.google.android.apps.camera.ui.preference.ManagedSwitchPreference android:icon="@drawable/gs_raw_on_vd_theme_24" android:layout="@layout/preference_with_margin" android:title="@string/pref_camera_raw_separate_folder_title" android:key="pref_camera_raw_separate_folder_key" android:summary="@string/pref_camera_raw_separate_folder_summary" android:order="6" android:defaultValue="false" />
    </PreferenceCategory>"""
            content = content.replace('<PreferenceCategory android:title="@string/mode_video"', f'{extra_cam}\n    <PreferenceCategory android:title="@string/mode_video"')
            with open(cam_pref_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] camera_preferences.xml: Advanced settings category injected.")
        else:
            if "pref_camera_raw_separate_folder_key" not in content:
                raw_folder_cam = '        <com.google.android.apps.camera.ui.preference.ManagedSwitchPreference android:icon="@drawable/gs_raw_on_vd_theme_24" android:layout="@layout/preference_with_margin" android:title="@string/pref_camera_raw_separate_folder_title" android:key="pref_camera_raw_separate_folder_key" android:summary="@string/pref_camera_raw_separate_folder_summary" android:order="6" android:defaultValue="false" />\n    </PreferenceCategory>'
                content = content.replace("    </PreferenceCategory>", raw_folder_cam, 1)
                with open(cam_pref_path, "w", encoding="utf-8") as f:
                    f.write(content)
                print("    [+] camera_preferences.xml: RAW separate folder switch injected.")
            else:
                print("    [+] camera_preferences.xml: Advanced settings category already present.")

        if "pref_category_help_and_feedback" in content:
            about_cam = """    <PreferenceCategory android:title="@string/pref_category_about_title" android:key="pref_category_about">
        <Preference android:icon="@drawable/settingslib_ic_info_outline_24" android:layout="@layout/preference_with_margin" android:title="@string/pref_about_title" android:key="pref_about_key" android:summary="@string/pref_about_version_summary" />
        <PreferenceScreen android:icon="@drawable/quantum_gm_ic_developer_mode_vd_theme_24" android:layout="@layout/preference_with_margin" android:title="@string/pref_developer_settings" android:key="pref_category_developer" />
    </PreferenceCategory>"""
            content = re.sub(r'<PreferenceCategory[^>]*key="pref_category_help_and_feedback"[^>]*>[\s\S]*?</PreferenceCategory>', about_cam, content)
            with open(cam_pref_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] camera_preferences.xml: Help and feedback replaced with About category.")

        if "pref_category_advanced_video" not in content:
            video_cam = """    <PreferenceCategory android:title="@string/pref_category_advanced_video_title" android:key="pref_category_advanced_video">
        <ListPreference android:icon="@drawable/gs_details_vd_theme_24" android:entries="@array/pref_video_sharpness_entries" android:layout="@layout/preference_with_margin" android:title="@string/pref_video_sharpness_title" android:key="pref_video_sharpness_key" android:summary="%s" android:order="1" android:defaultValue="stock" android:entryValues="@array/pref_video_sharpness_entryvalues" />
        <ListPreference android:icon="@drawable/gs_texture_vd_theme_24" android:entries="@array/pref_video_noise_reduction_entries" android:layout="@layout/preference_with_margin" android:title="@string/pref_video_noise_reduction_title" android:key="pref_video_noise_reduction_key" android:summary="%s" android:order="2" android:defaultValue="stock" android:entryValues="@array/pref_video_noise_reduction_entryvalues" />
        <ListPreference android:icon="@drawable/gs_videocam_vd_theme_24" android:entries="@array/pref_video_bitrate_entries" android:layout="@layout/preference_with_margin" android:title="@string/pref_video_bitrate_title" android:key="pref_video_bitrate_key" android:summary="%s" android:order="3" android:defaultValue="stock" android:entryValues="@array/pref_video_bitrate_entryvalues" />
        <ListPreference android:icon="@drawable/gs_video_stable_vd_theme_24" android:entries="@array/pref_video_stabilization_mode_entries" android:layout="@layout/preference_with_margin" android:title="@string/pref_video_stabilization_mode_title" android:key="pref_video_stabilization_mode_key" android:summary="%s" android:order="4" android:defaultValue="standard" android:entryValues="@array/pref_video_stabilization_mode_entryvalues" />
    </PreferenceCategory>"""
            match = re.search(r'(<PreferenceCategory[^>]*key="pref_category_resolution_video"[^>]*>[\s\S]*?</PreferenceCategory>)', content)
            if match:
                content = content.replace(match.group(1), f"{match.group(1)}\n{video_cam}")
            else:
                content = content.replace("</PreferenceScreen>", f"{video_cam}\n</PreferenceScreen>")
            with open(cam_pref_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] camera_preferences.xml: Advanced video settings category injected.")

    # 5. Patch pbe.smali (Camera2 CaptureRequest providers)
    pbe_path = os.path.join(APKTOOL_DIR, "smali", "pbe.smali")
    if os.path.exists(pbe_path):
        with open(pbe_path, "r", encoding="utf-8") as f:
            content = f.read()

        pbe_jpeg_target = """    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->JPEG_QUALITY:Landroid/hardware/camera2/CaptureRequest$Key;

    const/16 v0, 0x5f"""
        pbe_jpeg_repl = """    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->JPEG_QUALITY:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getJpegQuality()I

    move-result v0"""
        if pbe_jpeg_target in content:
            content = content.replace(pbe_jpeg_target, pbe_jpeg_repl)
            print("    [+] pbe.smali: JPEG_QUALITY hooked with TomteInitHelper.getJpegQuality().")

        pbe_noise_target = """    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x1"""
        pbe_noise_repl = """    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getCamera2NoiseReductionMode()I

    move-result v0"""
        if pbe_noise_target in content:
            content = content.replace(pbe_noise_target, pbe_noise_repl)
            print("    [+] pbe.smali: NOISE_REDUCTION_MODE hooked with TomteInitHelper.getCamera2NoiseReductionMode().")

        with open(pbe_path, "w", encoding="utf-8") as f:
            f.write(content)

    # 6. Patch JpgEncodeOptions.smali (Native Gcam JPEG Encoder)
    jpg_options_path = os.path.join(APKTOOL_DIR, "smali_classes3", "com", "google", "googlex", "gcam", "JpgEncodeOptions.smali")
    if os.path.exists(jpg_options_path):
        with open(jpg_options_path, "r", encoding="utf-8") as f:
            content = f.read()

        init_target = """    iput-wide v0, p0, Lcom/google/googlex/gcam/JpgEncodeOptions;->a:J

    return-void"""
        init_repl = """    iput-wide v0, p0, Lcom/google/googlex/gcam/JpgEncodeOptions;->a:J

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getJpegQuality()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/google/googlex/gcam/JpgEncodeOptions;->b(I)V

    return-void"""
        if init_target in content:
            content = content.replace(init_target, init_repl)
            print("    [+] JpgEncodeOptions.smali: <init>() hooked with TomteInitHelper.getJpegQuality().")

        b_target = """.method public final b(I)V
    .locals 2

    iget-wide v0, p0, Lcom/google/googlex/gcam/JpgEncodeOptions;->a:J"""
        b_repl = """.method public final b(I)V
    .locals 2

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getJpegQuality()I

    move-result p1

    iget-wide v0, p0, Lcom/google/googlex/gcam/JpgEncodeOptions;->a:J"""
        if b_target in content:
            content = content.replace(b_target, b_repl)
            print("    [+] JpgEncodeOptions.smali: b(I)V hooked to override quality with TomteInitHelper.getJpegQuality().")

        with open(jpg_options_path, "w", encoding="utf-8") as f:
            f.write(content)

    # 7. Patch aaei.smali (Gcam HDR+ NoiseModel tuning)
    aaei_path = os.path.join(APKTOOL_DIR, "smali", "aaei.smali")
    if os.path.exists(aaei_path):
        with open(aaei_path, "r", encoding="utf-8") as f:
            content = f.read()

        aaei_target_1 = """    invoke-virtual {v4}, Ljava/lang/Double;->floatValue()F

    move-result v4

    invoke-virtual {v11, v4}, Lcom/google/googlex/gcam/FloatVector;->c(F)V"""
        aaei_repl_1 = """    invoke-virtual {v4}, Ljava/lang/Double;->floatValue()F

    move-result v4

    invoke-static {v4}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterNoiseScale(F)F

    move-result v4

    invoke-virtual {v11, v4}, Lcom/google/googlex/gcam/FloatVector;->c(F)V"""

        aaei_target_2 = """    invoke-virtual {v4}, Ljava/lang/Double;->floatValue()F

    move-result v4

    invoke-virtual {v14, v4}, Lcom/google/googlex/gcam/FloatVector;->c(F)V"""
        aaei_repl_2 = """    invoke-virtual {v4}, Ljava/lang/Double;->floatValue()F

    move-result v4

    invoke-static {v4}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterNoiseScale(F)F

    move-result v4

    invoke-virtual {v14, v4}, Lcom/google/googlex/gcam/FloatVector;->c(F)V"""

        if aaei_target_1 in content:
            content = content.replace(aaei_target_1, aaei_repl_1)
        if aaei_target_2 in content:
            content = content.replace(aaei_target_2, aaei_repl_2)
            print("    [+] aaei.smali: FloatVector.c(F)V hooked with TomteInitHelper.filterNoiseScale().")

        with open(aaei_path, "w", encoding="utf-8") as f:
            f.write(content)

    # 8. Patch ListPreference.smali (Auto-restart on Noise Reduction or Sharpness changes in Settings)
    list_pref_path = os.path.join(APKTOOL_DIR, "smali_classes2", "androidx", "preference", "ListPreference.smali")
    if os.path.exists(list_pref_path):
        with open(list_pref_path, "r", encoding="utf-8") as f:
            content = f.read()

        repl_lp = """.method public final o(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Landroidx/preference/ListPreference;->i:Ljava/lang/String;

    if-eqz v0, :cond_initial_load

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_done

    iput-object p1, p0, Landroidx/preference/ListPreference;->i:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/preference/ListPreference;->E:Z

    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->ab(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/preference/Preference;->d()V

    # Check if this preference requires a restart to apply native tuning
    iget-object v0, p0, Landroidx/preference/Preference;->r:Ljava/lang/String;

    if-eqz v0, :cond_done

    const-string v1, "pref_gallery_package_key"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_not_gallery_pref

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->updatePhotoViewerSummary(Landroidx/preference/ListPreference;Ljava/lang/String;)V

    return-void

    :cond_not_gallery_pref
    const-string v1, "pref_camera_noise_reduction_key"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_restart_tuning

    const-string v1, "pref_camera_sharpness_key"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_restart_tuning

    iget-object v0, p0, Landroidx/preference/Preference;->r:Ljava/lang/String;

    const-string v1, "pref_video_sharpness_key"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_restart_tuning

    const-string v1, "pref_video_noise_reduction_key"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_restart_tuning

    const-string v1, "pref_video_bitrate_key"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_restart_tuning

    const-string v1, "pref_video_stabilization_mode_key"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_done

    :cond_restart_tuning
    iget-object v0, p0, Landroidx/preference/Preference;->r:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->setPrefEntry(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->restartCameraForTuning()V

    :cond_done
    return-void

    :cond_initial_load
    iput-object p1, p0, Landroidx/preference/ListPreference;->i:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/preference/ListPreference;->E:Z

    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->ab(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/preference/Preference;->d()V

    iget-object v0, p0, Landroidx/preference/Preference;->r:Ljava/lang/String;

    const-string v1, "pref_gallery_package_key"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_done

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->updatePhotoViewerSummary(Landroidx/preference/ListPreference;Ljava/lang/String;)V

    return-void
.end method"""
        if "setPrefEntry" not in content:
            # Replace method o
            content = re.sub(r'\.method public final o\(Ljava/lang/String;\)V[\s\S]*?\.end method', repl_lp, content)
            with open(list_pref_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] ListPreference.smali: o(Ljava/lang/String;)V hooked with conditional restart and setPrefEntry.")
        else:
            print("    [+] ListPreference.smali: already hooked with conditional restart and setPrefEntry.")

    # 9. Clean up any invalid rex.smali hook (Direct removal is handled cleanly by rfl.smali)
    rex_path = os.path.join(APKTOOL_DIR, "smali_classes2", "rex.smali")
    if os.path.exists(rex_path):
        with open(rex_path, "r", encoding="utf-8") as f:
            content = f.read()
        if "filterProPreferencesForRex" in content:
            content = content.replace("    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterProPreferencesForRex(Ljava/lang/Object;)V\n\n", "")
            with open(rex_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] rex.smali: removed invalid filterProPreferencesForRex hook.")

    # 10. Patch rfl.smali (Direct removal of Pro preferences in Camera GM3 Settings Fragment on non-Pro models)
    rfl_path = os.path.join(APKTOOL_DIR, "smali_classes2", "rfl.smali")
    if os.path.exists(rfl_path):
        with open(rfl_path, "r", encoding="utf-8") as f:
            content = f.read()
        rfl_target = """    :cond_1b
    invoke-virtual {p0}, Lrfl;->aw()V"""
        rfl_repl = """    :cond_1b
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isProDevice()Z

    move-result v0

    if-nez v0, :cond_skip_pro_removal

    const-string v0, "pref_camera_noise_reduction_key"

    invoke-direct {p0, v0}, Lrfl;->aC(Ljava/lang/String;)V

    const-string v0, "pref_camera_raw_compression_key"

    invoke-direct {p0, v0}, Lrfl;->aC(Ljava/lang/String;)V

    const-string v0, "pref_camera_sharpness_key"

    invoke-direct {p0, v0}, Lrfl;->aC(Ljava/lang/String;)V

    :cond_skip_pro_removal
    invoke-virtual {p0}, Lrfl;->aw()V"""
        if "cond_skip_pro_removal" in content:
            print("    [+] rfl.smali: already hooked with pro preferences filter.")
        elif rfl_target in content:
            content = content.replace(rfl_target, rfl_repl)
            with open(rfl_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] rfl.smali: ar() hooked to remove pro preferences on non-pro models.")

        lut_cat_anchor = "    :cond_skip_pro_removal\n    invoke-virtual {p0}, Lrfl;->aw()V"
        if lut_cat_anchor in content and "pref_category_advanced_settings" not in content:
            lut_cat_block = """    :cond_skip_pro_removal
    const-string v0, "pref_category_advanced_settings"

    invoke-virtual {p0, v0}, Lgcm;->a(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    instance-of v2, v0, Landroidx/preference/PreferenceCategory;

    if-eqz v2, :cond_skip_lut_cat

    check-cast v0, Landroidx/preference/PreferenceCategory;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->addLutManagerPreference(Landroidx/preference/PreferenceCategory;)V

    :cond_skip_lut_cat
    invoke-virtual {p0}, Lrfl;->aw()V"""
            content = content.replace(lut_cat_anchor, lut_cat_block, 1)
            with open(rfl_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] rfl.smali: Custom looks added at top of Advanced photo settings.")

    # 11. Patch th.smali (CameraPipe CaptureRequest.Builder -> applyVideoIspToBuilder)
    th_path = os.path.join(APKTOOL_DIR, "smali", "th.smali")
    if os.path.exists(th_path):
        with open(th_path, "r", encoding="utf-8") as f:
            content = f.read()
        th_target = "    invoke-virtual {v8}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;"
        th_repl = """    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyVideoIspToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V\n\n    invoke-virtual {v8}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;"""
        if "applyVideoIspToBuilder" in content:
            print("    [+] th.smali: already hooked with applyVideoIspToBuilder.")
        elif th_target in content:
            content = content.replace(th_target, th_repl)
            with open(th_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] th.smali: CaptureRequest.Builder hooked with TomteInitHelper.applyVideoIspToBuilder().")

    # 12. Patch jai.smali (Camcorder session parameters -> injectVideoIspParameters)
    jai_path = os.path.join(APKTOOL_DIR, "smali_classes2", "jai.smali")
    if os.path.exists(jai_path):
        with open(jai_path, "r", encoding="utf-8") as f:
            content = f.read()
        jai_target = """    :cond_15
    invoke-virtual {v4, v5}, Lvag;->c(Ljava/util/Set;)V"""
        jai_repl = """    :cond_15
    invoke-static {v5}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->injectVideoIspParameters(Ljava/util/Set;)V

    invoke-virtual {v4, v5}, Lvag;->c(Ljava/util/Set;)V"""
        if "injectVideoIspParameters" in content:
            print("    [+] jai.smali: already hooked with injectVideoIspParameters.")
        elif jai_target in content:
            content = content.replace(jai_target, jai_repl)
            with open(jai_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] jai.smali: session configuration hooked with TomteInitHelper.injectVideoIspParameters().")

    # 13. Patch jhh.smali (Camcorder dynamic noise reduction listener -> filterVideoNoiseReductionMode)
    jhh_path = os.path.join(APKTOOL_DIR, "smali_classes2", "jhh.smali")
    if os.path.exists(jhh_path):
        with open(jhh_path, "r", encoding="utf-8") as f:
            content = f.read()
        jhh_target = """    :goto_4
    iget-object p0, p0, Ljhh;->b:Ljava/lang/Object;

    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;"""
        jhh_repl = """    :goto_4
    iget-object p0, p0, Ljhh;->b:Ljava/lang/Object;

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterVideoNoiseReductionMode(I)I

    move-result v1

    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;"""
        if "filterVideoNoiseReductionMode" in content:
            print("    [+] jhh.smali: already hooked with filterVideoNoiseReductionMode.")
        elif jhh_target in content:
            content = content.replace(jhh_target, jhh_repl)
            with open(jhh_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] jhh.smali: dynamic noise reduction hooked with TomteInitHelper.filterVideoNoiseReductionMode().")

    # Use the complete format and selected codec to configure advanced bitrate.
    uuy_path = os.path.join(APKTOOL_DIR, "smali_classes2", "uuy.smali")
    if os.path.exists(uuy_path):
        with open(uuy_path, "r", encoding="utf-8") as f:
            content = f.read()

        legacy = """    invoke-static {v10, v9}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterVideoBitrate(ILandroid/media/MediaFormat;)I

    move-result v10

"""
        content = content.replace(legacy, "")
        configure = "    invoke-virtual {v10, v9, v7, v7, v5}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V"
        apply_preferences = "    invoke-static {v9, v10}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyVideoEncodingPreferences(Landroid/media/MediaFormat;Landroid/media/MediaCodec;)V"
        if apply_preferences not in content:
            if content.count(configure) != 1:
                raise ValueError("Unexpected video encoder configure call")
            content = content.replace(configure, f"{apply_preferences}\n\n{configure}", 1)

        old_base = """    invoke-virtual {p1}, Lute;->b()I

    move-result v0

    iput v0, p0, Luuy;->q:I"""
        new_base = """    const-string v0, "bitrate"

    invoke-virtual {v9, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Luuy;->q:I"""
        if new_base not in content:
            if content.count(old_base) != 1:
                raise ValueError("Unexpected runtime video bitrate base")
            content = content.replace(old_base, new_base, 1)

        range_store = "    iput-object v7, p0, Luuy;->r:Landroid/util/Range;"
        get_range = """    invoke-static {v7, v9, v10}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getVideoEncodingBitrateRange(Landroid/util/Range;Landroid/media/MediaFormat;Landroid/media/MediaCodec;)Landroid/util/Range;

    move-result-object v7"""
        if get_range not in content:
            if content.count(range_store) != 1:
                raise ValueError("Unexpected runtime video bitrate range")
            content = content.replace(range_store, f"{get_range}\n\n{range_store}", 1)
        with open(uuy_path, "w", encoding="utf-8") as f:
            f.write(content)


def patch_fzf_smali():
    print("[*] Patching fzf.smali (AV1 10-bit HDR graceful fallback to HEVC)...")
    fzf_path = os.path.join(APKTOOL_DIR, "smali_classes2", "fzf.smali")
    if not os.path.exists(fzf_path):
        print("    [!] Warning: fzf.smali not found.")
        return
    with open(fzf_path, "r", encoding="utf-8") as f:
        content = f.read()

    # 1. Patch fzf.d(Ljava/lang/String;I)Lyqc;
    # Ensure video/av01 does not return profile 2 (Main 10) for HDR queries (p1 == 7 or 6)
    target_d = """    :sswitch_3
    const-string v0, "video/av01"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    if-ne p1, v4, :cond_2

    invoke-static {v1}, Lyqc;->l(Ljava/lang/Object;)Lyqc;

    move-result-object p0

    return-object p0

    :cond_2
    if-ne p1, v2, :cond_3

    invoke-static {v3}, Lyqc;->l(Ljava/lang/Object;)Lyqc;

    move-result-object p0

    return-object p0"""

    repl_d = """    :sswitch_3
    const-string v0, "video/av01"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    goto :cond_3"""

    if target_d in content:
        content = content.replace(target_d, repl_d)
        print("    [+] fzf.d: AV1 HDR profile request redirected to empty list.")
    elif repl_d in content:
        print("    [+] fzf.d: AV1 HDR profile already redirected.")

    # 2. Patch fzf.h(Landroid/media/MediaCodecInfo;Ljava/lang/String;Lemu;)Z
    # Explicitly return false (0) for video/av01 HDR capability checks
    target_h = """.method public static h(Landroid/media/MediaCodecInfo;Ljava/lang/String;Lemu;)Z
    .locals 3

    const-string v0, "video/dolby-vision"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    goto :goto_0"""

    repl_h = """.method public static h(Landroid/media/MediaCodecInfo;Ljava/lang/String;Lemu;)Z
    .locals 3

    const-string v0, "video/av01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_av1_ok

    return v1

    :cond_av1_ok
    const-string v0, "video/dolby-vision"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0"""

    if target_h in content:
        content = content.replace(target_h, repl_h)
        print("    [+] fzf.h: AV1 HDR capability check returns false (forcing HEVC fallback).")
    elif "cond_av1_ok" in content:
        print("    [+] fzf.h: AV1 HDR capability guard already present.")

    with open(fzf_path, "w", encoding="utf-8") as f:
        f.write(content)

def patch_shutter_readiness():
    print("[*] Patching shutter readiness and unblocking capture deadlocks...")

    # 1. Preserve Add Me's tracking gate while bypassing the photo readiness lock.
    kja_path = os.path.join(APKTOOL_DIR, "smali", "kja.smali")
    if os.path.exists(kja_path):
        with open(kja_path, "r", encoding="utf-8") as f:
            content = f.read()
        target = """    :cond_1
    invoke-interface {v3, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkir;

    :goto_0"""
        repl = """    :cond_1
    sget-object v2, Lsss;->i:Lsss;

    if-ne p2, v2, :cond_put

    invoke-interface {v3, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkir;

    goto :goto_0

    :cond_put
    invoke-interface {v3, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkir;

    :goto_0"""
        legacy = """    if-eq p2, v2, :cond_skip_put

    sget-object v2, Lsss;->h:Lsss;

    if-ne p2, v2, :cond_put

    :cond_skip_put"""
        updated = content.replace(target, repl).replace(legacy, "    if-ne p2, v2, :cond_put")
        if updated != content:
            with open(kja_path, "w", encoding="utf-8") as f:
                f.write(updated)
            print("    [+] kja.smali: Guarded the photo readiness lock.")

    # 2. ssw.smali: Guard legacy ShutterButton controller ab and ac methods
    ssw_path = os.path.join(APKTOOL_DIR, "smali_classes2", "ssw.smali")
    if os.path.exists(ssw_path):
        with open(ssw_path, "r", encoding="utf-8") as f:
            content = f.read()
        target_ab = """.method public final ab(ZLsss;)V
    .locals 1

    new-instance p2, Lrxe;"""
        repl_ab = """.method public final ab(ZLsss;)V
    .locals 1

    sget-object v0, Lsss;->i:Lsss;

    if-ne p2, v0, :cond_norm_dis_ab

    const/4 p1, 0x1

    :cond_norm_dis_ab
    new-instance p2, Lrxe;"""

        target_ac = """.method public final ac(ZLjava/lang/Runnable;Lsss;)V
    .locals 0

    const/4 p3, 0x1"""
        repl_ac = """.method public final ac(ZLjava/lang/Runnable;Lsss;)V
    .locals 1

    sget-object v0, Lsss;->i:Lsss;

    if-ne p3, v0, :cond_norm_dis_ac

    const/4 p1, 0x1

    :cond_norm_dis_ac
    const/4 p3, 0x1"""
        updated = content.replace(target_ab, repl_ab).replace(target_ac, repl_ac)
        for method, reason in (("ab", "p2"), ("ac", "p3")):
            legacy = f"""    if-eq {reason}, v0, :cond_skip_dis_{method}

    sget-object v0, Lsss;->h:Lsss;

    if-ne {reason}, v0, :cond_norm_dis_{method}

    :cond_skip_dis_{method}"""
            updated = updated.replace(legacy, f"    if-ne {reason}, v0, :cond_norm_dis_{method}")
        if updated != content:
            with open(ssw_path, "w", encoding="utf-8") as f:
                f.write(updated)
            print("    [+] ssw.smali: Guarded the legacy photo readiness lock.")

    # 3. pkh.smali: Allow up to 10 shots in flight without blocking readiness
    pkh_path = os.path.join(APKTOOL_DIR, "smali", "pkh.smali")
    if os.path.exists(pkh_path):
        with open(pkh_path, "r", encoding="utf-8") as f:
            content = f.read()
        target_pkh = """    :cond_0
    if-lez v0, :cond_1

    sget-object p0, Lpch;->c:Lpch;"""
        repl_pkh = """    :cond_0
    const/16 v4, 0xa

    if-ge v0, v4, :cond_max_shots

    goto :cond_1

    :cond_max_shots
    sget-object p0, Lpch;->c:Lpch;"""
        if target_pkh in content:
            content = content.replace(target_pkh, repl_pkh)
            with open(pkh_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] pkh.smali: Allowed up to 10 shots in flight without blocking readiness.")
        elif "cond_max_shots" in content:
            print("    [+] pkh.smali: Shots in flight guard already present.")

    # 4. ozz.smali: Always return READY in pswitch_c transformation
    ozz_path = os.path.join(APKTOOL_DIR, "smali", "ozz.smali")
    if os.path.exists(ozz_path):
        with open(ozz_path, "r", encoding="utf-8") as f:
            content = f.read()
        target_ozz = """    if-eqz p0, :cond_8

    sget-object p0, Lpch;->e:Lpch;

    new-instance p1, Lpci;

    invoke-direct {p1, v4, p0}, Lpci;-><init>(ZLpch;)V

    return-object p1

    :cond_8
    if-eqz v0, :cond_9

    sget-object p0, Lpch;->c:Lpch;

    new-instance p1, Lpci;

    invoke-direct {p1, v4, p0}, Lpci;-><init>(ZLpch;)V

    return-object p1

    :cond_9
    if-nez p1, :cond_a

    sget-object p0, Lpch;->f:Lpch;

    new-instance p1, Lpci;

    invoke-direct {p1, v4, p0}, Lpci;-><init>(ZLpch;)V

    return-object p1

    :cond_a
    sget-object p0, Lpch;->a:Lpch;"""
        repl_ozz = """    sget-object p0, Lpch;->a:Lpch;"""
        if target_ozz in content:
            content = content.replace(target_ozz, repl_ozz)
            with open(ozz_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] ozz.smali: Frame processing readiness forced to READY.")
        elif "sget-object p0, Lpch;->a:Lpch;" in content:
            print("    [+] ozz.smali: READY override already present.")

    # 5. ooa.smali, osx.smali, otk.smali, otz.smali: Never drop capture commands
    for smali_rel, tgt, rpl, label in [
        (os.path.join("smali", "ooa.smali"), "    iget-boolean v3, v3, Lpci;->a:Z\n\n    if-nez v3, :cond_1", "    iget-boolean v3, v3, Lpci;->a:Z\n\n    goto :cond_1", "ooa.smali (Photo)"),
        (os.path.join("smali_classes2", "osx.smali"), "    iget-boolean v2, v2, Lpci;->a:Z\n\n    if-nez v2, :cond_1", "    iget-boolean v2, v2, Lpci;->a:Z\n\n    goto :cond_1", "osx.smali (Portrait)"),
        (os.path.join("smali_classes2", "otk.smali"), "    iget-boolean v2, v2, Lpci;->a:Z\n\n    if-nez v2, :cond_1", "    iget-boolean v2, v2, Lpci;->a:Z\n\n    goto :cond_1", "otk.smali (Night Sight)"),
        (os.path.join("smali_classes2", "otz.smali"), "    iget-boolean v1, v1, Lpci;->a:Z\n\n    if-nez v1, :cond_1", "    iget-boolean v1, v1, Lpci;->a:Z\n\n    goto :cond_1", "otz.smali (Motion/LongExp)"),
    ]:
        p = os.path.join(APKTOOL_DIR, smali_rel)
        if os.path.exists(p):
            with open(p, "r", encoding="utf-8") as f:
                c = f.read()
            if tgt in c:
                c = c.replace(tgt, rpl)
                with open(p, "w", encoding="utf-8") as f:
                    f.write(c)
                print(f"    [+] {label}: Bypassed readiness abort check.")
            elif rpl in c:
                print(f"    [+] {label}: Bypass already present.")

    # 6. pkj.smali (PictureTakerImpl): Never abort capture command on 500ms readiness timeout or false readiness
    pkj_path = os.path.join(APKTOOL_DIR, "smali_classes2", "pkj.smali")
    if os.path.exists(pkj_path):
        with open(pkj_path, "r", encoding="utf-8") as f:
            c = f.read()
        target_pkj = "    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z\n\n    move-result v3\n\n    if-nez v3, :cond_3"
        repl_pkj = "    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z\n\n    move-result v3\n\n    goto :cond_3"
        if target_pkj in c:
            c = c.replace(target_pkj, repl_pkj)
            with open(pkj_path, "w", encoding="utf-8") as f:
                f.write(c)
            print("    [+] pkj.smali: Picture taker timeout abort bypassed (goto :cond_3).")
        elif "goto :cond_3" in c and "Take picture was invoked" in c:
            print("    [+] pkj.smali: Picture taker timeout abort already bypassed.")

def patch_capture_stalling_fixes():
    print("[*] Patching capture stalling fixes (pxd metering timeout, pxt timed frame completion, pxe abort guard)...")

    # 1. pxd.smali: Increase metering frame timeout from 150ms (0x96) to 2000ms (0x7d0)
    pxd_path = os.path.join(APKTOOL_DIR, "smali", "pxd.smali")
    if os.path.exists(pxd_path):
        with open(pxd_path, "r", encoding="utf-8") as f:
            content = f.read()
        target_pxd = "const-wide/16 v6, 0x96"
        repl_pxd = "const-wide/16 v6, 0x7d0"
        if target_pxd in content:
            content = content.replace(target_pxd, repl_pxd)
            with open(pxd_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] pxd.smali: Metering frame timeout increased to 2000ms.")
        elif repl_pxd in content:
            print("    [+] pxd.smali: 2000ms metering timeout already present.")

    # 2. pxt.smali: Replace unbounded Lucx->er wait with timed wait Lucx->es(2000ms), catch TimeoutException, conditional interrupt
    pxt_path = os.path.join(APKTOOL_DIR, "smali", "pxt.smali")
    if os.path.exists(pxt_path):
        with open(pxt_path, "r", encoding="utf-8") as f:
            content = f.read()

        target_pxt_er = """    invoke-interface/range {p1 .. p1}, Luzs;->b()Luzw;

    invoke-static/range {p1 .. p1}, Lucx;->er(Luzs;)V

    invoke-interface/range {p1 .. p1}, Luzs;->b()Luzw;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0"""

        repl_pxt_es = """    invoke-interface/range {p1 .. p1}, Luzs;->b()Luzw;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0x7d0

    invoke-static {v5, v6, v7, v2}, Lucx;->es(Luzs;JLjava/util/concurrent/TimeUnit;)V

    invoke-interface/range {p1 .. p1}, Luzs;->b()Luzw;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0"""

        if "move-object/from16 v5, p1" not in content[:content.find(":try_start_0")]:
            target_entry = """    move-object/from16 v1, p0

    move-object/from16 v3, p2

    iget-object v0, v1, Lpxt;->h:Luxt;"""
            repl_entry = """    move-object/from16 v1, p0

    move-object/from16 v3, p2

    move-object/from16 v5, p1

    iget-object v0, v1, Lpxt;->h:Luxt;"""
            if target_entry in content:
                content = content.replace(target_entry, repl_entry)

        if target_pxt_er in content:
            content = content.replace(target_pxt_er, repl_pxt_es)

        target_catch = """    :catch_1
    move-exception v0

    move-object/from16 v5, p1"""
        repl_catch = """    :catch_1
    move-exception v0

    move-object v8, v0

    move-object/from16 v5, p1"""
        if target_catch in content and "move-object v8, v0" not in content:
            content = content.replace(target_catch, repl_catch)

        target_interrupt = """    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    invoke-interface {v5}, Luzs;->close()V"""

        repl_interrupt = """    instance-of v8, v8, Ljava/lang/InterruptedException;

    if-eqz v8, :cond_pxt_skip_interrupt

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_pxt_skip_interrupt
    invoke-interface {v5}, Luzs;->close()V"""

        if target_interrupt in content:
            content = content.replace(target_interrupt, repl_interrupt)

        with open(pxt_path, "w", encoding="utf-8") as f:
            f.write(content)
        print("    [+] pxt.smali: Replaced unbounded frame wait with 2000ms timed wait + safe timeout handling.")

    # 3. pxe.smali: Guard cond_13 branch against metering failure (v9 == 0)
    pxe_path = os.path.join(APKTOOL_DIR, "smali", "pxe.smali")
    if os.path.exists(pxe_path):
        with open(pxe_path, "r", encoding="utf-8") as f:
            content = f.read()

        target_pxe = """    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v28

    if-nez v28, :cond_13

    invoke-virtual {v3, v9, v6, v5, v7}, Lpxd;->d(ZLpyh;Luec;Lmwd;)Ljava/util/List;"""

        repl_pxe = """    if-eqz v9, :cond_metering_failed

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v28

    if-nez v28, :cond_13

    :cond_metering_failed
    invoke-virtual {v3, v9, v6, v5, v7}, Lpxd;->d(ZLpyh;Luec;Lmwd;)Ljava/util/List;"""

        if target_pxe in content:
            content = content.replace(target_pxe, repl_pxe)
            with open(pxe_path, "w", encoding="utf-8") as f:
                f.write(content)
            print("    [+] pxe.smali: Guarded cond_13 jump against metering frame failure.")
        elif "cond_metering_failed" in content:
            print("    [+] pxe.smali: Metering failure guard already present.")

    # 4. vfa.smali and wst.smali: Clock-domain synchronization and 8.33ms minimum tolerance
    patch_vfa_and_wst_smali()

def patch_vfa_and_wst_smali():
    print("[*] Patching vfa.smali and wst.smali (Pixel 10 Tensor G5 frame timestamp correlation & non-zero tolerance)...")
    vfa_path = os.path.join(APKTOOL_DIR, "smali", "vfa.smali")
    if os.path.exists(vfa_path):
        vfa_smali_content = """\
.class public final Lvfa;
.super Ljava/lang/Object;
.source "PG"


# instance fields
.field public final a:J

.field public volatile b:J


# direct methods
.method public constructor <init>(JJ)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lvfa;->b:J

    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-gtz v2, :cond_0

    const-wide/32 p3, 0x7f2815

    :cond_0
    iput-wide p3, p0, Lvfa;->a:J

    return-void
.end method


# virtual methods
.method public final a(JJ)Z
    .locals 6

    sub-long/2addr p1, p3

    iget-wide p3, p0, Lvfa;->b:J

    add-long/2addr p1, p3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    const/4 v3, 0x1

    if-nez v2, :cond_0

    return v3

    :cond_0
    iget-wide v4, p0, Lvfa;->a:J

    cmp-long v0, v4, v0

    if-eqz v0, :cond_1

    cmp-long v0, p1, v4

    if-gez v0, :cond_1

    neg-long v0, v4

    cmp-long v0, p1, v0

    if-lez v0, :cond_1

    goto :cond_sync

    :cond_1
    const-wide/32 v0, 0xbebc200

    cmp-long v2, p1, v0

    if-gtz v2, :cond_sync

    neg-long v0, v0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_sync

    const/4 p0, 0x0

    return p0

    :cond_sync
    sub-long/2addr p3, p1

    iput-wide p3, p0, Lvfa;->b:J

    return v3
.end method

.method public final b(JJ)Z
    .locals 4

    sub-long/2addr p3, p1

    iget-wide p1, p0, Lvfa;->b:J

    sub-long/2addr p3, p1

    const-wide/32 v0, 0xbebc200

    cmp-long v2, p3, v0

    if-gtz v2, :ret_false

    neg-long v0, v0

    cmp-long v2, p3, v0

    if-ltz v2, :ret_false

    iget-wide p0, p0, Lvfa;->a:J

    add-long/2addr p3, p0

    const-wide/16 p0, 0x0

    cmp-long p0, p3, p0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    :ret_false
    const/4 p0, 0x0

    return p0
.end method
"""
        with open(vfa_path, "w", encoding="utf-8") as f:
            f.write(vfa_smali_content)
        print("    [+] vfa.smali: Patched with dynamic clock-domain sync (>200ms) and minimum 8.33ms tolerance.")

    wst_path = os.path.join(APKTOOL_DIR, "smali", "wst.smali")
    if os.path.exists(wst_path):
        with open(wst_path, "r", encoding="utf-8") as f:
            wst_content = f.read()
        target_wst = "invoke-direct {v9, v10, v11, v10, v11}, Lvfa;-><init>(JJ)V"
        repl_wst = "invoke-direct {v9, v10, v11, v14, v15}, Lvfa;-><init>(JJ)V"
        if target_wst in wst_content:
            wst_content = wst_content.replace(target_wst, repl_wst)
            with open(wst_path, "w", encoding="utf-8") as f:
                f.write(wst_content)
            print("    [+] wst.smali: Replaced Lvfa 0-tolerance with 8.33ms (v14,v15) tolerance.")
        elif repl_wst in wst_content:
            print("    [+] wst.smali: 8.33ms tolerance already present.")

def patch_gei_smali():
    print("[*] Patching gei.smali and fue.smali (Pixel 10 / P25 / Buenos missing model & asset sanitization)...")
    gei_path = os.path.join(APKTOOL_DIR, "smali", "gei.smali")
    if os.path.exists(gei_path):
        with open(gei_path, "r", encoding="utf-8") as f:
            gei_content = f.read()

        gei_replacements = [
            ("asset:/centaur_p25_manifest_config_default_variant.pb", ""),
            ("centaur_p25", ""),
            ("avenh-model0-buenos.tflite.uncompressed", "avenh-model0-p26.tflite.uncompressed"),
            ("deeprestore_face_float32_512x512_v13_rc2_float-graph-custom_op_p25.tflite.uncompressed", ""),
            ("b881ce5aefc948e1a9118dd65eb9f8f1.tflite.uncompressed", ""),
            ("siamese_fe_darwinn_custom_op_buenos_b0.tflite.uncompressed", "siamese_fe_darwinn_custom_op_yooto_a0.tflite.uncompressed"),
            ("siamese_end2end_darwinn_custom_op_buenos_b0.tflite.uncompressed", "siamese_end2end_darwinn_custom_op_yooto_a0.tflite.uncompressed"),
            ("hawk_full_fov_custom-op-p25.tflite.uncompressed", "hawk_full_fov_custom-op-2.tflite.uncompressed"),
            ("cyclops_tpu_p25.tflite.uncompressed", "cyclops_tpu_25.tflite.uncompressed"),
            ("edamame_0521-p25.tflite.uncompressed", "edamame_0521-p26.tflite.uncompressed"),
            ("ceftazidime_035838eb4ec74fd1ba1dc562d3250bcb.uncompressed", ""),
            ("ceftazidime_98a4b0297dce495183ba5c126c51eb6b.uncompressed", ""),
            ("ceftazidime_e32cd107e5b1428b964fff0bedbab700.uncompressed", ""),
            ("motion-custom_op-v4.tflite.uncompressed", "motion-custom_op-v6.tflite.uncompressed"),
            ("saliency-custom_op-v4.tflite.uncompressed", "saliency-custom_op-v6.tflite.uncompressed"),
            ("b7cb6e56422e4271b5f2f588de8b93d2/b7cb6e56422e4271b5f2f588de8b93d2.uncompressed", ""),
            ("88de8b93d2b7cb6e56422e4271b5f2f5/88de8b93d2b7cb6e56422e4271b5f2f5.uncompressed", ""),
            ("08e967b6f63f458aa0046dd8b7e0a790/08e967b6f63f458aa0046dd8b7e0a790.uncompressed", ""),
            ("cae83107a704470c904c365601cd7ce5/cae83107a704470c904c365601cd7ce5.uncompressed", ""),
            ("0b2b230344f74db8868ffd9f1c042393/0b2b230344f74db8868ffd9f1c042393.uncompressed", ""),
            ("01bac7b33fc440d59b8ddc817ce91b7c/01bac7b33fc440d59b8ddc817ce91b7c.uncompressed", ""),
            ("2a34d8be893844f799d8b56c678860f1/2a34d8be893844f799d8b56c678860f1.uncompressed", ""),
            ("f4d498c17ff445c395da824c601acbc9/f4d498c17ff445c395da824c601acbc9.uncompressed", ""),
            ("a8b044b9956f4fea8c40e347223b0447/a8b044b9956f4fea8c40e347223b0447.uncompressed", ""),
            ("kepler_v2/p25", ""),
            ("pecan-p25-luma-hybrid-custom_op.tflite.uncompressed", "pecan-p25-custom_op.tflite.uncompressed"),
            ("d2a25917ee4345b2b406b428b2ca0a12.uncompressed", ""),
            ("1497ad4cfd5b4362804e2f59813e986d.uncompressed", ""),
            ("bc3e81f6daa74c7eab24d7f3eb22d458.uncompressed", ""),
            ("a598d3b5915840aba93217796ea91a11.uncompressed", ""),
            ("e7c70ea5dedf8a14631bf31d89bf26dd.uncompressed", ""),
            ("89bf26dde7c70ea5dedf8a14631bf31d.uncompressed", ""),
            ("76584ee8343944f985fd0ca49b5c778c/76584ee8343944f985fd0ca49b5c778c.uncompressed", ""),
            ("8f8f04c8160444b9994367d3c0863f18/8f8f04c8160444b9994367d3c0863f18.uncompressed", ""),
            ("5712d9433c92464496f2668a824dbd3d/5712d9433c92464496f2668a824dbd3d.uncompressed", ""),
            ("all_in_film_blender_sharded_512_256-graph-custom_op_tpu_p25.tflite.uncompressed", "all_in_film_blender.tflite.uncompressed"),
        ]

        for src, dst in gei_replacements:
            gei_content = gei_content.replace(f'"{src}"', f'"{dst}"')

        with open(gei_path, "w", encoding="utf-8") as f:
            f.write(gei_content)
        print("    [+] gei.smali patched: 36 missing Buenos / P25 neural models safely remapped/bypassed.")

    fue_path = os.path.join(APKTOOL_DIR, "smali", "fue.smali")
    if os.path.exists(fue_path):
        with open(fue_path, "r", encoding="utf-8") as f:
            fue_content = f.read()

        fue_replacements = [
            ("2a34d8be893844f799d8b56c678860f1/2a34d8be893844f799d8b56c678860f1.uncompressed", ""),
            ("avenh-model0-buenos.tflite.uncompressed", "avenh-model0-p26.tflite.uncompressed"),
            ("deeprestore_face_float32_512x512_v13_rc2_float-graph-custom_op_p25.tflite.uncompressed", ""),
            ("siamese_fe_darwinn_custom_op_buenos_b0.tflite.uncompressed", "siamese_fe_darwinn_custom_op_yooto_a0.tflite.uncompressed"),
            ("siamese_end2end_darwinn_custom_op_buenos_b0.tflite.uncompressed", "siamese_end2end_darwinn_custom_op_yooto_a0.tflite.uncompressed"),
            ("motion-custom_op-v4.tflite.uncompressed", "motion-custom_op-v6.tflite.uncompressed"),
            ("saliency-custom_op-v4.tflite.uncompressed", "saliency-custom_op-v6.tflite.uncompressed"),
            ("kepler_v2/p25", ""),
            ("pecan-p25-luma-hybrid-custom_op.tflite.uncompressed", "pecan-p25-custom_op.tflite.uncompressed"),
        ]

        for src, dst in fue_replacements:
            fue_content = fue_content.replace(f'"{src}"', f'"{dst}"')

        with open(fue_path, "w", encoding="utf-8") as f:
            f.write(fue_content)
        print("    [+] fue.smali patched: 9 missing Rango / P25 neural models safely remapped/bypassed.")

def patch_viewfinder_and_hires_fix():
    # Preserved as clean no-op: viewfinder and stream resolutions are handled natively by stock CameraCharacteristics
    pass

def patch_disabled_capture_features(
    flag_class="ksf",
    flag_type="kps",
    flag_key_class="kpq",
    flag_methods=("q", "x"),
    preference_class="rdo",
):
    # These flags also drive the stock settings screen's unsupported-preference list.
    disabled_flags = (
        "camera.hotshot",
        "camera.hotshot_malatao",
        "camera.hotshot_malatao_totem",
        "camera.hotshot_malatao_totem_non_tb",
        "camera.catcher_enabled",
        "camera.catcher_sentry_mode",
    )
    checks = "".join(
        f'    const-string v1, "{flag}"\n\n'
        "    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v1\n\n"
        "    if-nez v1, :disabled_capture_feature\n\n"
        for flag in disabled_flags
    )
    gate = checks + """    goto :check_other_capture_flags

    :disabled_capture_feature
    const/4 v0, 0x0

    return v0

    :check_other_capture_flags

"""
    flags_path = Path(APKTOOL_DIR) / "smali_classes2" / f"{flag_class}.smali"
    flags = flags_path.read_text(encoding="utf-8")
    for method in flag_methods:
        start = flags.index(f".method public final {method}(L{flag_type};)Z\n")
        end = flags.index(".end method", start)
        body = flags[start:end].replace(gate, "")
        key_load = f"    iget-object v0, p1, L{flag_key_class};->a:Ljava/lang/String;\n\n"
        null_check = re.search(r"    if-eqz v0, :[\w_]+\n\n", body[body.find(key_load) + len(key_load):])
        if key_load in body and null_check and null_check.start() == 0:
            anchor = key_load + null_check.group()
            body = body.replace(anchor, anchor + gate, 1)
        else:
            # Stock readers do not load the key at entry. Preserve their local registers.
            declaration, locals_line, instructions = body.split("\n", 2)
            locals_count = int(locals_line.split()[-1])
            body = (
                f"{declaration}\n    .locals {max(2, locals_count)}\n\n"
                f"{key_load}    if-eqz v0, :check_other_capture_flags\n\n"
                + gate + instructions.lstrip("\n")
            )
        flags = flags[:start] + body + flags[end:]
    flags_path.write_text(flags, encoding="utf-8")

    # Camera stores booleans as "0"/"1". The legacy palm-timer enum uses 2 for Off.
    off_preferences = {
        "pref_hotshot_key": "0",
        "pref_hotshot_non_talkback_key": "0",
        "pref_camera_catcher_sentry_mode_key": "0",
        "pref_camera_catcher_key": "2",
    }
    preferences_path = Path(APKTOOL_DIR) / "smali" / f"{preference_class}.smali"
    preferences = preferences_path.read_text(encoding="utf-8")
    anchor = f"    iput-object p2, p0, L{preference_class};->a:Landroid/content/SharedPreferences;\n\n"
    persist_off = (
        "    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;\n\n"
        "    move-result-object v0\n\n"
    )
    for key, value in off_preferences.items():
        persist_off += (
            f'    const-string v1, "{key}"\n\n'
            f'    const-string v2, "{value}"\n\n'
            "    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;\n\n"
        )
    persist_off += "    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V\n\n"
    if persist_off not in preferences:
        constructor = f".method public constructor <init>(L{flag_class};Landroid/content/SharedPreferences;)V\n    .locals "
        if preferences.count(anchor) != 1 or constructor + "2\n" not in preferences:
            raise ValueError("Unexpected Camera preference store constructor")
        preferences = preferences.replace(constructor + "2\n", constructor + "3\n", 1)
        preferences_path.write_text(preferences.replace(anchor, anchor + persist_off, 1), encoding="utf-8")
    print("    [+] Guided Frame and Palm Timer disabled and removed from settings.")


def main():
    clear_apktool_build_cache()
    patch_manifest()
    patch_app_name()
    patch_view_thread_diagnostics()
    patch_camera2_platform_compatibility()
    patch_vku_smali()
    patch_gei_smali()
    patch_viewfinder_and_hires_fix()
    patch_qko_smali()
    patch_camera_app_smali()
    inject_tomte_init_helper()
    patch_camera_activity_immersive()
    patch_qur_smali()
    patch_qus_smali()
    patch_qxg_smali()
    patch_qxj_smali()
    patch_qwv_smali()
    patch_qvj_smali()
    patch_ksf_smali()
    patch_disabled_capture_features()
    patch_rop_smali()
    patch_fzf_smali()
    patch_izk_smali()
    patch_msr_smali()
    patch_ndf_smali()
    patch_capture_jpeg_edges()
    patch_jex_smali()
    patch_rfx_smali()
    patch_qui_smali()
    restore_stock_preview_helpers()
    patch_photo_viewfinder_config()
    patch_surface_control_buffer_flinger()
    patch_rvq_smali()
    patch_rva_smali()
    patch_ozw_smali()
    patch_mtt_smali()
    patch_capture_look_state()
    patch_jue_smali()
    patch_jii_smali()
    patch_pyp_smali()
    patch_rdb_smali()
    patch_ons_smali()
    patch_moo_smali()
    patch_high_resolution_metadata()
    patch_poy_smali()
    patch_pji_smali()
    patch_stock_raw_mode()
    patch_autobahn_viewpager()
    patch_sauce_onboarding()
    patch_sof_smali()
    patch_creator_suite_smali()
    patch_dual_exposure_viewfinder()
    patch_dual_ev_ctrl_and_slider_sync()
    patch_viewfinder_qac_exposure_and_shadows()
    patch_brightness_shadows_controllers()
    patch_pro_controls_live()
    patch_pro_iso_and_shutter_exposure()
    patch_looks_fine_tuning_and_grain()
    patch_user_3d_luts()
    patch_display_max_brightness()
    patch_image_quality_preferences()
    patch_photo_timestamp_preferences()
    patch_nzr_and_mpd_smali()
    patch_zoom_controllers()
    patch_video_zoom_animation()
    patch_front_photo_hdr_burst()
    patch_buffered_selfie_capture()
    patch_front_photo_burst_timing()
    patch_fixed_video_frame_rate()
    patch_telephoto_portrait_5x()
    patch_shutter_readiness()
    patch_capture_stalling_fixes()
    patch_mqs_smali()
    patch_hpq_smali()
    patch_mkm_smali()
    patch_ejn_smali()
    patch_psk_smali()
    patch_psh_smali()
    patch_klh_smali()
    patch_camera_content_provider()
    patch_mgs_smali()
    patch_kgy_smali()
    patch_kgx_smali()
    patch_kgs_smali()
    patch_kic_smali()
    patch_qfr_smali()
    patch_qfz_smali()
    patch_qge_smali()
    patch_qgh_smali()
    inject_splits()
    build_propatcher()
    patch_libgcastartup()
    balance_dex_limits()
    ensure_keystore()
    signed_apk = build_and_sign()
    copy_to_desktop(signed_apk)
    install_and_launch(signed_apk)
    print(f"\n[SUCCESS] PixelCamera standalone build ready at: {signed_apk}")

if __name__ == "__main__":
    main()
