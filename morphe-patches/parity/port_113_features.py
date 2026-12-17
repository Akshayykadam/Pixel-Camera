"""Apply the verified Pixel Camera 11.3 equivalents of release features."""

from pathlib import Path
import re
from shutil import copyfile

ROOT = Path(__file__).resolve().parents[2]
HELPER_PACKAGE = "com/google/android/patch/cameralooks"
HELPER = f"L{HELPER_PACKAGE}/TomteInitHelper;"
PHOTO_TIMESTAMP = f"L{HELPER_PACKAGE}/TomtePhotoTimestamp;"
PHOTO_VIEWER = f"L{HELPER_PACKAGE}/TomtePhotoViewer;"
HDR_OPTION = f"L{HELPER_PACKAGE}/TomteVideoHdrOption;"
GCAM = "Lcom/google/googlex/gcam/"
METADATA = GCAM + "ShotMetadata;"

ENABLE_FLAGS = (
    "camera.launch_mode_selection_enabled",
    "camera.getting_started_enabled",
    "camera.quick_access_customization_enabled",
    "camera.quick_access_tick_sliders_enabled",
    "camera.sauce_enabled",
    "camera.sauce_eligible",
    "camera.sauce_onboarding_enabled",
    "camera.enable_freesia",
    "camera.enable_basil",
    "camera.enable_show_cct",
    "camera.ark_enabled",
    "camera.ark_focus_available",
    "camera.ark_shutter_speed_available",
    "camera.ark_ISO_available",
    "camera.ark_lens_selector_available",
    "camera.ark_lens_selector",
    "camera.ark_edge_hex",
    "camera.biotite_auto_scroll",
    "camera.biotite_auto_scroll_eligibility",
    "camera.biotite_auto_scroll_discovery",
    "camera.enable_macro_focus_badging",
    "camera.enable_boba_jelly",
    "camera.boba_jelly_eligible",
    "camera.raw_mode",
    "camera.video_smooth_zoom_filter",
    "camera.video_smooth_zoom_spring",
    "camcorder.jellybean_setting",
    "camcorder_jellybean_feature",
    *(
        f"camera.enable_{feature}{suffix}"
        for feature in ("granite", "biotite", "basalt", "slate", "mica")
        for suffix in ("", "_eligibility")
    ),
)

DISABLE_FLAGS = (
    # RAW-capable sessions can show the native JPEG / RAW+JPEG selector
    # directly. The capture format is stored in a separate preference.
    "camera.enable_raw_setting",
    "camera.enable_twilight",
    "camera.lasagna",
    "camera.lasagna.use_darwinn",
    "camera.almond_use_tpu",
    "camera.cyclops_use_tpu",
    "camera.use_eclipse",
    # HDRnet modes need the paired controller. The single exposure knob
    # sends Camera2 compensation, which the HDRnet session skips.
    "camera.dualev.singleKnob",
    # Use the standard-resolution Portrait pipeline. Photo has its own gate.
    "camera.crawfish_enabled",
    "camera.crawfish_use_wide_virtual",
    # Keep rear Portrait preview independent of optional live blur models.
    # Gouda still applies depth and blur to the saved Portrait photo.
    "camera.milk.enable_rear",
    "camera.gouda.depth_use_opencl",
    "camera.gouda.cl_seg",
    "camera.gouda.portrait_depth_use_tpu",
    "camera.gouda.portrait_matting_use_tpu",
    "camera.gouda.hair_matting_use_tpu",
    "camera.gouda.portrait_segmenter_use_tpu",
    "segmenter_use_darwinn_tpu_delegate",
    "camera.gouda.rear_rgbpd",
    "camera.gouda.front_learned",
    "camera.video_prewarm",
    "camera.lobster.default",
)

PORTRAIT_SEGMENTER = "1c33c30c31a74d99b66f54c22014a27a/1c33c30c31a74d99b66f54c22014a27a.uncompressed"
PORTRAIT_DEPTH_MODEL = "midasnet_mobilenetv2_dptmqn_dec256_sep_082421_384_384_fp16_opt.tflite.uncompressed"
PORTRAIT_DEPTH_POSTPROCESSOR = "de8bc16ea114427d88425742785fccac/de8bc16ea114427d88425742785fccac.uncompressed"
PORTRAIT_MATTING_MODEL = "portrait_matting_mask_1024_768.tflite.uncompressed"
PORTRAIT_HAIR_MODEL = "matting_v2_768.f16.tflite.uncompressed"

INT_OVERRIDES = {
    "camera.video_zoom_animation_duration": 700,
    "camera.zoom_curve_control_preset": 8,
}

PIXEL_8 = ("shiba", "husky", "akita")
PIXEL_6_7 = ("oriole", "raven", "bluejay", "panther", "cheetah", "lynx")
PIXEL_9_10 = (
    "tokay", "caiman", "komodo", "comet", "tegu",
    "frankel", "blazer", "mustang", "rango", "stallion",
)
PIXEL_11 = ("cubs", "grizzly", "kodiak", "yogi")


def replace_once(path, original, replacement, signature=None):
    source = path.read_text(encoding="utf-8")
    if signature is None:
        start, end = 0, len(source)
    else:
        start = source.index(signature)
        end = source.index(".end method", start)
    body = source[start:end]
    if body.count(original) != 1:
        raise ValueError(f"Unexpected 11.3 bytecode in {path.name}: {original!r}")
    path.write_text(source[:start] + body.replace(original, replacement, 1) + source[end:], encoding="utf-8")


def patch_native_flags(decoded):
    def test(flag, label, register="v0"):
        return (
            f'    const-string v1, "{flag}"\n'
            f"    invoke-virtual {{v1, {register}}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n"
            f"    move-result v1\n    if-nez v1, :{label}\n\n"
        )

    flags = decoded / "smali_classes2/ksv.smali"
    source = flags.read_text(encoding="utf-8")
    marker = "    goto :check_other_capture_flags\n\n    :disabled_capture_feature\n"
    if source.count(marker) != 2:
        raise ValueError("Expected both 11.3 Boolean flag readers")
    checks = "".join(test(name, "enable_native_controls") for name in ENABLE_FLAGS)
    checks += "".join(test(name, "force_disable_flag") for name in DISABLE_FLAGS)
    checks += test("segmenter_force_cpu_inference", "enable_native_controls")
    checks += test("enable_camera_raw_folder_burst", "raw_folder_preference")
    checks += """    const-string v1, "camera.cottage_"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :check_other_capture_flags

    sget-object v2, Landroid/os/Build;->DEVICE:Ljava/lang/String;
"""
    checks += "".join(test(device, "add_me_pixel_8", "v2") for device in PIXEL_8)
    checks += "".join(test(device, "add_me_old_pixel", "v2") for device in PIXEL_6_7)
    checks += "".join(test(device, "add_me_cpu_pixel", "v2") for device in PIXEL_9_10)
    checks += "".join(test(device, "add_me_native_pixel", "v2") for device in PIXEL_11)
    checks += "    goto :check_other_capture_flags\n\n    :add_me_native_pixel\n"
    checks += test("camera.cottage_enabled", "enable_native_controls")
    checks += "    goto :check_other_capture_flags\n\n    :add_me_old_pixel\n"
    checks += test("camera.cottage_enabled", "disabled_capture_feature")
    checks += "    goto :check_other_capture_flags\n\n    :add_me_pixel_8\n"
    checks += test("camera.cottage_arcore_reliability_check", "disabled_capture_feature")
    # Use the stock CPU models in the repackaged app, which runs outside the
    # stock camera's accelerator context. Keep the 9/10 ARCore checks.
    checks += "    :add_me_cpu_pixel\n"
    checks += test("camera.cottage_enabled", "enable_native_controls")
    checks += test("camera.cottage_use_tpu", "disabled_capture_feature")
    checks += (
        "    goto :check_other_capture_flags\n\n"
        "    :force_disable_flag\n    const/4 v0, 0x0\n    return v0\n\n"
        "    :raw_folder_preference\n"
        f"    invoke-static {{}}, {HELPER}->isRawSeparateFolderEnabled()Z\n"
        "    move-result v0\n    return v0\n\n"
        "    :enable_native_controls\n    const/4 v0, 0x1\n    return v0\n\n"
    )
    source = re.sub(
        r"(\.method public final [nu]\(Lkqi;\)Z\n    \.locals )[12]\n",
        r"\g<1>3\n",
        source,
    )
    source = source.replace(marker, checks + "    :disabled_capture_feature\n")

    # Prevent crash on unrecognized devices during init
    unrec_throw = (
        "    if-nez p1, :cond_14\n\n"
        "    new-instance p0, Ljava/lang/UnsupportedOperationException;\n\n"
        '    const-string p1, "Device is not recognized or not supported"\n\n'
        "    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V\n\n"
        "    throw p0\n\n"
        "    :cond_14"
    )
    if unrec_throw in source:
        source = source.replace(unrec_throw, "    :cond_14", 1)

    # Override integer flags for video zoom smoothing
    int_anchor = ".method public final a(Lkqh;)Lj$/util/Optional;\n    .locals 7\n\n    iget-object v0, p0, Lksv;->b:Ljava/util/Map;"
    if int_anchor in source:
        int_checks = ""
        for idx, (flag, val) in enumerate(INT_OVERRIDES.items()):
            int_checks += (
                f'    iget-object v0, p1, Lkqg;->a:Ljava/lang/String;\n\n'
                f'    const-string v1, "{flag}"\n\n'
                "    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
                "    move-result v0\n\n"
                f"    if-eqz v0, :tomte_int_next_{idx}\n\n"
                f"    const/16 v0, {val:#x}\n\n"
                "    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
                "    move-result-object v0\n\n"
                "    invoke-static {v0}, Lj$/util/Optional;->of(Ljava/lang/Object;)Lj$/util/Optional;\n\n"
                "    move-result-object v0\n\n"
                "    return-object v0\n\n"
                f"    :tomte_int_next_{idx}\n"
            )
        source = source.replace(
            int_anchor,
            ".method public final a(Lkqh;)Lj$/util/Optional;\n    .locals 7\n\n" + int_checks + "    iget-object v0, p0, Lksv;->b:Ljava/util/Map;",
            1,
        )

    flags.write_text(source, encoding="utf-8")


