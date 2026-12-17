"""Settings rows for controls supplied by the 11.3 port."""

from pathlib import Path

from port_113_features import HELPER, HELPER_PACKAGE, PHOTO_VIEWER, replace_once

PREF = "Landroidx/preference/Preference;"
GROUP = "Landroidx/preference/PreferenceGroup;"
CATEGORY = "Landroidx/preference/PreferenceCategory;"
SWITCH = "Landroidx/preference/SwitchPreferenceCompat;"
LIST = "Landroidx/preference/ListPreference;"
DESCRIBED_LIST = "Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;"
CTX = "Landroid/content/Context;"
SETTINGS = f"L{HELPER_PACKAGE}/TomteCameraSettings;"
LISTENER = f"L{HELPER_PACKAGE}/TomteTimestampVisibility;"
TEXT = "Ljava/lang/CharSequence;"
STRING = "Ljava/lang/String;"
BOOLEAN = "Ljava/lang/Boolean;"
DATE_ICON_ID = 0x7F0806A8
ICONS = {
    "brightness": 0x7F0802BC,
    "detail": 0x7F0802DF,
    "quality": 0x7F080310,
    "camera": 0x7F08033C,
    "photo_viewer": 0x7F08033D,  # gs_photo_library_vd_24
    "raw": 0x7F080340,
    "colors": 0x7F0802D5,
    "texture": 0x7F080368,
    "time": 0x7F080378,
    "stabilization": 0x7F080382,
    "video": 0x7F080384,
    "model": 0x7F08054D,
    "info": 0x7F0805D2,
    "date": DATE_ICON_ID,
}
PHOTO_CATEGORY = "pref_category_resolution_camera"
VIDEO_CATEGORY = "pref_category_resolution_video"
RESTART_TUNING_KEYS = (
    "pref_camera_noise_reduction_key",
    "pref_camera_sharpness_key",
    "pref_video_sharpness_key",
    "pref_video_noise_reduction_key",
    "pref_video_bitrate_key",
    "pref_video_stabilization_mode_key",
)


def patch_settings_resources(res):
    name = "tomte_settings_calendar_24"
    public = res / "values/public.xml"
    values = public.read_text(encoding="utf-8")
    if f'id="{DATE_ICON_ID:#x}"' in values:
        raise ValueError("Date icon resource ID is already in use")
    public.write_text(values.replace(
        "</resources>",
        f'    <public type="drawable" name="{name}" id="{DATE_ICON_ID:#x}" />\n</resources>',
    ), encoding="utf-8")
    (res / f"drawable/{name}.xml").write_text("""<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp" android:height="24dp"
    android:viewportWidth="24" android:viewportHeight="24">
    <path android:strokeColor="@android:color/white" android:strokeWidth="2"
        android:strokeLineCap="round" android:strokeLineJoin="round"
        android:pathData="M6,5H18Q20,5 20,7V19Q20,21 18,21H6Q4,21 4,19V7Q4,5 6,5Z M8,3V7 M16,3V7 M4,10H20" />
    <path android:fillColor="@android:color/white" android:pathData="M8,13H11V16H8Z" />
</vector>
""", encoding="utf-8")

    # Custom LUT Intensity slider resources (View IDs, Layout XML, Strings)
    pub_text = public.read_text(encoding="utf-8")
    extra_pub = []
    for rtype, rname, rid in (
        ("id", "tomte_lut_intensity_controls", 0x7F0A0670),
        ("id", "tomte_lut_intensity_slider", 0x7F0A0671),
        ("layout", "tomte_lut_intensity_controls", 0x7F0D0280),
        ("string", "tomte_lut_intensity", 0x7F130B20),
        ("string", "tomte_lut_intensity_slider_desc", 0x7F130B21),
    ):
        if f'name="{rname}"' not in pub_text:
            extra_pub.append(f'    <public type="{rtype}" name="{rname}" id="{rid:#x}" />')
    if extra_pub:
        public.write_text(
            pub_text.replace("</resources>", "\n".join(extra_pub) + "\n</resources>"),
            encoding="utf-8",
        )

    ids_path = res / "values/ids.xml"
    ids_text = ids_path.read_text(encoding="utf-8")
    extra_ids = [
        f'    <id name="{n}" />'
        for n in ("tomte_lut_intensity_controls", "tomte_lut_intensity_slider")
        if f'name="{n}"' not in ids_text
    ]
    if extra_ids:
        ids_path.write_text(
            ids_text.replace("</resources>", "\n".join(extra_ids) + "\n</resources>"),
            encoding="utf-8",
        )

    strings_path = res / "values/strings.xml"
    strings_text = strings_path.read_text(encoding="utf-8")
    extra_strings = []
    for sname, svalue in (
        ("tomte_lut_intensity", "Intensity"),
        ("tomte_lut_intensity_slider_desc", "Intensity %1$d"),
    ):
        if f'name="{sname}"' not in strings_text:
            extra_strings.append(f'    <string name="{sname}">{svalue}</string>')
    if extra_strings:
        strings_path.write_text(
            strings_text.replace("</resources>", "\n".join(extra_strings) + "\n</resources>"),
            encoding="utf-8",
        )

    (res / "layout/tomte_lut_intensity_controls.xml").write_text("""<?xml version="1.0" encoding="utf-8"?>
<com.google.android.apps.camera.ui.views.TouchInterceptingLayout android:gravity="center_vertical" android:layout_gravity="center|bottom" android:orientation="horizontal" android:id="@id/tomte_lut_intensity_controls" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content"
  xmlns:android="http://schemas.android.com/apk/res/android">
    <androidx.compose.ui.platform.ComposeView android:id="@id/tomte_lut_intensity_slider" android:layout_width="wrap_content" android:layout_height="wrap_content" />
</com.google.android.apps.camera.ui.views.TouchInterceptingLayout>
""", encoding="utf-8")


