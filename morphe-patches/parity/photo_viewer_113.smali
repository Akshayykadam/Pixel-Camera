.class public final Lcom/google/android/patch/cameralooks/TomtePhotoViewer;
.super Ljava/lang/Object;
.source "TomtePhotoViewer.java"


# static fields
.field private static final ACTION_LEGACY_REVIEW:Ljava/lang/String; = "com.android.camera.action.REVIEW"

.field private static final ACTION_MARS_REVIEW:Ljava/lang/String; = "com.google.android.apps.photos.mars.api.ACTION_REVIEW"

.field private static final ACTION_MARS_REVIEW_SECURE:Ljava/lang/String; = "com.google.android.apps.photos.mars.api.ACTION_REVIEW_SECURE"

.field private static final ACTION_REVIEW:Ljava/lang/String; = "android.provider.action.REVIEW"

.field private static final ACTION_REVIEW_SECURE:Ljava/lang/String; = "android.provider.action.REVIEW_SECURE"

.field private static final EXTRA_PROCESSING_URI:Ljava/lang/String; = "processing_uri_intent_extra"

.field public static final KEY:Ljava/lang/String; = "pref_camera_photo_viewer"

.field private static final LABEL_AUTO:Ljava/lang/String; = "Google Photos (auto)"

.field private static final LABEL_SYSTEM_DEFAULT:Ljava/lang/String; = "System default"

.field private static final PROBE_URI:Ljava/lang/String; = "content://media/external/images/media/0"

.field private static final STOCK_PHOTOS_PKG:Ljava/lang/String; = "com.google.android.apps.photos"

.field private static final VALUE_AUTO:Ljava/lang/String; = ""