def port_looks_helper(decoded):
    # Reuse the shared LUT renderer and capture finishing code with 11.3 signatures.
    source = (ROOT / "smali_patches/TomteInitHelper.smali").read_text(encoding="utf-8")
    fields = {
        line.split()[-1].split(":")[0]: line
        for line in source.splitlines()
        if line.startswith(".field ") and " = " not in line
    }
    fields["captureLookByRequest"] = ".field private static final captureLookByRequest:Ljava/util/Map;"
    methods = {
        method.splitlines()[0].split()[-1]: method
        for method in re.findall(r"(?ms)^\.method .*?^\.end method", source)
    }
    class_directory = decoded / "smali_classes3" / HELPER_PACKAGE
    class_directory.mkdir(parents=True, exist_ok=True)
    # Application initialization sets the context before the first camera session.
    methods["getApplicationContext()Landroid/content/Context;"] = f""".method public static getApplicationContext()Landroid/content/Context;
    .locals 1
    sget-object v0, {HELPER}->sAppContext:Landroid/content/Context;
    return-object v0
.end method"""
    methods["setCurrentMode(I)V"] = f""".method public static setCurrentMode(I)V
    .locals 1
    sget v0, {HELPER}->sCurrentModeOrdinal:I
    if-eq v0, p0, :done
    sput p0, {HELPER}->sCurrentModeOrdinal:I
    invoke-static {{}}, L{HELPER_PACKAGE}/TomteVideoZoom;->resetTelephotoRamp()V
    :done
    return-void
.end method"""
    methods["refreshLooksIfDirty()V"] = f""".method public static refreshLooksIfDirty()V
    .locals 2

    sget-object v0, {HELPER}->sLookManagerRef:Ljava/lang/ref/WeakReference;
    if-eqz v0, :done
    invoke-virtual {{v0}}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :done
    invoke-static {{}}, L{HELPER_PACKAGE}/TomteLutManager;->consumeDirtyForUi()Z
    move-result v1
    if-eqz v1, :done
    check-cast v0, Lraf;
    invoke-virtual {{v0}}, Lraf;->patchRefreshLookList()V

    :done
    return-void
.end method"""
    methods["<clinit>()V"] = f""".method static constructor <clinit>()V
    .locals 1
    const/4 v0, -0x1
    sput v0, {HELPER}->sSelectedLookId:I
    const/high16 v0, 0x3f800000
    sput v0, {HELPER}->sFineTuneSharpness:F
    sput v0, {HELPER}->sDefaultFineTuneSharpness:F
    new-instance v0, Ljava/util/WeakHashMap;
    invoke-direct {{v0}}, Ljava/util/WeakHashMap;-><init>()V
    invoke-static {{v0}}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;
    move-result-object v0
    sput-object v0, {HELPER}->captureLookByRequest:Ljava/util/Map;
    return-void
.end method"""
    # In 11.3 qze.c stores tone in aura, qze.a stores color in caps,
    # and qze.b stores detail in extra. The older loader can also mistake
    # an 11.3 tone vector for legacy color and overwrite saved vibrance.
    fine_tuning = methods["loadFineTuningForLook(I)V"]
    fine_tuning = re.sub(
        r"pref_tomte_(extra|aura)_key_",
        lambda match: "pref_tomte_aura_key_" if match[1] == "extra" else "pref_tomte_extra_key_",
        fine_tuning,
    )
    start = fine_tuning.index("    :cond_caps_check_legacy_detail\n")
    end = fine_tuning.index("    :cond_check_aura\n", start)
    fine_tuning = (fine_tuning[:start] + fine_tuning[end:]).replace(
        ":cond_caps_check_legacy_detail", ":cond_check_aura"
    )
    start = fine_tuning.index("    const/4 v3, 0x3\n", fine_tuning.index("    :cond_check_aura\n"))
    end = fine_tuning.index("    :cond_aura_check_detail\n", start)
    fine_tuning = fine_tuning[:start] + fine_tuning[end + len("    :cond_aura_check_detail\n"):]
    methods["loadFineTuningForLook(I)V"] = fine_tuning.replace(":cond_check_aura", ":cond_check_detail")
    # The 11.3 camera handles AE/AF lock itself.
    video_isp = methods["applyVideoIspToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V"]
    video_isp = video_isp[:video_isp.index("    :try_start_aelock")]
    video_isp = video_isp.replace(
        "    if-nez v0, :cond_chk_edge",
        "    if-nez v0, :cond_chk_edge\n\n"
        f"    invoke-static {{p0}}, {HELPER}->applyPhotoIspToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V",
        1,
    )
    methods["applyVideoIspToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V"] = (
        video_isp + "    :cond_done\n    return-void\n.end method"
    )
    methods["isPhotoSettingsMode(I)Z"] = f""".method private static isPhotoSettingsMode(I)Z
    .locals 2
    if-eqz p0, :nonphoto
    const/4 v1, 0x2
    if-eq p0, v1, :nonphoto
    const/4 v1, 0x5
    if-eq p0, v1, :nonphoto
    const/16 v1, 0x8
    if-eq p0, v1, :nonphoto
    const/16 v1, 0xa
    if-eq p0, v1, :nonphoto
    const/16 v1, 0xb
    if-eq p0, v1, :nonphoto
    const/16 v1, 0xc
    if-eq p0, v1, :nonphoto
    const/16 v1, 0x12
    if-eq p0, v1, :nonphoto
    const/4 v0, 0x1
    return v0
    :nonphoto
    const/4 v0, 0x0
    return v0
.end method"""
    methods["getCamera2EdgeMode()I"] = f""".method public static getCamera2EdgeMode()I
    .locals 1
    :try_start_0
    invoke-static {{}}, {HELPER}->getEdgeMode()I
    move-result v0
    if-nez v0, :fast
    const/4 v0, 0x0
    return v0
    :fast
    const/4 v0, 0x1
    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {{:try_start_0 .. :try_end_0}} :catch_0
    :catch_0
    const/4 v0, 0x1
    return v0
.end method"""
    methods["applyPhotoIspToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V"] = f""".method public static applyPhotoIspToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 3
    if-nez p0, :cond_0
    return-void
    :cond_0
    sget v0, {HELPER}->sCurrentModeOrdinal:I
    invoke-static {{v0}}, {HELPER}->isPhotoSettingsMode(I)Z
    move-result v0
    if-nez v0, :cond_1
    return-void
    :cond_1
    const/4 v2, 0x2
    :try_start_0
    invoke-static {{}}, {HELPER}->getEdgeMode()I
    move-result v0
    if-ge v0, v2, :cond_2
    invoke-static {{}}, {HELPER}->getCamera2EdgeMode()I
    move-result v0
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->EDGE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;
    invoke-static {{v0}}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual {{p0, v1, v0}}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {{:try_start_0 .. :try_end_0}} :catch_0
    :catch_0
    :cond_2
    :try_start_1
    const/4 v0, -0x1
    invoke-static {{v0}}, {HELPER}->filterPhotoNoiseReductionMode(I)I
    move-result v0
    if-ltz v0, :cond_3
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;
    invoke-static {{v0}}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual {{p0, v1, v0}}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {{:try_start_1 .. :try_end_1}} :catch_1
    :catch_1
    :cond_3
    return-void
.end method"""
    # 11.3 calls Photo, Night Sight, and Time Lapse ordinals 1, 9, and 10.
    # Scope Camera2 changes to ordinary video recording and video intents.
    methods["isVideoMode()Z"] = f""".method public static isVideoMode()Z
    .locals 2
    sget v0, {HELPER}->sCurrentModeOrdinal:I
    const/4 v1, 0x2
    if-eq v0, v1, :video
    const/16 v1, 0x8
    if-eq v0, v1, :video
    const/4 v0, 0x0
    return v0
    :video
    const/4 v0, 0x1
    return v0
.end method"""
    methods["filterPhotoNoiseReductionMode(I)I"] = f""".method public static filterPhotoNoiseReductionMode(I)I
    .locals 2
    sget v0, {HELPER}->sCurrentModeOrdinal:I
    # Keep the Portrait request on its original ISP path.
    const/4 v1, 0x6
    if-eq v0, v1, :stock
    invoke-static {{v0}}, {HELPER}->isPhotoSettingsMode(I)Z
    move-result v0
    if-eqz v0, :stock
    invoke-static {{}}, {HELPER}->getNoiseReductionMode()I
    move-result v0
    const/4 v1, 0x2
    if-ge v0, v1, :stock
    return v0
    :stock
    return p0
.end method"""
    methods["filterPhotoEdgeMode(I)I"] = f""".method public static filterPhotoEdgeMode(I)I
    .locals 2
    sget v0, {HELPER}->sCurrentModeOrdinal:I
    # Keep the Portrait request on its original ISP path.
    const/4 v1, 0x6
    if-eq v0, v1, :stock
    invoke-static {{v0}}, {HELPER}->isPhotoSettingsMode(I)Z
    move-result v0
    if-eqz v0, :stock
    invoke-static {{}}, {HELPER}->getEdgeMode()I
    move-result v0
    const/4 v1, 0x2
    if-ge v0, v1, :stock
    return v0
    :stock
    return p0
.end method"""
    methods["filterCompressDng(Z)Z"] = f""".method public static filterCompressDng(Z)Z
    .locals 2
    const-string v0, "pref_camera_raw_compression_key"
    invoke-static {{v0}}, {HELPER}->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;
    invoke-virtual {{v1, v0}}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :uncompressed
    const-string v1, "uncompressed"
    invoke-virtual {{v1, v0}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :done
    :uncompressed
    const/4 p0, 0x0
    :done
    return p0
.end method"""
    methods["applyDisplayBrightness(Landroid/app/Activity;)V"] = f""".method public static applyDisplayBrightness(Landroid/app/Activity;)V
    .locals 3
    invoke-static {{}}, {HELPER}->isMaxBrightnessEnabled()Z
    move-result v0
    if-eqz v0, :done
    invoke-virtual {{p0}}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual {{v0}}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;
    move-result-object v1
    const/high16 v2, 0x3f800000
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F
    invoke-virtual {{v0, v1}}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :done
    return-void
.end method"""
    methods["setFacing(Lvky;)V"] = f""".method public static setFacing(Lvky;)V
    .locals 1
    sget-object v0, Lvky;->a:Lvky;
    if-ne p0, v0, :rear
    const/4 v0, 0x1
    goto :store
    :rear
    const/4 v0, 0x0
    :store
    invoke-static {{v0}}, {HELPER}->setFrontCameraActive(Z)V
    return-void
.end method"""
    methods["jpegSpecialType(Lmkb;[B)Lmkb;"] = f""".method public static jpegSpecialType(Lmkb;[B)Lmkb;
    .locals 4
    sget-object v0, Lmkb;->a:Lmkb;
    if-ne p0, v0, :done

    invoke-static {{p1}}, {HELPER}->parseJpegDimensions([B)[I
    move-result-object v0
    const/4 v1, 0x0
    aget v1, v0, v1
    const/4 v2, 0x1
    aget v0, v0, v2
    int-to-long v2, v1
    int-to-long v0, v0
    mul-long/2addr v0, v2
    const-wide/32 v2, 0x1312d00
    cmp-long v0, v0, v2
    if-lez v0, :done
    sget-object p0, Lmkb;->p:Lmkb;
    :done
    return-object p0
.end method"""
    methods["fillJpegSpecialType(Lj$/util/Optional;[BLhat;)Lj$/util/Optional;"] = f""".method public static fillJpegSpecialType(Lj$/util/Optional;[BLhat;)Lj$/util/Optional;
    .locals 2
    sget-object v0, Lmkb;->a:Lmkb;
    invoke-virtual {{p0, v0}}, Lj$/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    if-ne v1, v0, :done
    invoke-static {{p2}}, Lvrz;->g(Lhat;)Ljava/lang/String;
    move-result-object v1
    if-nez v1, :done
    invoke-static {{v0, p1}}, {HELPER}->jpegSpecialType(Lmkb;[B)Lmkb;
    move-result-object v1
    if-eq v0, v1, :done
    invoke-static {{v1}}, Lj$/util/Optional;->of(Ljava/lang/Object;)Lj$/util/Optional;
    move-result-object p0
    :done
    return-object p0
.end method"""
    render = (Path(__file__).with_name("capture_113.smali")).read_text(encoding="utf-8")
    methods.update({
        method.splitlines()[0].split()[-1]: method
        for method in re.findall(r"(?ms)^\.method .*?^\.end method", render)
    })
    # Share the 1.1.5 shutter-time tone, color, and sharpness overrides.
    # This port still applies grain in the JPEG finisher, so zero native grain.
    vector = methods["applyCaptureLookVector([FLuec;I)[F"]
    vector = vector[:vector.index("    :legacy\n")] + """    :legacy
    return-object p0
.end method"""
    vector = vector.replace("applyCaptureLookVector", "captureVectorForNative")
    vector = vector.replace("captureNativeLookType(ILuec;)", "captureLookTypeForNative(ILuhf;)")
    vector = vector.replace("    if-nez p2, :color_or_detail", f"""    const/16 v1, 0xa
    aget v1, v0, v1
    float-to-int v1, v1
    invoke-static {{v1}}, {HELPER}->isLookCaptureMode(I)Z
    move-result v1
    if-eqz v1, :legacy

    if-nez p2, :color_or_detail""")
    vector = vector.replace("    :done\n    return-object p0", """    :done
    const/4 v1, 0x2
    if-ne p2, v1, :return_vector
    const/4 v1, 0x1
    const/4 v2, 0x0
    aput v2, p0, v1
    :return_vector
    return-object p0""")
    methods["captureVectorForNative([FLuec;I)[F"] = vector
    # Slot 15 records photo noise reduction alongside shutter-time sharpness.
    snapshot = "captureLookForPhoto(Lpcl;)[F"
    methods[snapshot] = methods[snapshot].replace("    const/16 v0, 0xf", "    const/16 v0, 0x11", 1).replace(
        "    aput v2, v0, v1\n    const/16 v1, 0xb\n",
        "    aput v2, v0, v1\n"
        "    float-to-int v2, v2\n"
        f"    invoke-static {{v2}}, {HELPER}->isPhotoSettingsMode(I)Z\n"
        "    move-result v2\n"
        "    if-nez v2, :photo_noise_mode\n"
        "    const/16 v1, 0x8\n"
        "    const/high16 v2, 0x3f800000\n"
        "    aput v2, v0, v1\n"
        "    const/4 v2, 0x2\n"
        "    goto :snapshot_noise_mode\n"
        "    :photo_noise_mode\n"
        f"    invoke-static {{}}, {HELPER}->getNoiseReductionMode()I\n"
        "    move-result v2\n"
        "    :snapshot_noise_mode\n"
        "    int-to-float v2, v2\n"
        "    const/16 v1, 0xf\n    aput v2, v0, v1\n"
        "    const/16 v1, 0xb\n",
        1,
    )
    jpeg = next(name for name in methods if name.startswith("encodeCaptureRgbJpeg("))
    rgb = GCAM + "InterleavedReadViewU8;"
    jpeg_code = methods[jpeg].replace(".locals 9", ".locals 10")
    jpeg_code = jpeg_code.replace(
        "    const/16 v6, 0x9\n",
        "    move-object v9, v0\n    const/16 v6, 0x9\n",
        1,
    ).replace(
        "    if-nez v7, :process\n",
        "    if-nez v7, :process\n"
        f"    invoke-static {{v9}}, {HELPER}->needsCaptureGrade([F)Z\n"
        "    move-result v1\n    if-nez v1, :process\n"
        f"    invoke-static {{v9}}, {HELPER}->hasCustomPhotoDenoise([F)Z\n"
        "    move-result v1\n    if-nez v1, :process\n",
        1,
    )
    for register in ("v3", "p0"):
        anchor = f"    invoke-static {{{register}, v0, v6}}, {HELPER}->finishJpegRgb({rgb}FF)V"
        jpeg_code = jpeg_code.replace(anchor, (
            f"    invoke-static {{{register}, v9}}, {HELPER}->gradeCapturedRgb({rgb}[F)V\n"
            f"    invoke-static {{{register}, v0, v6, v9}}, {HELPER}->finishJpegRgb({rgb}FF[F)V"
        ), 1)
    methods[jpeg] = jpeg_code
    jpeg = f"processJpegRgbCapture({rgb}{METADATA})V"
    anchor = "    const/16 v1, 0x9"
    methods[jpeg] = methods[jpeg].replace(".locals 3", ".locals 4", 1).replace(
        anchor, f"    invoke-static {{p0, v0}}, {HELPER}->gradeCapturedRgb({rgb}[F)V\n"
        "    move-object v3, v0\n" + anchor, 1,
    ).replace(
        f"{{p0, v0, v1}}, {HELPER}->finishJpegRgb({rgb}FF)V",
        f"{{p0, v0, v1, v3}}, {HELPER}->finishJpegRgb({rgb}FF[F)V",
        1,
    )
    native_finish = f"    invoke-static/range {{v0 .. v7}}, {HELPER}->nativeFinishJpeg(JIIIIFF)V"
    native_finish_photo = f"    invoke-static/range {{v0 .. v8}}, {HELPER}->nativeFinishPhotoJpegNr(JIIIIFFI)V"
    finish_rgb = methods.pop(f"finishJpegRgb({rgb}FF)V")
    methods[f"finishJpegRgb({rgb}FF[F)V"] = finish_rgb.replace("FF)V", "FF[F)V", 1).replace(
        ".locals 8", ".locals 9\n\n"
        f"    invoke-static {{p3}}, {HELPER}->getPhotoDenoiseMode([F)I\n"
        "    move-result v8\n    const/4 v0, 0x2\n    if-lt v8, v0, :process",
        1,
    ).replace(
        f"    invoke-virtual {{p0}}, {rgb}->e()I\n"
        "    move-result v0\n    if-ne v0, v4, :done",
        f"    invoke-static {{p0}}, {HELPER}->jpegRgbPixelStride({rgb})I\n"
        "    move-result v4\n    if-eqz v4, :done",
        1,
    ).replace(native_finish, native_finish_photo)
    finish_yuv = f"finishJpegYuv({GCAM}YuvReadView;{METADATA})V"
    methods[finish_yuv] = re.sub(r"\bv8\b", "v11", methods[finish_yuv]).replace(
        ".locals 11", ".locals 12", 1,
    ).replace(
        "    move-result-object v0\n    const/16 v6, 0x8",
        "    move-result-object v0\n"
        f"    invoke-static {{v0}}, {HELPER}->getPhotoDenoiseMode([F)I\n"
        "    move-result v8\n    const/16 v6, 0x8",
        1,
    ).replace(
        "    aget v7, v0, v7", "    aget v7, v0, v7\n    const/4 v0, 0x2\n    if-lt v8, v0, :process", 1,
    ).replace(native_finish, native_finish_photo)
    lookup = methods["find60FpsRange(Lvhe;Landroid/util/Range;I)Landroid/util/Range;"]
    lookup = lookup.replace("    .locals 5", "    .locals 6")
    start = lookup.index("    invoke-virtual {p0}")
    end = lookup.index("    const/4 v1, 0x0", start)
    lookup = lookup[:start] + """    if-eqz p0, :done
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;
    invoke-interface {p0, v0}, Lvkn;->n(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Landroid/util/Range;
    if-eqz v0, :done
    const/4 v5, 0x0
""" + lookup[end:]
    start = lookup.index("    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z")
    end = lookup.index("    invoke-virtual {v3}", start)
    lookup = lookup[:start] + """    array-length v3, v0
    if-ge v5, v3, :done
    aget-object v3, v0, v5
    add-int/lit8 v5, v5, 0x1
""" + lookup[end:]
    methods["find60FpsRange(Lvhe;Landroid/util/Range;I)Landroid/util/Range;"] = lookup
    methods[f"applyPhotoNoiseReduction({GCAM}ShotParams;Luhf;)V"] = f""".method public static applyPhotoNoiseReduction({GCAM}ShotParams;Luhf;)V
    .locals 6
    # Apply Portrait detail controls in the JPEG finisher after depth processing.
    sget v0, {HELPER}->sCurrentModeOrdinal:I
    const/4 v1, 0x6
    if-eq v0, v1, :cond_7
    if-nez p0, :cond_0
    return-void
    :cond_0
    iget-wide v0, p0, {GCAM}ShotParams;->a:J
    const-wide/16 v2, 0x0
    cmp-long v4, v0, v2
    if-nez v4, :cond_1
    return-void
    :cond_1
    const/4 v2, 0x2
    if-eqz p1, :cond_2
    iget-object v3, p1, Luhf;->patchCaptureLook:[F
    if-eqz v3, :cond_2
    const/16 v4, 0xf
    aget v2, v3, v4
    float-to-int v2, v2
    goto :cond_3
    :cond_2
    sget v3, {HELPER}->sCurrentModeOrdinal:I
    invoke-static {{v3}}, {HELPER}->isPhotoSettingsMode(I)Z
    move-result v3
    if-eqz v3, :cond_3
    invoke-static {{}}, {HELPER}->getNoiseReductionMode()I
    move-result v2
    :cond_3
    const/4 v3, 0x2
    const/4 v4, 0x0
    if-ge v2, v3, :cond_4
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_force_pecan_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_pecan_model_type_set(J{GCAM}ShotParams;I)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_walnut_enabled_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_walnut_option_set(J{GCAM}ShotParams;I)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_chess_enabled_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_force_chess_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_bento_edamame_enabled_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_bento_edamame_force_apply_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_almond_enabled_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_almond_force_apply_limited_by_times_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_mochi_enabled_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_mochi_force_apply_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_strengthen_denoise_for_sky_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_bento_enabled_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_bento_use_separable_merge_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_nighthawk_nonlinear_enabled_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_nighthawk_linear_enabled_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_eevee_enabled_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_cyclops_enabled_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_hazelnut_enabled_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_ghostshark_enabled_set(J{GCAM}ShotParams;Z)V
    if-nez v2, :cond_4
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_optimize_sky_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_bento_force_apply_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_apply_sgm_spatially_varying_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_apply_sgm_in_raw_to_yuv_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_allow_spatial_rgb_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_dual_stage_merge_enabled_set(J{GCAM}ShotParams;Z)V
    :cond_4
    const/4 v5, 0x2
    if-eqz p1, :cond_5
    iget-object v2, p1, Luhf;->patchCaptureLook:[F
    if-eqz v2, :cond_5
    const/16 v5, 0x8
    aget v2, v2, v5
    const/high16 v5, 0x3f800000
    cmpg-float v2, v2, v5
    if-gez v2, :cond_6
    const/4 v5, 0x0
    goto :goto_1
    :cond_5
    sget v2, {HELPER}->sCurrentModeOrdinal:I
    invoke-static {{v2}}, {HELPER}->isPhotoSettingsMode(I)Z
    move-result v2
    if-eqz v2, :cond_6
    invoke-static {{}}, {HELPER}->getEdgeMode()I
    move-result v5
    :cond_6
    :goto_1
    if-ge v5, v3, :cond_7
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_af_roi_sharpness_enabled_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_face_roi_only_sharpness_enabled_set(J{GCAM}ShotParams;Z)V
    invoke-static {{v0, v1, p0, v4}}, {GCAM}GcamModuleJNI;->ShotParams_pet_face_sharpness_enabled_set(J{GCAM}ShotParams;Z)V
    :cond_7
    return-void
.end method"""
    methods[f"captureLookState({METADATA})[F"] = f""".method private static captureLookState({METADATA})[F
    .locals 3
    if-eqz p0, :neutral
    iget-object v0, p0, {METADATA}->patchCaptureLook:[F
    if-nez v0, :done
    :neutral
    const/16 v0, 0x11
    new-array v0, v0, [F
    const/high16 v1, 0x3f800000
    const/4 v2, 0x7
    aput v1, v0, v2
    sget v2, {HELPER}->sCurrentModeOrdinal:I
    invoke-static {{v2}}, {HELPER}->isPhotoSettingsMode(I)Z
    move-result v2
    if-eqz v2, :nonphoto
    invoke-static {{}}, {HELPER}->getCaptureSharpnessFactor()F
    move-result v1
    invoke-static {{}}, {HELPER}->getNoiseReductionMode()I
    move-result v2
    goto :store
    :nonphoto
    const/4 v2, 0x2
    :store
    const/16 p0, 0x8
    aput v1, v0, p0
    int-to-float v2, v2
    const/16 p0, 0xf
    aput v2, v0, p0
    :done
    return-object v0
.end method"""
    methods[f"resolveCaptureLookName({METADATA}Luhf;)Ljava/lang/String;"] = f""".method public static resolveCaptureLookName({METADATA}Luhf;)Ljava/lang/String;
    .locals 5
    const/4 v0, 0x0
    if-eqz p0, :cond_req
    iget-object v1, p0, {METADATA}->patchCaptureLook:[F
    goto :goto_check_arr
    :cond_req
    move-object v1, v0
    :goto_check_arr
    if-nez v1, :cond_have_arr
    if-eqz p1, :cond_have_arr
    iget-object v1, p1, Luhf;->patchCaptureLook:[F
    :cond_have_arr
    if-eqz v1, :cond_ret_null
    array-length v2, v1
    const/16 v3, 0xb
    if-lt v2, v3, :cond_ret_null
    const/16 v2, 0xa
    aget v2, v1, v2
    float-to-int v2, v2
    const/4 v3, 0x1
    if-eq v2, v3, :cond_mode_ok
    const/4 v3, 0x6
    if-eq v2, v3, :cond_mode_ok
    const/16 v3, 0x9
    if-eq v2, v3, :cond_mode_ok
    const/16 v3, 0xe
    if-eq v2, v3, :cond_mode_ok
    const/16 v3, 0xf
    if-eq v2, v3, :cond_mode_ok
    const/16 v3, 0x11
    if-eq v2, v3, :cond_mode_ok
    const/16 v3, 0x13
    if-eq v2, v3, :cond_mode_ok
    return-object v0
    :cond_mode_ok
    const/4 v2, 0x0
    aget v1, v1, v2
    float-to-int v1, v1
    if-lez v1, :cond_ret_null
    :try_start_0
    const/16 v2, 0x64
    if-lt v1, v2, :cond_stock_look
    invoke-static {{v1}}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getLookName(I)Ljava/lang/String;
    move-result-object v2
    goto :goto_have_name
    :cond_stock_look
    invoke-static {{v1}}, Lqwn;->f(I)Lqym;
    move-result-object v2
    if-eqz v2, :cond_ret_null
    iget-boolean v3, v2, Lqym;->e:Z
    if-nez v3, :cond_ret_null
    sget-object v3, {HELPER}->sAppContext:Landroid/content/Context;
    if-eqz v3, :cond_ret_null
    new-instance v4, Lqzc;
    invoke-direct {{v4}}, Lqzc;-><init>()V
    invoke-virtual {{v4, v2}}, Lqzc;->b(Lqym;)I
    move-result v2
    invoke-virtual {{v3, v2}}, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v2
    :goto_have_name
    if-eqz v2, :cond_ret_null
    invoke-virtual {{v2}}, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-nez v3, :cond_ret_null
    move-object v0, v2
    :try_end_0
    .catchall {{:try_start_0 .. :try_end_0}} :catchall_0
    :cond_ret_null
    return-object v0
    :catchall_0
    move-exception v1
    return-object v0
.end method"""
    methods[f"resolveCaptureLookTag({METADATA}Luhf;)Ljava/lang/String;"] = f""".method public static resolveCaptureLookTag({METADATA}Luhf;)Ljava/lang/String;
    .locals 1
    invoke-static {{p0, p1}}, {HELPER}->resolveCaptureLookName({METADATA}Luhf;)Ljava/lang/String;
    move-result-object p0
    if-eqz p0, :cond_null
    invoke-virtual {{p0}}, Ljava/lang/String;->isEmpty()Z
    move-result p1
    if-nez p1, :cond_null
    const-string p1, "Look: "
    invoke-virtual {{p1, p0}}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
    :cond_null
    const/4 p0, 0x0
    return-object p0
.end method"""
    ts_caption = f"photoTimestampCaption({METADATA})Ljava/lang/String;"
    methods[ts_caption] = methods[ts_caption].replace(
        f"    invoke-static {{v0, v1, v2}}, {PHOTO_TIMESTAMP}->caption(Landroid/content/Context;J)Ljava/lang/String;",
        f"    const/4 v3, 0x0\n"
        f"    invoke-static {{p0, v3}}, {HELPER}->resolveCaptureLookName({METADATA}Luhf;)Ljava/lang/String;\n"
        f"    move-result-object v3\n"
        f"    invoke-static {{v0, v1, v2, v3}}, {PHOTO_TIMESTAMP}->caption(Landroid/content/Context;JLjava/lang/String;)Ljava/lang/String;",
        1,
    )
    methods["applyLookTagToExif(Lcom/google/android/libraries/camera/exif/ExifInterface;Ljava/lang/String;)V"] = """.method public static applyLookTagToExif(Lcom/google/android/libraries/camera/exif/ExifInterface;Ljava/lang/String;)V
    .locals 2
    if-eqz p0, :cond_done
    if-eqz p1, :cond_done
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :cond_done
    :try_start_0
    const/16 v0, 0x10e
    invoke-virtual {p0, v0}, Lcom/google/android/libraries/camera/exif/ExifInterface;->h(I)Lvdf;
    move-result-object v1
    if-nez v1, :cond_xmp
    invoke-virtual {p0, v0, p1}, Lcom/google/android/libraries/camera/exif/ExifInterface;->f(ILjava/lang/Object;)Lvdf;
    move-result-object v0
    if-eqz v0, :cond_xmp
    invoke-virtual {p0, v0}, Lcom/google/android/libraries/camera/exif/ExifInterface;->s(Lvdf;)V
    :cond_xmp
    iget-object v0, p0, Lcom/google/android/libraries/camera/exif/ExifInterface;->d:Ljava/lang/String;
    invoke-static {v0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->mergeLookDescriptionIntoXmp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/libraries/camera/exif/ExifInterface;->d:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    goto :cond_done
    :catchall_0
    move-exception v0
    :cond_done
    return-void
.end method"""
    methods[f"applyLookExifTag(Lcom/google/android/libraries/camera/exif/ExifInterface;{METADATA}Luhf;)V"] = f""".method public static applyLookExifTag(Lcom/google/android/libraries/camera/exif/ExifInterface;{METADATA}Luhf;)V
    .locals 0
    if-eqz p0, :cond_done
    invoke-static {{p1, p2}}, {HELPER}->resolveCaptureLookTag({METADATA}Luhf;)Ljava/lang/String;
    move-result-object p1
    invoke-static {{p0, p1}}, {HELPER}->applyLookTagToExif(Lcom/google/android/libraries/camera/exif/ExifInterface;Ljava/lang/String;)V
    :cond_done
    return-void
.end method"""
    methods["restoreLookTagToExif(Lcom/google/android/libraries/camera/exif/ExifInterface;)V"] = """.method public static restoreLookTagToExif(Lcom/google/android/libraries/camera/exif/ExifInterface;)V
    .locals 2
    if-eqz p0, :cond_done
    :try_start_0
    iget-object v0, p0, Lcom/google/android/libraries/camera/exif/ExifInterface;->d:Ljava/lang/String;
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->extractLookDescriptionFromXmp(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :cond_done
    const/16 v1, 0x10e
    invoke-virtual {p0, v1, v0}, Lcom/google/android/libraries/camera/exif/ExifInterface;->f(ILjava/lang/Object;)Lvdf;
    move-result-object v0
    if-eqz v0, :cond_done
    invoke-virtual {p0, v0}, Lcom/google/android/libraries/camera/exif/ExifInterface;->s(Lvdf;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    goto :cond_done
    :catchall_0
    move-exception v0
    :cond_done
    return-void
.end method"""
    entry_points = {
        "getPrefEntry",
        "<clinit>", "gradePreview", "setCurrentMode", "onLookObjectSelected", "setContext",
        "updateToneFineTuning", "updateColorFineTuning", "updateDetailFineTuning",
        "captureLookForRequest", "setCaptureColorSpace", "attachCaptureLook", "restoreCaptureLook",
        "processJpegRgbCapture", "processJpegYuvCapture",
        "encodeCaptureRgbJpeg",
        "getJpegQuality", "showCameraLooksHelp", "filterCompressDng",
        "isRawSeparateFolderEnabled", "applyPhotoNoiseReduction", "applyPhotoIspToBuilder",
        "filterPhotoNoiseReductionMode",
        "getCamera2EdgeMode", "isPhotoSettingsMode",
        "applyVideoIspToBuilder", "applyVideoEncodingPreferences",
        "applyDisplayBrightness", "applyScreenBrightness", "filterBrightness",
        "onBrightnessPrefChanged", "isMaxBrightnessEnabled",
        "setUncompressedRaw", "loadOptionDescriptions", "updateTimestampVisibility",
        "enforceImmersiveFullscreen", "isPixel10Family", "is60FpsHdrSupported",
        "shouldEnableKola", "captureLookModel", "getShotParamsTomteType",
        "getLastExposureTime", "sanitizeExposureTime", "updateLastExposureTime",
        "isManualLensActive", "isFocalLengthCyclingEnabled", "getSavedFocalLength", "saveFocalLength",
        "ensureProjection", "getAdditionalCameraResultsKey",
        "resolveFixed60FpsRange", "resolve60FpsPreviewRange", "setFacing", "shortenFrontPhotoBurst",
        "filterPhotoEdgeMode",
        "gradeCapturedYuv", "captureLookTypeForNative", "captureVectorForNative",
        "jpegSpecialType", "fillJpegSpecialType",
        "registerLookManager", "getOrCreateCustomLook", "appendCustomLooksToList",
        "appendCustomLooksToImmutableList", "appendCustomPreviewUris",
        "getCustomLookDisplayName", "isCustomUserLut", "resolveLookDisplayName",
        "applyLookSummary", "selectUserLut", "onUserLutDeleted",
        "getLastSelectedLook", "refreshLooksIfDirty", "launchLutManager", "addLutManagerPreference", "safeLookMapGet",
        "resolveLookDisplayNameCtx", "pickCustomNameOrFallback", "isCustomLook",
        "inflatePolishSliderContainers", "setLooksButtonText", "resolveControlTitle", "formatControlSliderDesc",
        "resolveCaptureLookName", "resolveCaptureLookTag", "applyLookTagToExif", "applyLookExifTag", "restoreLookTagToExif", "refreshExifThumbnail",
    }
    pending = [name for name in methods if name.split("(")[0] in entry_points]
    selected = {}
    while pending:
        signature = pending.pop()
        if signature in selected:
            continue
        method = selected[signature] = methods[signature]
        pending.extend(re.findall(re.escape(HELPER) + r"->(\w+\([^\s]*\)[^\s]+)", method))
    body = "\n\n".join(selected.values())
    needed = set(re.findall(re.escape(HELPER) + r"->(\w+):", body))
    selectors = (
        ("Lbf;->gm()Lby;", "Lbf;->gz()Lby;"),
        ("Lqtk;->g(I)Lqvj;", "Lqwn;->f(I)Lqym;"),
        ("Lqtk;->h()Lyqc;", "Lqwn;->g()Lyuu;"),
        ("Lyzu;->ap(Ljava/util/Collection;)Lyqc;", "Lzek;->ac(Ljava/util/Collection;)Lyuu;"),
        ("Lrfx;->B(Lqvj;)F", "Lqxj;->n(Lqym;)F"),
        ("Lrfx;->A(Lqvj;)F", "Lqxj;->m(Lqym;)F"),
    )
    for old, new in selectors:
        body = body.replace(old, new)
    replacements = {
        "qvj": "qym", "qtk": "qwn", "qux": "qya", "urt": "uvs",
        "pcl": "pfv", "yia": "ymt", "uec": "uhf", "yqc": "yuu", "qxg": "raf",
        "zzo": "aaeb", "aaai": "aaev", "aaao": "aafb", "qvy": "qyz",
        "usv": "uws", "vhe": "vkn", "mqj": "mtm",
    }

    def remap(code):
        for old, new in replacements.items():
            code = code.replace(f"L{old};", f"L{new};")
        return code

    header = f".class public {HELPER}\n.super Ljava/lang/Object;\n\n"
    declarations = "\n".join(fields[field] for field in sorted(needed))
    (class_directory / "TomteInitHelper.smali").write_text(
        header + remap(declarations) + "\n\n" + remap(body) + "\n", encoding="utf-8",
    )
    copyfile(ROOT / "smali_patches/TomteProPatcherLoader.smali", class_directory / "TomteProPatcherLoader.smali")
    for ts_smali in sorted((ROOT / "smali_patches").glob("TomtePhotoTimestamp*.smali")):
        copyfile(ts_smali, class_directory / ts_smali.name)
    for lut_smali in sorted((ROOT / "smali_patches").glob("TomteLut*.smali")):
        copyfile(lut_smali, class_directory / lut_smali.name)
    zoom = (ROOT / "smali_patches/TomteVideoZoom.smali").read_text(encoding="utf-8")
    zoom = zoom.replace("Landroid/animation/TimeInterpolator;", "Landroid/view/animation/Interpolator;")
    zoom = zoom.replace("Lkmo;", "Lknd;").replace("Landroid/animation/ValueAnimator;", "")
    zoom = zoom.replace(
        "    iget-object v0, p0, Lknd;->e:Lurt;\n"
        "    invoke-interface {v0}, Lurt;->d()Ljava/lang/Object;\n"
        "    move-result-object v0\n"
        "    sget-object v1, Ltbp;->c:Ltbp;\n"
        "    if-ne v0, v1, :stock_duration",
        f"    sget v0, {HELPER}->sCurrentModeOrdinal:I\n"
        "    const/4 v1, 0x2\n"
        "    if-ne v0, v1, :stock_duration",
    ).replace(
        "    invoke-virtual {p1, v2}, ->setInterpolator(Landroid/view/animation/Interpolator;)V",
        "    iput-object v2, p0, Lknd;->z:Landroid/view/animation/Interpolator;",
    )
    start = zoom.index(".method public static configure")
    end = zoom.index(".end method", start)
    method = re.sub(r"\bp([234])\b", lambda match: f"p{int(match[1]) - 1}", zoom[start:end])
    (class_directory / "TomteVideoZoom.smali").write_text(zoom[:start] + method + zoom[end:], encoding="utf-8")


