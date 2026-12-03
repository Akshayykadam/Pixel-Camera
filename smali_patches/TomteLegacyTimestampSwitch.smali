.class public final Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;
.super Landroid/preference/SwitchPreference;
.source "TomteLegacyTimestampSwitch.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final DETAIL_KEYS:[Ljava/lang/String;


# instance fields
.field private final details:[Landroid/preference/Preference;

.field private final handler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 13
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "pref_camera_timestamp_model_key"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "pref_camera_timestamp_date_key"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "pref_camera_timestamp_time_key"

    aput-object v2, v0, v1

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->DETAIL_KEYS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Landroid/preference/SwitchPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 19
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->handler:Landroid/os/Handler;

    .line 20
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->DETAIL_KEYS:[Ljava/lang/String;

    array-length p1, p1

    new-array p1, p1, [Landroid/preference/Preference;

    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->details:[Landroid/preference/Preference;

    .line 24
    return-void
.end method

.method private refresh()V
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 46
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 47
    return-void
.end method


# virtual methods
.method protected onAttachedToActivity()V
    .locals 0

    .line 28
    invoke-super {p0}, Landroid/preference/SwitchPreference;->onAttachedToActivity()V

    .line 29
    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->refresh()V

    .line 30
    return-void
.end method

.method protected onPrepareForRemoval()V
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 35
    invoke-super {p0}, Landroid/preference/SwitchPreference;->onPrepareForRemoval()V

    .line 36
    return-void
.end method

.method public run()V
    .locals 4

    .line 51
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->getParent()Landroid/preference/PreferenceGroup;

    move-result-object v0

    .line 52
    if-nez v0, :cond_0

    return-void

    .line 53
    :cond_0
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->DETAIL_KEYS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_4

    .line 54
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->DETAIL_KEYS:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Landroid/preference/PreferenceGroup;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v2

    .line 55
    if-eqz v2, :cond_1

    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->details:[Landroid/preference/Preference;

    aput-object v2, v3, v1

    .line 56
    :cond_1
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->isChecked()Z

    move-result v3

    if-eqz v3, :cond_2

    if-nez v2, :cond_2

    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->details:[Landroid/preference/Preference;

    aget-object v3, v3, v1

    if-eqz v3, :cond_2

    .line 57
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->details:[Landroid/preference/Preference;

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Landroid/preference/PreferenceGroup;->addPreference(Landroid/preference/Preference;)Z

    goto :goto_1

    .line 58
    :cond_2
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->isChecked()Z

    move-result v3

    if-nez v3, :cond_3

    if-eqz v2, :cond_3

    .line 59
    invoke-virtual {v0, v2}, Landroid/preference/PreferenceGroup;->removePreference(Landroid/preference/Preference;)Z

    .line 53
    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 62
    :cond_4
    return-void
.end method

.method public setChecked(Z)V
    .locals 0

    .line 40
    invoke-super {p0, p1}, Landroid/preference/SwitchPreference;->setChecked(Z)V

    .line 41
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->handler:Landroid/os/Handler;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->getParent()Landroid/preference/PreferenceGroup;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLegacyTimestampSwitch;->refresh()V

    .line 42
    :cond_0
    return-void
.end method
