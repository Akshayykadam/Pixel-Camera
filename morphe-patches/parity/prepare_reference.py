#!/usr/bin/env python3
"""Build the Morphe package variant from the same decoded tree as the signed APK."""

import argparse
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile


ROOT = Path(__file__).resolve().parents[2]
BASE_PACKAGE = "com.google.android.GoogleCamera"
STANDALONE_PACKAGE = BASE_PACKAGE + "Eng"
MORPHE_PACKAGE = BASE_PACKAGE + ".morphe"
STANDALONE_AUTHORITY_ALIAS = "com.google.android.apps.camera.specialtypes.SpecialTypesProviderEng"


def copy_tree(source, destination):
    if sys.platform == "darwin":
        subprocess.run(["cp", "-cR", str(source), str(destination)], check=True)
    else:
        shutil.copytree(source, destination)


def configure_clone(decoded):
    manifest = decoded / "AndroidManifest.xml"
    source = manifest.read_text(encoding="utf-8")
    if f'package="{STANDALONE_PACKAGE}"' not in source:
        raise ValueError("Expected the decoded 1.1.5 standalone Camera build")
    source = source.replace(STANDALONE_PACKAGE, MORPHE_PACKAGE)
    source = source.replace(";" + STANDALONE_AUTHORITY_ALIAS, "")
    manifest.write_text(source, encoding="utf-8")

    # Keep the camera's internal registration and content URIs consistent with its installed ID.
    for name in ("ksa.smali", "wsa.smali"):
        source_file = decoded / "smali" / name
        smali = source_file.read_text(encoding="utf-8")
        if STANDALONE_PACKAGE not in smali:
            raise ValueError(f"Expected the standalone camera package in {name}")
        source_file.write_text(smali.replace(STANDALONE_PACKAGE, MORPHE_PACKAGE), encoding="utf-8")

    config = decoded / "apktool.yml"
    config.write_text(config.read_text(encoding="utf-8")
                      .replace("versionCode: 69703284", "versionCode: 69703286")
                      .replace("versionName: 11.1.040.982810059.19", "versionName: 1.1.5"), encoding="utf-8")
    strings = decoded / "res" / "values" / "strings.xml"
    strings.write_text(strings.read_text(encoding="utf-8").replace("(v1.1.4)", "(v1.1.5)"), encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--decoded", type=Path, required=True)
    parser.add_argument("--output-dir", type=Path, required=True)
    args = parser.parse_args()
    sys.path.insert(0, str(ROOT))
    import build_and_patch_pixelcamera as builder

    output_dir = args.output_dir.resolve()
    output_dir.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="morphe-clone-", dir=output_dir) as temporary:
        decoded = Path(temporary) / "decoded"
        copy_tree(args.decoded.resolve(), decoded)
        configure_clone(decoded)
        builder.APKTOOL_DIR = str(decoded)
        builder.BUILD_DIR = str(output_dir)
        builder.build_and_sign()


if __name__ == "__main__":
    main()