def patch_looks(decoded, camera):
    port_looks_helper(decoded)

    app = decoded / "smali/com/google/android/apps/camera/app/CameraApp.smali"
    entry = "    move-object/from16 v0, p0"
    replace_once(app, entry, entry + f"\n\n    invoke-static {{v0}}, {HELPER}->setContext(Landroid/content/Context;)V",
                 ".method public final onCreate()V")

    manager = decoded / "smali_classes2/raf.smali"
    for signature in (".method public final b(Lqym;)V", ".method public final c(Lqym;)V"):
        observable = "e" if signature.startswith(".method public final b(") else "f"
        entry = f"    invoke-direct {{p0}}, Lraf;->{observable}()Luwc;"
        commit = entry + "\n\n    move-result-object v0\n\n    invoke-interface {v0, p1}, Luwc;->a(Ljava/lang/Object;)V"
        replace_once(manager, commit, f"    invoke-static {{p1}}, {HELPER}->onLookObjectSelected(Lqym;)V\n\n" + commit, signature)
    anchor = "    check-cast p3, Lqym;"
    replace_once(manager, anchor, anchor + (
        f"\n\n    invoke-static {{p3}}, {HELPER}->onLookObjectSelected(Lqym;)V"
    ), ".method public constructor <init>")
    anchor = "    check-cast v0, Lqym;"
    replace_once(manager, anchor, anchor + (
        f"\n\n    invoke-static {{v0}}, {HELPER}->onLookObjectSelected(Lqym;)V"
    ), ".method private final i()V")
    lookup = decoded / "smali/qwn.smali"
    for removed in ("qyg", "qyj", "qyl"):
        replace_once(lookup, f"    sget-object p0, L{removed};->a:L{removed};", "    sget-object p0, Lqya;->a:Lqya;")

    controls = decoded / "smali_classes2/qzg.smali"
    for method, control in (("i", "Color"), ("j", "Detail"), ("l", "Tone")):
        entry = "    aput p2, v3, p1"
        replace_once(controls, entry, entry + f"\n\n    invoke-static {{p1, p2}}, {HELPER}->update{control}FineTuning(IF)V",
                     f".method public final {method}(IFZ)V")
    camera.patch_surface_control_buffer_flinger(
        "smali_classes2", "com/google/android/apps/camera/preview/bufferflinger",
    )
    help_listener = decoded / "smali_classes2/qxp.smali"
    entry = '    :pswitch_13\n    new-instance p1, Landroid/content/Intent;'
    start = help_listener.read_text(encoding="utf-8")
    help_body = start[start.index(entry):start.index("    :cond_3\n    :goto_0\n", start.index(entry))]
    replace_once(help_listener, help_body, (
        "    :pswitch_13\n"
        "    iget-object p0, p0, Lqxp;->a:Ljava/lang/Object;\n"
        "    check-cast p0, Landroid/content/Context;\n"
        f"    invoke-static {{p0}}, {HELPER}->showCameraLooksHelp(Landroid/content/Context;)V\n\n"
    ))

    # Onboarding: unlock "Choose a Camera Look" preference & new Getting Started onboarding popup
    pref_ctrl = decoded / "smali_classes2/qyx.smali"
    replace_once(
        pref_ctrl,
        "    iput-boolean p1, p0, Lqyx;->f:Z",
        "    const/4 p1, 0x1\n\n    iput-boolean p1, p0, Lqyx;->f:Z",
    )
    onboarding_ctrl = decoded / "smali/say.smali"
    replace_once(
        onboarding_ctrl,
        "    iput-boolean p1, p0, Lsay;->p:Z",
        "    const/4 p1, 0x1\n\n    iput-boolean p1, p0, Lsay;->p:Z",
    )

    # Looks model & UI parity: force Looks enabled & Kola gainmap true on all Look instances,
    # fix slider exact Look index restore, and hook shouldEnableKola
    look_model = decoded / "smali/qym.smali"
    replace_once(
        look_model,
        "    iput-boolean p2, p0, Lqym;->e:Z\n\n"
        "    iput-boolean p3, p0, Lqym;->f:Z\n\n"
        "    iput-boolean p4, p0, Lqym;->g:Z",
        "    const/4 p2, 0x1\n\n"
        "    iput-boolean p2, p0, Lqym;->e:Z\n\n"
        "    iput-boolean p3, p0, Lqym;->f:Z\n\n"
        "    const/4 p4, 0x1\n\n"
        "    iput-boolean p4, p0, Lqym;->g:Z",
    )
    slider_ctrl = decoded / "smali/qzv.smali"
    replace_once(
        slider_ctrl,
        "    check-cast v0, Lqym;\n\n"
        "    iget-boolean v1, v0, Lqym;->e:Z\n\n"
        "    if-nez v1, :cond_0\n\n"
        "    invoke-direct {p0}, Lqzv;->t()Ljava/util/List;",
        "    check-cast v0, Lqym;\n\n"
        "    invoke-direct {p0}, Lqzv;->t()Ljava/util/List;",
        ".method public final l()F",
    )
    kola_rdh = decoded / "smali_classes2/rdh.smali"
    replace_once(
        kola_rdh,
        "    check-cast v0, Lqym;\n\n    iget-boolean v0, v0, Lqym;->g:Z\n\n    if-nez v0, :cond_0",
        "    check-cast v0, Lqym;\n\n    iget-boolean v0, v0, Lqym;->g:Z\n\n"
        f"    invoke-static {{v0}}, {HELPER}->shouldEnableKola(Z)Z\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :cond_0",
    )
    kola_mpg = decoded / "smali_classes2/mpg.smali"
    replace_once(
        kola_mpg,
        "    if-eqz v3, :cond_7\n\n    iget-boolean v3, v3, Lqym;->g:Z\n\n    goto :goto_3",
        "    if-eqz v3, :cond_7\n\n    iget-boolean v3, v3, Lqym;->g:Z\n\n"
        f"    invoke-static {{v3}}, {HELPER}->shouldEnableKola(Z)Z\n\n"
        "    move-result v3\n\n"
        "    goto :goto_3",
    )

    patch_user_3d_luts_113(decoded)
    patch_look_restoration_113(decoded)


def patch_look_restoration_113(decoded):
    prefs = decoded / "smali/rgo.smali"
    remember_key = '    const-string v1, "pref_sauce_stickiness_key"\n\n'
    replace_once(
        prefs,
        remember_key + "    invoke-direct {v0, v1, v3}, Lrhc;-><init>(Ljava/lang/String;Ljava/lang/Boolean;)V",
        remember_key + "    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;\n\n"
        "    invoke-direct {v0, v1, v3}, Lrhc;-><init>(Ljava/lang/String;Ljava/lang/Boolean;)V\n\n"
        "    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;",
        ".method static constructor <clinit>()V",
    )
    switch = decoded / (
        "smali_classes2/com/google/android/apps/camera/ui/preference/ManagedSwitchPreferenceCompat.smali"
    )
    switch_init = ".method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V"
    replace_once(switch, "    .locals 0", "    .locals 1", switch_init)
    switch_read = "    invoke-virtual {p2, p1}, Lrgt;->b(Lrgl;)Ljava/lang/Object;\n\n    move-result-object p1"
    replace_once(
        switch,
        switch_read,
        "    move-object v0, p1\n\n" + switch_read + "\n\n"
        "    sget-object p2, Lrgo;->by:Lrhc;\n\n"
        "    if-ne v0, p2, :apply_switch_value\n\n"
        "    iput-object p1, p0, Landroidx/preference/Preference;->v:Ljava/lang/Object;\n\n"
        "    :apply_switch_value",
        switch_init,
    )

    manager = decoded / "smali_classes2/raf.smali"
    replace_once(
        manager,
        "    invoke-direct {p0}, Lraf;->i()V\n\n",
        "",
        ".method public final p(Landroid/content/Intent;)V",
    )
    replace_once(
        manager,
        "    .locals 2\n\n    iget-object v0, p0, Lraf;->k:Lrgt;",
        "    .locals 2\n\n"
        f"    invoke-static {{}}, {HELPER}->getLastSelectedLook()Lqym;\n\n"
        "    move-result-object v0\n\n"
        "    if-nez v0, :cond_0\n\n"
        "    iget-object v0, p0, Lraf;->k:Lrgt;",
        ".method private final i()V",
    )

    # Refresh the list from the active and default Looks without writing either preference.
    revision_field = "patchLookListRevision:I"
    replace_once(
        manager,
        ".field private final l:Lnwt;",
        f".field private final l:Lnwt;\n\n.field private volatile {revision_field}",
    )
    snapshot_signature = ".method public final d(Lqym;Lqym;Ltfc;)Lrax;"
    replace_once(manager, "    .locals 2", "    .locals 3\n\n"
                 f"    iget v2, p0, Lraf;->{revision_field}", snapshot_signature)
    replace_once(manager, "    return-object p3",
                 f"    iput v2, p3, Lrax;->{revision_field}\n\n    return-object p3", snapshot_signature)
    with manager.open("a", encoding="utf-8") as stream:
        stream.write(f"""
.method public final patchRefreshLookList()V
    .locals 4

    iget v0, p0, Lraf;->{revision_field}
    add-int/lit8 v0, v0, 0x1
    iput v0, p0, Lraf;->{revision_field}

    invoke-direct {{p0}}, Lraf;->f()Luwc;
    move-result-object v0
    invoke-interface {{v0}}, Luwc;->d()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lqym;

    invoke-direct {{p0}}, Lraf;->e()Luwc;
    move-result-object v1
    invoke-interface {{v1}}, Luwc;->d()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lqym;

    iget-object v2, p0, Lraf;->e:Luvs;
    invoke-interface {{v2}}, Luvs;->d()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ltfc;

    invoke-virtual {{p0, v0, v1, v2}}, Lraf;->d(Lqym;Lqym;Ltfc;)Lrax;
    move-result-object v3
    iget-object v0, p0, Lraf;->c:Laejf;
    check-cast v0, Laeiq;
    invoke-virtual {{v0, v3}}, Laeiq;->patchPublishLookState(Lrax;)V
    return-void
.end method
""")

    # A rename or new preview also needs a new emission when the IDs are unchanged.
    state = decoded / "smali/rax.smali"
    replace_once(state, ".field public final d:Ljava/util/List;",
                 f".field public final d:Ljava/util/List;\n\n.field public {revision_field}")
    replace_once(
        state,
        "    check-cast p1, Lrax;",
        "    check-cast p1, Lrax;\n\n"
        f"    iget v1, p0, Lrax;->{revision_field}\n\n"
        f"    iget v3, p1, Lrax;->{revision_field}\n\n"
        "    if-ne v1, v3, :cond_0",
        ".method public final equals(Ljava/lang/Object;)Z",
    )
    replace_once(
        state,
        "    iget-object p0, p0, Lrax;->d:Ljava/util/List;",
        f"    iget v1, p0, Lrax;->{revision_field}\n\n"
        "    add-int/2addr v0, v1\n\n"
        "    mul-int/lit8 v0, v0, 0x1f\n\n"
        "    iget-object p0, p0, Lrax;->d:Ljava/util/List;",
        ".method public final hashCode()I",
    )
    with (decoded / "smali/aeiq.smali").open("a", encoding="utf-8") as stream:
        stream.write("""
.method public final patchPublishLookState(Lrax;)V
    .locals 1
    iget-object v0, p0, Laeiq;->a:Laejf;
    check-cast v0, Laejh;
    invoke-virtual {v0, p1}, Laejh;->e(Ljava/lang/Object;)V
    return-void
.end method
""")