def config(key, title, description, icon):
    return (
        f'    const-string v2, "{key}"\n'
        f'    const-string v3, "{title}"\n'
        f'    const-string v4, "{description}"\n'
        f"    const v5, {ICONS[icon]:#x}\n"
        f"    invoke-static {{v1, v2, v3, v4, v5}}, {SETTINGS}->configure({PREF}{STRING}{TEXT}{TEXT}I)V\n"
    )


def text_array(register, values):
    lines = [
        f"    const/16 v2, {len(values):#x}\n",
        "    new-array v2, v2, [Ljava/lang/CharSequence;\n",
    ]
    for index, value in enumerate(values):
        lines.append(f"    const/16 v3, {index:#x}\n")
        lines.append(f'    const-string v4, "{value}"\n')
        lines.append("    aput-object v4, v2, v3\n")
    if register != 2:
        lines.append(f"    move-object v{register}, v2\n")
    return "".join(lines)


def add_list(key, title, icon, labels, values, descriptions):
    return (
        f"    new-instance v1, {DESCRIBED_LIST}\n"
        f"    invoke-direct {{v1, v0}}, {DESCRIBED_LIST}-><init>({CTX})V\n"
        + config(key, title, "%s", icon)
        + text_array(2, labels)
        + f"    iput-object v2, v1, {LIST}->g:[{TEXT}\n"
        + text_array(2, values)
        + f"    iput-object v2, v1, {LIST}->h:[{TEXT}\n"
        + text_array(2, descriptions)
        + f"    iput-object v2, v1, {DESCRIBED_LIST}->E:[{TEXT}\n"
        + f'    const-string v2, "{values[0]}"\n'
        + f"    iput-object v2, v1, {PREF}->v:Ljava/lang/Object;\n"
        + f"    invoke-virtual {{v6, v1}}, {GROUP}->ai({PREF})V\n\n"
    )


def add_switch(key, title, description, icon, default):
    state = "TRUE" if default else "FALSE"
    return (
        f"    new-instance v1, {SWITCH}\n"
        f"    invoke-direct {{v1, v0}}, {SWITCH}-><init>({CTX})V\n"
        + config(key, title, description, icon)
        + f"    sget-object v2, {BOOLEAN}->{state}:{BOOLEAN}\n"
        + f"    iput-object v2, v1, {PREF}->v:Ljava/lang/Object;\n"
        + f"    invoke-virtual {{v6, v1}}, {GROUP}->ai({PREF})V\n\n"
    )