.field private static final VALUE_SYSTEM_DEFAULT:Ljava/lang/String; = "__system_default__"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static canOpenImages(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .registers 8

    .line 107
    const-string v0, "android.intent.action.VIEW"

    const-string v1, "image/jpeg"

    const/4 v2, 0x1

    invoke-static {p0, p1, v0, v1, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->canResolve(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_2d

    .line 108
    const-string v3, "image/*"

    const/4 v4, 0x0

    invoke-static {p0, p1, v0, v3, v4}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->canResolve(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_2d

    .line 109
    const-string v0, "android.provider.action.REVIEW"

    invoke-static {p0, p1, v0, v3, v4}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->canResolve(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_2d

    .line 110
    invoke-static {p0, p1, v0, v1, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->canResolve(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_2d

    .line 111
    const-string v0, "com.android.camera.action.REVIEW"

    invoke-static {p0, p1, v0, v3, v4}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->canResolve(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_2b

    goto :goto_2d

    :cond_2b
    move v2, v4

    goto :goto_2e

    :cond_2d
    :goto_2d
    nop

    .line 107
    :goto_2e
    return v2
.end method

.method private static canResolve(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 7

    .line 89
    const/4 v0, 0x0

    if-eqz p0, :cond_2f

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_2f

    .line 93
    :cond_a
    :try_start_a
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 94
    invoke-virtual {v1, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 95
    if-eqz p4, :cond_20

    if-eqz p3, :cond_20

    .line 96
    const-string p1, "content://media/external/images/media/0"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v1, p1, p3}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_25

    .line 97
    :cond_20
    if-eqz p3, :cond_25

    .line 98
    invoke-virtual {v1, p3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 100
    :cond_25
    :goto_25
    invoke-virtual {v1, p0}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p0
    :try_end_29
    .catchall {:try_start_a .. :try_end_29} :catchall_2d

    if-eqz p0, :cond_2c

    const/4 v0, 0x1

    :cond_2c
    return v0

    .line 101
    :catchall_2d
    move-exception p0

    .line 102
    return v0

    .line 90
    :cond_2f
    :goto_2f
    return v0
.end method

.method private static collectPackages(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/ArrayList;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/pm/PackageManager;",
            "Landroid/content/Intent;",
            "I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 153
    invoke-static {p1, p2, p3}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->querySafe(Landroid/content/pm/PackageManager;Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p2

    .line 154
    const/4 p3, 0x0

    :goto_5
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-ge p3, v0, :cond_42

    .line 155
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 156
    if-eqz v0, :cond_3f

    iget-object v1, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v1, :cond_18

    .line 157
    goto :goto_3f

    .line 159
    :cond_18
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 160
    iget-boolean v1, v0, Landroid/content/pm/ActivityInfo;->exported:Z

    if-eqz v1, :cond_3f

    iget-object v1, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 161
    goto :goto_3f

    .line 163
    :cond_27
    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 164
    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->isExcludedPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3f

    invoke-static {p1, v0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->isPackageEnabled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_36

    .line 165
    goto :goto_3f

    .line 167
    :cond_36
    invoke-virtual {p4, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3f

    .line 168
    invoke-virtual {p4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 154
    :cond_3f
    :goto_3f
    add-int/lit8 p3, p3, 0x1

    goto :goto_5

    .line 171
    :cond_42
    return-void
.end method

.method private static findFallbackGalleryPackage(Landroid/content/Context;)Ljava/lang/String;
    .registers 7

    .line 215
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 216
    return-object v0

    .line 218
    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 219
    if-nez v1, :cond_b

    .line 220
    return-object v0

    .line 222
    :cond_b
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 223
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.provider.action.REVIEW"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 224
    const-string v4, "content://media/external/images/media/0"

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const-string v5, "image/jpeg"

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 225
    const/4 v4, 0x0

    invoke-static {p0, v1, v3, v4, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->collectPackages(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/ArrayList;)V

    .line 226
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->imageProbe()Landroid/content/Intent;

    move-result-object v3

    const/high16 v5, 0x10000

    invoke-static {p0, v1, v3, v5, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->collectPackages(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/ArrayList;)V

    .line 227
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3c

    .line 228
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 230
    :cond_3c
    return-object v0
.end method

.method private static findGooglePhotosPackage(Landroid/content/Context;)Ljava/lang/String;
    .registers 10

    .line 174
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 175
    return-object v0

    .line 177
    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 178
    if-nez v1, :cond_b

    .line 179
    return-object v0

    .line 182
    :cond_b
    const-string v2, "com.google.android.apps.photos"

    invoke-static {v1, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->isPackageEnabled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1a

    invoke-static {v1, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->canOpenImages(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1a

    .line 183
    return-object v2

    .line 186
    :cond_1a
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 187
    new-instance v3, Landroid/content/Intent;

    const-string v4, "com.google.android.apps.photos.mars.api.ACTION_REVIEW"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 188
    const-string v5, "image/*"

    invoke-virtual {v3, v5}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 189
    const/4 v6, 0x0

    invoke-static {p0, v1, v3, v6, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->collectPackages(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/ArrayList;)V

    .line 190
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v1, v3, v6, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->collectPackages(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/ArrayList;)V

    .line 191
    new-instance v3, Landroid/content/Intent;

    const-string v4, "com.google.android.apps.photos.mars.api.ACTION_REVIEW_SECURE"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 192
    invoke-virtual {v3, v5}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 193
    invoke-static {p0, v1, v3, v6, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->collectPackages(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/ArrayList;)V

    .line 194
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_51

    .line 195
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 198
    :cond_51
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.provider.action.REVIEW"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 199
    const-string v7, "content://media/external/images/media/0"

    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    const-string v8, "image/jpeg"

    invoke-virtual {v3, v7, v8}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 200
    invoke-static {p0, v1, v3, v6, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->collectPackages(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/ArrayList;)V

    .line 201
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 202
    invoke-virtual {v3, v5}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 203
    invoke-static {p0, v1, v3, v6, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->collectPackages(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/ArrayList;)V

    .line 204
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->imageProbe()Landroid/content/Intent;

    move-result-object v3

    const/high16 v4, 0x10000

    invoke-static {p0, v1, v3, v4, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->collectPackages(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/ArrayList;)V

    .line 205
    nop

    :goto_7b
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-ge v6, p0, :cond_91

    .line 206
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 207
    invoke-static {v1, p0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->isGooglePhotosPackage(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8e

    .line 208
    return-object p0

    .line 205
    :cond_8e
    add-int/lit8 v6, v6, 0x1

    goto :goto_7b

    .line 211
    :cond_91
    return-object v0
.end method

.method private static getAppLabel(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 487
    if-eqz p0, :cond_22

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_22

    .line 491
    :cond_9
    const/4 v0, 0x0

    :try_start_a
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 492
    if-eqz v0, :cond_1f

    .line 493
    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0

    .line 494
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 495
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1e
    .catchall {:try_start_a .. :try_end_1e} :catchall_20

    return-object p0

    .line 499
    :cond_1f
    goto :goto_21

    .line 498
    :catchall_20
    move-exception p0

    .line 500
    :goto_21
    return-object p1

    .line 488
    :cond_22
    :goto_22
    if-eqz p1, :cond_25

    goto :goto_27

    :cond_25
    const-string p1, ""

    :goto_27
    return-object p1
.end method

.method private static getProcessingUri(Landroid/content/Intent;)Landroid/net/Uri;
    .registers 4

    .line 437
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_2
    .catchall {:try_start_0 .. :try_end_2} :catchall_18

    const/16 v1, 0x21

    const-string v2, "processing_uri_intent_extra"

    if-lt v0, v1, :cond_11

    .line 438
    :try_start_8
    const-class v0, Landroid/net/Uri;

    invoke-virtual {p0, v2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/Uri;

    return-object p0

    .line 440
    :cond_11
    invoke-virtual {p0, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Landroid/net/Uri;
    :try_end_17
    .catchall {:try_start_8 .. :try_end_17} :catchall_18

    return-object p0

    .line 441
    :catchall_18
    move-exception p0

    .line 442
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getSummaryForValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 4

    .line 504
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->normalizePref(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 505
    const-string v0, ""

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "Google Photos (auto)"

    if-eqz v0, :cond_f

    .line 506
    return-object v1

    .line 508
    :cond_f
    const-string v0, "__system_default__"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 509
    const-string p0, "System default"

    return-object p0

    .line 511
    :cond_1a
    if-nez p0, :cond_1d

    .line 512
    return-object p1

    .line 514
    :cond_1d
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 515
    if-eqz p0, :cond_2f

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->isPackageEnabled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2a

    goto :goto_2f

    .line 518
    :cond_2a
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->getAppLabel(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 516
    :cond_2f
    :goto_2f
    return-object v1
.end method

.method public static handleReview(Landroid/app/Activity;Landroid/content/Intent;Z)Z
    .registers 14

    .line 352
    const/4 v0, 0x0

    if-eqz p0, :cond_101

    if-nez p1, :cond_7

    goto/16 :goto_101

    .line 355
    :cond_7
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 356
    if-nez v1, :cond_e

    .line 357
    return v0

    .line 359
    :cond_e
    invoke-static {p0, p2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->isEffectivelyLocked(Landroid/app/Activity;Z)Z

    move-result p2

    .line 360
    invoke-static {p0, p2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->resolveTarget(Landroid/app/Activity;Z)Ljava/lang/String;

    move-result-object v2

    .line 361
    if-nez v2, :cond_19

    .line 362
    return v0

    .line 366
    :cond_19
    const-string v3, "__system_default__"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "android.provider.action.REVIEW_SECURE"

    const/4 v6, 0x1

    if-nez v4, :cond_63

    invoke-static {v1, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->isGooglePhotosPackage(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_63

    .line 368
    :try_start_2a
    invoke-virtual {p1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 369
    invoke-virtual {p1, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 370
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3
    :try_end_34
    .catchall {:try_start_2a .. :try_end_34} :catchall_61

    .line 371
    if-eqz v3, :cond_3b

    .line 373
    :try_start_36
    invoke-virtual {p0, v2, v3, v6}, Landroid/app/Activity;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_3a

    .line 375
    goto :goto_3b

    .line 374
    :catchall_3a
    move-exception v3

    .line 377
    :cond_3b
    :goto_3b
    :try_start_3b
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->getProcessingUri(Landroid/content/Intent;)Landroid/net/Uri;

    move-result-object v3
    :try_end_3f
    .catchall {:try_start_3b .. :try_end_3f} :catchall_61

    .line 378
    if-eqz v3, :cond_46

    .line 380
    :try_start_41
    invoke-virtual {p0, v2, v3, v6}, Landroid/app/Activity;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V
    :try_end_44
    .catchall {:try_start_41 .. :try_end_44} :catchall_45

    .line 382
    goto :goto_46

    .line 381
    :catchall_45
    move-exception p0

    .line 384
    :cond_46
    :goto_46
    :try_start_46
    invoke-virtual {p1, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p0
    :try_end_4a
    .catchall {:try_start_46 .. :try_end_4a} :catchall_61

    if-nez p0, :cond_60

    .line 385
    const-string p0, "android.provider.action.REVIEW"

    if-eqz p2, :cond_51

    goto :goto_52

    :cond_51
    move-object v5, p0

    :goto_52
    :try_start_52
    invoke-virtual {p1, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 386
    invoke-virtual {p1, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v1

    if-nez v1, :cond_60

    if-eqz p2, :cond_60

    .line 387
    invoke-virtual {p1, p0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;
    :try_end_60
    .catchall {:try_start_52 .. :try_end_60} :catchall_61

    .line 391
    :cond_60
    goto :goto_62

    .line 390
    :catchall_61
    move-exception p0

    .line 392
    :goto_62
    return v0

    .line 396
    :cond_63
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v4

    .line 397
    if-eqz v4, :cond_100

    const-string v7, "content"

    invoke-virtual {v4}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_77

    goto/16 :goto_100

    .line 401
    :cond_77
    if-nez p2, :cond_b4

    .line 402
    const-string v7, "processing_uri_intent_extra"

    invoke-virtual {p1, v7}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v7

    .line 403
    invoke-virtual {v4}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v8

    .line 404
    const-string v9, "media"

    invoke-virtual {v4}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9b

    if-eqz v8, :cond_9b

    .line 405
    const-string v9, "/images/media/"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_9b

    move v8, v6

    goto :goto_9c

    :cond_9b
    move v8, v0

    .line 406
    :goto_9c
    if-eqz v8, :cond_a4

    invoke-static {p0, v4}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->isPublishedImage(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v9

    if-eqz v9, :cond_a8

    :cond_a4
    if-eqz v7, :cond_b4

    if-nez v8, :cond_b4

    .line 407
    :cond_a8
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->processingMessage(Landroid/content/Context;Landroid/content/Intent;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 408
    return v6

    .line 413
    :cond_b4
    :try_start_b4
    invoke-virtual {p1, p0}, Landroid/content/Intent;->resolveType(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 414
    if-eqz p1, :cond_fd

    const-string v7, "image/"

    invoke-virtual {p1, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_cb

    const-string v7, "video/"

    invoke-virtual {p1, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_cb

    goto :goto_fd

    .line 417
    :cond_cb
    new-instance v7, Landroid/content/Intent;
    :try_end_cd
    .catchall {:try_start_b4 .. :try_end_cd} :catchall_fe

    const-string v8, "android.intent.action.VIEW"

    if-eqz p2, :cond_d2

    goto :goto_d3

    :cond_d2
    move-object v5, v8

    :goto_d3
    :try_start_d3
    invoke-direct {v7, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 418
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_df

    .line 419
    invoke-virtual {v7, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 421
    :cond_df
    invoke-virtual {v7, v4, p1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 422
    invoke-virtual {v7, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 423
    const-string p1, "media_uri"

    invoke-static {p1, v4}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v7, p1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    .line 424
    if-eqz p2, :cond_f9

    invoke-virtual {v7, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p1

    if-nez p1, :cond_f9

    .line 425
    invoke-virtual {v7, v8}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 427
    :cond_f9
    invoke-virtual {p0, v7}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_fc
    .catchall {:try_start_d3 .. :try_end_fc} :catchall_fe

    .line 428
    return v6

    .line 415
    :cond_fd
    :goto_fd
    return v0

    .line 429
    :catchall_fe
    move-exception p0

    .line 430
    return v0

    .line 398
    :cond_100
    :goto_100
    return v0

    .line 353
    :cond_101
    :goto_101
    return v0
.end method

.method private static imageProbe()Landroid/content/Intent;
    .registers 3

    .line 55
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 56
    const-string v1, "content://media/external/images/media/0"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "image/jpeg"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 57
    return-object v0
.end method

.method private static isEffectivelyLocked(Landroid/app/Activity;Z)Z
    .registers 4

    .line 268
    const/4 v0, 0x1

    if-eqz p1, :cond_4

    .line 269
    return v0

    .line 271
    :cond_4
    const/4 p1, 0x0

    if-nez p0, :cond_8

    .line 272
    return p1

    .line 275
    :cond_8
    :try_start_8
    const-class v1, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/KeyguardManager;

    .line 276
    if-eqz p0, :cond_19

    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result p0
    :try_end_16
    .catchall {:try_start_8 .. :try_end_16} :catchall_1b

    if-eqz p0, :cond_19

    goto :goto_1a

    :cond_19
    move v0, p1

    :goto_1a
    return v0

    .line 277
    :catchall_1b
    move-exception p0

    .line 278
    return p1
.end method

.method private static isExcludedPackage(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4

    .line 61
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    .line 62
    return v1

    .line 64
    :cond_8
    if-eqz p0, :cond_15

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_15

    .line 65
    return v1

    .line 67
    :cond_15
    const-string p0, "com.google.android.GoogleCamera"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static isGooglePhotosPackage(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .registers 9

    .line 115
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 116
    return v1

    .line 118
    :cond_8
    const-string v0, "com.google.android.apps.photos"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_12

    .line 119
    return v2

    .line 121
    :cond_12
    const-string v0, "com.google.android.apps.photos."

    if-nez p0, :cond_1b

    .line 122
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 124
    :cond_1b
    const-string v3, "com.google.android.apps.photos.mars.api.ACTION_REVIEW"

    const-string v4, "image/*"

    invoke-static {p0, p1, v3, v4, v1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->canResolve(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_78

    .line 125
    const/4 v5, 0x0

    invoke-static {p0, p1, v3, v5, v1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->canResolve(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_78

    .line 126
    const-string v3, "com.google.android.apps.photos.mars.api.ACTION_REVIEW_SECURE"

    invoke-static {p0, p1, v3, v4, v1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->canResolve(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_78

    .line 127
    invoke-static {p0, p1, v3, v5, v1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->canResolve(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_3b

    goto :goto_78

    .line 130
    :cond_3b
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 131
    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_55

    const-string v0, ".photos"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_55

    const-string v0, "photos"

    invoke-virtual {v3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_76

    .line 132
    :cond_55
    const-string v0, "android.provider.action.REVIEW"

    invoke-static {p0, p1, v0, v4, v1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->canResolve(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_77

    .line 133
    const-string v3, "image/jpeg"

    invoke-static {p0, p1, v0, v3, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->canResolve(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_77

    .line 134
    const-string v0, "com.android.camera.action.REVIEW"

    invoke-static {p0, p1, v0, v4, v1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->canResolve(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_77

    .line 135
    const-string v0, "android.provider.action.REVIEW_SECURE"

    invoke-static {p0, p1, v0, v4, v1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->canResolve(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_76

    goto :goto_77

    .line 138
    :cond_76
    return v1

    .line 136
    :cond_77
    :goto_77
    return v2

    .line 128
    :cond_78
    :goto_78
    return v2
.end method

.method private static isPackageEnabled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .registers 4

    .line 71
    const/4 v0, 0x0

    if-eqz p0, :cond_27

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_27

    .line 75
    :cond_a
    :try_start_a
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 76
    if-eqz v1, :cond_24

    iget-boolean v1, v1, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-nez v1, :cond_15

    goto :goto_24

    .line 79
    :cond_15
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getApplicationEnabledSetting(Ljava/lang/String;)I

    move-result p0
    :try_end_19
    .catchall {:try_start_a .. :try_end_19} :catchall_25

    .line 80
    const/4 p1, 0x2

    if-eq p0, p1, :cond_23

    const/4 p1, 0x3

    if-eq p0, p1, :cond_23

    const/4 p1, 0x4

    if-eq p0, p1, :cond_23

    const/4 v0, 0x1

    :cond_23
    return v0

    .line 77
    :cond_24
    :goto_24
    return v0

    .line 83
    :catchall_25
    move-exception p0

    .line 84
    return v0

    .line 72
    :cond_27
    :goto_27
    return v0
.end method

.method private static isPublishedImage(Landroid/content/Context;Landroid/net/Uri;)Z
    .registers 10

    .line 470
    nop

    .line 472
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string p0, "is_pending"

    const-string v3, "_size"

    filled-new-array {p0, v3}, [Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 474
    if-eqz v1, :cond_37

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_37

    .line 475
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result p0

    if-nez p0, :cond_31

    const/4 p0, 0x1

    invoke-interface {v1, p0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_3a

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-lez p1, :cond_31

    move v0, p0

    .line 479
    :cond_31
    if-eqz v1, :cond_36

    .line 480
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 475
    :cond_36
    return v0

    .line 479
    :cond_37
    if-eqz v1, :cond_40

    .line 480
    goto :goto_3d

    .line 477
    :catchall_3a
    move-exception p0

    .line 479
    if-eqz v1, :cond_40

    .line 480
    :goto_3d
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 483
    :cond_40
    return v0
.end method

.method private static normalizePref(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 254
    const-string v0, ""

    if-nez p0, :cond_5

    .line 255
    return-object v0

    .line 257
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 258
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    .line 259
    return-object v0

    .line 261
    :cond_10
    const-string v0, "default"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "__system_default__"

    if-nez v0, :cond_22

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_22

    .line 264
    :cond_21
    return-object p0

    .line 262
    :cond_22
    :goto_22
    return-object v1
.end method

.method public static populate(Landroidx/preference/ListPreference;)V
    .registers 13

    .line 522
    if-eqz p0, :cond_144

    iget-object v0, p0, Landroidx/preference/ListPreference;->j:Landroid/content/Context;

    if-nez v0, :cond_8

    goto/16 :goto_144

    .line 525
    :cond_8
    iget-object v0, p0, Landroidx/preference/ListPreference;->j:Landroid/content/Context;

    .line 526
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 527
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 528
    const/4 v3, 0x0

    if-eqz v1, :cond_74

    .line 529
    const-string v4, "com.google.android.apps.photos"

    invoke-static {v1, v4}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->isPackageEnabled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_27

    invoke-static {v1, v4}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->canOpenImages(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_27

    .line 530
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 532
    :cond_27
    new-instance v4, Landroid/content/Intent;

    const-string v5, "com.google.android.apps.photos.mars.api.ACTION_REVIEW"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 533
    const-string v6, "image/*"

    invoke-virtual {v4, v6}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 534
    invoke-static {v0, v1, v4, v3, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->collectPackages(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/ArrayList;)V

    .line 535
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1, v4, v3, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->collectPackages(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/ArrayList;)V

    .line 537
    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.provider.action.REVIEW"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 538
    const-string v7, "content://media/external/images/media/0"

    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    const-string v8, "image/jpeg"

    invoke-virtual {v4, v7, v8}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 539
    invoke-static {v0, v1, v4, v3, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->collectPackages(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/ArrayList;)V

    .line 540
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 541
    invoke-virtual {v4, v6}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 542
    invoke-static {v0, v1, v4, v3, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->collectPackages(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/ArrayList;)V

    .line 544
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->imageProbe()Landroid/content/Intent;

    move-result-object v4

    const/high16 v5, 0x10000

    invoke-static {v0, v1, v4, v5, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->collectPackages(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/ArrayList;)V

    .line 545
    new-instance v4, Landroid/content/Intent;

    const-string v7, "android.intent.action.VIEW"

    invoke-direct {v4, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 546
    invoke-virtual {v4, v6}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 547
    invoke-static {v0, v1, v4, v5, v2}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->collectPackages(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/Intent;ILjava/util/ArrayList;)V

    .line 550
    :cond_74
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    .line 551
    new-array v5, v4, [Ljava/lang/String;

    .line 552
    new-array v6, v4, [Ljava/lang/String;

    .line 553
    move v7, v3

    :goto_7d
    if-ge v7, v4, :cond_92

    .line 554
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    aput-object v8, v5, v7

    .line 555
    aget-object v8, v5, v7

    invoke-static {v1, v8}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->getAppLabel(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    .line 553
    add-int/lit8 v7, v7, 0x1

    goto :goto_7d

    .line 559
    :cond_92
    const/4 v1, 0x1

    move v2, v1

    :goto_94
    if-ge v2, v4, :cond_c5

    .line 560
    aget-object v7, v5, v2

    .line 561
    aget-object v8, v6, v2

    .line 562
    add-int/lit8 v9, v2, -0x1

    .line 563
    :goto_9c
    if-ltz v9, :cond_bc

    .line 564
    aget-object v10, v6, v9

    invoke-virtual {v10, v8}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v10

    .line 565
    if-nez v10, :cond_ac

    .line 566
    aget-object v10, v5, v9

    invoke-virtual {v10, v7}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v10

    .line 568
    :cond_ac
    if-gtz v10, :cond_af

    .line 569
    goto :goto_bc

    .line 571
    :cond_af
    add-int/lit8 v10, v9, 0x1

    aget-object v11, v5, v9

    aput-object v11, v5, v10

    .line 572
    aget-object v11, v6, v9

    aput-object v11, v6, v10

    .line 573
    add-int/lit8 v9, v9, -0x1

    .line 574
    goto :goto_9c

    .line 575
    :cond_bc
    :goto_bc
    add-int/lit8 v9, v9, 0x1

    aput-object v7, v5, v9

    .line 576
    aput-object v8, v6, v9

    .line 559
    add-int/lit8 v2, v2, 0x1

    goto :goto_94

    .line 580
    :cond_c5
    new-array v2, v4, [Ljava/lang/String;

    .line 581
    move v7, v3

    :goto_c8
    if-ge v7, v4, :cond_10c

    .line 582
    nop

    .line 583
    move v8, v3

    :goto_cc
    if-ge v8, v4, :cond_e0

    .line 584
    if-eq v7, v8, :cond_dd

    aget-object v9, v6, v7

    aget-object v10, v6, v8

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_dd

    .line 585
    nop

    .line 586
    move v8, v1

    goto :goto_e1

    .line 583
    :cond_dd
    add-int/lit8 v8, v8, 0x1

    goto :goto_cc

    :cond_e0
    move v8, v3

    .line 589
    :goto_e1
    if-eqz v8, :cond_105

    aget-object v8, v6, v7

    aget-object v9, v5, v7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, " ("

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ")"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_107

    :cond_105
    aget-object v8, v6, v7

    :goto_107
    aput-object v8, v2, v7

    .line 581
    add-int/lit8 v7, v7, 0x1

    goto :goto_c8

    .line 592
    :cond_10c
    add-int/lit8 v6, v4, 0x2

    new-array v7, v6, [Ljava/lang/CharSequence;

    .line 593
    new-array v6, v6, [Ljava/lang/CharSequence;

    .line 594
    const-string v8, "Google Photos (auto)"

    aput-object v8, v7, v3

    .line 595
    const-string v8, ""

    aput-object v8, v6, v3

    .line 596
    const-string v9, "System default"

    aput-object v9, v7, v1

    .line 597
    const-string v9, "__system_default__"

    aput-object v9, v6, v1

    .line 598
    nop

    :goto_123
    if-ge v3, v4, :cond_132

    .line 599
    add-int/lit8 v1, v3, 0x2

    aget-object v9, v2, v3

    aput-object v9, v7, v1

    .line 600
    aget-object v9, v5, v3

    aput-object v9, v6, v1

    .line 598
    add-int/lit8 v3, v3, 0x1

    goto :goto_123

    .line 603
    :cond_132
    iput-object v8, p0, Landroidx/preference/ListPreference;->v:Ljava/lang/Object;

    .line 604
    iput-object v7, p0, Landroidx/preference/ListPreference;->g:[Ljava/lang/CharSequence;

    .line 605
    iput-object v6, p0, Landroidx/preference/ListPreference;->h:[Ljava/lang/CharSequence;

    .line 607
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->readPreference(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 608
    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->getSummaryForValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/preference/ListPreference;->n(Ljava/lang/CharSequence;)V

    .line 609
    return-void

    .line 523
    :cond_144
    :goto_144
    return-void
.end method

.method private static processingMessage(Landroid/content/Context;Landroid/content/Intent;)Ljava/lang/CharSequence;
    .registers 8

    .line 447
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->getProcessingUri(Landroid/content/Intent;)Landroid/net/Uri;

    move-result-object v1

    .line 448
    if-eqz p0, :cond_3e

    if-eqz v1, :cond_3e

    .line 449
    nop

    .line 451
    const/4 p1, 0x0

    :try_start_a
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string p0, "processing_text"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 453
    if-eqz p1, :cond_35

    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_35

    .line 454
    const/4 p0, 0x0

    invoke-interface {p1, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 455
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_2c
    .catchall {:try_start_a .. :try_end_2c} :catchall_38

    if-nez v0, :cond_35

    .line 456
    nop

    .line 461
    if-eqz p1, :cond_34

    .line 462
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 456
    :cond_34
    return-object p0

    .line 461
    :cond_35
    if-eqz p1, :cond_3e

    .line 462
    goto :goto_3b

    .line 459
    :catchall_38
    move-exception p0

    .line 461
    if-eqz p1, :cond_3e

    .line 462
    :goto_3b
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 466
    :cond_3e
    const-string p0, "Photo is still saving. Tap again when it\u2019s ready."

    return-object p0
.end method

.method private static querySafe(Landroid/content/pm/PackageManager;Landroid/content/Intent;I)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/PackageManager;",
            "Landroid/content/Intent;",
            "I)",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation

    .line 143
    :try_start_0
    invoke-virtual {p0, p1, p2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_8

    .line 144
    if-eqz p0, :cond_7

    .line 145
    return-object p0

    .line 148
    :cond_7
    goto :goto_9

    .line 147
    :catchall_8
    move-exception p0

    .line 149
    :goto_9
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private static readPreference(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    .line 235
    const-string v0, "pref_camera_photo_viewer"

    :try_start_2
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 236
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_11

    .line 237
    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->normalizePref(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_10
    .catchall {:try_start_2 .. :try_end_10} :catchall_12

    return-object p0

    .line 240
    :cond_11
    goto :goto_13

    .line 239
    :catchall_12
    move-exception v1

    .line 241
    :goto_13
    const-string v1, ""

    if-eqz p0, :cond_46

    .line 243
    :try_start_17
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_preferences"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 244
    if-eqz p0, :cond_44

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_44

    .line 245
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->normalizePref(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_43
    .catchall {:try_start_17 .. :try_end_43} :catchall_45

    return-object p0

    .line 248
    :cond_44
    goto :goto_46

    .line 247
    :catchall_45
    move-exception p0

    .line 250
    :cond_46
    :goto_46
    return-object v1
.end method

.method public static resolveFlow(Landroid/app/Activity;Z)I
    .registers 4

    .line 321
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 322
    return v0

    .line 324
    :cond_4
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 325
    if-nez v1, :cond_b

    .line 326
    return v0

    .line 328
    :cond_b
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->isEffectivelyLocked(Landroid/app/Activity;Z)Z

    move-result p1

    .line 329
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->resolveTarget(Landroid/app/Activity;Z)Ljava/lang/String;

    move-result-object p0

    .line 330
    if-nez p0, :cond_16

    .line 331
    return v0

    .line 333
    :cond_16
    const-string p1, "__system_default__"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, -0x1

    if-eqz p1, :cond_20

    .line 334
    return v0

    .line 336
    :cond_20
    invoke-static {v1, p0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->isGooglePhotosPackage(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_28

    .line 337
    const/4 p0, 0x1

    return p0

    .line 339
    :cond_28
    return v0
.end method

.method private static resolveTarget(Landroid/app/Activity;Z)Ljava/lang/String;
    .registers 6

    .line 283
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 284
    return-object v0

    .line 286
    :cond_4
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 287
    if-nez v1, :cond_b

    .line 288
    return-object v0

    .line 290
    :cond_b
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->readPreference(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 291
    const-string v2, "__system_default__"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_21

    .line 292
    if-eqz p1, :cond_20

    .line 293
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->findGooglePhotosPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 294
    if-eqz p0, :cond_20

    .line 295
    return-object p0

    .line 298
    :cond_20
    return-object v2

    .line 300
    :cond_21
    const-string p1, ""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_36

    .line 301
    invoke-static {v1, v0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->isPackageEnabled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_36

    invoke-static {v1, v0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->canOpenImages(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_36

    .line 302
    return-object v0

    .line 305
    :cond_36
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->findGooglePhotosPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 306
    if-eqz p1, :cond_3d

    .line 307
    return-object p1

    .line 309
    :cond_3d
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->findFallbackGalleryPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static syncSummary(Landroidx/preference/Preference;Ljava/lang/String;)V
    .registers 4

    .line 612
    if-eqz p0, :cond_1c

    iget-object v0, p0, Landroidx/preference/Preference;->j:Landroid/content/Context;

    if-nez v0, :cond_7

    goto :goto_1c

    .line 615
    :cond_7
    const-string v0, "pref_camera_photo_viewer"

    iget-object v1, p0, Landroidx/preference/Preference;->r:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 616
    return-void

    .line 618
    :cond_12
    iget-object v0, p0, Landroidx/preference/Preference;->j:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->getSummaryForValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->n(Ljava/lang/CharSequence;)V

    .line 619
    return-void

    .line 613
    :cond_1c
    :goto_1c
    return-void
.end method