def patch_user_3d_luts_113(decoded):
    # 1. Dynamic Look ID resolution (Lqwn.f; leave Lqwn.g Default look list stock)
    lookup = decoded / "smali/qwn.smali"
    replace_once(
        lookup,
        "    new-instance p0, Ljava/lang/IllegalArgumentException;\n\n"
        "    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V\n\n"
        "    throw p0",
        f"    invoke-static {{p0}}, {HELPER}->getOrCreateCustomLook(I)Lqym;\n\n"
        "    move-result-object p0\n\n"
        "    return-object p0",
        ".method public static final f(I)Lqym;",
    )

    # 2. Register LookManager and expand quick-access / carousel preset list (Lraf)
    manager = decoded / "smali_classes2/raf.smali"
    replace_once(
        manager,
        "    return-void\n.end method\n\n.method private final e()Luwc;",
        f"    invoke-static {{p0}}, {HELPER}->registerLookManager(Ljava/lang/Object;)V\n\n"
        "    return-void\n.end method\n\n.method private final e()Luwc;",
    )
    replace_once(
        manager,
        "    :cond_1\n    iget-object p0, p0, Lraf;->h:Ljava/util/List;",
        "    :cond_1\n    iget-object p0, p0, Lraf;->h:Ljava/util/List;\n\n"
        f"    invoke-static {{p0}}, {HELPER}->appendCustomLooksToList(Ljava/util/List;)Ljava/util/List;\n\n"
        "    move-result-object p0",
        ".method public final d(Lqym;Lqym;Ltfc;)Lrax;",
    )
    for fn_sig in (".method private static final j(Ltfc;)Z", ".method private static final k(Ltfc;)Z"):
        replace_once(
            manager,
            "    invoke-virtual {p0}, Ltfc;->ordinal()I\n\n    move-result p0\n\n    const/4 v0, 0x1",
            "    invoke-virtual {p0}, Ltfc;->ordinal()I\n\n"
            "    move-result p0\n\n"
            "    const/16 v0, 0x10\n\n"
            "    if-ne p0, v0, :cond_not_pano\n\n"
            "    const/4 v0, 0x0\n\n"
            "    return v0\n\n"
            "    :cond_not_pano\n"
            "    const/4 v0, 0x1",
            fn_sig,
        )

    # 3. Safe fallback string IDs in Lqzc.b (title) and Lqzc.c (description)
    labels = decoded / "smali_classes2/qzc.smali"
    replace_once(
        labels,
        "    :cond_c\n    new-instance p0, Ladtd;\n\n    invoke-direct {p0}, Ladtd;-><init>()V\n\n    throw p0",
        "    :cond_c\n    const p0, 0x7f13084c\n\n    return p0",
        ".method public final b(Lqym;)I",
    )
    replace_once(
        labels,
        "    :cond_9\n    new-instance p0, Ladtd;\n\n    invoke-direct {p0}, Ladtd;-><init>()V\n\n    throw p0",
        "    :cond_9\n    const p0, 0x7f13084b\n\n    return p0",
        ".method public final c(Lqym;)I",
    )

    # 4. Looks preview URIs and display names. Advanced photo settings owns the LUT manager entry.
    previews = decoded / "smali_classes2/qyp.smali"
    replace_once(
        previews,
        "    :goto_0\n    return-object p0",
        "    :goto_0\n"
        f"    invoke-static {{p0}}, {HELPER}->appendCustomPreviewUris(Lyuu;)Lyuu;\n\n"
        "    move-result-object p0\n\n"
        "    return-object p0",
        ".method public static final a(Ljava/lang/String;)Lyuu;",
    )
    pref_cb = decoded / "smali_classes2/qyu.smali"
    replace_once(
        pref_cb,
        "    iget-object p0, p0, Lqyx;->b:Lqzd;\n\n"
        "    invoke-interface {p0, p1}, Lqzd;->b(Lqym;)I\n\n"
        "    move-result p0\n\n"
        "    invoke-virtual {p2, p0}, Landroidx/preference/Preference;->M(I)V",
        "    iget-object p0, p0, Lqyx;->b:Lqzd;\n\n"
        "    invoke-interface {p0, p1}, Lqzd;->b(Lqym;)I\n\n"
        "    move-result p0\n\n"
        f"    invoke-static {{p2, p1, p0}}, {HELPER}->applyLookSummary(Landroidx/preference/Preference;Lqym;I)V",
    )
    slider_ctrl = decoded / "smali/qzv.smali"
    replace_once(
        slider_ctrl,
        "    invoke-interface {p3, p1}, Lqzd;->b(Lqym;)I\n\n"
        "    move-result p3\n\n"
        "    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;",
        "    invoke-interface {p3, p1}, Lqzd;->b(Lqym;)I\n\n"
        "    move-result p3\n\n"
        f"    invoke-static {{p2, p1, p3}}, {HELPER}->resolveLookDisplayName(Landroid/content/res/Resources;Lqym;I)Ljava/lang/String;",
    )
    # Compose & viewfinder Looks label sites (Default look dropdown, carousel pills, Looks previews cards)
    replace_once(
        decoded / "smali/rji.smali",
        ".method public static final z(Lrbh;Lbza;)Ljava/lang/String;\n    .locals 0\n\n    iget p0, p0, Lrbh;->b:I\n\n    invoke-static {p0, p1}, Ldfb;->c(ILbza;)Ljava/lang/String;\n\n    move-result-object p0\n\n    return-object p0",
        ".method public static final z(Lrbh;Lbza;)Ljava/lang/String;\n    .locals 1\n\n    iget-object v0, p0, Lrbh;->a:Lqym;\n\n"
        f"    invoke-static {{v0}}, {HELPER}->getCustomLookDisplayName(Lqym;)Ljava/lang/String;\n\n"
        "    move-result-object v0\n\n    if-eqz v0, :cond_stock\n\n    return-object v0\n\n    :cond_stock\n    iget p0, p0, Lrbh;->b:I\n\n    invoke-static {p0, p1}, Ldfb;->c(ILbza;)Ljava/lang/String;\n\n    move-result-object p0\n\n    return-object p0",
        ".method public static final z(Lrbh;Lbza;)Ljava/lang/String;",
    )
    replace_once(
        decoded / "smali_classes2/qys.smali",
        "    invoke-interface {v0, v3}, Lqzd;->b(Lqym;)I\n\n    move-result v0\n\n    invoke-static {v0, v2}, Ldfb;->c(ILbza;)Ljava/lang/String;\n\n    move-result-object v0",
        "    invoke-interface {v0, v3}, Lqzd;->b(Lqym;)I\n\n    move-result v0\n\n    invoke-static {v0, v2}, Ldfb;->c(ILbza;)Ljava/lang/String;\n\n    move-result-object v0\n\n"
        f"    invoke-static {{v0, v3}}, {HELPER}->pickCustomNameOrFallback(Ljava/lang/String;Lqym;)Ljava/lang/String;\n\n"
        "    move-result-object v0",
    )
    replace_once(
        decoded / "smali_classes2/ang.smali",
        "    invoke-interface {v0, v1}, Lqzd;->b(Lqym;)I\n\n    move-result v0\n\n    invoke-static {v0, v2}, Ldfb;->c(ILbza;)Ljava/lang/String;\n\n    move-result-object v10",
        "    invoke-interface {v0, v1}, Lqzd;->b(Lqym;)I\n\n    move-result v0\n\n    invoke-static {v0, v2}, Ldfb;->c(ILbza;)Ljava/lang/String;\n\n    move-result-object v10\n\n"
        f"    invoke-static {{v10, v1}}, {HELPER}->pickCustomNameOrFallback(Ljava/lang/String;Lqym;)Ljava/lang/String;\n\n"
        "    move-result-object v10",
    )
    replace_once(
        decoded / "smali/sjj.smali",
        ".method private final o(Lqzd;Lqym;)Ljava/lang/String;\n    .locals 0\n\n    iget-object p0, p0, Lsjj;->K:Landroid/content/res/Resources;\n\n    invoke-interface {p1, p2}, Lqzd;->b(Lqym;)I\n\n    move-result p1\n\n    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;",
        ".method private final o(Lqzd;Lqym;)Ljava/lang/String;\n    .locals 1\n\n    iget-object v0, p0, Lsjj;->K:Landroid/content/res/Resources;\n\n    invoke-interface {p1, p2}, Lqzd;->b(Lqym;)I\n\n    move-result p1\n\n"
        f"    invoke-static {{v0, p2, p1}}, {HELPER}->resolveLookDisplayName(Landroid/content/res/Resources;Lqym;I)Ljava/lang/String;",
        ".method private final o(Lqzd;Lqym;)Ljava/lang/String;",
    )
    qzm_path = decoded / "smali/qzm.smali"
    replace_once(
        qzm_path,
        "    invoke-interface {v11, v10}, Lqzd;->b(Lqym;)I\n\n    move-result v10\n\n    invoke-virtual {v1, v10}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;",
        "    move-object v12, v10\n\n    invoke-interface {v11, v10}, Lqzd;->b(Lqym;)I\n\n    move-result v10\n\n"
        f"    invoke-static {{v1, v12, v10}}, {HELPER}->resolveLookDisplayName(Landroid/content/res/Resources;Lqym;I)Ljava/lang/String;",
        ".method public A(Landroid/content/res/Resources;)Ltbi;",
    )
    replace_once(
        qzm_path,
        "    invoke-interface {v11, v9}, Lqzd;->b(Lqym;)I\n\n    move-result v9\n\n    invoke-virtual {v1, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;",
        "    move-object v10, v9\n\n    invoke-interface {v11, v9}, Lqzd;->b(Lqym;)I\n\n    move-result v9\n\n"
        f"    invoke-static {{v1, v10, v9}}, {HELPER}->resolveLookDisplayName(Landroid/content/res/Resources;Lqym;I)Ljava/lang/String;",
        ".method public A(Landroid/content/res/Resources;)Ltbi;",
    )
    replace_once(
        qzm_path,
        "    invoke-interface {v3, p1}, Lqzd;->b(Lqym;)I\n\n    move-result p1\n\n    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;",
        "    move-object v4, p1\n\n    invoke-interface {v3, p1}, Lqzd;->b(Lqym;)I\n\n    move-result p1\n\n"
        f"    invoke-static {{v1, v4, p1}}, {HELPER}->resolveLookDisplayName(Landroid/content/res/Resources;Lqym;I)Ljava/lang/String;",
        ".method public final G(Lqym;)V",
    )
    replace_once(
        qzm_path,
        "    invoke-interface {v6, v1}, Lqzd;->b(Lqym;)I\n\n    move-result v1\n\n    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;",
        "    move-object v7, v1\n\n    invoke-interface {v6, v1}, Lqzd;->b(Lqym;)I\n\n    move-result v1\n\n"
        f"    invoke-static {{v0, v7, v1}}, {HELPER}->resolveLookDisplayName(Landroid/content/res/Resources;Lqym;I)Ljava/lang/String;",
        ".method protected final j()Ltbl;",
    )
    oes_path = decoded / "smali/oes.smali"
    replace_once(
        oes_path,
        "    invoke-interface {v3, v2}, Lqzd;->b(Lqym;)I\n\n    move-result v2\n\n    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;",
        "    move-object v4, v2\n\n    invoke-interface {v3, v2}, Lqzd;->b(Lqym;)I\n\n    move-result v2\n\n"
        f"    invoke-static {{v0, v4, v2}}, {HELPER}->resolveLookDisplayNameCtx(Landroid/content/Context;Lqym;I)Ljava/lang/String;",
        ".method private final I(Loer;ZZ)V",
    )
    replace_once(
        oes_path,
        "    iget-object v0, v0, Loes;->y:Lqzd;\n\n    invoke-interface {v0, v4}, Lqzd;->b(Lqym;)I\n\n    move-result v0\n\n    invoke-virtual {v3, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;",
        "    iget-object v0, v0, Loes;->y:Lqzd;\n\n    invoke-interface {v0, v4}, Lqzd;->b(Lqym;)I\n\n    move-result v0\n\n"
        f"    invoke-static {{v3, v4, v0}}, {HELPER}->resolveLookDisplayNameCtx(Landroid/content/Context;Lqym;I)Ljava/lang/String;",
        ".method public final o(Lld;I)V",
    )
    replace_once(
        oes_path,
        "    iget-object v9, v0, Loes;->y:Lqzd;\n\n    invoke-interface {v9, v4}, Lqzd;->b(Lqym;)I\n\n    move-result v4\n\n    invoke-virtual {v8, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;",
        "    iget-object v9, v0, Loes;->y:Lqzd;\n\n    move-object v10, v4\n\n    invoke-interface {v9, v4}, Lqzd;->b(Lqym;)I\n\n    move-result v4\n\n"
        f"    invoke-static {{v8, v10, v4}}, {HELPER}->resolveLookDisplayNameCtx(Landroid/content/Context;Lqym;I)Ljava/lang/String;",
        ".method public final o(Lld;I)V",
    )

    # 5. Safe fallback on Lqzg per-Look observable maps (a/b/c) for custom LUTs
    for rel_map_file in ("smali_classes2/owm.smali", "smali_classes2/qzg.smali"):
        map_path = decoded / rel_map_file
        map_src = map_path.read_text()
        if "->safeLookMapGet(" not in map_src:
            patched_src, n_sub = re.subn(
                r"invoke-interface \{([^}]+)\}, Ljava/util/Map;->get\(Ljava/lang/Object;\)Ljava/lang/Object;",
                f"invoke-static {{\\1}}, {HELPER}->safeLookMapGet(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;",
                map_src,
            )
            if n_sub == 0:
                raise RuntimeError(f"Expected Map;->get call sites in {map_path}")
            map_path.write_text(patched_src)

    # 6. A 0-10 intensity slider in Looks Controls for custom .cube LUTs.
    qzm_path = decoded / "smali/qzm.smali"
    qzm_src = qzm_path.read_text()
    if ".field private final j:Luun;" in qzm_src:
        qzm_src = (
            qzm_src.replace(".field private final j:Luun;", ".field public final j:Luun;")
            .replace(".field private final k:Lqzh;", ".field public final k:Lqzh;")
            .replace(".field private final l:Lqzd;", ".field public final l:Lqzd;")
        )
        qzm_path.write_text(qzm_src)
    replace_once(
        qzm_path,
        "    invoke-virtual {p0}, Lqzm;->I()I\n\n    move-result p0",
        "    invoke-virtual {p0}, Lqzm;->I()I\n\n    move-result p0\n\n    const/16 v2, 0x1a\n\n    if-ge p0, v2, :cond_skip_lut_telemetry\n\n    goto :goto_telemetry\n\n    :cond_skip_lut_telemetry\n    return-void\n\n    :goto_telemetry",
        ".method public final F()V",
    )
    for reg_ctrl, reg_res, reg_out in (("v0", "v1", "v12"), ("v0", "v1", "v10"), ("p0", "v1", "p0"), ("p0", "v0", "v6")):
        replace_once(
            qzm_path,
            f"    invoke-virtual {{{reg_ctrl}}}, Lqzm;->y()I\n\n"
            f"    move-result {reg_out}\n\n"
            f"    invoke-virtual {{{reg_res}, {reg_out}}}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;\n\n"
            f"    move-result-object {reg_out}",
            f"    invoke-static {{{reg_ctrl}, {reg_res}}}, {HELPER}->resolveControlTitle(Lqzm;Landroid/content/res/Resources;)Ljava/lang/String;\n\n"
            f"    move-result-object {reg_out}",
        )
    replace_once(
        decoded / "smali/oes.smali",
        "    iget v8, v2, Locy;->c:I\n\n    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(I)V",
        f"    iget v8, v2, Locy;->c:I\n\n    invoke-static {{v5, v2, v8}}, {HELPER}->setLooksButtonText(Landroid/widget/TextView;Locy;I)V",
    )

    # The shared accessibility formatter receives a normalized slider position.
    replace_once(
        decoded / "smali_classes2/qvb.smali",
        "    :pswitch_c\n    check-cast p1, Ljava/lang/Float;\n\n"
        "    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F\n\n"
        "    move-result p1\n\n"
        "    const/high16 v0, 0x42c80000    # 100.0f\n\n"
        "    mul-float/2addr p1, v0\n\n"
        "    invoke-static {p1}, Ladza;->r(F)I\n\n"
        "    move-result p1\n\n"
        "    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
        "    move-result-object p1\n\n"
        "    filled-new-array {p1}, [Ljava/lang/Object;\n\n"
        "    move-result-object p1\n\n"
        "    iget-object v0, p0, Lqvb;->b:Ljava/lang/Object;\n\n"
        "    check-cast v0, Lqzm;\n\n"
        "    invoke-virtual {v0}, Lqzm;->v()I\n\n"
        "    move-result v0\n\n"
        "    iget-object p0, p0, Lqvb;->a:Ljava/lang/Object;\n\n"
        "    check-cast p0, Landroid/content/res/Resources;\n\n"
        "    invoke-virtual {p0, v0, p1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;",
        "    :pswitch_c\n    check-cast p1, Ljava/lang/Float;\n\n"
        "    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F\n\n"
        "    move-result p1\n\n"
        "    iget-object v0, p0, Lqvb;->b:Ljava/lang/Object;\n\n"
        "    instance-of v1, v0, Lcom/google/android/patch/cameralooks/TomteLutIntensityControl;\n\n"
        "    if-nez v1, :cond_lut_pct\n\n"
        "    instance-of v0, v0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;\n\n"
        "    if-eqz v0, :cond_stock_look_percent\n\n"
        "    :cond_lut_pct\n"
        "    const/high16 v0, 0x41200000    # 10.0f\n\n"
        "    goto :goto_look_scale\n\n"
        "    :cond_stock_look_percent\n"
        "    const/high16 v0, 0x42c80000    # 100.0f\n\n"
        "    :goto_look_scale\n"
        "    mul-float/2addr p1, v0\n\n"
        "    invoke-static {p1}, Ladza;->r(F)I\n\n"
        "    move-result p1\n\n"
        "    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
        "    move-result-object p1\n\n"
        "    filled-new-array {p1}, [Ljava/lang/Object;\n\n"
        "    move-result-object p1\n\n"
        "    iget-object v0, p0, Lqvb;->b:Ljava/lang/Object;\n\n"
        "    check-cast v0, Lqzm;\n\n"
        "    iget-object p0, p0, Lqvb;->a:Ljava/lang/Object;\n\n"
        "    check-cast p0, Landroid/content/res/Resources;\n\n"
        f"    invoke-static {{v0, p0, p1}}, {HELPER}->formatControlSliderDesc(Lqzm;Landroid/content/res/Resources;[Ljava/lang/Object;)Ljava/lang/String;",
    )

    ocw_path = decoded / "smali/ocw.smali"
    replace_once(
        ocw_path,
        ".field public static final enum n:Locw;\n\n.field private static final synthetic o:[Locw;",
        ".field public static final enum n:Locw;\n\n"
        ".field private static final synthetic o:[Locw;\n\n"
        ".field public static final enum p:Locw;\n\n"
        ".field public static final enum q:Locw;\n\n"
        ".field public static final enum r:Locw;\n\n"
        ".field public static final enum s:Locw;",
    )
    replace_once(
        ocw_path,
        "    .locals 16\n\n    new-instance v0, Locw;",
        "    .locals 17\n\n    new-instance v0, Locw;",
        ".method static constructor <clinit>()V",
    )
    replace_once(
        ocw_path,
        "    sput-object v13, Locw;->n:Locw;\n\n"
        "    filled-new-array/range {v0 .. v13}, [Locw;\n\n"
        "    move-result-object v0\n\n"
        "    sput-object v0, Locw;->o:[Locw;",
        "    sput-object v13, Locw;->n:Locw;\n\n"
        "    move-object/from16 v16, v0\n\n"
        "    new-instance v14, Locw;\n\n"
        "    const-string v15, \"TOMTE_LUT_INTENSITY\"\n\n"
        "    const/16 v0, 0xe\n\n"
        "    invoke-direct {v14, v15, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V\n\n"
        "    sput-object v14, Locw;->p:Locw;\n\n"
        "    move-object/from16 v0, v16\n\n"
        "    filled-new-array/range {v0 .. v14}, [Locw;\n\n"
        "    move-result-object v0\n\n"
        "    const/16 v1, 0x12\n\n"
        "    new-array v1, v1, [Locw;\n\n"
        "    const/4 v2, 0x0\n\n"
        "    const/16 v3, 0xf\n\n"
        "    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V\n\n"
        "    new-instance v0, Locw;\n\n"
        "    const-string v2, \"TOMTE_LUT_WARM_GLOW\"\n\n"
        "    const/16 v3, 0xf\n\n"
        "    invoke-direct {v0, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V\n\n"
        "    sput-object v0, Locw;->q:Locw;\n\n"
        "    aput-object v0, v1, v3\n\n"
        "    new-instance v0, Locw;\n\n"
        "    const-string v2, \"TOMTE_LUT_SOFT_FADE\"\n\n"
        "    const/16 v3, 0x10\n\n"
        "    invoke-direct {v0, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V\n\n"
        "    sput-object v0, Locw;->r:Locw;\n\n"
        "    aput-object v0, v1, v3\n\n"
        "    new-instance v0, Locw;\n\n"
        "    const-string v2, \"TOMTE_LUT_EDGE_SHADING\"\n\n"
        "    const/16 v3, 0x11\n\n"
        "    invoke-direct {v0, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V\n\n"
        "    sput-object v0, Locw;->s:Locw;\n\n"
        "    aput-object v0, v1, v3\n\n"
        "    sput-object v1, Locw;->o:[Locw;",
        ".method static constructor <clinit>()V",
    )

    ocx_path = decoded / "smali/ocx.smali"
    replace_once(
        ocx_path,
        ".field public static final enum A:Locx;\n\n.field private static final synthetic C:[Locx;",
        ".field public static final enum A:Locx;\n\n"
        ".field private static final synthetic C:[Locx;\n\n"
        ".field public static final enum D:Locx;\n\n"
        ".field public static final enum E:Locx;\n\n"
        ".field public static final enum F:Locx;\n\n"
        ".field public static final enum G:Locx;",
    )
    replace_once(
        ocx_path,
        "    .locals 29\n\n    new-instance v1, Locx;",
        "    .locals 31\n\n    new-instance v1, Locx;",
        ".method static constructor <clinit>()V",
    )
    replace_once(
        ocx_path,
        "    move-object/from16 v26, v28\n\n"
        "    filled-new-array/range {v1 .. v27}, [Locx;\n\n"
        "    move-result-object v0\n\n"
        "    sput-object v0, Locx;->C:[Locx;",
        "    move-object/from16 v26, v28\n\n"
        "    move-object/from16 v29, v2\n\n"
        "    move-object/from16 v30, v3\n\n"
        "    new-instance v0, Locx;\n\n"
        "    const-string v2, \"TOMTE_LUT_INTENSITY\"\n\n"
        "    const/16 v3, 0x1b\n\n"
        "    invoke-direct {v0, v2, v3, v3}, Locx;-><init>(Ljava/lang/String;II)V\n\n"
        "    sput-object v0, Locx;->D:Locx;\n\n"
        "    move-object/from16 v28, v0\n\n"
        "    move-object/from16 v2, v29\n\n"
        "    move-object/from16 v3, v30\n\n"
        "    filled-new-array/range {v1 .. v28}, [Locx;\n\n"
        "    move-result-object v0\n\n"
        "    const/16 v1, 0x1f\n\n"
        "    new-array v1, v1, [Locx;\n\n"
        "    const/4 v2, 0x0\n\n"
        "    const/16 v3, 0x1c\n\n"
        "    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V\n\n"
        "    new-instance v0, Locx;\n\n"
        "    const-string v2, \"TOMTE_LUT_WARM_GLOW\"\n\n"
        "    const/16 v3, 0x1c\n\n"
        "    invoke-direct {v0, v2, v3, v3}, Locx;-><init>(Ljava/lang/String;II)V\n\n"
        "    sput-object v0, Locx;->E:Locx;\n\n"
        "    aput-object v0, v1, v3\n\n"
        "    new-instance v0, Locx;\n\n"
        "    const-string v2, \"TOMTE_LUT_SOFT_FADE\"\n\n"
        "    const/16 v3, 0x1d\n\n"
        "    invoke-direct {v0, v2, v3, v3}, Locx;-><init>(Ljava/lang/String;II)V\n\n"
        "    sput-object v0, Locx;->F:Locx;\n\n"
        "    aput-object v0, v1, v3\n\n"
        "    new-instance v0, Locx;\n\n"
        "    const-string v2, \"TOMTE_LUT_EDGE_SHADING\"\n\n"
        "    const/16 v3, 0x1e\n\n"
        "    invoke-direct {v0, v2, v3, v3}, Locx;-><init>(Ljava/lang/String;II)V\n\n"
        "    sput-object v0, Locx;->G:Locx;\n\n"
        "    aput-object v0, v1, v3\n\n"
        "    sput-object v1, Locx;->C:[Locx;",
        ".method static constructor <clinit>()V",
    )

    qxw_path = decoded / "smali_classes2/qxw.smali"
    polish_entries = ""
    for arr_idx, kind, enum_x, enum_w, icon_hex, cont_hex in (
        ("0x1", "0x0", "E", "q", "0x7f0802bc", "0x7f0a0672"),
        ("0x2", "0x1", "F", "r", "0x7f0802ba", "0x7f0a0674"),
        ("0x3", "0x2", "G", "s", "0x7f0802b6", "0x7f0a0676"),
    ):
        polish_entries += (
            "\n\n    invoke-static {}, Locy;->a()Locv;\n\n"
            "    move-result-object v0\n\n"
            f"    sget-object v1, Locx;->{enum_x}:Locx;\n\n"
            "    invoke-virtual {v0, v1}, Locv;->h(Locx;)V\n\n"
            f"    sget-object v1, Locw;->{enum_w}:Locw;\n\n"
            "    invoke-virtual {v0, v1}, Locv;->g(Locw;)V\n\n"
            "    const/4 v1, 0x1\n\n"
            "    invoke-virtual {v0, v1}, Locv;->b(Z)V\n\n"
            f"    const v1, {icon_hex}\n\n"
            "    invoke-virtual {v0, v1}, Locv;->i(I)V\n\n"
            "    const v1, 0x7f130b20\n\n"
            "    invoke-virtual {v0, v1}, Locv;->f(I)V\n\n"
            f"    const v1, {cont_hex}\n\n"
            "    invoke-virtual {v0, v1}, Locv;->c(I)V\n\n"
            "    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;\n\n"
            "    iget-object v3, v10, Lqzm;->j:Luun;\n\n"
            "    iget-object v4, v10, Lqzm;->h:Lrtd;\n\n"
            "    iget-object v5, v10, Lqzm;->i:Lrrw;\n\n"
            "    iget-object v6, v10, Lqzm;->k:Lqzh;\n\n"
            "    iget-object v7, v10, Lqzm;->l:Lqzd;\n\n"
            f"    const/4 v8, {kind}\n\n"
            "    invoke-direct/range {v2 .. v8}, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;-><init>(Luun;Lrtd;Lrrw;Lqzh;Lqzd;I)V\n\n"
            "    invoke-virtual {v0, v2}, Locv;->d(Locz;)V\n\n"
            "    invoke-virtual {v0}, Locv;->a()Locy;\n\n"
            "    move-result-object v0\n\n"
            f"    const/4 v1, {arr_idx}\n\n"
            "    aput-object v0, v11, v1"
        )
    replace_once(
        qxw_path,
        "    invoke-virtual {v0}, Locv;->a()Locy;\n\n"
        "    move-result-object v21\n\n"
        "    invoke-static/range {v12 .. v21}, Lyuu;->u(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyuu;",
        "    invoke-virtual {v0}, Locv;->a()Locy;\n\n"
        "    move-result-object v21\n\n"
        "    invoke-static {}, Locy;->a()Locv;\n\n"
        "    move-result-object v0\n\n"
        "    sget-object v3, Locx;->D:Locx;\n\n"
        "    invoke-virtual {v0, v3}, Locv;->h(Locx;)V\n\n"
        "    sget-object v3, Locw;->p:Locw;\n\n"
        "    invoke-virtual {v0, v3}, Locv;->g(Locw;)V\n\n"
        "    const/4 v3, 0x1\n\n"
        "    invoke-virtual {v0, v3}, Locv;->b(Z)V\n\n"
        "    const v3, 0x7f08037f\n\n"
        "    invoke-virtual {v0, v3}, Locv;->i(I)V\n\n"
        "    const v1, 0x7f130b20\n\n"
        "    invoke-virtual {v0, v1}, Locv;->f(I)V\n\n"
        "    const v2, 0x7f0a0670\n\n"
        "    invoke-virtual {v0, v2}, Locv;->c(I)V\n\n"
        "    new-instance v3, Lcom/google/android/patch/cameralooks/TomteLutIntensityControl;\n\n"
        "    iget-object v4, v10, Lqzm;->j:Luun;\n\n"
        "    iget-object v5, v10, Lqzm;->h:Lrtd;\n\n"
        "    iget-object v6, v10, Lqzm;->i:Lrrw;\n\n"
        "    iget-object v7, v10, Lqzm;->k:Lqzh;\n\n"
        "    iget-object v8, v10, Lqzm;->l:Lqzd;\n\n"
        "    invoke-direct/range {v3 .. v8}, Lcom/google/android/patch/cameralooks/TomteLutIntensityControl;-><init>(Luun;Lrtd;Lrrw;Lqzh;Lqzd;)V\n\n"
        "    invoke-virtual {v0, v3}, Locv;->d(Locz;)V\n\n"
        "    invoke-virtual {v0}, Locv;->a()Locy;\n\n"
        "    move-result-object v0\n\n"
        "    const/16 v1, 0xe\n\n"
        "    new-array v1, v1, [Ljava/lang/Object;\n\n"
        "    const/4 v2, 0x0\n\n"
        "    aput-object v0, v1, v2\n\n"
        "    const/4 v2, 0x4\n\n"
        "    aput-object v12, v1, v2\n\n"
        "    const/4 v2, 0x5\n\n"
        "    aput-object v13, v1, v2\n\n"
        "    const/4 v2, 0x6\n\n"
        "    aput-object v14, v1, v2\n\n"
        "    const/4 v2, 0x7\n\n"
        "    aput-object v15, v1, v2\n\n"
        "    const/16 v2, 0x8\n\n"
        "    aput-object v16, v1, v2\n\n"
        "    const/16 v2, 0x9\n\n"
        "    aput-object v17, v1, v2\n\n"
        "    const/16 v2, 0xa\n\n"
        "    aput-object v18, v1, v2\n\n"
        "    const/16 v2, 0xb\n\n"
        "    aput-object v19, v1, v2\n\n"
        "    const/16 v2, 0xc\n\n"
        "    aput-object v20, v1, v2\n\n"
        "    const/16 v2, 0xd\n\n"
        "    aput-object v21, v1, v2\n\n"
        "    move-object v11, v1" + polish_entries + "\n\n"
        "    invoke-static {v11}, Lyuu;->k([Ljava/lang/Object;)Lyuu;",
    )

    ocq_path = decoded / "smali/ocq.smali"
    replace_once(
        ocq_path,
        "    sget-object v0, Locw;->m:Locw;\n\n"
        "    if-eq p0, v0, :cond_0\n\n"
        "    const/4 p0, 0x0",
        "    sget-object v0, Locw;->m:Locw;\n\n"
        "    if-eq p0, v0, :cond_0\n\n"
        "    sget-object v0, Locw;->p:Locw;\n\n"
        "    if-eq p0, v0, :cond_0\n\n"
        "    sget-object v0, Locw;->q:Locw;\n\n"
        "    if-eq p0, v0, :cond_0\n\n"
        "    sget-object v0, Locw;->r:Locw;\n\n"
        "    if-eq p0, v0, :cond_0\n\n"
        "    sget-object v0, Locw;->s:Locw;\n\n"
        "    if-eq p0, v0, :cond_0\n\n"
        "    const/4 p0, 0x0",
        ".method public static final I(Locw;)Z",
    )
    replace_once(
        ocq_path,
        "    const v3, 0x7f0d00a6\n\n    invoke-virtual {v1, v3, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;",
        "    const v3, 0x7f0d00a6\n\n    invoke-virtual {v1, v3, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;\n\n"
        "    const v3, 0x7f0d0280\n\n"
        "    invoke-virtual {v1, v3, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;\n\n"
        f"    invoke-static {{v1, v2}}, {HELPER}->inflatePolishSliderContainers(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)V",
    )
    replace_once(
        ocq_path,
        "    sget-object v3, Locw;->k:Locw;\n\n"
        "    invoke-virtual {p0, v3, v2}, Locq;->s(Locw;Z)V\n\n"
        "    sget-object v2, Locw;->l:Locw;\n\n"
        "    invoke-virtual {p0, v2, v1}, Locq;->s(Locw;Z)V",
        "    move-object v4, v3\n\n"
        "    check-cast v4, Lqym;\n\n"
        f"    invoke-static {{v4}}, {HELPER}->isCustomLook(Lqym;)Z\n\n"
        "    move-result v4\n\n"
        "    sget-object v5, Locw;->p:Locw;\n\n"
        "    invoke-virtual {p0, v5, v4}, Locq;->s(Locw;Z)V\n\n"
        "    sget-object v5, Locw;->q:Locw;\n\n"
        "    invoke-virtual {p0, v5, v4}, Locq;->s(Locw;Z)V\n\n"
        "    sget-object v5, Locw;->r:Locw;\n\n"
        "    invoke-virtual {p0, v5, v4}, Locq;->s(Locw;Z)V\n\n"
        "    sget-object v5, Locw;->s:Locw;\n\n"
        "    invoke-virtual {p0, v5, v4}, Locq;->s(Locw;Z)V\n\n"
        "    sget-object v3, Locw;->k:Locw;\n\n"
        "    invoke-virtual {p0, v3, v2}, Locq;->s(Locw;Z)V\n\n"
        "    sget-object v2, Locw;->l:Locw;\n\n"
        "    invoke-virtual {p0, v2, v1}, Locq;->s(Locw;Z)V",
    )
    replace_once(
        ocq_path,
        "    sget-object v0, Locw;->n:Locw;\n\n"
        "    invoke-virtual {p0, v0, v1}, Locq;->s(Locw;Z)V\n"
        "    :try_end_2",
        "    sget-object v0, Locw;->n:Locw;\n\n"
        "    invoke-virtual {p0, v0, v1}, Locq;->s(Locw;Z)V\n\n"
        "    sget-object v0, Locw;->p:Locw;\n\n"
        "    invoke-virtual {p0, v0, v1}, Locq;->s(Locw;Z)V\n\n"
        "    sget-object v0, Locw;->q:Locw;\n\n"
        "    invoke-virtual {p0, v0, v1}, Locq;->s(Locw;Z)V\n\n"
        "    sget-object v0, Locw;->r:Locw;\n\n"
        "    invoke-virtual {p0, v0, v1}, Locq;->s(Locw;Z)V\n\n"
        "    sget-object v0, Locw;->s:Locw;\n\n"
        "    invoke-virtual {p0, v0, v1}, Locq;->s(Locw;Z)V\n"
        "    :try_end_2",
    )
    replace_once(
        ocq_path,
        "    iget-object v0, p0, Locq;->b:Luvs;\n\n"
        "    invoke-interface {v0}, Luvs;->d()Ljava/lang/Object;\n\n"
        "    move-result-object v0\n\n"
        "    check-cast v0, Ltfc;\n\n"
        "    invoke-virtual {v0}, Ltfc;->f()Z\n\n"
        "    move-result v0\n\n"
        "    const/4 v1, 0x0\n\n"
        "    if-eqz v0, :cond_2",
        "    iget-object v0, p0, Locq;->b:Luvs;\n\n"
        "    invoke-interface {v0}, Luvs;->d()Ljava/lang/Object;\n\n"
        "    move-result-object v0\n\n"
        "    check-cast v0, Ltfc;\n\n"
        "    sget-object v1, Ltfc;->q:Ltfc;\n\n"
        "    if-eq v0, v1, :cond_pano_looks_off\n\n"
        "    invoke-virtual {v0}, Ltfc;->f()Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_pano_looks_off\n\n"
        "    const/4 v1, 0x0\n\n"
        "    goto :goto_looks_enabled\n\n"
        "    :cond_pano_looks_off\n"
        "    const/4 v1, 0x0\n\n"
        "    goto :cond_2\n\n"
        "    :goto_looks_enabled",
    )

    mse_path = decoded / "smali/mse.smali"
    replace_once(
        mse_path,
        "    :pswitch_1\n"
        "    check-cast p1, Lqym;\n\n"
        "    sget-object v0, Lqxz;->a:Lqxz;",
        "    :pswitch_1\n"
        "    check-cast p1, Lqym;\n\n"
        f"    invoke-static {{p1}}, {HELPER}->isCustomLook(Lqym;)Z\n\n"
        "    move-result v3\n\n"
        "    sget-object v0, Lqxz;->a:Lqxz;",
    )
    replace_once(
        mse_path,
        "    :cond_0\n"
        "    iget-object p0, p0, Lmse;->a:Ljava/lang/Object;\n\n"
        "    sget-object p1, Locw;->l:Locw;\n\n"
        "    check-cast p0, Locq;\n\n"
        "    invoke-virtual {p0, p1, v1}, Locq;->s(Locw;Z)V",
        "    :cond_0\n"
        "    iget-object p0, p0, Lmse;->a:Ljava/lang/Object;\n\n"
        "    check-cast p0, Locq;\n\n"
        "    iget-object v0, p0, Locq;->b:Luvs;\n\n"
        "    invoke-interface {v0}, Luvs;->d()Ljava/lang/Object;\n\n"
        "    move-result-object v0\n\n"
        "    sget-object p1, Ltfc;->q:Ltfc;\n\n"
        "    if-ne v0, p1, :cond_not_pano_ps1\n\n"
        "    return-void\n\n"
        "    :cond_not_pano_ps1\n"
        "    sget-object p1, Locw;->l:Locw;\n\n"
        "    invoke-virtual {p0, p1, v1}, Locq;->s(Locw;Z)V",
    )
    replace_once(
        mse_path,
        "    sget-object p1, Locw;->k:Locw;\n\n    invoke-virtual {p0, p1, v2}, Locq;->s(Locw;Z)V",
        "    sget-object p1, Locw;->k:Locw;\n\n    invoke-virtual {p0, p1, v2}, Locq;->s(Locw;Z)V\n\n"
        "    sget-object p1, Locw;->p:Locw;\n\n    invoke-virtual {p0, p1, v3}, Locq;->s(Locw;Z)V\n\n"
        "    sget-object p1, Locw;->q:Locw;\n\n    invoke-virtual {p0, p1, v3}, Locq;->s(Locw;Z)V\n\n"
        "    sget-object p1, Locw;->r:Locw;\n\n    invoke-virtual {p0, p1, v3}, Locq;->s(Locw;Z)V\n\n"
        "    sget-object p1, Locw;->s:Locw;\n\n    invoke-virtual {p0, p1, v3}, Locq;->s(Locw;Z)V",
    )
    replace_once(
        decoded / "smali/oes.smali",
        "    check-cast p0, Ltfc;\n\n    invoke-virtual {p0}, Ltfc;->f()Z",
        "    check-cast p0, Ltfc;\n\n"
        "    sget-object v0, Ltfc;->q:Ltfc;\n\n"
        "    if-eq p0, v0, :cond_0\n\n"
        "    invoke-virtual {p0}, Ltfc;->f()Z",
        ".method public final E()Z",
    )
    sjj_path = decoded / "smali/sjj.smali"
    replace_once(
        sjj_path,
        ".method private final s()Z\n    .locals 0\n\n    iget-object p0, p0, Lsjj;->d:Luvs;",
        ".method private final s()Z\n"
        "    .locals 2\n\n"
        "    iget-object v0, p0, Lsjj;->b:Luvs;\n\n"
        "    invoke-interface {v0}, Luvs;->d()Ljava/lang/Object;\n\n"
        "    move-result-object v0\n\n"
        "    sget-object v1, Ltfc;->q:Ltfc;\n\n"
        "    if-eq v0, v1, :cond_0\n\n"
        "    iget-object p0, p0, Lsjj;->d:Luvs;",
    )
    replace_once(
        sjj_path,
        "    if-eqz v5, :cond_7\n\n    iget-object v5, p0, Lsjj;->d:Luvs;",
        "    if-eqz v5, :cond_7\n\n"
        "    sget-object v5, Ltfc;->q:Ltfc;\n\n"
        "    if-eq v1, v5, :cond_7\n\n"
        "    iget-object v5, p0, Lsjj;->d:Luvs;",
    )