def add_category(key, title, after, offset):
    return (
        f"    new-instance v6, {CATEGORY}\n"
        f"    invoke-direct {{v6, v0}}, {CATEGORY}-><init>({CTX})V\n"
        f'    const-string v2, "{key}"\n'
        f"    invoke-virtual {{v6, v2}}, {PREF}->J({STRING})V\n"
        f'    const-string v2, "{title}"\n'
        f"    invoke-virtual {{v6, v2}}, {PREF}->P({TEXT})V\n"
        f'    const-string v2, "{after}"\n'
        f"    const/4 v3, {offset}\n"
        f"    invoke-static {{p0, v2, v3}}, {SETTINGS}->orderAfter({GROUP}{TEXT}I)I\n"
        "    move-result v2\n"
        f"    invoke-virtual {{v6, v2}}, {PREF}->L(I)V\n"
        f"    invoke-virtual {{p0, v6}}, {GROUP}->ai({PREF})V\n\n"
    )


def patch_settings(decoded, stock_version, patch_version):
    list_preference = decoded / "smali_classes2/androidx/preference/ListPreference.smali"
    setter = f".method public final o({STRING})V"
    # Preserve the initialized flag from before the write. Preference setup
    # also calls this setter to restore the saved value or set the default.
    replace_once(
        list_preference, "    .locals 2\n",
        f"    .locals 3\n\n    iget-boolean v2, p0, {LIST}->E:Z\n",
        setter,
    )
    notify = f"    invoke-virtual {{p0}}, {PREF}->d()V"
    replace_once(
        list_preference, notify,
        notify + "\n\n    if-eqz v2, :cond_1\n\n"
        f"    invoke-static {{p0}}, {SETTINGS}->restartForTuning({PREF})V",
        setter,
    )

    fragment = decoded / "smali_classes2/rix.smali"
    # Stock adjusts category orders at runtime. Read the resulting hierarchy
    # after those adjustments and before the settings fragment handles deep links.
    entry = "    iget-object v0, p0, Lbc;->o:Landroid/os/Bundle;"
    replace_once(fragment, entry, (
        "    invoke-virtual {p0}, Lgeh;->m()Landroidx/preference/PreferenceScreen;\n"
        "    move-result-object v0\n"
        f"    invoke-static {{v0}}, {SETTINGS}->addPreferences({GROUP})V\n\n" + entry
    ), ".method public final ar()V")

    desc_target = f"    check-cast v0, {DESCRIBED_LIST}\n\n    iget-object v1, v0, {PREF}->r:Ljava/lang/String;"
    replace_once(
        fragment,
        desc_target,
        f"    check-cast v0, {DESCRIBED_LIST}\n\n"
        f"    invoke-static {{v0}}, {HELPER}->loadOptionDescriptions({DESCRIBED_LIST})V\n\n"
        f"    iget-object v1, v0, {PREF}->r:Ljava/lang/String;",
        f".method public final an({PREF})V",
    )

    brightness_ctrl = decoded / "smali/tfp.smali"
    replace_once(
        brightness_ctrl,
        ".method public final g(F)V\n    .locals 1\n\n    iget-object p0, p0, Ltfp;->b:Ljava/lang/Object;",
        ".method public final g(F)V\n"
        "    .locals 1\n\n"
        f"    invoke-static {{p1}}, {HELPER}->filterBrightness(F)F\n\n"
        "    move-result p1\n\n"
        "    iget-object p0, p0, Ltfp;->b:Ljava/lang/Object;",
    )

    settings_act = decoded / "smali_classes2/com/google/android/apps/camera/settings/activity/CameraGm3SettingsActivity.smali"
    replace_once(
        settings_act,
        "    invoke-super {p0}, Lhll;->onResume()V\n\n    return-void",
        "    invoke-super {p0}, Lhll;->onResume()V\n\n"
        f"    invoke-static {{p0}}, {HELPER}->applyDisplayBrightness(Landroid/app/Activity;)V\n\n"
        "    return-void",
        ".method protected final onResume()V",
    )

    pref_store = decoded / "smali/rgx.smali"
    replace_once(
        pref_store,
        ".method public final k(Ljava/lang/String;Z)V\n    .locals 4\n\n    iget-object v0, p0, Lrgx;->b:Ljava/lang/Object;",
        ".method public final k(Ljava/lang/String;Z)V\n"
        "    .locals 4\n\n"
        '    const-string v0, "pref_camera_max_brightness_key"\n\n'
        "    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_skip_bright\n\n"
        f"    invoke-static {{p2}}, {HELPER}->onBrightnessPrefChanged(Z)V\n\n"
        "    :cond_skip_bright\n"
        '    const-string v0, "pref_camera_raw_compression_key"\n\n'
        "    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_stock_raw_set\n\n"
        f"    invoke-static {{p2}}, {HELPER}->setUncompressedRaw(Z)V\n\n"
        "    return-void\n\n"
        "    :cond_stock_raw_set\n"
        "    iget-object v0, p0, Lrgx;->b:Ljava/lang/Object;",
    )
    replace_once(
        pref_store,
        ".method public final l(Ljava/lang/String;)Z\n    .locals 2\n\n    iget-object v0, p0, Lrgx;->b:Ljava/lang/Object;",
        ".method public final l(Ljava/lang/String;)Z\n"
        "    .locals 2\n\n"
        '    const-string v0, "pref_camera_raw_compression_key"\n\n'
        "    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_stock_raw_get\n\n"
        "    const/4 v0, 0x1\n\n"
        f"    invoke-static {{v0}}, {HELPER}->filterCompressDng(Z)Z\n\n"
        "    move-result v0\n\n"
        "    xor-int/lit8 v0, v0, 0x1\n\n"
        "    return v0\n\n"
        "    :cond_stock_raw_get\n"
        "    iget-object v0, p0, Lrgx;->b:Ljava/lang/Object;",
    )

    tuning_checks = "".join(
        f'    const-string v1, "{key}"\n'
        f"    invoke-virtual {{v1, v0}}, {STRING}->equals(Ljava/lang/Object;)Z\n"
        "    move-result v1\n"
        "    if-nez v1, :restart\n"
        for key in RESTART_TUNING_KEYS
    )
    prefs = f""".class public final {SETTINGS}
.super Ljava/lang/Object;

.method public static restartForTuning({PREF})V
    .locals 3
    iget-object v0, p0, {PREF}->r:{STRING}
{tuning_checks}
    return-void

    :restart
    iget-object v0, p0, {PREF}->j:{CTX}
    invoke-virtual {{v0}}, {CTX}->getPackageName(){STRING}
    move-result-object v1
    const-string v2, "com.android.camera.CameraLauncher"
    new-instance p0, Landroid/content/ComponentName;
    invoke-direct {{p0, v1, v2}}, Landroid/content/ComponentName;-><init>({STRING}{STRING})V
    invoke-static {{p0}}, Landroid/content/Intent;->makeRestartActivityTask(Landroid/content/ComponentName;)Landroid/content/Intent;
    move-result-object v1
    invoke-virtual {{v0, v1}}, {CTX}->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private static configure({PREF}{STRING}{TEXT}{TEXT}I)V
    .locals 4
    invoke-virtual {{p0, p1}}, {PREF}->J({STRING})V
    invoke-virtual {{p0, p2}}, {PREF}->P({TEXT})V
    invoke-virtual {{p0, p3}}, {PREF}->n({TEXT})V
    invoke-virtual {{p0, p4}}, {PREF}->H(I)V
    invoke-virtual {{p0}}, {PREF}->r()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {{v0}}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iget-object v2, p0, {PREF}->j:{CTX}
    const v3, 0x1010429
    filled-new-array {{v3}}, [I
    move-result-object v1
    invoke-virtual {{v2, v1}}, {CTX}->obtainStyledAttributes([I)Landroid/content/res/TypedArray;
    move-result-object v2
    const/4 v3, 0x0
    invoke-virtual {{v2, v3}}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object v1
    invoke-virtual {{v2}}, Landroid/content/res/TypedArray;->recycle()V
    if-eqz v1, :done
    invoke-virtual {{v0, v1}}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
    :done
    return-void
.end method

.method private static migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    .locals 2
    invoke-interface {{p0}}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object v0
    if-eqz v0, :done
    invoke-interface {{v0, p1}}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :done
    instance-of v1, v0, Ljava/lang/Boolean;
    if-nez v1, :done

    instance-of v1, v0, {STRING}
    if-eqz v1, :check_num
    check-cast v0, {STRING}
    const-string v1, "1"
    invoke-virtual {{v1, v0}}, {STRING}->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :true_val
    const-string v1, "true"
    invoke-virtual {{v1, v0}}, {STRING}->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :true_val
    const-string v1, "uncompressed"
    invoke-virtual {{v1, v0}}, {STRING}->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :true_val
    goto :false_val

    :check_num
    instance-of v1, v0, Ljava/lang/Number;
    if-eqz v1, :remove_val
    check-cast v0, Ljava/lang/Number;
    invoke-virtual {{v0}}, Ljava/lang/Number;->intValue()I
    move-result v0
    if-eqz v0, :false_val

    :true_val
    const/4 v0, 0x1
    goto :write_val

    :false_val
    const/4 v0, 0x0

    :write_val
    invoke-interface {{p0}}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {{v1, p1, v0}}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {{v1}}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void

    :remove_val
    invoke-interface {{p0}}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {{v1, p1}}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {{v1}}, Landroid/content/SharedPreferences$Editor;->apply()V

    :done
    return-void
.end method

.method private static migrateRawPreference({GROUP})V
    .locals 2
    iget-object v0, p0, {PREF}->k:Lgep;
    if-eqz v0, :done
    invoke-virtual {{v0}}, Lgep;->d()Landroid/content/SharedPreferences;
    move-result-object v0
    if-eqz v0, :done
    const-string v1, "pref_camera_raw_compression_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_camera_max_brightness_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_camera_focal_length_cycling_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_camera_raw_separate_folder_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_camera_timestamp_enabled_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_camera_timestamp_model_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_camera_timestamp_date_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_camera_timestamp_time_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_camera_timestamp_look_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    :done
    return-void
.end method

.method private static reserveSectionOrders({GROUP})V
    .locals 5
    iget-object v0, p0, {GROUP}->b:Ljava/util/List;
    invoke-static {{v0}}, Ljava/util/Collections;->sort(Ljava/util/List;)V
    const/4 v1, 0x0
    invoke-interface {{v0}}, Ljava/util/List;->size()I
    move-result v2
    :next
    if-ge v1, v2, :done
    invoke-interface {{v0, v1}}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, {PREF}
    shl-int/lit8 v4, v1, 0x2
    invoke-virtual {{v3, v4}}, {PREF}->L(I)V
    add-int/lit8 v1, v1, 0x1
    goto :next
    :done
    return-void
.end method

.method private static orderAfter({GROUP}{TEXT}I)I
    .locals 1
    invoke-virtual {{p0, p1}}, {GROUP}->l({TEXT}){PREF}
    move-result-object v0
    if-eqz v0, :append
    iget v0, v0, {PREF}->p:I
    add-int/2addr p2, v0
    return p2
    :append
    const v0, 0x7ffffff8
    add-int/2addr p2, v0
    return p2
.end method

.method private static removeRow({GROUP}{TEXT})V
    .locals 1
    invoke-virtual {{p0, p1}}, {GROUP}->l({TEXT}){PREF}
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {{p0, v0}}, {GROUP}->ag({PREF})Z
    :done
    return-void
.end method

.method public static addPreferences({GROUP})V
    .locals 9
    if-nez p0, :has_preferences
    return-void
    :has_preferences
    invoke-static {{p0}}, {SETTINGS}->migrateRawPreference({GROUP})V
    invoke-static {{p0}}, {SETTINGS}->reserveSectionOrders({GROUP})V
    iget-object v0, p0, {PREF}->j:{CTX}

"""
    prefs += f"""    const-string v2, "pref_category_general"
    invoke-virtual {{p0, v2}}, {GROUP}->l({TEXT}){PREF}
    move-result-object v6
    check-cast v6, {CATEGORY}
    if-eqz v6, :skip_photo_viewer
    new-instance v1, {LIST}
    invoke-direct {{v1, v0}}, {LIST}-><init>({CTX})V
"""
    prefs += config("pref_camera_photo_viewer", "Photo viewer",
                    "Choose the app that opens photos and videos from the camera thumbnail", "photo_viewer")
    prefs += f"""    invoke-static {{v1}}, {PHOTO_VIEWER}->populate({LIST})V
    invoke-virtual {{v6, v1}}, {GROUP}->ai({PREF})V

    :skip_photo_viewer
"""
    prefs += f"""    const-string v2, "pref_advanced_capture"
    invoke-virtual {{p0, v2}}, {GROUP}->l({TEXT}){PREF}
    move-result-object v6
    check-cast v6, {CATEGORY}
    if-nez v6, :add_max_brightness
    const-string v2, "pref_category_general"
    invoke-virtual {{p0, v2}}, {GROUP}->l({TEXT}){PREF}
    move-result-object v6
    check-cast v6, {CATEGORY}
    if-eqz v6, :skip_max_brightness

    :add_max_brightness
"""
    prefs += add_switch(
        "pref_camera_max_brightness_key",
        "Max display brightness",
        "Set display backlight to 100% in viewfinder for accurate low-light exposure preview",
        "brightness",
        False,
    )
    prefs += f"""    const/4 v2, 0x3
    invoke-virtual {{v1, v2}}, {PREF}->L(I)V

    :skip_max_brightness
"""
    prefs += add_category("pref_category_advanced_settings", "Advanced photo settings", PHOTO_CATEGORY, 1)
    prefs += f"    invoke-static {{v6}}, {HELPER}->addLutManagerPreference({CATEGORY})V\n\n"
    prefs += add_list(
        "pref_camera_jpeg_quality_key", "JPEG Quality",
        "quality", ("Maximum (100%)", "High (98%)", "Camera default (95%)"), ("100", "98", "95"),
        (
            "Keeps the most detail and uses the most storage.",
            "Keeps more detail with a smaller file than Maximum.",
            "Uses the camera’s usual JPEG settings.",
        ),
    )
    prefs += add_list(
        "pref_camera_noise_reduction_key", "Photo noise reduction",
        "texture", ("Camera default", "Light", "Off"), ("stock", "minimal", "off"),
        (
            "Uses the camera’s usual smoothing.",
            "Gently smooths noise in flat areas of saved photos while preserving edges.",
            "Keeps more texture. Noise may be more visible, especially in low light.",
        ),
    )
    prefs += add_list(
        "pref_camera_sharpness_key", "Photo sharpness",
        "detail", ("Camera default", "Natural", "Soft"), ("standard", "natural", "soft"),
        (
            "Uses the camera’s usual sharpening.",
            "Softens hard outlines slightly.",
            "Softens hard outlines for a gentler look.",
        ),
    )
    prefs += add_switch(
        "pref_camera_focal_length_cycling_key",
        "More zoom choices at 1×",
        "Tap 1× again to switch between three framings (24, 28, and 35 mm).",
        "camera",
        False,
    )
    prefs += add_switch(
        "pref_camera_raw_compression_key", "Uncompressed RAW",
        "Saves larger, uncompressed DNG files when on and smaller, compressed files when off. Applies when RAW capture is enabled.",
        "raw", False,
    )
    prefs += add_switch(
        "pref_camera_raw_separate_folder_key", "Separate folder for RAW photos",
        "Saves RAW photos in Pictures/Raw so you can manage them separately.",
        "raw", False,
    )
    prefs += add_category("pref_category_advanced_video", "Advanced video settings", VIDEO_CATEGORY, 1)
    prefs += add_list(
        "pref_video_sharpness_key", "Video sharpness",
        "detail", ("Camera default", "Fast", "Off"), ("stock", "reduced", "off"),
        (
            "Uses the camera’s usual sharpening.",
            "Uses the camera’s faster sharpening mode.",
            "Turns off added sharpening where supported.",
        ),
    )
    prefs += add_list(
        "pref_video_noise_reduction_key", "Video noise reduction",
        "texture", ("Camera default", "Fast", "Off"), ("stock", "minimal", "off"),
        (
            "Uses the camera’s usual smoothing.",
            "Uses the camera’s faster smoothing mode.",
            "Turns off added smoothing where supported. Grain may be more visible.",
        ),
    )
    prefs += add_list(
        "pref_video_bitrate_key", "Video quality",
        "video", ("Camera default", "High", "Ultra"), ("stock", "high", "ultra"),
        (
            "Uses the camera’s usual recording quality and file size.",
            "Keeps more detail in motion and uses more storage.",
            "Uses the highest available quality setting and the most storage.",
        ),
    )
    prefs += add_list(
        "pref_video_stabilization_mode_key", "Video stabilization",
        "stabilization", ("Camera default", "Lens only", "Off"), ("standard", "ois_only", "off"),
        (
            "Uses the stabilization mode selected in the camera.",
            "Uses the lens to reduce shake where supported.",
            "Turns off shake reduction where supported.",
        ),
    )
    prefs += add_category("pref_category_photo_timestamp", "", PHOTO_CATEGORY, 2)
    prefs += add_switch(
        "pref_camera_timestamp_enabled_key", "Photo timestamp", "Stamp saved photos with the details you choose",
        "camera", False,
    )
    prefs += "    move-object v7, v1\n    const/4 v8, 0x6\n    new-array v8, v8, [Landroidx/preference/Preference;\n\n"
    for index, (key, title, icon, default) in enumerate((
        ("model", "Phone model", "model", True),
        ("date", "Date", "date", True),
        ("time", "Time", "time", False),
        ("look", "Look name", "colors", False),
    )):
        prefs += add_switch(f"pref_camera_timestamp_{key}_key", title, "", icon, default)
        prefs += f"    const/4 v2, {index}\n    aput-object v1, v8, v2\n\n"
    prefs += add_list(
        "pref_camera_timestamp_date_format_key", "Date format",
        "date",
        (
            "System default",
            "10/12/26 (DD/MM/YY)",
            "12/10/26 (MM/DD/YY)",
            "2026-12-10 (YYYY-MM-DD)",
            "10 Dec 2026 (DD Mon YYYY)",
        ),
        ("auto", "dmy_slash", "mdy_slash", "ymd_dash", "d_mmm_y"),
        (
            "Uses your device’s default full date format.",
            "Short day/month/year format (e.g. 10/12/26).",
            "Short month/day/year format (e.g. 12/10/26).",
            "ISO year-month-day format (e.g. 2026-12-10).",
            "Compact day, month, and year format (e.g. 10 Dec 2026).",
        ),
    )
    prefs += "    const/4 v2, 0x4\n    aput-object v1, v8, v2\n\n"
    prefs += f"""    new-instance v1, {PREF}
    invoke-direct {{v1, v0}}, {PREF}-><init>({CTX})V
"""
    prefs += config("pref_camera_timestamp_signature_key", "Custom signature",
                    "Optional name or signature at the end", "detail")
    prefs += f"""    invoke-static {{v0}}, L{HELPER_PACKAGE}/TomtePhotoTimestamp;->getSignatureSummary({CTX}){STRING}
    move-result-object v2
    invoke-virtual {{v1, v2}}, {PREF}->n({TEXT})V
    new-instance v2, L{HELPER_PACKAGE}/TomteTimestampSignature;
    invoke-direct {{v2, v1}}, L{HELPER_PACKAGE}/TomteTimestampSignature;-><init>({PREF})V
    iput-object v2, v1, {PREF}->o:Lgdy;
    invoke-virtual {{v6, v1}}, {GROUP}->ai({PREF})V
    const/4 v2, 0x5
    aput-object v1, v8, v2

"""
    prefs += f"""    new-instance v1, {LISTENER}
    invoke-direct {{v1, v8}}, {LISTENER}-><init>([{PREF})V
    invoke-virtual {{v7, v1}}, {PREF}->K(Lgdx;)V
    iget-boolean v2, v7, Landroidx/preference/TwoStatePreference;->a:Z
    invoke-virtual {{v1, v2}}, {LISTENER}->show(Z)V

"""
    prefs += f"""

    const-string v2, "pref_category_help_and_feedback"
    invoke-virtual {{p0, v2}}, {GROUP}->l({TEXT}){PREF}
    move-result-object v6
    check-cast v6, {CATEGORY}
    if-nez v6, :show_about
    new-instance v6, {CATEGORY}
    invoke-direct {{v6, v0}}, {CATEGORY}-><init>({CTX})V

    :show_about
    const-string v2, "pref_launch_help"
    invoke-static {{v6, v2}}, {SETTINGS}->removeRow({GROUP}{TEXT})V
    const-string v2, "pref_launch_feedback"
    invoke-static {{v6, v2}}, {SETTINGS}->removeRow({GROUP}{TEXT})V
    const-string v2, "pref_category_about"
    invoke-virtual {{v6, v2}}, {PREF}->J({STRING})V
    const-string v2, "About"
    invoke-virtual {{v6, v2}}, {PREF}->P({TEXT})V
    const v2, 0x7ffffffe
    invoke-virtual {{v6, v2}}, {PREF}->L(I)V
    const/4 v2, 0x1
    invoke-virtual {{v6, v2}}, {PREF}->Q(Z)V
    invoke-virtual {{p0, v6}}, {GROUP}->ai({PREF})V

    new-instance v1, {PREF}
    invoke-direct {{v1, v0}}, {PREF}-><init>({CTX})V
"""
    prefs += config("pref_about_key", "Pixel Camera", f"version {stock_version} (v{patch_version})", "info")
    prefs += f"""    const/4 v2, 0x0
    invoke-virtual {{v1, v2}}, {PREF}->L(I)V
    invoke-virtual {{v6, v1}}, {GROUP}->ai({PREF})V
    return-void
.end method
"""
    listener = f""".class public final {LISTENER}
.super Ljava/lang/Object;
.implements Lgdx;

.field private final children:[{PREF}

.method public constructor <init>([{PREF})V
    .locals 0
    invoke-direct {{p0}}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, {LISTENER}->children:[{PREF}
    return-void
.end method

.method public show(Z)V
    .locals 4
    iget-object v0, p0, {LISTENER}->children:[{PREF}
    array-length v1, v0
    const/4 v2, 0x0
    :next
    if-ge v2, v1, :done
    aget-object v3, v0, v2
    invoke-virtual {{v3, p1}}, {PREF}->Q(Z)V
    add-int/lit8 v2, v2, 0x1
    goto :next
    :done
    return-void
.end method

.method public b({PREF}Ljava/lang/Object;)Z
    .locals 0
    check-cast p2, {BOOLEAN}
    invoke-virtual {{p2}}, {BOOLEAN}->booleanValue()Z
    move-result p2
    invoke-virtual {{p0, p2}}, {LISTENER}->show(Z)V
    const/4 p2, 0x1
    return p2
.end method
"""
    sig_listener = f""".class public final L{HELPER_PACKAGE}/TomteTimestampSignature;
.super Ljava/lang/Object;
.implements Lgdy;
.implements Ljava/lang/Runnable;

.field private final pref:{PREF}

.method public constructor <init>({PREF})V
    .locals 0
    invoke-direct {{p0}}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, L{HELPER_PACKAGE}/TomteTimestampSignature;->pref:{PREF}
    return-void
.end method

.method public a({PREF})Z
    .locals 1
    iget-object v0, p0, L{HELPER_PACKAGE}/TomteTimestampSignature;->pref:{PREF}
    iget-object v0, v0, {PREF}->j:{CTX}
    invoke-static {{v0, p0}}, L{HELPER_PACKAGE}/TomtePhotoTimestamp;->showSignatureDialog({CTX}Ljava/lang/Runnable;)V
    const/4 v0, 0x1
    return v0
.end method

.method public run()V
    .locals 2
    iget-object v0, p0, L{HELPER_PACKAGE}/TomteTimestampSignature;->pref:{PREF}
    iget-object v1, v0, {PREF}->j:{CTX}
    invoke-static {{v1}}, L{HELPER_PACKAGE}/TomtePhotoTimestamp;->getSignatureSummary({CTX}){STRING}
    move-result-object v1
    invoke-virtual {{v0, v1}}, {PREF}->n({TEXT})V
    return-void
.end method
"""
    helper_dir = decoded / "smali_classes3" / HELPER_PACKAGE
    (helper_dir / "TomteCameraSettings.smali").write_text(prefs, encoding="utf-8")
    (helper_dir / "TomteTimestampVisibility.smali").write_text(listener, encoding="utf-8")
    (helper_dir / "TomteTimestampSignature.smali").write_text(sig_listener, encoding="utf-8")
    viewer = Path(__file__).with_name("photo_viewer_113.smali").read_text(encoding="utf-8")
    (helper_dir / "TomtePhotoViewer.smali").write_text(viewer, encoding="utf-8")