def patch_capture(decoded):
    request = decoded / "smali/uhf.smali"
    request_constructor = ".method public constructor <init>(Lpfv;Lreq;Lpmy;Lpmz;)V"
    replace_once(request, "    .locals 0", "    .locals 1", request_constructor)
    entry = "    iput-object p1, p0, Luhf;->b:Ljava/lang/Object;"
    replace_once(request, entry, (
        f"    invoke-static {{p1, p2}}, {HELPER}->captureLookForRequest(Lpfv;Lreq;)[F\n"
        "    move-result-object v0\n"
        "    iput-object v0, p0, Luhf;->patchCaptureLook:[F\n\n" + entry
    ), request_constructor)
    replace_once(request, "# instance fields\n", "# instance fields\n.field public patchCaptureLook:[F\n")
    raw = f"    invoke-static {{v2, v3, v1, v4}}, {GCAM}GcamModuleJNI;->ShotParams_compress_merged_dng_set(J{GCAM}ShotParams;Z)V"
    replace_once(request, raw, (
        f"    invoke-static {{v4}}, {HELPER}->filterCompressDng(Z)Z\n"
        "    move-result v4\n\n" + raw
    ))
    p3_hook = f"    invoke-virtual {{v1, v2}}, {GCAM}ShotParams;->i(Laaem;)V"
    replace_once(request, p3_hook, (
        p3_hook + "\n\n"
        "    iget-object v3, p0, Luhf;->patchCaptureLook:[F\n\n"
        f"    invoke-static {{v3, v2}}, {HELPER}->setCaptureColorSpace([FLaaem;)V"
    ))

    metadata = decoded / "smali_classes3/com/google/googlex/gcam/ShotMetadata.smali"
    replace_once(metadata, "    return-void", (
        f"    iget-object v0, p1, {METADATA}->patchCaptureLook:[F\n"
        f"    iput-object v0, p0, {METADATA}->patchCaptureLook:[F\n\n"
        "    return-void"
    ), f".method public constructor <init>({METADATA})V")
    replace_once(metadata, "# instance fields\n", "# instance fields\n.field public patchCaptureLook:[F\n")
    collector = decoded / "smali_classes2/mzb.smali"
    replace_once(collector, "    iget v0, p0, Lmzb;->$cid:I", (
        "    iget-object v0, p0, Lmzb;->a:Lmzd;\n"
        "    iget-object v0, v0, Lmzd;->G:Luhf;\n"
        f"    invoke-static {{p4, v0}}, {HELPER}->attachCaptureLook({METADATA}Luhf;)V\n\n"
        "    iget v0, p0, Lmzb;->$cid:I"
    ), f".method public final a(IJ{METADATA}Laaeo;)V")

    encoder = decoded / "smali/mxu.smali"
    replace_once(encoder, "    sget-object v0, Laaeb;->b:Laaeb;", (
        f"    invoke-static/range {{p3 .. p4}}, {HELPER}->attachCaptureLook({METADATA}Luhf;)V\n\n"
        "    sget-object v0, Laaeb;->b:Laaeb;"
    ), f".method public final c({GCAM}InterleavedImageU8;{GCAM}YuvImage;{METADATA}Luhf;)")
    for anchor, scratch, finish, view in (
        ("    invoke-static/range {v8 .. v16}, " + GCAM + "imageio/JpgHelper;->encodeRgbToJpegAsByteArrayImpl(JJIFFFI)[B",
         "v1", "Rgb", GCAM + "InterleavedReadViewU8;"),
        ("    invoke-static/range {v0 .. v6}, " + GCAM + "imageio/JpgHelper;->b("
         + GCAM + "YuvReadView;" + GCAM + "JpgEncodeOptions;Laaeb;FFFI)Lymt;",
         "v8", "Yuv", GCAM + "YuvReadView;"),
    ):
        replace_once(encoder, anchor, (
            f"    move-object/from16 {scratch}, p2\n"
            f"    invoke-static {{v0, {scratch}}}, {HELPER}->processJpeg{finish}Capture({view}{METADATA})V\n\n" + anchor
        ), f".method public final b(Lmxt;{METADATA}")
    replace_once(
        encoder,
        f".method public final e(Lcom/google/android/libraries/camera/exif/ExifInterface;{METADATA}Luhf;Ljava/lang/String;Lmxs;)V\n    .locals 6\n\n    iget-object v0, p0, Lmxu;->e:Lvbr;",
        f".method public final e(Lcom/google/android/libraries/camera/exif/ExifInterface;{METADATA}Luhf;Ljava/lang/String;Lmxs;)V\n    .locals 7\n\n"
        f"    invoke-static {{p2, p3}}, {HELPER}->resolveCaptureLookTag({METADATA}Luhf;)Ljava/lang/String;\n\n"
        "    move-result-object v6\n\n"
        "    iget-object v0, p0, Lmxu;->e:Lvbr;",
    )
    replace_once(
        encoder,
        "    invoke-virtual {p0, p1}, Lpqw;->C(Lcom/google/android/libraries/camera/exif/ExifInterface;)V\n\n    return-void",
        "    invoke-virtual {p0, p1}, Lpqw;->C(Lcom/google/android/libraries/camera/exif/ExifInterface;)V\n\n"
        f"    invoke-static {{p1, v6}}, {HELPER}->applyLookTagToExif(Lcom/google/android/libraries/camera/exif/ExifInterface;Ljava/lang/String;)V\n\n"
        "    return-void",
    )
    replace_once(
        decoded / "smali_classes2/mzu.smali",
        "    invoke-virtual {v4, v13}, Lpqw;->C(Lcom/google/android/libraries/camera/exif/ExifInterface;)V\n\n    invoke-static {}, Lj$/util/Optional;->empty()Lj$/util/Optional;",
        "    invoke-virtual {v4, v13}, Lpqw;->C(Lcom/google/android/libraries/camera/exif/ExifInterface;)V\n\n"
        f"    iget-object v4, v3, Lmzw;->j:{METADATA}\n\n"
        "    const/4 v5, 0x0\n\n"
        f"    invoke-static {{v13, v4, v5}}, {HELPER}->applyLookExifTag(Lcom/google/android/libraries/camera/exif/ExifInterface;{METADATA}Luhf;)V\n\n"
        "    iget-object v6, v0, Lpjv;->b:[B\n\n"
        f"    invoke-static {{v13, v6, v4, v5}}, {HELPER}->refreshExifThumbnail(Lcom/google/android/libraries/camera/exif/ExifInterface;[B{METADATA}Luhf;)V\n\n"
        "    invoke-static {}, Lj$/util/Optional;->empty()Lj$/util/Optional;",
    )
    replace_once(
        decoded / "smali/rrw.smali",
        f"    invoke-virtual/range {{v0 .. v5}}, Lmxu;->e(Lcom/google/android/libraries/camera/exif/ExifInterface;{METADATA}Luhf;Ljava/lang/String;Lmxs;)V\n\n"
        "    invoke-virtual {v6}, Lmxt;->b()V",
        f"    invoke-virtual/range {{v0 .. v5}}, Lmxu;->e(Lcom/google/android/libraries/camera/exif/ExifInterface;{METADATA}Luhf;Ljava/lang/String;Lmxs;)V\n\n"
        f"    invoke-static {{v1, v12, v2, v3}}, {HELPER}->refreshExifThumbnail(Lcom/google/android/libraries/camera/exif/ExifInterface;[B{METADATA}Luhf;)V\n\n"
        "    invoke-virtual {v6}, Lmxt;->b()V",
        ".method public final Z(Lmzs;Lmxs;)V",
    )
    replace_once(
        decoded / "smali_classes2/lox.smali",
        f"    invoke-virtual/range {{v18 .. v23}}, Lmxu;->e(Lcom/google/android/libraries/camera/exif/ExifInterface;{METADATA}Luhf;Ljava/lang/String;Lmxs;)V\n\n"
        "    move-object/from16 v12, v19\n\n"
        "    invoke-virtual {v11}, Lmxt;->b()V",
        f"    invoke-virtual/range {{v18 .. v23}}, Lmxu;->e(Lcom/google/android/libraries/camera/exif/ExifInterface;{METADATA}Luhf;Ljava/lang/String;Lmxs;)V\n\n"
        "    move-object/from16 v12, v19\n\n"
        "    move-object/from16 v18, v12\n\n"
        "    move-object/from16 v19, v5\n\n"
        f"    invoke-static/range {{v18 .. v21}}, {HELPER}->refreshExifThumbnail(Lcom/google/android/libraries/camera/exif/ExifInterface;[B{METADATA}Luhf;)V\n\n"
        "    invoke-virtual {v11}, Lmxt;->b()V",
    )
    replace_once(
        decoded / "smali_classes2/pkd.smali",
        "    invoke-virtual {p1, p0}, Lpqw;->C(Lcom/google/android/libraries/camera/exif/ExifInterface;)V\n\n    iget-object p1, v4, Lrdh;->i:Lrsl;",
        "    invoke-virtual {p1, p0}, Lpqw;->C(Lcom/google/android/libraries/camera/exif/ExifInterface;)V\n\n"
        f"    invoke-static {{p0}}, {HELPER}->restoreLookTagToExif(Lcom/google/android/libraries/camera/exif/ExifInterface;)V\n\n"
        "    iget-object p1, v4, Lrdh;->i:Lrsl;",
    )

    yuv = GCAM + "YuvImage;"
    anchor = f"    invoke-static {{v0}}, Laafg;->a({yuv}){GCAM}YuvReadView;"
    replace_once(encoder, anchor, (
        "    move-object/from16 v8, p2\n"
        f"    invoke-static {{v0, v8}}, {HELPER}->gradeCapturedYuv({yuv}{METADATA})V\n\n" + anchor
    ), f".method public final b(Lmxt;{METADATA}")

    async_encoder = decoded / "smali_classes2/mzx.smali"
    replace_once(async_encoder, "    .locals 17", "    .locals 23", ".method public final run()V")
    rgb = GCAM + "InterleavedReadViewU8;"
    write_view = GCAM + "InterleavedWriteViewU8;"
    locked = GCAM + "LockedHardwareBuffer;"
    options = GCAM + "JpgEncodeOptions;"
    anchor = f"    iget-object v0, v0, Lmzw;->j:{METADATA}"
    replace_once(async_encoder, anchor, (
        "    iget-object v13, v0, Lmzw;->h:Lreq;\n\n" + anchor + "\n\n"
        f"    invoke-static {{v0, v13}}, {HELPER}->restoreCaptureLook({METADATA}Lreq;)V"
    ), ".method public final run()V")
    anchor = f"    invoke-static {{v2, v12, v8}}, {GCAM}imageio/JpgHelper;->a({rgb}{options}Laaeb;)Lymt;"
    replace_once(async_encoder, anchor, (
        "    move-object/16 v17, v2\n"
        "    move-object/16 v18, v3\n"
        "    move-object/16 v19, v4\n"
        "    move-object/16 v20, v12\n"
        "    move-object/16 v21, v8\n"
        "    move-object/16 v22, v0\n"
        f"    invoke-static/range {{v17 .. v22}}, {HELPER}->encodeCaptureRgbJpeg({rgb}{write_view}{locked}{options}Laaeb;{METADATA})Lymt;"
    ), ".method public final run()V")

    saver = decoded / "smali/rrw.smali"
    anchor = "    iget-object v3, p1, Lmzs;->u:Luhf;"
    replace_once(saver, anchor, anchor + (
        f"\n\n    iget-object v2, p1, Lmzs;->d:{METADATA}\n"
        f"    invoke-static {{v2, v3}}, {HELPER}->attachCaptureLook({METADATA}Luhf;)V"
    ), ".method public final Z(Lmzs;Lmxs;)V")

    quality = decoded / "smali_classes3/com/google/googlex/gcam/JpgEncodeOptions.smali"
    anchor = "    iput-wide v0, p0, Lcom/google/googlex/gcam/JpgEncodeOptions;->a:J\n\n    return-void"
    replace_once(quality, anchor, anchor.replace(
        "    return-void",
        f"    invoke-static {{}}, {HELPER}->getJpegQuality()I\n"
        "    move-result v2\n"
        "    invoke-virtual {p0, v2}, Lcom/google/googlex/gcam/JpgEncodeOptions;->b(I)V\n\n"
        "    return-void",
    ))
    request_quality = decoded / "smali/pdw.smali"
    anchor = "Landroid/hardware/camera2/CaptureRequest;->JPEG_QUALITY:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
    replace_once(request_quality, anchor + "    const/16 v0, 0x5f",
                 anchor + f"    invoke-static {{}}, {HELPER}->getJpegQuality()I\n    move-result v0")
    nr_anchor = "Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
    replace_once(request_quality, nr_anchor + "    const/4 v0, 0x1",
                 nr_anchor + "    const/4 v0, 0x1\n\n"
                 f"    invoke-static {{v0}}, {HELPER}->filterPhotoNoiseReductionMode(I)I\n    move-result v0")

    camera2_base = decoded / "smali/oml.smali"
    replace_once(camera2_base,
                 "    sget-object v7, Ltrx;->a:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
                 "    if-eqz v7, :cond_c\n\n"
                 "    sget-object v8, Landroid/hardware/camera2/CaptureRequest;->EDGE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
                 "    new-instance v9, Lvex;\n\n"
                 "    invoke-direct {v9, v8, v3}, Lvex;-><init>(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V\n\n"
                 "    sget-object v8, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
                 "    new-instance v10, Lvex;\n\n"
                 "    invoke-direct {v10, v8, v3}, Lvex;-><init>(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V",
                 "    sget-object v7, Ltrx;->a:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
                 "    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I\n    move-result v11\n"
                 f"    invoke-static {{v11}}, {HELPER}->filterPhotoEdgeMode(I)I\n    move-result v11\n"
                 "    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n    move-result-object v11\n"
                 "    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I\n    move-result v13\n"
                 f"    invoke-static {{v13}}, {HELPER}->filterPhotoNoiseReductionMode(I)I\n    move-result v13\n"
                 "    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n    move-result-object v13\n\n"
                 "    if-eqz v7, :cond_c\n\n"
                 "    sget-object v8, Landroid/hardware/camera2/CaptureRequest;->EDGE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
                 "    new-instance v9, Lvex;\n\n"
                 "    invoke-direct {v9, v8, v11}, Lvex;-><init>(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V\n\n"
                 "    sget-object v8, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
                 "    new-instance v10, Lvex;\n\n"
                 "    invoke-direct {v10, v8, v13}, Lvex;-><init>(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V")
    replace_once(camera2_base,
                 "    :cond_c\n"
                 "    sget-object v7, Landroid/hardware/camera2/CaptureRequest;->EDGE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
                 "    new-instance v8, Lvex;\n\n"
                 "    invoke-direct {v8, v7, v3}, Lvex;-><init>(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V\n\n"
                 "    sget-object v7, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
                 "    new-instance v9, Lvex;\n\n"
                 "    invoke-direct {v9, v7, v3}, Lvex;-><init>(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V",
                 "    :cond_c\n"
                 "    sget-object v7, Landroid/hardware/camera2/CaptureRequest;->EDGE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
                 "    new-instance v8, Lvex;\n\n"
                 "    invoke-direct {v8, v7, v11}, Lvex;-><init>(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V\n\n"
                 "    sget-object v7, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
                 "    new-instance v9, Lvex;\n\n"
                 "    invoke-direct {v9, v7, v13}, Lvex;-><init>(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V")

    camera2_njo = decoded / "smali_classes2/njo.smali"
    replace_once(camera2_njo,
                 "    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
                 "    const/4 v8, 0x2\n\n"
                 "    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
                 "    move-result-object v13",
                 "    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
                 "    const/4 v8, 0x2\n\n"
                 f"    invoke-static {{v8}}, {HELPER}->filterPhotoNoiseReductionMode(I)I\n    move-result v14\n"
                 "    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
                 "    move-result-object v13")
    replace_once(camera2_njo,
                 "    if-ne v7, v8, :cond_5\n\n"
                 "    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->EDGE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
                 "    new-instance v7, Lvex;",
                 "    if-ne v7, v8, :cond_5\n\n"
                 "    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->EDGE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
                 f"    invoke-static {{v8}}, {HELPER}->filterPhotoEdgeMode(I)I\n    move-result v7\n"
                 "    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n    move-result-object v13\n\n"
                 "    new-instance v7, Lvex;")

    activity = decoded / "smali/com/google/android/apps/camera/activity/main/CameraActivity.smali"
    anchor = "    invoke-super {p0}, Lihv;->onResume()V"
    replace_once(
        activity, anchor,
        anchor + f"\n\n    invoke-static {{p0}}, {HELPER}->applyDisplayBrightness(Landroid/app/Activity;)V"
        f"\n\n    invoke-static {{}}, {HELPER}->refreshLooksIfDirty()V",
        ".method protected final onResume()V",
    )
    parameters = decoded / "smali/mwt.smali"
    look_model = "    check-cast v9, Lqym;\n\n    iget v10, v9, Lqym;->d:I"
    replace_once(
        parameters,
        look_model,
        "    check-cast v9, Lqym;\n\n"
        "    iget-object v12, v2, Lmzd;->G:Luhf;\n"
        f"    invoke-static {{v9, v12}}, {HELPER}->captureLookModel(Lqym;Luhf;)Lqym;\n\n"
        "    move-result-object v9\n\n"
        "    iget v10, v9, Lqym;->d:I",
        ".method public final q(Lmzd;",
    )
    anchor = "    invoke-virtual {v12, v9}, Lcom/google/googlex/gcam/TomteMetadata;->e(I)V"
    replace_once(parameters, anchor, (
        "    iget-object v13, v2, Lmzd;->G:Luhf;\n"
        f"    invoke-static {{v9, v13}}, {HELPER}->captureLookTypeForNative(ILuhf;)I\n"
        "    move-result v9\n\n" + anchor
    ), ".method public final q(Lmzd;")
    for kind, register in enumerate(("v10", "v11", "v8")):
        anchor = f"    invoke-static {{{register}}}, Lmwt;->S([F){GCAM}FloatVector;"
        replace_once(parameters, anchor, (
            f"    const/4 v12, {kind}\n"
            f"    invoke-static {{{register}, v13, v12}}, {HELPER}->captureVectorForNative([FLuhf;I)[F\n"
            f"    move-result-object {register}\n\n" + anchor
        ), ".method public final q(Lmzd;")
    anchor = "    invoke-interface/range {p6 .. p6}, Lvkn;->m()Lvky;\n\n    move-result-object v15"
    replace_once(parameters, anchor, anchor + f"\n\n    invoke-static {{v15}}, {HELPER}->setFacing(Lvky;)V")
    anchor = f"    invoke-virtual {{v8}}, Lmtm;->a(){GCAM}BuildPayloadBurstSpecOptions;\n\n    move-result-object v6"
    replace_once(parameters, anchor, anchor + (
        f"\n\n    invoke-static {{v6, v8}}, {HELPER}->shortenFrontPhotoBurst({GCAM}BuildPayloadBurstSpecOptions;Lmtm;)V"
    ))
    anchor = "    move-result-object v8\n\n    move v9, v7"
    replace_once(parameters, anchor, (
        "    move-result-object v8\n\n"
        "    move-object/from16 v9, p3\n\n"
        f"    invoke-static {{v8, v9}}, {HELPER}->applyPhotoNoiseReduction({GCAM}ShotParams;Luhf;)V\n\n"
        "    move v9, v7"
    ), ".method private final U(Lvkq;Lrfe;Luhf;")
    replace_once(parameters, "    move-result-object v8\n\n    move-object v7, v1\n\n    move v9, v5", (
        "    move-result-object v8\n\n"
        "    move-object v7, v1\n\n"
        "    move v9, v5\n\n"
        "    move-object/from16 v2, p4\n\n"
        f"    invoke-static {{v8, v2}}, {HELPER}->applyPhotoNoiseReduction({GCAM}ShotParams;Luhf;)V"
    ), ".method public final F(Lvkq;Lvpi;Lvpd;Luhf;")
    shot_type = f"    invoke-static {{v6, v7, v8, v15}}, {GCAM}GcamModuleJNI;->ShotParams_tomte_type_set(J{GCAM}ShotParams;I)V"
    replace_once(parameters, shot_type, (
        f"    invoke-static {{v15}}, {HELPER}->getShotParamsTomteType(I)I\n"
        "    move-result v15\n\n" + shot_type
    ), ".method final K(FILppg;")
    replace_once(parameters, (
        "    invoke-virtual/range {v1 .. v24}, Lmwt;->K(FILppg;IZZZLymt;ZZLvpd;Lvkq;JFLnbv;ZZZLnfm;FZLymt;)Lcom/google/googlex/gcam/ShotParams;\n\n"
        "    move-result-object v0"
    ), (
        "    invoke-virtual/range {v1 .. v24}, Lmwt;->K(FILppg;IZZZLymt;ZZLvpd;Lvkq;JFLnbv;ZZZLnfm;FZLymt;)Lcom/google/googlex/gcam/ShotParams;\n\n"
        "    move-result-object v0\n\n"
        "    const/4 v2, 0x0\n\n"
        f"    invoke-static {{v0, v2}}, {HELPER}->applyPhotoNoiseReduction({GCAM}ShotParams;Luhf;)V"
    ), ".method public final m(Lvkq;Lvpd;ILnfm;ZZLymt;)")
    nr_map = decoded / "smali_classes2/owm.smali"
    replace_once(nr_map, (
        "    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
        "    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;"
    ), (
        "    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;\n\n"
        f"    invoke-static {{v1}}, {HELPER}->filterPhotoNoiseReductionMode(I)I\n\n"
        "    move-result v1\n\n"
        "    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;"
    ), ".method public final apply(Ljava/lang/Object;)Ljava/lang/Object;")


def patch_quick_access(decoded):
    controller = decoded / "smali_classes2/qul.smali"
    # Keep the existing slot usable in sessions that fall back to Camera2 AE.
    anchor = "    invoke-static {p0}, Locx;->a(I)Locx;\n\n    move-result-object p0"
    replace_once(controller, anchor, """    invoke-static {p0}, Locx;->a(I)Locx;

    move-result-object p1

    sget-object p0, Locx;->h:Locx;

    if-ne p1, p0, :selected_control

    iget-object p0, v0, Lqul;->c:Luwc;

    invoke-interface {p0}, Luwc;->d()Ljava/lang/Object;

    move-result-object p0

    sget-object p1, Llvx;->a:Llvx;

    if-ne p0, p1, :paired_exposure

    sget-object p0, Locx;->m:Locx;

    goto :goto_0

    :paired_exposure
    sget-object p1, Locx;->h:Locx;

    :selected_control
    move-object p0, p1""", ".method private final j(Lrhe;)Locx;")
    replace_once(controller, "    .locals 0\n\n    iget-object p0, p0, Lqul;->D:Lrgt;", (
        "    .locals 1\n\n"
        "    move-object v0, p0\n\n"
        "    iget-object p0, p0, Lqul;->D:Lrgt;"
    ), ".method private final j(Lrhe;)Locx;")

    # Before Quick access settings have populated the slots, use the native
    # viewfinder defaults and select the paired controls for this build.
    anchor = "    if-eqz v0, :cond_3\n\n    const/4 v0, 0x2\n\n    new-array v2, v0, [Locx;"
    replace_once(controller, anchor, (
        "    if-eqz v0, :cond_3\n\n"
        "    iget-object v0, p0, Lqul;->D:Lrgt;\n\n"
        "    sget-object v2, Lrgo;->bF:Lrhc;\n\n"
        "    invoke-virtual {v0, v2}, Lrgt;->b(Lrgl;)Ljava/lang/Object;\n\n"
        "    move-result-object v0\n\n"
        "    check-cast v0, Ljava/lang/Boolean;\n\n"
        "    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z\n\n"
        "    move-result v0\n\n" + anchor
    ), ".method public final g(J)V")
    for previous, paired in (("j", "h"), ("i", "b")):
        replace_once(controller, f"    sget-object v2, Locx;->{previous}:Locx;",
                     f"    sget-object v2, Locx;->{paired}:Locx;", ".method static constructor <clinit>()V")

    prefs = decoded / "smali/rgt.smali"
    anchor = "    iput-object p2, p0, Lrgt;->a:Landroid/content/SharedPreferences;"
    replace_once(prefs, anchor, anchor + "\n\n"
        "    invoke-static {p1, p2}, Lrgt;->migrateQuickAccessExposure(Lksv;Landroid/content/SharedPreferences;)V",
        ".method public constructor <init>(Lksv;Landroid/content/SharedPreferences;)V")

    # The prior release stored the single Exposure control as 12. Upgrade
    # its slot to Brightness (7) and place Shadows (1) in the first free slot.
    with prefs.open("a", encoding="utf-8") as smali:
        smali.write("""
.method private static migrateQuickAccessExposure(Lksv;Landroid/content/SharedPreferences;)V
    .locals 11

    sget-object v0, Lkqx;->ad:Lkqi;
    invoke-virtual {p0, v0}, Lksv;->n(Lkqi;)Z
    move-result v0
    if-eqz v0, :done

    const-string v0, "pref_quick_access_slot_right_2_id"
    const-string v1, "pref_quick_access_slot_right_1_id"
    const-string v2, "pref_quick_access_slot_left_2_id"
    const-string v3, "pref_quick_access_slot_left_1_id"
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;
    move-result-object v0

    const/4 v1, 0x0
    const/4 v2, 0x0
    const/4 v3, 0x0
    const/4 v4, 0x0
    const-string v5, "-1"
    const-string v6, "1"
    const-string v7, "12"

    :slot
    array-length v8, v0
    if-ge v1, v8, :slots_read

    aget-object v8, v0, v1
    invoke-interface {p1, v8, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-eqz v10, :check_shadow

    if-nez v2, :write_brightness
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v2

    :write_brightness
    const-string v9, "7"
    invoke-interface {v2, v8, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    goto :next_slot

    :check_shadow
    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-eqz v10, :check_free_slot

    const/4 v4, 0x1
    goto :next_slot

    :check_free_slot
    if-nez v3, :next_slot
    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-eqz v10, :next_slot
    move-object v3, v8

    :next_slot
    add-int/lit8 v1, v1, 0x1
    goto :slot

    :slots_read
    if-eqz v2, :done
    if-eqz v3, :save
    if-nez v4, :save
    invoke-interface {v2, v3, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :save
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :done
    return-void
.end method
""")


def patch_portrait(decoded):
    # Use the existing single-page settings path in Portrait. It hides the
    # tabs, removes the second page and stops horizontal paging.
    settings = decoded / "smali/prv.smali"
    anchor = "    if-eqz v9, :cond_1c\n\n    iget-object v9, v0, Lprv;->v:Lyvx;"
    replace_once(settings, anchor, (
        "    if-eqz v9, :cond_1c\n\n"
        "    sget-object v9, Ltfc;->g:Ltfc;\n\n"
        "    if-eq v7, v9, :cond_19\n\n"
        "    iget-object v9, v0, Lprv;->v:Lyvx;"
    ), ".method public final P(ILpse;)V")

    models = decoded / "smali_classes2/qjf.smali"
    # Port the 1.1.5 software models to 11.3's Portrait asset provider.
    for flag, field, model in (
        ("o", "f", PORTRAIT_DEPTH_MODEL),
        # The monocular pipeline still refines depth after inference and fails
        # with fd=-1 when this asset is missing. Use the bundled CPU model.
        ("p", "g", PORTRAIT_DEPTH_POSTPROCESSOR),
        ("q", "h", PORTRAIT_MATTING_MODEL),
        ("e", "i", PORTRAIT_SEGMENTER),
        ("u", "l", PORTRAIT_HAIR_MODEL),
        ("t", "m", PORTRAIT_HAIR_MODEL),
        ("s", "n", PORTRAIT_HAIR_MODEL),
    ):
        assignment = f"    iput-object p2, p0, Lqjf;->{field}:Ljava/lang/String;"
        replace_once(models, (
            f"    sget-object p2, Lkrv;->{flag}:Lkqi;\n\n"
            "    invoke-virtual {p1, p2}, Lksv;->b(Lkqi;)Ljava/lang/String;\n\n"
            "    move-result-object p2\n\n"
            "    invoke-static {p2}, Lxzh;->aH(Ljava/lang/String;)Ljava/lang/String;\n\n"
            "    move-result-object p2\n\n" + assignment
        ), f'    const-string p2, "{model}"\n\n' + assignment)

    # Always load the software depth model for the rear camera. For the front
    # camera, keep the app's model-loading condition and depth selection.
    processor = decoded / "smali_classes2/qiy.smali"
    # The native Portrait pass creates fresh output metadata. Carry the
    # shutter-time Look into the same JPEG finishers used for normal photos.
    output = f"    iput-object v0, v9, Lqiz;->d:{METADATA}"
    replace_once(processor, output, (
        f"    iget-object v2, v9, Lqiz;->q:{METADATA}\n\n"
        "    if-eqz v2, :store_portrait_metadata\n\n"
        f"    iget-object v2, v2, {METADATA}->patchCaptureLook:[F\n\n"
        f"    iput-object v2, v0, {METADATA}->patchCaptureLook:[F\n\n"
        "    :store_portrait_metadata\n" + output
    ))
    replace_once(processor, (
        "    iget-boolean v7, v15, Lqiq;->J:Z\n"
        "    :try_end_2\n"
        "    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1\n\n"
        "    move/from16 v17, v7\n\n"
        "    iget-object v7, v0, Lqiy;->q:Lphq;\n\n"
        "    if-eqz v17, :cond_2\n\n"
        "    move-object/from16 v17, v7"
    ), (
        "    :try_end_2\n"
        "    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1\n\n"
        "    iget-object v7, v0, Lqiy;->q:Lphq;\n\n"
        "    move-object/from16 v17, v7"
    ))
    replace_once(processor, "    if-ne v7, v8, :cond_3\n\n    iget-object v7, v14, Lqjf;->f:Ljava/lang/String;", (
        "    if-ne v7, v8, :load_software_depth\n\n"
        "    iget-boolean v7, v15, Lqiq;->J:Z\n\n"
        "    if-eqz v7, :cond_3\n\n"
        "    :load_software_depth\n"
        "    iget-object v7, v14, Lqjf;->f:Ljava/lang/String;"
    ))
    replace_once(processor, "    :cond_2\n    move-object/from16 v17, v7\n\n    move-wide/from16 v20, v8\n\n    :cond_3",
                 "    :cond_3")
    request = decoded / "smali_classes2/ngi.smali"
    # The rear request used a TPU-only learned depth fallback when stereo failed.
    # Select the software monocular path before configuring the native processors.
    replace_once(request, "    :goto_7\n    sget-object v3, Lkrv;->R:Lkqi;", (
        "    :goto_7\n"
        "    invoke-virtual/range {v23 .. v23}, Lvkz;->m()Lvky;\n\n"
        "    move-result-object v3\n\n"
        "    sget-object v7, Lvky;->a:Lvky;\n\n"
        "    if-eq v3, v7, :configure_depth_backend\n\n"
        "    sget-object v3, Laadq;->e:Laadq;\n\n"
        f"    invoke-virtual {{v11, v3}}, {GCAM}PortraitRequest;->d(Laadq;)V\n\n"
        "    :configure_depth_backend\n"
        "    sget-object v3, Lkrv;->R:Lkqi;"
    ))
    patch_front_portrait_depth_backend(request)
    patch_telephoto_portrait_processing(request)


def patch_telephoto_portrait_processing(request):
    edge_cleanup = (
        f"    invoke-static {{v2, v3, v11, v0}}, {GCAM}GcamModuleJNI;"
        f"->PortraitRequest_enable_edge_cleanup_set(J{GCAM}PortraitRequest;Z)V"
    )
    replace_once(request, edge_cleanup, edge_cleanup + (
        "\n\n    move-object/from16 v0, v26\n\n"
        "    iget-object v0, v0, Lqjd;->b:Ljava/lang/String;\n\n"
        f"    invoke-static {{v11, v0}}, Lngi;->tuneTelephotoPortrait({GCAM}PortraitRequest;Ljava/lang/String;)V"
    ))
    with request.open("a", encoding="utf-8") as smali:
        smali.write("\n" + Path(__file__).with_name("telephoto_portrait_processing_113.smali").read_text())


def patch_telephoto_portrait(decoded):
    config = decoded / "smali/qiq.smali"
    field = ".field private static final R:Lzbb;"
    replace_once(config, field, field + "\n.field public static final backportTelephotoPortrait:Z")
    init = "    sput-object v0, Lqiq;->R:Lzbb;"
    replace_once(config, init, init + """

    invoke-static {}, Lqiq;->enableTelephotoPortraitExperiment()Z

    move-result v0

    sput-boolean v0, Lqiq;->backportTelephotoPortrait:Z""", ".method static constructor <clinit>()V")

    experiment = """.method private static enableTelephotoPortraitExperiment()Z
    .locals 2

    const-string v0, "TelephotoPortrait"
    const/4 v1, 0x3
    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v1
    if-eqz v1, :unsupported
    sget-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;
"""
    for device in ("cheetah", "husky", "caiman", "komodo", "blazer", "mustang"):
        experiment += f"""
    const-string v1, "{device}"
    invoke-virtual {{v1, v0}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :enabled
"""
    experiment += """
    :unsupported
    const/4 v0, 0x0
    return v0

    :enabled
    const/4 v0, 0x1
    return v0
.end method
"""
    with config.open("a", encoding="utf-8") as smali:
        smali.write("\n" + experiment)

    # Enable the lens route without making Gcam synthesize Pixel 11 sensor metadata.
    for field, value in (("f", 1), ("i", 0)):
        store = f"    iput-boolean v0, p0, Lqiq;->{field}:Z"
        replace_once(config, store, (
            "    sget-boolean v1, Lqiq;->backportTelephotoPortrait:Z\n\n"
            f"    if-eqz v1, :stock_portrait_{field}\n\n"
            f"    const/4 v0, {value:#x}\n\n"
            f"    :stock_portrait_{field}\n"
            + store
        ))

    # Rear Portrait uses the existing monocular processor. Avoid requesting
    # the additional telephoto phase-detection surface on the backport.
    streams = decoded / "smali/qfh.smali"
    route = "    sget-object v0, Lqjs;->d:Lqjs;\n\n    if-ne v8, v0, :cond_4"
    replace_once(streams, route, route + """

    sget-boolean v0, Lqiq;->backportTelephotoPortrait:Z

    if-nez v0, :cond_6""")

    zoom = decoded / "smali/knd.smali"
    purge = "    :cond_purge_portrait_5x_knd\n"
    replace_once(zoom, purge, purge + """
    sget-boolean v4, Lqiq;->backportTelephotoPortrait:Z

    if-nez v4, :cond_skip_10x_knd

""")


def patch_front_portrait_depth_backend(request):
    # Use OpenCL for front monocular depth on Pixel 8 Pro.
    opencl = (
        f"    iget-wide v7, v11, {GCAM}PortraitRequest;->a:J\n\n"
        f"    invoke-static {{v7, v8, v11, v3}}, {GCAM}GcamModuleJNI;"
        f"->PortraitRequest_use_opencl_depth_set(J{GCAM}PortraitRequest;Z)V"
    )
    replace_once(request, opencl, (
        "    invoke-virtual/range {v23 .. v23}, Lvkz;->m()Lvky;\n\n"
        "    move-result-object v7\n\n"
        "    sget-object v8, Lvky;->a:Lvky;\n\n"
        "    if-ne v7, v8, :apply_portrait_opencl\n\n"
        "    sget-object v7, Landroid/os/Build;->DEVICE:Ljava/lang/String;\n\n"
        '    const-string v8, "husky"\n\n'
        "    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v7\n\n"
        "    if-eqz v7, :apply_portrait_opencl\n\n"
        "    const/4 v3, 0x1\n\n"
        "    :apply_portrait_opencl\n" + opencl
    ))


def patch_camera_metadata(decoded):
    metadata = decoded / "smali/mvu.smali"
    key_class = "Landroid/hardware/camera2/CameraCharacteristics$Key;"
    # This path registers a Quad Bayer profile. Some camera wrappers omit the
    # maximum-resolution keys even though they can deliver full-size RAW.
    for register, key in (
        ("v1", "SENSOR_INFO_PIXEL_ARRAY_SIZE"),
        ("v5", "SENSOR_INFO_PRE_CORRECTION_ACTIVE_ARRAY_SIZE"),
    ):
        anchor = (
            f"    sget-object {register}, Landroid/hardware/camera2/CameraCharacteristics;->{key}_MAXIMUM_RESOLUTION:{key_class}\n\n"
            f"    invoke-interface {{v0, {register}}}, Lvkn;->p({key_class})Ljava/lang/Object;\n\n"
            f"    move-result-object {register}"
        )
        replace_once(metadata, anchor, {
            "v1": "    invoke-static {v0}, Lmvu;->patchMaxPixelArray(Lvkn;)Landroid/util/Size;\n\n    move-result-object v1",
            "v5": "    invoke-static {v0, v1}, Lmvu;->patchMaxActiveArray(Lvkn;Landroid/util/Size;)Landroid/graphics/Rect;\n\n    move-result-object v5",
        }[register])

    geometry = Path(__file__).with_name("hires_113.smali").read_text(encoding="utf-8")
    with metadata.open("a", encoding="utf-8") as stream:
        stream.write("\n" + geometry)


def patch_video(decoded):
    patch_video_options(decoded)
    mode = decoded / "smali/ssa.smali"
    anchor = "    iput-object p1, p0, Lssa;->f:Ltfc;"
    replace_once(mode, anchor, anchor + (
        "\n\n    invoke-virtual {p1}, Ltfc;->ordinal()I\n"
        "    move-result v0\n"
        f"    invoke-static {{v0}}, {HELPER}->setCurrentMode(I)V"
    ), ".method private final R(Ltfc;)V")
    zoom = decoded / "smali/knc.smali"
    anchor = "    :goto_5\n    new-instance v6, Lsde;"
    replace_once(zoom, anchor, (
        "    :goto_5\n"
        f"    invoke-static {{v1, v7, v8, v2}}, L{HELPER_PACKAGE}/TomteVideoZoom;->configure(Lknd;FFI)I\n"
        "    move-result v2\n\n"
        "    new-instance v6, Lsde;"
    ))

    camera2 = decoded / "smali/tk.smali"
    anchor = "    invoke-virtual {v8}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;"
    replace_once(camera2, anchor,
                 f"    invoke-static {{v8}}, {HELPER}->applyVideoIspToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V\n\n" + anchor)
    codec = decoded / "smali_classes2/uyz.smali"
    anchor = "    invoke-virtual {v11, v10, v5, v5, v7}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V"
    replace_once(codec, anchor,
                 f"    invoke-static {{v10, v11}}, {HELPER}->applyVideoEncodingPreferences(Landroid/media/MediaFormat;Landroid/media/MediaCodec;)V\n\n" + anchor)
    preset = "    invoke-virtual {p1}, Luxb;->b()I\n\n    move-result v0\n\n    iput v0, p0, Luyz;->q:I"
    replace_once(codec, preset, (
        '    const-string v0, "bitrate"\n\n'
        "    invoke-virtual {v10, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I\n\n"
        "    move-result v0\n\n    iput v0, p0, Luyz;->q:I"
    ))
    bitrate_range = "    iput-object v5, p0, Luyz;->r:Landroid/util/Range;"
    replace_once(codec, bitrate_range, (
        f"    invoke-static {{v5, v10, v11}}, {HELPER}->getVideoEncodingBitrateRange(Landroid/util/Range;Landroid/media/MediaFormat;Landroid/media/MediaCodec;)Landroid/util/Range;\n"
        "    move-result-object v5\n\n" + bitrate_range
    ))
    fps = decoded / "smali_classes2/jek.smali"
    anchor = (
        "    new-instance v3, Ljhu;\n\n"
        "    invoke-virtual {v4}, Luws;->b()Landroid/util/Range;\n\n    move-result-object v5\n\n"
    )
    replace_once(fps, anchor, (
        "    invoke-virtual {v4}, Luws;->b()Landroid/util/Range;\n\n    move-result-object v5\n\n"
        "    move-object/from16 v3, v21\n"
        f"    invoke-static {{v4, v5, v3}}, {HELPER}->resolveFixed60FpsRange(Luws;Landroid/util/Range;Lvkn;)Landroid/util/Range;\n"
        "    move-result-object v5\n\n"
        "    new-instance v3, Ljhu;\n\n"
    ))
    anchor = '    :goto_2f\n    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;'
    replace_once(fps, anchor, (
        "    :goto_2f\n    move-object/from16 v9, v21\n"
        f"    invoke-static {{v2, v5, v9}}, {HELPER}->resolve60FpsPreviewRange(Luws;Landroid/util/Range;Lvkn;)Landroid/util/Range;\n"
        "    move-result-object v5\n\n"
        "    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;"
    ))


def patch_video_options(decoded):
    # Use the stock codec selector and keep its hardware-encoder check.
    # The HDR profile uses HEVC while the saved SDR codec remains selected.
    encoder = decoded / "smali/ufz.smali"
    replace_once(encoder, "    invoke-virtual {p3}, Luws;->g()Z", (
        "    if-eqz p7, :choose_video_profile\n\n"
        "    const/16 v0, 0x8\n\n"  # AV1
        "    if-ne p2, v0, :choose_video_profile\n\n"
        "    const/4 p2, 0x5\n\n"  # HEVC
        "    :choose_video_profile\n"
        "    invoke-virtual {p3}, Luws;->g()Z"
    ), ".method public static eR(Luwu;Lvkq;ILuws;Lymt;Lymt;ZZ)Lymt;")

    # On devices with a user-facing HDR setting, honour Off even if the
    # device configuration also advertises always-on HDR.
    video_preferences = decoded / "smali/joe.smali"
    replace_once(video_preferences, """    sget-object v1, Lkqy;->a:Lkqi;

    invoke-virtual {v0, v1}, Lksv;->n(Lkqi;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    sget-object v1, Lkqy;->b:Lkqi;

    invoke-virtual {v0, v1}, Lksv;->n(Lkqi;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0""", """    sget-object v1, Lkqy;->b:Lkqi;

    invoke-virtual {v0, v1}, Lksv;->n(Lkqi;)Z

    move-result v1

    if-nez v1, :read_hdr_preference

    sget-object v1, Lkqy;->a:Lkqi;
    invoke-virtual {v0, v1}, Lksv;->n(Lkqi;)Z
    move-result v0
    return v0

    :read_hdr_preference
    const/4 v2, 0x1
    const/4 v1, 0x0""", ".method public final e()Z")

    # Register the same native option with the quick menu and the video
    # session. The latter already handles AMETHYST changes live.
    copyfile(Path(__file__).with_name("video_hdr_113.smali"),
             decoded / "smali_classes3" / HELPER_PACKAGE / "TomteVideoHdrOption.smali")
    boost_option = decoded / "smali/jtt.smali"
    with boost_option.open("a", encoding="utf-8") as stream:
        stream.write("""
.method public final cameraPreferences()Lrgt;
    .locals 0

    iget-object p0, p0, Ljtt;->j:Lrgt;
    return-object p0
.end method
""")

    menu_factory = decoded / "smali/pzh.smali"
    anchor = "    check-cast v11, Lksv;"
    replace_once(menu_factory, anchor, anchor + (
        f"\n\n    invoke-static {{v9, v11}}, {HDR_OPTION}->withOption(Ljava/util/Set;Lksv;)Ljava/util/Set;\n"
        "    move-result-object v9"
    ))
    session = decoded / "smali_classes2/oxy.smali"
    anchor = "    invoke-static/range {p20 .. p20}, Lj$/util/Collection$-EL;->stream(Ljava/util/Collection;)Lj$/util/stream/Stream;"
    replace_once(session, anchor, (
        "    move-object/from16 p1, p20\n"
        f"    invoke-static {{p1, v0}}, {HDR_OPTION}->withOption(Ljava/util/Set;Lksv;)Ljava/util/Set;\n"
        "    move-result-object p1\n\n"
        "    invoke-static {p1}, Lj$/util/Collection$-EL;->stream(Ljava/util/Collection;)Lj$/util/stream/Stream;"
    ))

    # Remember explicit Video Boost choices separately from the active video
    # state, which stock temporarily clears for incompatible capture modes.
    preferences = decoded / "smali/rgo.smali"
    replace_once(preferences, ".super Ljava/lang/Object;", (
        ".super Ljava/lang/Object;\n\n"
        ".field public static final tomteVideoBoost:Lrhc;"
    ))
    boost_pref = """    const-string v8, "pref_video_boost"

    invoke-direct {v0, v8, v3}, Lrhc;-><init>(Ljava/lang/String;Ljava/lang/Boolean;)V"""
    replace_once(preferences, boost_pref, boost_pref + "\n\n    sput-object v0, Lrgo;->tomteVideoBoost:Lrhc;")

    choice = decoded / "smali/jty.smali"
    signature = ".method public final r(Lpse;Lpsm;Z)Z"
    replace_once(choice, "    .locals 0", "    .locals 2", signature)
    replace_once(choice, "    sget-object p2, Ltfc;->c:Ltfc;\n\n    invoke-virtual {p1, p2}, Ljwa;->m(Ltfc;)Z",
                 "    sget-object v0, Ltfc;->c:Ltfc;\n\n    invoke-virtual {p1, v0}, Ljwa;->m(Ltfc;)Z", signature)
    replace_once(choice, "    iget-object p0, p0, Ljty;->c:Lacse;\n\n    invoke-interface {p0}",
                 "    iget-object v0, p0, Ljty;->c:Lacse;\n\n    invoke-interface {v0}", signature)
    replace_once(choice, (
        "    move-result-object p0\n\n    check-cast p0, Lrvl;"
        "\n\n    const p1, 0x7f130aaf\n\n    invoke-virtual {p0, p3, p1}, Lrvl;->b(ZI)Z"
        "\n\n    move-result p0\n\n    if-nez p0, :cond_0\n\n    const/4 p0, 0x0\n\n    goto :goto_0"
    ), """    move-result-object v0

    check-cast v0, Lrvl;

    const p1, 0x7f130aaf

    invoke-virtual {v0, p3, p1}, Lrvl;->b(ZI)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljtt;->cameraPreferences()Lrgt;
    move-result-object v0

    sget-object v1, Lrgo;->tomteVideoBoost:Lrhc;
    sget-object p1, Lpsm;->az:Lpsm;  # Video Boost on
    invoke-virtual {p1, p2}, Lpsm;->equals(Ljava/lang/Object;)Z
    move-result p1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    invoke-virtual {v0, v1, p1}, Lrgt;->e(Lrgl;Ljava/lang/Object;)V

    const/4 p0, 0x0
    goto :goto_0""", signature)
    replace_once(session, "    :try_start_0\n    iget-object v1, p0, Loxy;->C:Ladsx;", """    :try_start_0
    invoke-direct {p0}, Loxy;->restoreVideoBoost()V

    iget-object v1, p0, Loxy;->C:Ladsx;""", ".method public final hw()V")
    boost_shortcut = ".method public final l()V"
    replace_once(session, "    .locals 1", "    .locals 3", boost_shortcut)
    replace_once(session, """    iget-object p0, p0, Loxy;->H:Luwc;

    invoke-interface {p0}, Luwc;->d()Ljava/lang/Object;""", """    iget-object v1, p0, Loxy;->H:Luwc;

    invoke-interface {v1}, Luwc;->d()Ljava/lang/Object;""", boost_shortcut)
    replace_once(session, "    invoke-interface {p0, v0}, Luwc;->a(Ljava/lang/Object;)V", """    iget-object p0, p0, Loxy;->O:Lrgt;
    sget-object v2, Lrgo;->tomteVideoBoost:Lrhc;
    invoke-virtual {p0, v2, v0}, Lrgt;->e(Lrgl;Ljava/lang/Object;)V
    invoke-interface {v1, v0}, Luwc;->a(Ljava/lang/Object;)V""", boost_shortcut)
    with session.open("a", encoding="utf-8") as stream:
        stream.write("""
.method private final restoreVideoBoost()V
    .locals 2

    iget-boolean v0, p0, Loxy;->A:Z
    if-eqz v0, :done

    iget-object v0, p0, Loxy;->O:Lrgt;
    sget-object v1, Lrgo;->tomteVideoBoost:Lrhc;
    invoke-virtual {v0, v1}, Lrgt;->b(Lrgl;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Boolean;
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v1
    if-eqz v1, :done

    sget-object v1, Lrgo;->aA:Lrhc;  # Storage Saver
    invoke-virtual {v0, v1}, Lrgt;->b(Lrgl;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Boolean;
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v1
    if-nez v1, :done

    sget-object v1, Lrgo;->bb:Lrhc;  # Locked Folder
    invoke-virtual {v0, v1}, Lrgt;->b(Lrgl;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Boolean;
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v1
    if-nez v1, :done

    iget-object v0, p0, Loxy;->H:Luwc;
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;
    invoke-interface {v0, v1}, Luwc;->a(Ljava/lang/Object;)V

    :done
    return-void
.end method
""")


def patch_zoom_and_focal_cycling(decoded):
    # 1. Add 10x stop dynamically across all modes in knn.smali whenever 5.0x is present (excluding Portrait)
    knn = decoded / "smali/knn.smali"
    target_knn = """    invoke-static {v4}, Laarh;->aV(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v3, v4}, Labok;->w(Ljava/lang/Iterable;)V"""
    repl_knn = """    invoke-static {v4}, Laarh;->aV(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_skip_10x_knn

    iget v1, v2, Lkou;->c:I

    sget-object v5, Lzhr;->s:Lzhr;

    iget v5, v5, Lzhr;->ai:I

    if-eq v1, v5, :cond_skip_10x_knn

    sget-object v5, Lzhr;->H:Lzhr;

    iget v5, v5, Lzhr;->ai:I

    if-eq v1, v5, :cond_skip_10x_knn

    sget-object v5, Lzhr;->I:Lzhr;

    iget v5, v5, Lzhr;->ai:I

    if-eq v1, v5, :cond_skip_10x_knn

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_skip_10x_knn

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v4, v5

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_skip_10x_knn
    sget-object v5, Laboi;->a:Laboi;

    const/16 v1, 0xa

    invoke-virtual {v3, v4}, Labok;->w(Ljava/lang/Iterable;)V"""
    # Verify Lzhr int field name dynamically before replacing!
    zhr_text = (decoded / "smali_classes2/zhr.smali")
    if not zhr_text.exists():
        zhr_text = next(decoded.glob("smali*/zhr.smali"))
    zhr_field = re.search(r"\.field public final ([a-zA-Z0-9_]+):I", zhr_text.read_text(encoding="utf-8")).group(1)
    repl_knn = repl_knn.replace("Lzhr;->ai:I", f"Lzhr;->{zhr_field}:I")
    replace_once(knn, target_knn, repl_knn)

    # 2. knd.smali: Portrait 5x/10x exclusion & dynamic 10x stop/label append when 5x present & maxZoom >= 10x
    knd = decoded / "smali/knd.smali"
    target_knd = """    :goto_8
    const/4 v4, 0x1"""
    repl_knd = f"""    :goto_8
    if-eqz v10, :cond_check_5x_knd

    iget v4, v10, Lkou;->c:I

    sget-object v5, Lzhr;->s:Lzhr;

    iget v5, v5, Lzhr;->{zhr_field}:I

    if-eq v4, v5, :cond_purge_portrait_5x_knd

    sget-object v5, Lzhr;->H:Lzhr;

    iget v5, v5, Lzhr;->{zhr_field}:I

    if-eq v4, v5, :cond_purge_portrait_5x_knd

    sget-object v5, Lzhr;->I:Lzhr;

    iget v5, v5, Lzhr;->{zhr_field}:I

    if-ne v4, v5, :cond_check_5x_knd

    :cond_purge_portrait_5x_knd
    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {{v4}}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    iget-object v5, v0, Lknd;->U:Ljava/util/List;

    invoke-interface {{v5, v4}}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    if-ltz v4, :cond_skip_10x_knd

    iget-object v5, v0, Lknd;->U:Ljava/util/List;

    invoke-interface {{v5, v4}}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    iget-object v5, v0, Lknd;->T:Lcjh;

    invoke-virtual {{v5}}, Lcjh;->a()I

    move-result v5

    if-ge v4, v5, :cond_skip_10x_knd

    iget-object v5, v0, Lknd;->T:Lcjh;

    invoke-virtual {{v5, v4}}, Lcjh;->remove(I)Ljava/lang/Object;

    goto :cond_skip_10x_knd

    :cond_check_5x_knd
    iget-object v4, v0, Lknd;->U:Ljava/util/List;

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-static {{v5}}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-interface {{v4, v5}}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_skip_10x_knd

    const/high16 v5, 0x41200000    # 10.0f

    iget v6, v7, Lkli;->e:F

    invoke-static {{v5, v6}}, Ljava/lang/Float;->compare(FF)I

    move-result v6

    if-gtz v6, :cond_skip_10x_knd

    invoke-static {{v5}}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-interface {{v4, v5}}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_skip_10x_knd

    invoke-interface {{v4, v5}}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v4, Lkla;

    const-string v5, "10"

    const/4 v6, 0x0

    invoke-direct {{v4, v5, v6}}, Lkla;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v5, v0, Lknd;->T:Lcjh;

    invoke-virtual {{v5, v4}}, Lcjh;->add(Ljava/lang/Object;)Z

    :cond_skip_10x_knd
    const/4 v4, 0x1"""
    replace_once(knd, target_knd, repl_knd)

    # 3. jnt.smali: 1x Focal Length Cycling (24 -> 28 -> 35mm) + manual lens zoom preservation
    jnt = decoded / "smali_classes2/jnt.smali"
    target_jnt = """    :cond_f
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v4

    iget-object v0, v2, Lknd;->l:Luwc;

    invoke-interface {v0}, Luwc;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-static {v0, v4}, Ladyi;->e(Ljava/lang/Float;F)Z

    move-result v1

    if-nez v1, :cond_10"""
    repl_jnt = f"""    :cond_f
    invoke-static {{v2}}, {HELPER}->isManualLensActive(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_manual_lens_jnt

    invoke-interface {{v0}}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_std_list_jnt

    const/4 v3, 0x0

    invoke-interface {{v0, v3}}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Ljava/lang/Number;

    if-eqz v4, :cond_std_list_jnt

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {{v3}}, Ljava/lang/Number;->floatValue()F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v3, v3, v4

    if-nez v3, :cond_std_list_jnt

    :cond_manual_lens_jnt
    const/4 v3, 0x1

    if-ne v1, v3, :cond_manual_fixed_1x

    invoke-static {{}}, {HELPER}->isFocalLengthCyclingEnabled()Z

    move-result v3

    if-eqz v3, :cond_manual_fixed_1x

    const/high16 v4, 0x3f800000    # 1.0f

    goto :cond_cycle_focal_jnt

    :cond_manual_fixed_1x
    const/high16 v4, 0x3f800000    # 1.0f

    iget-object v0, v2, Lknd;->l:Luwc;

    invoke-interface {{v0}}, Luwc;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    goto :cond_std_zoom_jnt

    :cond_std_list_jnt
    invoke-interface {{v0, v1}}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {{v0}}, Ljava/lang/Number;->floatValue()F

    move-result v4

    :cond_cycle_focal_jnt
    iget-object v0, v2, Lknd;->l:Luwc;

    invoke-interface {{v0}}, Luwc;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v4, v1

    if-nez v1, :cond_std_zoom_jnt

    invoke-static {{}}, {HELPER}->isFocalLengthCyclingEnabled()Z

    move-result v1

    if-eqz v1, :cond_std_zoom_jnt

    if-nez v0, :cond_check_cur_zoom_jnt

    const/high16 v4, 0x3f800000    # 1.0f

    goto :cond_apply_focal_jnt

    :cond_check_cur_zoom_jnt
    invoke-virtual {{v0}}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const v3, 0x3f733333    # 0.95f

    cmpg-float v3, v1, v3

    if-gez v3, :cond_focal_1_0x_jnt

    const/high16 v4, 0x3f800000    # 1.0f

    goto :cond_apply_focal_jnt

    :cond_focal_1_0x_jnt
    const v3, 0x3f933333    # 1.15f

    cmpg-float v3, v1, v3

    if-gez v3, :cond_focal_1_2x_jnt

    const v4, 0x3f99999a    # 1.2f

    goto :cond_apply_focal_jnt

    :cond_focal_1_2x_jnt
    const v3, 0x3faccccd    # 1.35f

    cmpg-float v3, v1, v3

    if-gez v3, :cond_focal_1_5x_jnt

    const/high16 v4, 0x3fc00000    # 1.5f

    goto :cond_apply_focal_jnt

    :cond_focal_1_5x_jnt
    const v3, 0x3feccccd    # 1.85f

    cmpg-float v3, v1, v3

    if-gez v3, :cond_focal_out_jnt

    const/high16 v4, 0x3f800000    # 1.0f

    goto :cond_apply_focal_jnt

    :cond_focal_out_jnt
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {{v4}}, {HELPER}->getSavedFocalLength(F)F

    move-result v4

    :cond_apply_focal_jnt
    invoke-static {{v4}}, {HELPER}->saveFocalLength(F)V

    :cond_std_zoom_jnt
    invoke-static {{v0, v4}}, Ladyi;->e(Ljava/lang/Float;F)Z

    move-result v1

    if-nez v1, :cond_10"""
    replace_once(jnt, target_jnt, repl_jnt)


def patch_compatibility_and_immersive(decoded):
    # 1. vop.smali device eligibility + 60fps HDR
    vop = decoded / "smali/vop.smali"
    vop_src = vop.read_text(encoding="utf-8")
    for sig, body in (
        (".method public final l()Z", "    .locals 1\n\n    const/4 v0, 0x1\n\n    return v0"),
        (".method public final q()Z", "    .locals 1\n\n    const/4 v0, 0x1\n\n    return v0"),
    ):
        start = vop_src.index(sig)
        end = vop_src.index(".end method", start) + len(".end method")
        vop_src = vop_src[:start] + f"{sig}\n{body}\n.end method" + vop_src[end:]
    vop.write_text(vop_src, encoding="utf-8")
    # Keep 11.3's hardware support on every model and use the Pixel 9 backport
    # only when the stock check returns false.
    replace_once(
        vop,
        "    const/4 p0, 0x0\n\n    goto :goto_0",
        f"    invoke-static {{}}, {HELPER}->is60FpsHdrSupported()Z\n\n"
        "    move-result p0\n\n    goto :goto_0",
        ".method public final f()Z",
    )

    # 2. rrw.smali: fallback unrecognized device instead of throwing
    rrw = decoded / "smali/rrw.smali"
    replace_once(
        rrw,
        "    new-instance p0, Lynx;\n\n"
        '    const-string v0, "Device is not recognizable. Aborting."\n\n'
        "    invoke-direct {p0, v0}, Lynx;-><init>(Ljava/lang/String;)V\n\n"
        "    throw p0",
        "    sget-object p0, Lnoi;->f:Lnoi;\n\n    goto :goto_0",
    )

    # 3. uvb.smali: guard Android 17 (API 37) View.registerCalledFromWrongThreadListener
    uvb = decoded / "smali/uvb.smali"
    listener = decoded / "smali/wvp.smali"
    listener_src = listener.read_text(encoding="utf-8")
    if "registerViewThreadListener" not in listener_src:
        uvb_src = uvb.read_text(encoding="utf-8")
        reg_anchor = "    iget-object p0, p2, Lwvp;->b:Landroid/view/View$CalledFromWrongThreadListener;"
        m_start = uvb_src.index(".method public constructor <init>(Landroid/content/Context;Lwvp;)V")
        m_end = uvb_src.index(".end method", m_start)
        reg_start = uvb_src.index(reg_anchor, m_start)
        isolated = re.sub(r"\bp0\b", "v0", uvb_src[reg_start:m_end])
        isolated = re.sub(r"\bp2\b", "p0", isolated)
        listener.write_text(
            listener_src + "\n.method public static registerViewThreadListener(Lwvp;)V\n"
            + "    .locals 1\n\n" + isolated + ".end method\n",
            encoding="utf-8",
        )
        guarded = """    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p1, 0x25

    if-lt p0, p1, :tomte_view_thread_done

    invoke-static {p2}, Lwvp;->registerViewThreadListener(Lwvp;)V

    :tomte_view_thread_done
    return-void
"""
        uvb.write_text(uvb_src[:reg_start] + guarded + uvb_src[m_end:], encoding="utf-8")

    # 4. ioz.smali / ino.smali: LOGICAL_MULTI_CAMERA_ADDITIONAL_RESULTS API guard via TomteInitHelper
    ioz = decoded / "smali_classes2/ioz.smali"
    stock_req = "    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->LOGICAL_MULTI_CAMERA_ADDITIONAL_RESULTS:Landroid/hardware/camera2/CaptureRequest$Key;"
    helper_req = f"    invoke-static {{}}, {HELPER}->getAdditionalCameraResultsKey()Landroid/hardware/camera2/CaptureRequest$Key;\n\n    move-result-object p0"
    replace_once(
        ioz,
        stock_req + "\n\n    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;\n\n    invoke-static {p0, v0}, Lnoj;->O(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Lpjn;\n\n    move-result-object p0\n\n    goto :goto_0",
        helper_req + "\n\n    if-nez p0, :tomte_ioz_req\n\n    invoke-static {}, Lnoj;->M()Lpjn;\n\n    move-result-object p0\n\n    goto :goto_0\n\n    :tomte_ioz_req\n    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;\n\n    invoke-static {p0, v0}, Lnoj;->O(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Lpjn;\n\n    move-result-object p0\n\n    goto :goto_0",
    ) if "->M()Lpjn;" in (decoded / "smali/noj.smali").read_text(encoding="utf-8") else None
    ino = decoded / "smali_classes2/ino.smali"
    ino_src = ino.read_text(encoding="utf-8")
    if stock_req in ino_src:
        ino.write_text(ino_src.replace(
            stock_req,
            helper_req + "\n\n    if-eqz p0, :goto_1",
            1,
        ) if ":goto_1" in ino_src else ino_src, encoding="utf-8")

    # 5. CameraActivity.smali & nzz.smali: enforceImmersiveFullscreen
    activity = decoded / "smali/com/google/android/apps/camera/activity/main/CameraActivity.smali"
    replace_once(
        activity,
        ".method protected onCreate(Landroid/os/Bundle;)V\n    .locals 14\n\n    invoke-super {p0}, Lihv;->t()V",
        ".method protected onCreate(Landroid/os/Bundle;)V\n    .locals 14\n\n"
        f"    invoke-static {{p0}}, {HELPER}->enforceImmersiveFullscreen(Landroid/app/Activity;)V\n\n"
        "    invoke-super {p0}, Lihv;->t()V",
    )
    replace_once(
        activity,
        "    const v3, 0x7f0d001d\n\n    invoke-virtual {p1, v3}, Landroid/app/Activity;->setContentView(I)V",
        f"    invoke-static {{p1}}, {HELPER}->enforceImmersiveFullscreen(Landroid/app/Activity;)V\n\n"
        "    const v3, 0x7f0d001d\n\n    invoke-virtual {p1, v3}, Landroid/app/Activity;->setContentView(I)V",
    )
    replace_once(
        activity,
        "    invoke-super {p0}, Lihv;->onResume()V",
        f"    invoke-static {{p0}}, {HELPER}->enforceImmersiveFullscreen(Landroid/app/Activity;)V\n\n"
        "    invoke-super {p0}, Lihv;->onResume()V",
    )
    nzz = decoded / "smali/nzz.smali"
    replace_once(
        nzz,
        ".method public final onAttachedToWindow()V\n    .locals 1\n\n    iget-object v0, p0, Lnzz;->z:Lnzh;",
        ".method public final onAttachedToWindow()V\n    .locals 1\n\n"
        f"    invoke-static {{p0}}, {HELPER}->enforceImmersiveFullscreen(Landroid/app/Activity;)V\n\n"
        "    iget-object v0, p0, Lnzz;->z:Lnzh;",
    )
    replace_once(
        nzz,
        ".method public final onWindowFocusChanged(Z)V\n    .locals 1\n\n    iget-object v0, p0, Lnzz;->z:Lnzh;",
        ".method public final onWindowFocusChanged(Z)V\n    .locals 1\n\n"
        "    if-eqz p1, :cond_focus\n\n"
        f"    invoke-static {{p0}}, {HELPER}->enforceImmersiveFullscreen(Landroid/app/Activity;)V\n\n"
        "    :cond_focus\n"
        "    iget-object v0, p0, Lnzz;->z:Lnzh;",
    )


def patch_photo_labels(decoded):
    # Preserve the capture's stock SpecialType through the JPEG serializer.
    writer = decoded / "smali/ogc.smali"
    special_type = "    sget-object v1, Lmkb;->s:Lmkb;"
    checks = "".join(
        f"    sget-object v1, Lmkb;->{field}:Lmkb;\n\n"
        "    if-eq p2, v1, :cond_3\n\n"
        for field in ("e", "f", "p", "v")
    )
    replace_once(writer, special_type, checks + special_type, ".method public static final a([BJLogb;)")
    anchor = "    iget-object p2, p3, Logb;->a:Lj$/util/Optional;"
    replace_once(writer, anchor, anchor + (
        f"\n\n    invoke-static {{p2, p0, v6}}, {HELPER}->fillJpegSpecialType(Lj$/util/Optional;[BLhat;)Lj$/util/Optional;\n"
        "    move-result-object p2"
    ), ".method public static final a([BJLogb;)")

    # The direct encoder path can omit the builder's optional type.
    encoder = decoded / "smali/mxu.smali"
    anchor = "    :try_start_0\n    invoke-virtual {p6}, Lj$/util/Optional;->isPresent()Z"
    replace_once(encoder, anchor, (
        "    invoke-virtual {p6}, Lj$/util/Optional;->isPresent()Z\n"
        "    move-result v0\n"
        "    if-nez v0, :try_start_0\n\n"
        "    iget-object v0, p1, Lret;->c:Lmkb;\n"
        f"    invoke-static {{v0, p2}}, {HELPER}->jpegSpecialType(Lmkb;[B)Lmkb;\n"
        "    move-result-object v0\n"
        "    sget-object v1, Lmkb;->a:Lmkb;\n"
        "    if-eq v0, v1, :try_start_0\n"
        "    invoke-static {v0}, Lj$/util/Optional;->of(Ljava/lang/Object;)Lj$/util/Optional;\n"
        "    move-result-object p6\n\n" + anchor
    ), ".method private final f(Lret;[BJ")

    saver = decoded / "smali_classes2/fp.smali"
    replace_once(
        saver,
        "    move-object v0, v5\n\n    check-cast v0, Lrus;\n\n    iget-object v0, v0, Lrus;->g:Lj$/util/Optional;\n\n"
        "    invoke-virtual {v0}, Lj$/util/Optional;->isPresent()Z\n\n    move-result v0\n\n"
        "    if-eqz v0, :cond_0",
        "",
        ".method public final run()V",
    )
    anchor = "    invoke-virtual {v0, v7}, Lofv;->c(Lj$/util/Optional;)V"
    replace_once(saver, anchor, anchor + (
        "\n\n    check-cast v1, [B\n\n"
        "    move-object v7, v4\n\n"
        "    check-cast v7, Lrdt;\n\n"
        "    invoke-virtual {v7}, Lrdt;->n()Lret;\n\n"
        "    move-result-object v7\n\n"
        "    iget-object v7, v7, Lret;->c:Lmkb;\n\n"
        f"    invoke-static {{v7, v1}}, {HELPER}->jpegSpecialType(Lmkb;[B)Lmkb;\n\n"
        "    move-result-object v7\n\n"
        "    invoke-static {v7}, Lj$/util/Optional;->ofNullable(Ljava/lang/Object;)Lj$/util/Optional;\n\n"
        "    move-result-object v7\n\n"
        "    invoke-virtual {v0, v7}, Lofv;->e(Lj$/util/Optional;)V"
    ), ".method public final run()V")
    replace_once(saver, "    goto :goto_0\n\n    :cond_0\n    new-instance v0, Ljava/io/ByteArrayInputStream;\n\n"
                 "    check-cast v1, [B\n\n    invoke-direct {v0, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V\n\n"
                 "    :goto_0\n", "", ".method public final run()V")
    anchor = "    iget-object v0, v7, Lret;->c:Lmkb;"
    replace_once(saver, anchor, anchor + (
        "\n\n    check-cast v1, [B\n\n"
        f"    invoke-static {{v0, v1}}, {HELPER}->jpegSpecialType(Lmkb;[B)Lmkb;\n\n"
        "    move-result-object v0"
    ), ".method public final run()V")

    # The Night Sight session owns the label, including shots taken at full resolution.
    night = decoded / "smali/rey.smali"
    replace_once(night, """    if-eqz p4, :cond_0

    sget-object p4, Lmkb;->p:Lmkb;

    goto :goto_0

    :cond_0
    sget-object p4, Lmkb;->f:Lmkb;

    :goto_0
""", "    sget-object p4, Lmkb;->f:Lmkb;\n\n", ".method public final j(JZZ)Lrew;")

    provider = decoded / "smali/com/google/android/apps/camera/contentprovider/CameraContentProvider.smali"
    # The repackaged camera is signed with its own key. Its internal readiness
    # query uses the same UID. Keep the stock certificate check for other apps.
    entry = "    iget-object v0, p0, Lcom/google/android/apps/camera/contentprovider/CameraContentProvider;->b:Lkte;"
    replace_once(provider, entry, (
        "    invoke-static {}, Landroid/os/Binder;->getCallingUid()I\n"
        "    move-result v0\n"
        "    invoke-static {}, Landroid/os/Process;->myUid()I\n"
        "    move-result v1\n"
        "    if-ne v0, v1, :check_external_caller\n"
        "    return-void\n\n"
        "    :check_external_caller\n" + entry
    ), ".method protected final a()V")
    replace_once(provider, "    .locals 1", "    .locals 2", ".method protected final a()V")


def patch_content_provider_and_pro_and_creator(decoded, package_name="com.google.android.GoogleCamera.morphe"):
    patch_photo_labels(decoded)
    review = decoded / "smali/mbw.smali"
    thumbnail_signature = ".method public final b(Lj$/util/Optional;)V"
    review_signature = ".method public final e(Landroid/content/Intent;Landroid/view/View;Landroid/graphics/Bitmap;)Z"
    review_start = "    iget-object v0, p0, Lmbw;->o:Landroid/content/Context;"
    # Keep the newest tracked shot as the review target while its file is
    # being published. The common handoff checks whether it is ready.
    replace_once(
        review,
        "    if-nez v6, :cond_0\n\n    goto :goto_0",
        "    if-eqz v6, :goto_0\n\n"
        "    iget-object v6, v0, Lmbw;->b:Lrbv;\n\n"
        "    invoke-virtual {v6}, Lrbv;->a()Z\n\n"
        "    move-result v6\n\n"
        "    if-nez v6, :cond_0\n\n"
        "    goto :goto_0",
        ".method private final h()Lzvp;",
    )
    # The default flow checks Google Photos before resolving the thumbnail.
    # A selected viewer can use the same thumbnail flow without that check.
    replace_once(review, "    .locals 6", "    .locals 7", thumbnail_signature)
    photos_check = "    iget-object v0, p0, Lmbw;->r:Lthz;"
    replace_once(review, photos_check, (
        "    iget-object v0, p0, Lmbw;->b:Lrbv;\n\n"
        "    invoke-virtual {v0}, Lrbv;->a()Z\n\n"
        "    move-result v1\n\n"
        "    iget-object v0, p0, Lmbw;->h:Landroid/app/Activity;\n\n"
        f"    invoke-static {{v0, v1}}, {PHOTO_VIEWER}->selection(Landroid/app/Activity;Z)Ljava/lang/String;\n\n"
        "    move-result-object v6\n\n"
        "    if-eqz v6, :check_google_photos\n\n"
        "    const/4 v4, 0x6\n\n"
        "    goto/16 :cond_2\n\n"
        "    :check_google_photos\n" + photos_check
    ), thumbnail_signature)
    # Other viewers cannot complete the Photos shared-element animation.
    # Resolve the same latest image while keeping the thumbnail in place
    # until Android starts the selected viewer's window transition.
    replace_once(
        review,
        "    :cond_6\n    iget-object p1, p0, Lmbw;->s:Lset;",
        "    :cond_6\n    if-nez v6, :launch_without_filmstrip\n\n"
        "    iget-object p1, p0, Lmbw;->s:Lset;",
        thumbnail_signature,
    )
    replace_once(
        review,
        "    new-instance p1, Lmbs;",
        "    :launch_without_filmstrip\n    new-instance p1, Lmbs;",
        thumbnail_signature,
    )
    # The read grant on the review intent applies to data and ClipData, and
    # the processing URI used by Photos otherwise exists only in an extra.
    replace_once(review, review_start, (
        "    iget-object v0, p0, Lmbw;->b:Lrbv;\n\n"
        "    invoke-virtual {v0}, Lrbv;->a()Z\n\n"
        "    move-result v1\n\n"
        "    iget-object v0, p0, Lmbw;->h:Landroid/app/Activity;\n\n"
        f"    invoke-static {{v0, p1, v1}}, {PHOTO_VIEWER}->prepareReview(Landroid/app/Activity;Landroid/content/Intent;Z)Z\n\n"
        "    move-result v2\n\n"
        "    if-eqz v2, :finish_review_without_photos_transition\n\n"
        f"    invoke-static {{v0, p1, v1}}, {PHOTO_VIEWER}->open(Landroid/app/Activity;Landroid/content/Intent;Z)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :default_review\n\n"
        "    :finish_review_without_photos_transition\n"
        "    iget-object v1, p0, Lmbw;->e:Lcom/google/android/apps/camera/filmstrip/transition/FilmstripTransitionLayout;\n\n"
        "    const/4 v2, 0x4\n\n"
        "    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V\n\n"
        "    const/4 v1, 0x0\n\n"
        "    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V\n\n"
        # The result tracks the Photos transition, which an external viewer
        # has already handled without it.
        "    return v1\n\n"
        "    :default_review\n"
        '    const-string v0, "processing_uri_intent_extra"\n\n'
        "    const-class v1, Landroid/net/Uri;\n\n"
        "    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;\n\n"
        "    move-result-object v0\n\n"
        "    check-cast v0, Landroid/net/Uri;\n\n"
        "    if-eqz v0, :resolve_gallery\n\n"
        "    invoke-virtual {p1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;\n\n"
        "    move-result-object v1\n\n"
        "    if-nez v1, :add_processing_uri\n\n"
        '    const-string v2, "Camera processing"\n\n'
        "    invoke-static {v2, v0}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;\n\n"
        "    move-result-object v1\n\n"
        "    invoke-virtual {p1, v1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V\n\n"
        "    goto :resolve_gallery\n\n"
        "    :add_processing_uri\n"
        "    new-instance v2, Landroid/content/ClipData$Item;\n\n"
        "    invoke-direct {v2, v0}, Landroid/content/ClipData$Item;-><init>(Landroid/net/Uri;)V\n\n"
        "    invoke-virtual {v1, v2}, Landroid/content/ClipData;->addItem(Landroid/content/ClipData$Item;)V\n\n"
        "    :resolve_gallery\n" + review_start
    ), review_signature)

    # 1. SpecialTypesProvider authority aligned to target package
    mjs = decoded / "smali_classes2/mjs.smali"
    replace_once(
        mjs,
        ".method public final a(Landroid/net/Uri;[Ljava/lang/String;)Landroid/database/Cursor;\n"
        "    .locals 9\n\n"
        "    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;",
        ".method public final a(Landroid/net/Uri;[Ljava/lang/String;)Landroid/database/Cursor;\n"
        "    .locals 9\n\n"
        f"    invoke-static {{p2}}, {HELPER}->ensureProjection([Ljava/lang/String;)[Ljava/lang/String;\n\n"
        "    move-result-object p2\n\n"
        "    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;",
    )

    if package_name == "com.google.android.GoogleCameraEng":
        # Dual authority support for SpecialTypesProvider in mjw.smali & mka.smali
        mjw = decoded / "smali_classes2/mjw.smali"
        mjw_src = mjw.read_text(encoding="utf-8")
        b_start = mjw_src.find(".method public final b()Landroid/content/UriMatcher;\n    .locals 3")
        if b_start != -1:
            b_end = mjw_src.find(".end method", b_start) + len(".end method")
            repl_mjw = """.method public final b()Landroid/content/UriMatcher;
    .locals 7

    iget-object v0, p0, Lmjw;->a:Lacst;

    check-cast v0, Lkta;

    invoke-virtual {v0}, Lkta;->b()Ljava/lang/String;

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
            mjw.write_text(mjw_src[:b_start] + repl_mjw + mjw_src[b_end:], encoding="utf-8")

        mka = decoded / "smali_classes2/mka.smali"
        replace_once(
            mka,
            "    invoke-virtual {p0}, Lkta;->b()Ljava/lang/String;\n\n    move-result-object p0\n\n    new-instance v1, Lmjz;",
            "    invoke-virtual {p0}, Lkta;->b()Ljava/lang/String;\n\n    move-result-object p0\n\n"
            '    const-string v1, ";"\n\n    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;\n\n'
            "    move-result-object p0\n\n    const/4 v1, 0x0\n\n    aget-object p0, p0, v1\n\n"
            "    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;\n\n    move-result-object p0\n\n"
            "    new-instance v1, Lmjz;",
        )

    ksq = decoded / "smali/ksq.smali"
    target_auth = (
        f"{package_name}.specialtypes.SpecialTypesProvider"
        if package_name != "com.google.android.GoogleCameraEng"
        else "com.google.android.GoogleCameraEng.specialtypes.SpecialTypesProvider"
    )
    ksq_src = ksq.read_text(encoding="utf-8")
    for orig in (
        "com.google.android.apps.camera.specialtypes.SpecialTypesProviderEng",
        "com.google.android.apps.camera.specialtypes.SpecialTypesProviderNext",
        "com.google.android.apps.camera.specialtypes.SpecialTypesProvider",
    ):
        ksq_src = ksq_src.replace(f'"{orig}"', f'"{target_auth}"')
    ksq.write_text(ksq_src, encoding="utf-8")

    # 2. Creator Suite kpm getters -> true
    kpm = decoded / "smali/kpm.smali"
    kpm_src = kpm.read_text(encoding="utf-8")
    for name in ("b", "c", "d", "e", "f", "g"):
        sig = f".method public static final {name}(Lksv;)Z"
        s = kpm_src.find(sig)
        if s != -1:
            e = kpm_src.find(".end method", s) + len(".end method")
            kpm_src = kpm_src[:s] + f"{sig}\n    .locals 1\n\n    const/4 v0, 0x1\n\n    return v0\n.end method" + kpm_src[e:]
    kpm.write_text(kpm_src, encoding="utf-8")

    # 3. Manual ISO slider works even when shutter speed is Auto (remove secondary shutter check in noj.smali)
    noj = decoded / "smali/noj.smali"
    replace_once(
        noj,
        "    iget-object v3, p2, Loct;->f:Lj$/util/Optional;\n\n"
        "    invoke-virtual {v3}, Lj$/util/Optional;->isPresent()Z\n\n"
        "    move-result v3\n\n"
        "    if-eqz v3, :cond_1\n\n"
        "    iget-object v3, p2, Loct;->g:Lj$/util/Optional;\n\n"
        "    invoke-virtual {v3}, Lj$/util/Optional;->isPresent()Z\n\n"
        "    move-result v3\n\n"
        "    if-eqz v3, :cond_1",
        "    iget-object v3, p2, Loct;->f:Lj$/util/Optional;\n\n"
        "    invoke-virtual {v3}, Lj$/util/Optional;->isPresent()Z\n\n"
        "    move-result v3\n\n"
        "    if-eqz v3, :cond_1",
    )

    # 4. Flare removal no-op (prevents FinishShot crashes on older/non-Pixel-10 models)
    mwi = decoded / "smali/mwi.smali"
    mwi_src = mwi.read_text(encoding="utf-8")
    j_sig = ".method private final j(Lmzs;Lphq;)V"
    j_idx = mwi_src.find(j_sig)
    if j_idx != -1:
        loc = mwi_src.find(".locals", j_idx)
        nl = mwi_src.find("\n", loc)
        if "return-void" not in mwi_src[nl:nl + 40]:
            mwi.write_text(mwi_src[:nl + 1] + "\n    return-void\n" + mwi_src[nl + 1:], encoding="utf-8")

    # 5. Capture readiness & stalling timeout guards
    pzv = decoded / "smali/pzv.smali"
    replace_once(pzv, "    const-wide/16 v1, 0x1f4", "    const-wide/16 v1, 0x5dc")
    pnt = decoded / "smali_classes2/pnt.smali"
    replace_once(pnt, "    const-wide/16 v5, 0x3e8", "    const-wide/16 v5, 0xbb8")
