.class public final Lcom/google/android/patch/cameralooks/TomteLutManager;
.super Ljava/lang/Object;
.source "TomteLutManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;,
        Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;
    }
.end annotation


# static fields
.field public static final BASE_LOOK_ID:I = 0x64

.field private static final BIN_MAGIC:I = 0x544c5533

.field private static final BIN_VERSION:I = 0x1

.field private static final KEY_LUTS_JSON:Ljava/lang/String; = "luts_json"

.field private static final MAX_CUBE_SIZE:I = 0x41

.field public static final MAX_SLOTS:I = 0x14

.field private static final MIN_CUBE_SIZE:I = 0x2

.field private static final PREFS_NAME:Ljava/lang/String; = "tomte_user_luts"

.field public static final SCENE_COUNT:I = 0x6

.field private static volatile sAppContext:Landroid/content/Context;

.field private static volatile sDirtyForUi:Z

.field private static final sEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;",
            ">;"
        }
    .end annotation
.end field

.field private static final sFallbackLookMaps:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Ljava/util/IdentityHashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private static volatile sInitialized:Z

.field private static volatile sNativeSynced:Z

.field private static volatile sSyncingNative:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    .line 62
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static binFile(Landroid/content/Context;I)Ljava/io/File;
    .locals 3

    .line 487
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->lutDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "lut_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ".bin"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static buildSyntheticSampleBitmap(I)Landroid/graphics/Bitmap;
    .locals 21

    .line 749
    const v0, 0x2415c

    new-array v2, v0, [I

    .line 750
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v3, 0x1c4

    const/16 v4, 0x147

    if-ge v1, v3, :cond_2

    .line 751
    int-to-float v3, v1

    const v5, 0x43e18000    # 451.0f

    div-float/2addr v3, v5

    .line 752
    move v5, v0

    :goto_1
    if-ge v5, v4, :cond_1

    .line 753
    int-to-float v6, v5

    const/high16 v7, 0x43a30000    # 326.0f

    div-float/2addr v6, v7

    .line 755
    rem-int/lit8 v7, p0, 0x6

    const v8, 0x3dcccccd    # 0.1f

    const v9, 0x3eb851ec    # 0.36f

    const v10, 0x3ed70a3d    # 0.42f

    const v11, 0x3f59999a    # 0.85f

    const v12, 0x3df5c28f    # 0.12f

    const v13, 0x3f333333    # 0.7f

    const v14, 0x3e8f5c29    # 0.28f

    const v15, 0x3ee66666    # 0.45f

    const v16, 0x3e19999a    # 0.15f

    const v17, 0x3eb33333    # 0.35f

    const v18, 0x3e99999a    # 0.3f

    const/high16 v19, 0x3e800000    # 0.25f

    const/high16 v20, 0x3f800000    # 1.0f

    packed-switch v7, :pswitch_data_0

    .line 788
    const v7, 0x3f666666    # 0.9f

    sub-float v20, v20, v3

    mul-float v20, v20, v7

    const v7, 0x3d4ccccd    # 0.05f

    add-float v7, v20, v7

    .line 789
    const/high16 v9, 0x3f000000    # 0.5f

    sub-float/2addr v6, v9

    mul-float/2addr v6, v8

    add-float v8, v7, v6

    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v8

    .line 790
    nop

    .line 791
    sub-float v6, v7, v6

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v20

    move v6, v7

    move v7, v8

    goto/16 :goto_2

    .line 783
    :pswitch_0
    const v6, 0x3f2e147b    # 0.68f

    mul-float v7, v3, v3

    mul-float/2addr v7, v6

    add-float/2addr v7, v12

    .line 784
    const v6, 0x3ee147ae    # 0.44f

    mul-float/2addr v6, v3

    add-float/2addr v6, v9

    .line 785
    sub-float v20, v20, v3

    mul-float v20, v20, v19

    const v8, 0x3f1eb852    # 0.62f

    add-float v20, v20, v8

    .line 786
    goto/16 :goto_2

    .line 778
    :pswitch_1
    sub-float v20, v20, v3

    mul-float v10, v10, v20

    add-float v7, v10, v15

    .line 779
    mul-float v9, v9, v20

    mul-float v8, v6, v18

    add-float/2addr v8, v13

    mul-float/2addr v9, v8

    add-float v8, v9, v14

    .line 780
    mul-float v20, v20, v18

    mul-float v20, v20, v6

    const v6, 0x3e4ccccd    # 0.2f

    add-float v20, v20, v6

    .line 781
    move v6, v8

    goto :goto_2

    .line 773
    :pswitch_2
    const v7, 0x3f0ccccd    # 0.55f

    mul-float/2addr v7, v3

    sub-float/2addr v11, v7

    mul-float v6, v6, v16

    add-float/2addr v6, v11

    .line 774
    sub-float v8, v3, v15

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    sub-float v20, v20, v8

    mul-float v20, v20, v17

    add-float v8, v20, v19

    .line 775
    add-float v20, v7, v17

    .line 776
    move v7, v6

    move v6, v8

    goto :goto_2

    .line 762
    :pswitch_3
    const v7, 0x3f051eb8    # 0.52f

    cmpg-float v7, v3, v7

    const v9, 0x3e3851ec    # 0.18f

    if-gez v7, :cond_0

    .line 763
    mul-float/2addr v15, v3

    add-float v7, v15, v9

    .line 764
    const v6, 0x3ea3d70a    # 0.32f

    mul-float/2addr v6, v3

    add-float/2addr v6, v10

    .line 765
    const v8, 0x3f6147ae    # 0.88f

    mul-float v16, v16, v3

    sub-float v20, v8, v16

    goto :goto_2

    .line 767
    :cond_0
    mul-float v7, v6, v14

    add-float/2addr v7, v9

    .line 768
    sub-float v20, v20, v3

    mul-float v20, v20, v14

    const v9, 0x3eeb851f    # 0.46f

    add-float v9, v20, v9

    .line 769
    const v10, 0x3e23d70a    # 0.16f

    mul-float/2addr v6, v8

    add-float v20, v6, v10

    .line 771
    move v6, v9

    goto :goto_2

    .line 757
    :pswitch_4
    mul-float/2addr v13, v3

    sub-float v7, v20, v13

    const v8, 0x3f266666    # 0.65f

    mul-float/2addr v7, v8

    add-float v7, v7, v19

    mul-float/2addr v12, v6

    add-float/2addr v7, v12

    .line 758
    mul-float/2addr v11, v3

    sub-float v8, v20, v11

    const v9, 0x3ef5c28f    # 0.48f

    mul-float/2addr v8, v9

    const v9, 0x3e6147ae    # 0.22f

    add-float/2addr v8, v9

    sub-float v20, v20, v6

    const v6, 0x3da3d70a    # 0.08f

    mul-float v6, v6, v20

    add-float/2addr v6, v8

    .line 759
    mul-float v17, v17, v3

    add-float v17, v17, v18

    mul-float v20, v20, v16

    add-float v20, v17, v20

    .line 760
    nop

    .line 794
    :goto_2
    invoke-static {v7}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v7

    const/high16 v8, 0x437f0000    # 255.0f

    mul-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v7}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v7

    .line 795
    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v6

    mul-float/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v6

    .line 796
    invoke-static/range {v20 .. v20}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v9

    mul-float/2addr v9, v8

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v8

    .line 797
    mul-int/lit16 v9, v1, 0x147

    add-int/2addr v9, v5

    shl-int/lit8 v7, v7, 0x10

    const/high16 v10, -0x1000000

    or-int/2addr v7, v10

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v6, v7

    or-int/2addr v6, v8

    aput v6, v2, v9

    .line 752
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    .line 750
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 800
    :cond_2
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v3, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 801
    const/16 v7, 0x147

    const/16 v8, 0x1c4

    const/4 v3, 0x0

    const/16 v4, 0x147

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 802
    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static clamp01(F)F
    .locals 2

    .line 852
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_0

    :goto_0
    move p0, v0

    goto :goto_1

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    return p0
.end method

.method private static clampByte(I)I
    .locals 1

    .line 470
    if-gez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0xff

    if-le p0, v0, :cond_1

    move p0, v0

    :cond_1
    :goto_0
    return p0
.end method

.method private static cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 433
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 434
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".cube"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 435
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x5

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 437
    :cond_1
    const/16 v0, 0x5f

    const/16 v2, 0x20

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 438
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "Custom LUT"

    .line 439
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x1c

    if-le v0, v2, :cond_3

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 440
    :cond_3
    return-object p0
.end method

.method public static declared-synchronized commitParsedCube(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;Ljava/lang/String;)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v1, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v1

    .line 241
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 242
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v2, 0x14

    if-ge v0, v2, :cond_8

    .line 245
    nop

    .line 246
    const/16 v0, 0x64

    :goto_0
    const/16 v2, 0x78

    if-ge v0, v2, :cond_1

    .line 247
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v2

    if-nez v2, :cond_0

    .line 248
    nop

    .line 249
    move v3, v0

    goto :goto_1

    .line 246
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    move v3, v0

    .line 252
    :goto_1
    if-ltz v3, :cond_7

    .line 256
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    :cond_2
    const-string p2, ""

    .line 257
    :goto_2
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 258
    iget-object p2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->title:Ljava/lang/String;

    if-eqz p2, :cond_3

    iget-object p2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->title:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_3

    :cond_3
    const-string p2, "Custom LUT"

    .line 260
    :cond_4
    :goto_3
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p2, "Custom LUT"

    .line 261
    :cond_5
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x1c

    if-le v0, v2, :cond_6

    const/4 v0, 0x0

    invoke-virtual {p2, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    :cond_6
    move-object v4, p2

    .line 263
    iget-object p2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->rgbData:[F

    .line 264
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->size:I

    invoke-static {v0, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->computeAccentColor(I[F)I

    move-result v11

    .line 265
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 266
    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v5, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->size:I

    iget-object v7, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->domainMin:[F

    iget-object v8, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->domainMax:[F

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct/range {v2 .. v11}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;-><init>(ILjava/lang/String;IF[F[FJI)V

    .line 270
    invoke-static {p0, v2, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->writeBinaryLut(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)V

    .line 271
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 272
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V

    .line 273
    invoke-static {v2, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->pushSlotToNativeSafe(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)Z

    .line 274
    invoke-static {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->generatePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 275
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 276
    monitor-exit v1

    return-object v2

    .line 253
    :cond_7
    :try_start_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "No free custom LUT slots remaining."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 243
    :cond_8
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Maximum of 20 user 3D LUTs reached."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 240
    :catchall_0
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static computeAccentColor(I[F)I
    .locals 5

    .line 459
    add-int/lit8 v0, p0, -0x1

    int-to-float v1, v0

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 460
    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 461
    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 462
    mul-int/2addr v0, p0

    add-int/2addr v0, v3

    mul-int/2addr v0, p0

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x3

    .line 463
    aget p0, p1, v0

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result p0

    .line 464
    add-int/lit8 v2, v0, 0x1

    aget v2, p1, v2

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v2

    .line 465
    add-int/lit8 v0, v0, 0x2

    aget p1, p1, v0

    mul-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result p1

    .line 466
    shl-int/lit8 p0, p0, 0x10

    const/high16 v0, -0x1000000

    or-int/2addr p0, v0

    shl-int/lit8 v0, v2, 0x8

    or-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static consumeDirtyForUi()Z
    .locals 2

    .line 120
    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 121
    const/4 v1, 0x0

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 122
    return v0
.end method

.method public static declared-synchronized deleteEntry(Landroid/content/Context;I)V
    .locals 3

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 317
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 318
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 319
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v2, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    if-ne v2, p1, :cond_0

    .line 320
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 321
    goto :goto_1

    .line 318
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 324
    :cond_1
    :goto_1
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v1

    .line 325
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 326
    :cond_2
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->deletePreviewsForId(Landroid/content/Context;I)V

    .line 327
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 329
    :try_start_1
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeClearUserLut(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 330
    :goto_2
    goto :goto_3

    :catchall_0
    move-exception p0

    goto :goto_2

    .line 331
    :goto_3
    const/4 p0, 0x1

    :try_start_2
    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 332
    monitor-exit v0

    return-void

    .line 316
    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method private static deletePreviewsForId(Landroid/content/Context;I)V
    .locals 4

    .line 501
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->previewDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 502
    if-nez p0, :cond_0

    return-void

    .line 503
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "lut_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "_"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 504
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 505
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 504
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 507
    :cond_2
    return-void
.end method

.method private static ensureBootstrapped()V
    .locals 2

    .line 170
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->resolveAppContext()Landroid/content/Context;

    move-result-object v0

    .line 171
    if-eqz v0, :cond_0

    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sInitialized:Z

    if-nez v1, :cond_0

    .line 172
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 174
    :cond_0
    return-void
.end method

.method public static declared-synchronized ensureInitialized(Landroid/content/Context;)V
    .locals 2

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 130
    if-eqz p0, :cond_0

    .line 131
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 132
    if-eqz p0, :cond_0

    .line 133
    sput-object p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 136
    :cond_0
    sget-object p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 137
    if-nez p0, :cond_1

    monitor-exit v0

    return-void

    .line 138
    :cond_1
    :try_start_1
    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sInitialized:Z

    if-eqz v1, :cond_2

    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_2

    monitor-exit v0

    return-void

    .line 139
    :cond_2
    :try_start_2
    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sInitialized:Z

    if-nez v1, :cond_3

    .line 140
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->loadMetadataLocked(Landroid/content/Context;)V

    .line 141
    const/4 v1, 0x1

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sInitialized:Z

    .line 143
    :cond_3
    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    if-nez v1, :cond_4

    .line 144
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->syncAllToNativeLocked(Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 146
    :cond_4
    monitor-exit v0

    return-void

    .line 129
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method private static findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .locals 3

    .line 474
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    .line 475
    iget v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    if-ne v2, p0, :cond_0

    return-object v1

    .line 476
    :cond_0
    goto :goto_0

    .line 477
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static generatePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 12

    .line 651
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 652
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_0

    .line 654
    :goto_1
    :try_start_1
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->readBinaryLut(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)[F

    move-result-object v0

    .line 655
    if-eqz v0, :cond_0

    .line 656
    invoke-static {p1, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->pushSlotToNativeSafe(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    .line 658
    :catchall_1
    move-exception v0

    :cond_0
    :goto_2
    nop

    .line 660
    const/4 v0, 0x0

    move v1, v0

    :goto_3
    const/4 v0, 0x6

    if-ge v1, v0, :cond_2

    .line 661
    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->loadBaseSampleBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 662
    if-nez v2, :cond_1

    goto :goto_7

    .line 663
    :cond_1
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    .line 664
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 665
    mul-int v0, v5, v9

    new-array v3, v0, [I

    .line 666
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 668
    :try_start_2
    iget v4, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {v4, v3, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeGradeArgbPixels(I[II)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_4

    .line 669
    :catchall_2
    move-exception v0

    :goto_4
    nop

    .line 670
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v9, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 671
    const/4 v7, 0x0

    const/4 v8, 0x0

    move v6, v5

    const/4 v5, 0x0

    move v10, v9

    move v9, v6

    move-object v11, v4

    move-object v4, v3

    move-object v3, v11

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 672
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget-wide v4, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    invoke-static {p0, v0, v4, v5, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->previewFile(Landroid/content/Context;IJI)Ljava/io/File;

    move-result-object v0

    .line 673
    :try_start_3
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    .line 674
    :try_start_4
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v5, 0x58

    invoke-virtual {v3, v0, v5, v4}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 675
    :try_start_5
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_6

    .line 673
    :catchall_3
    move-exception v0

    move-object v5, v0

    :try_start_6
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception v0

    :try_start_7
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 675
    :catchall_5
    move-exception v0

    .line 676
    :goto_6
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 677
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 660
    :goto_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 679
    :cond_2
    return-void
.end method

.method public static declared-synchronized getAccentColor(I)I
    .locals 1

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 207
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 208
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 209
    if-eqz p0, :cond_0

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const p0, -0x573806

    :goto_0
    monitor-exit v0

    return p0

    .line 206
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getEntriesSnapshot()Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;",
            ">;"
        }
    .end annotation

    const-class v1, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v1

    .line 177
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 178
    new-instance v0, Ljava/util/ArrayList;

    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 179
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    .line 180
    new-instance v4, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v5, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget-object v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    iget v7, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    iget v8, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    iget-object v9, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    .line 181
    invoke-virtual {v9}, [F->clone()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [F

    iget-object v10, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    invoke-virtual {v10}, [F->clone()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [F

    iget-wide v11, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    iget v13, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I

    invoke-direct/range {v4 .. v13}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;-><init>(ILjava/lang/String;IF[F[FJI)V

    .line 180
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 182
    goto :goto_0

    .line 183
    :cond_0
    monitor-exit v1

    return-object v0

    .line 176
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public static declared-synchronized getIdsSnapshot()[I
    .locals 4

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 187
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 188
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 189
    const/4 v2, 0x0

    :goto_0
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 190
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v3, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    aput v3, v1, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 189
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 192
    :cond_0
    monitor-exit v0

    return-object v1

    .line 186
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static declared-synchronized getLookName(I)Ljava/lang/String;
    .locals 1

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 201
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 202
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 203
    if-eqz p0, :cond_0

    iget-object p0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p0, "Custom LUT"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit v0

    return-object p0

    .line 200
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getPreviewUri(II)Landroid/net/Uri;
    .locals 5

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 213
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 214
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 215
    if-ltz p1, :cond_0

    const/4 v2, 0x6

    if-lt p1, v2, :cond_1

    :cond_0
    const/4 p1, 0x0

    .line 216
    :cond_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 217
    if-eqz v1, :cond_3

    if-eqz p0, :cond_3

    .line 218
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget-wide v3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    invoke-static {v1, v2, v3, v4, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->previewFile(Landroid/content/Context;IJI)Ljava/io/File;

    move-result-object v2

    .line 219
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    .line 220
    invoke-static {v1, p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->generatePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 222
    :cond_2
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 223
    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 226
    :cond_3
    :try_start_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://www.gstatic.com/aiux/gca/sauce/v1/sauce_onboarding_"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "_s0.jpeg"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object p0

    .line 212
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized hasEntry(I)Z
    .locals 1

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 196
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 197
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0

    .line 195
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized importCubeUri(Landroid/content/Context;Landroid/net/Uri;)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 280
    :try_start_0
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseCubeUri(Landroid/content/Context;Landroid/net/Uri;)Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    move-result-object p1

    .line 281
    const/4 v1, 0x0

    invoke-static {p0, p1, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->commitParsedCube(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;Ljava/lang/String;)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 279
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static isUserLutId(I)Z
    .locals 1

    .line 116
    const/16 v0, 0x64

    if-lt p0, v0, :cond_0

    const/16 v0, 0x78

    if-ge p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static loadBaseSampleBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 6

    .line 696
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "user_luts/base"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 697
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 698
    :cond_0
    new-instance p0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "base_s"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".jpg"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 699
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x400

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    .line 700
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 701
    if-eqz v0, :cond_1

    return-object v0

    .line 703
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://www.gstatic.com/aiux/gca/sauce/v1/sauce_onboarding_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_s0.jpeg"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://www.gstatic.com/aiux/gca/sauce/sauce_onboarding_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 707
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_3

    aget-object v3, v0, v2

    .line 708
    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->tryFetchBytes(Ljava/lang/String;)[B

    move-result-object v3

    .line 709
    if-eqz v3, :cond_2

    array-length v4, v3

    const/16 v5, 0x400

    if-le v4, v5, :cond_2

    .line 710
    array-length v4, v3

    invoke-static {v3, v1, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 711
    if-eqz v4, :cond_2

    .line 712
    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 713
    :try_start_1
    invoke-virtual {p1, v3}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 714
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    .line 712
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 714
    :catchall_2
    move-exception p0

    .line 715
    :goto_2
    return-object v4

    .line 707
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 719
    :cond_3
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->buildSyntheticSampleBitmap(I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private static loadMetadataLocked(Landroid/content/Context;)V
    .locals 17

    .line 547
    move-object/from16 v0, p0

    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 548
    const-string v1, "tomte_user_luts"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 549
    const-string v3, "luts_json"

    const-string v4, "[]"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 551
    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 552
    move v1, v2

    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_4

    .line 553
    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 554
    if-nez v4, :cond_0

    goto :goto_1

    .line 555
    :cond_0
    const-string v5, "id"

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 556
    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isUserLutId(I)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    .line 557
    :cond_1
    const-string v5, "name"

    const-string v6, "Custom LUT"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 558
    const-string v5, "size"

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    .line 559
    const/4 v5, 0x2

    if-lt v10, v5, :cond_3

    const/16 v5, 0x41

    if-le v10, v5, :cond_2

    goto :goto_1

    .line 560
    :cond_2
    const-string v5, "intensity"

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v11, v5

    .line 561
    const-string v5, "version"

    const-wide/16 v6, 0x1

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    .line 562
    const-string v5, "accent"

    const v6, -0x573806

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v16

    .line 563
    const-string v5, "domMin"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->readFloatArray(Lorg/json/JSONArray;F)[F

    move-result-object v12

    .line 564
    const-string v5, "domMax"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4, v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->readFloatArray(Lorg/json/JSONArray;F)[F

    move-result-object v13

    .line 565
    new-instance v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    invoke-direct/range {v7 .. v16}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;-><init>(ILjava/lang/String;IF[F[FJI)V

    .line 566
    invoke-static {v0, v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 567
    sget-object v4, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 552
    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 570
    :catchall_0
    move-exception v0

    :cond_4
    nop

    .line 571
    return-void
.end method

.method public static loadSampleThumbnail(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)Landroid/graphics/Bitmap;
    .locals 4

    .line 682
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget-wide v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    const/4 v3, 0x0

    invoke-static {p0, v0, v1, v2, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->previewFile(Landroid/content/Context;IJI)Ljava/io/File;

    move-result-object v0

    .line 683
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 684
    const-class v1, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v1

    .line 685
    :try_start_0
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->generatePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 686
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 688
    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 689
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 690
    if-eqz p0, :cond_1

    return-object p0

    .line 692
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static lutDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 481
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "user_luts"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 482
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 483
    :cond_0
    return-object v0
.end method

.method public static markDirtyForUi()V
    .locals 1

    .line 126
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 127
    return-void
.end method

.method public static native nativeClearUserLut(I)V
.end method

.method public static native nativeGradeArgbPixels(I[II)Z
.end method

.method public static native nativeSetUserLut(II[F[FF[F)Z
.end method

.method public static native nativeSetUserLutIntensity(IF)V
.end method

.method public static parseCubeStream(Ljava/io/InputStream;Ljava/lang/String;)Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 335
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    const p0, 0x8000

    invoke-direct {v0, v1, p0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 336
    nop

    .line 337
    nop

    .line 338
    const/4 p0, 0x3

    new-array v4, p0, [F

    fill-array-data v4, :array_0

    .line 339
    new-array v5, p0, [F

    fill-array-data v5, :array_1

    .line 340
    nop

    .line 341
    nop

    .line 342
    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x0

    move-object v6, v1

    move v7, v3

    move v8, v7

    .line 345
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x2

    if-eqz v9, :cond_10

    .line 346
    const/16 v11, 0x23

    invoke-virtual {v9, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v11

    .line 347
    if-ltz v11, :cond_0

    invoke-virtual {v9, v3, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    .line 348
    :cond_0
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 349
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_1

    goto :goto_0

    .line 351
    :cond_1
    invoke-virtual {v9, v3}, Ljava/lang/String;->charAt(I)C

    move-result v11

    .line 352
    const/16 v12, 0x30

    if-lt v11, v12, :cond_2

    const/16 v12, 0x39

    if-le v11, v12, :cond_d

    :cond_2
    const/16 v12, 0x2d

    if-eq v11, v12, :cond_d

    const/16 v12, 0x2b

    if-eq v11, v12, :cond_d

    const/16 v12, 0x2e

    if-ne v11, v12, :cond_3

    goto/16 :goto_2

    .line 364
    :cond_3
    const-string v11, "TITLE"

    invoke-virtual {v9, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    const/4 v12, 0x1

    if-eqz v11, :cond_6

    .line 365
    const/4 v11, 0x5

    invoke-virtual {v9, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 366
    const-string v11, "\""

    invoke-virtual {v9, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_4

    invoke-virtual {v9, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v11

    if-lt v11, v10, :cond_4

    .line 367
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    sub-int/2addr v10, v12

    invoke-virtual {v9, v12, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 369
    :cond_4
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_5

    move-object v1, v9

    .line 370
    :cond_5
    goto :goto_1

    :cond_6
    const-string v11, "LUT_1D_SIZE"

    invoke-virtual {v9, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_c

    .line 372
    const-string v11, "LUT_3D_SIZE"

    invoke-virtual {v9, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_9

    .line 373
    const-string v2, "\\s+"

    invoke-virtual {v9, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 374
    array-length v9, v2

    if-lt v9, v10, :cond_8

    .line 375
    aget-object v2, v2, v12

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 376
    if-lt v2, v10, :cond_7

    const/16 v9, 0x41

    if-gt v2, v9, :cond_7

    .line 379
    goto :goto_1

    .line 377
    :cond_7
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unsupported 3D LUT size "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " (must be 2..65)."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 374
    :cond_8
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid LUT_3D_SIZE line."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 379
    :cond_9
    const-string v10, "DOMAIN_MIN"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    const/16 v11, 0xa

    if-eqz v10, :cond_a

    .line 380
    invoke-virtual {v9, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseDomainTriple(Ljava/lang/String;[F)V

    goto :goto_1

    .line 381
    :cond_a
    const-string v10, "DOMAIN_MAX"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_b

    .line 382
    invoke-virtual {v9, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseDomainTriple(Ljava/lang/String;[F)V

    .line 384
    :cond_b
    :goto_1
    goto/16 :goto_0

    .line 371
    :cond_c
    new-instance p0, Ljava/io/IOException;

    const-string p1, "1D .cube LUTs are not supported. Select a 3D LUT (LUT_3D_SIZE)."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 353
    :cond_d
    :goto_2
    if-lt v2, v10, :cond_f

    .line 356
    if-nez v6, :cond_e

    .line 357
    mul-int v6, v2, v2

    mul-int/2addr v6, v2

    mul-int/lit8 v8, v6, 0x3

    .line 358
    new-array v6, v8, [F

    .line 360
    :cond_e
    invoke-static {v9, v6, v7, v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseThreeFloats(Ljava/lang/String;[FII)I

    move-result v7

    .line 361
    goto/16 :goto_0

    .line 354
    :cond_f
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Cube data encountered before LUT_3D_SIZE."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 386
    :cond_10
    if-lt v2, v10, :cond_13

    if-eqz v6, :cond_13

    .line 389
    if-ne v7, v8, :cond_12

    .line 393
    if-eqz v1, :cond_11

    move-object p1, v1

    :cond_11
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 394
    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    move v3, v2

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;-><init>(Ljava/lang/String;I[F[F[F)V

    return-object v1

    .line 390
    :cond_12
    move v3, v2

    new-instance p1, Ljava/io/IOException;

    div-int/2addr v8, p0

    div-int/2addr v7, p0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Expected "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " RGB entries for size "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", found "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 387
    :cond_13
    new-instance p0, Ljava/io/IOException;

    const-string p1, "No valid LUT_3D_SIZE table found in file."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static parseCubeUri(Landroid/content/Context;Landroid/net/Uri;)Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 232
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->queryDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 233
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 234
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    .line 235
    if-eqz p0, :cond_1

    .line 236
    :try_start_0
    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseCubeStream(Ljava/io/InputStream;Ljava/lang/String;)Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 237
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 236
    :cond_0
    return-object p1

    .line 234
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 235
    :cond_1
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Cannot open selected file."

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 234
    :goto_0
    if-eqz p0, :cond_2

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
.end method

.method private static parseDomainTriple(Ljava/lang/String;[F)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 421
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\s+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 422
    array-length v1, v0

    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    return-void

    .line 424
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    aget-object v2, v0, v1

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    aput v2, p1, v1

    .line 425
    const/4 v1, 0x1

    aget-object v2, v0, v1

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    aput v2, p1, v1

    .line 426
    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    aput v0, p1, v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 429
    nop

    .line 430
    return-void

    .line 427
    :catch_0
    move-exception p1

    .line 428
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid DOMAIN line: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static parseThreeFloats(Ljava/lang/String;[FII)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 398
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 399
    nop

    .line 400
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v1, v3, :cond_6

    .line 401
    :goto_1
    const/16 v3, 0x20

    if-ge v2, v0, :cond_0

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-gt v4, v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 402
    :cond_0
    if-ge v2, v0, :cond_5

    .line 403
    move v4, v2

    .line 404
    :goto_2
    if-ge v4, v0, :cond_1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-le v5, v3, :cond_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 405
    :cond_1
    if-ge p2, p3, :cond_4

    .line 410
    :try_start_0
    invoke-virtual {p0, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 413
    nop

    .line 414
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-static {v2}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_2
    const/4 v2, 0x0

    .line 415
    :cond_3
    add-int/lit8 v3, p2, 0x1

    aput v2, p1, p2

    .line 400
    add-int/lit8 v1, v1, 0x1

    move p2, v3

    move v2, v4

    goto :goto_0

    .line 411
    :catch_0
    move-exception p1

    .line 412
    new-instance p1, Ljava/io/IOException;

    invoke-virtual {p0, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Invalid float in .cube LUT: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 406
    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Too many RGB entries in .cube LUT."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 402
    :cond_5
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Malformed RGB row: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 417
    :cond_6
    return p2
.end method

.method private static previewDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 491
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "user_luts/previews"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 492
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 493
    :cond_0
    return-object v0
.end method

.method private static previewFile(Landroid/content/Context;IJI)Ljava/io/File;
    .locals 3

    .line 497
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->previewDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "lut_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "_v"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "_s"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ".jpg"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static pushSlotToNativeSafe(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)Z
    .locals 6

    .line 643
    :try_start_0
    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    iget v4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeSetUserLut(II[F[FF[F)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 644
    :catchall_0
    move-exception v0

    .line 645
    const/4 p0, 0x0

    return p0
.end method

.method private static queryDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 7

    .line 444
    const-string v0, "_display_name"

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    :try_start_1
    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 446
    if-eqz p0, :cond_2

    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 447
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    .line 448
    if-ltz p1, :cond_2

    .line 449
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 450
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v0, :cond_2

    .line 453
    if-eqz p0, :cond_0

    :try_start_3
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 450
    :cond_0
    return-object p1

    .line 444
    :catchall_0
    move-exception v0

    move-object p1, v0

    if-eqz p0, :cond_1

    :try_start_4
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object p0, v0

    :try_start_5
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1

    .line 453
    :cond_2
    if-eqz p0, :cond_3

    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    goto :goto_1

    :catchall_3
    move-exception v0

    move-object v2, p1

    .line 454
    :cond_3
    :goto_1
    invoke-virtual {v2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    .line 455
    if-eqz p0, :cond_4

    goto :goto_2

    :cond_4
    const-string p0, "Custom LUT"

    :goto_2
    return-object p0
.end method

.method private static readBinaryLut(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)[F
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 526
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object p0

    .line 527
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 528
    :cond_0
    new-instance v0, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const p0, 0x8000

    invoke-direct {v2, v3, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v0, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 530
    :try_start_0
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result p0

    .line 531
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    .line 532
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 533
    const v4, 0x544c5533

    if-ne p0, v4, :cond_4

    const/4 p0, 0x1

    if-ne v2, p0, :cond_4

    iget p0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    if-eq v3, p0, :cond_1

    goto :goto_2

    .line 534
    :cond_1
    const/4 p0, 0x0

    move v1, p0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_2

    iget-object v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readFloat()F

    move-result v4

    aput v4, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 535
    :cond_2
    nop

    :goto_1
    if-ge p0, v2, :cond_3

    iget-object v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readFloat()F

    move-result v4

    aput v4, v1, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    .line 536
    :cond_3
    mul-int p0, v3, v3

    mul-int/2addr p0, v3

    mul-int/2addr p0, v2

    .line 537
    mul-int/lit8 p1, p0, 0x4

    new-array p1, p1, [B

    .line 538
    invoke-virtual {v0, p1}, Ljava/io/DataInputStream;->readFully([B)V

    .line 539
    new-array p0, p0, [F

    .line 540
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p1

    .line 541
    invoke-virtual {p1, p0}, Ljava/nio/FloatBuffer;->get([F)Ljava/nio/FloatBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 542
    nop

    .line 543
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 542
    return-object p0

    .line 543
    :cond_4
    :goto_2
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 533
    return-object v1

    .line 528
    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
.end method

.method private static readFloatArray(Lorg/json/JSONArray;F)[F
    .locals 5

    .line 596
    const/4 v0, 0x3

    new-array v1, v0, [F

    const/4 v2, 0x0

    aput p1, v1, v2

    const/4 v3, 0x1

    aput p1, v1, v3

    const/4 v3, 0x2

    aput p1, v1, v3

    .line 597
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lt v3, v0, :cond_0

    .line 598
    nop

    :goto_0
    if-ge v2, v0, :cond_0

    float-to-double v3, p1

    invoke-virtual {p0, v2, v3, v4}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v3

    double-to-float v3, v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 600
    :cond_0
    return-object v1
.end method

.method public static declared-synchronized renameEntry(Landroid/content/Context;ILjava/lang/String;)V
    .locals 3

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 305
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 306
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p1

    .line 307
    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_0

    .line 308
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 309
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    .line 310
    :cond_1
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x1c

    if-le v1, v2, :cond_2

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 311
    :cond_2
    iput-object p2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    .line 312
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V

    .line 313
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 314
    monitor-exit v0

    return-void

    .line 307
    :cond_3
    :goto_0
    monitor-exit v0

    return-void

    .line 304
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method private static resolveAppContext()Landroid/content/Context;
    .locals 5

    .line 157
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    return-object v0

    .line 159
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 160
    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 161
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_1

    .line 162
    check-cast v1, Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 163
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 165
    :catchall_0
    move-exception v1

    :cond_1
    nop

    .line 166
    return-object v0
.end method

.method public static safeLookMapGet(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "**>;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 806
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 807
    return-object v0

    .line 809
    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 810
    if-eqz v1, :cond_1

    .line 811
    return-object v1

    .line 813
    :cond_1
    if-nez p1, :cond_2

    .line 814
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 816
    :cond_2
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    monitor-enter v1

    .line 817
    :try_start_0
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/IdentityHashMap;

    .line 818
    if-eqz v2, :cond_3

    .line 819
    invoke-virtual {v2, p1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 820
    if-eqz v3, :cond_3

    .line 821
    monitor-exit v1

    return-object v3

    .line 824
    :cond_3
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 825
    if-nez p2, :cond_4

    .line 826
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-object v0

    .line 828
    :cond_4
    nop

    .line 830
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "c"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 831
    invoke-virtual {v0, p2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 832
    instance-of v3, v0, [F

    const/4 v4, 0x0

    if-eqz v3, :cond_6

    .line 833
    check-cast v0, [F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 834
    array-length v3, v0

    const/4 v5, 0x2

    if-ne v3, v5, :cond_5

    .line 835
    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v0, v4

    .line 837
    :cond_5
    nop

    .line 839
    :cond_6
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, Ljava/lang/Object;

    aput-object v6, v5, v4

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 841
    goto :goto_0

    .line 840
    :catchall_0
    move-exception v0

    .line 842
    :goto_0
    if-nez v2, :cond_7

    .line 843
    :try_start_2
    new-instance v2, Ljava/util/IdentityHashMap;

    invoke-direct {v2}, Ljava/util/IdentityHashMap;-><init>()V

    .line 844
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 846
    :cond_7
    invoke-virtual {v2, p1, p2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 847
    monitor-exit v1

    return-object p2

    .line 848
    :catchall_1
    move-exception p0

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method private static saveMetadataLocked(Landroid/content/Context;)V
    .locals 7

    .line 574
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 575
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    .line 577
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 578
    const-string v4, "id"

    iget v5, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 579
    const-string v4, "name"

    iget-object v5, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 580
    const-string v4, "size"

    iget v5, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 581
    const-string v4, "intensity"

    iget v5, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    float-to-double v5, v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 582
    const-string v4, "version"

    iget-wide v5, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 583
    const-string v4, "accent"

    iget v5, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 584
    const-string v4, "domMin"

    iget-object v5, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    invoke-static {v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->toJsonArray([F)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 585
    const-string v4, "domMax"

    iget-object v2, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->toJsonArray([F)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 586
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 587
    :catchall_0
    move-exception v2

    :goto_1
    nop

    .line 588
    goto :goto_0

    .line 589
    :cond_0
    const-string v1, "tomte_user_luts"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 590
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 591
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "luts_json"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 592
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 593
    return-void
.end method

.method private static syncAllToNativeLocked(Landroid/content/Context;)V
    .locals 5

    .line 614
    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    if-eqz v0, :cond_0

    return-void

    .line 615
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 618
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 619
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_0

    .line 620
    :goto_1
    const/4 v1, 0x0

    :try_start_1
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 621
    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 637
    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 622
    return-void

    .line 624
    :cond_1
    nop

    .line 625
    :try_start_2
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 627
    :try_start_3
    invoke-static {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->readBinaryLut(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)[F

    move-result-object v4

    .line 628
    if-eqz v4, :cond_2

    invoke-static {v3, v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->pushSlotToNativeSafe(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)Z

    move-result v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-nez v3, :cond_2

    .line 629
    move v0, v1

    .line 633
    :cond_2
    goto :goto_3

    .line 631
    :catchall_1
    move-exception v0

    .line 632
    move v0, v1

    .line 634
    :goto_3
    goto :goto_2

    .line 635
    :cond_3
    :try_start_4
    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 637
    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 638
    nop

    .line 639
    return-void

    .line 637
    :catchall_2
    move-exception p0

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 638
    throw p0
.end method

.method public static syncIfContextAvailable()V
    .locals 1

    .line 149
    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 150
    :cond_0
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 151
    if-eqz v0, :cond_1

    .line 152
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 154
    :cond_1
    return-void

    .line 149
    :cond_2
    :goto_0
    return-void
.end method

.method private static toJsonArray([F)Lorg/json/JSONArray;
    .locals 5

    .line 604
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 605
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget v3, p0, v2

    .line 607
    float-to-double v3, v3

    :try_start_0
    invoke-virtual {v0, v3, v4}, Lorg/json/JSONArray;->put(D)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 608
    :goto_1
    goto :goto_2

    :catchall_0
    move-exception v3

    goto :goto_1

    .line 605
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 610
    :cond_0
    return-object v0
.end method

.method private static tryFetchBytes(Ljava/lang/String;)[B
    .locals 6

    .line 723
    nop

    .line 725
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 726
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 727
    const/16 v1, 0x9c4

    :try_start_1
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 728
    const/16 v1, 0xdac

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 729
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 730
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_4

    .line 731
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 732
    :try_start_2
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 733
    const/16 v3, 0x2000

    :try_start_3
    new-array v3, v3, [B

    .line 735
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 736
    :cond_0
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 737
    :try_start_4
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v1, :cond_1

    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 741
    :cond_1
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 736
    :cond_2
    return-object v3

    .line 731
    :catchall_0
    move-exception v3

    :try_start_6
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_7
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception v2

    if-eqz v1, :cond_3

    :try_start_8
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v1

    :try_start_9
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 741
    :cond_4
    if-eqz p0, :cond_5

    goto :goto_4

    .line 739
    :catchall_4
    move-exception v1

    goto :goto_3

    :catchall_5
    move-exception p0

    move-object p0, v0

    .line 741
    :goto_3
    if-eqz p0, :cond_5

    :goto_4
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 743
    :cond_5
    return-object v0
.end method

.method public static declared-synchronized updateIntensity(Landroid/content/Context;IFZ)V
    .locals 3

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 285
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 286
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 287
    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 288
    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    :try_start_1
    invoke-static {v2, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v2, 0x0

    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 289
    iput p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 291
    :try_start_2
    invoke-static {p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeSetUserLutIntensity(IF)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 292
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p2

    goto :goto_0

    .line 293
    :goto_1
    if-eqz p3, :cond_1

    .line 294
    :try_start_3
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->deletePreviewsForId(Landroid/content/Context;I)V

    .line 295
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 296
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V

    .line 297
    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->generatePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 298
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    goto :goto_2

    .line 300
    :cond_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 302
    :goto_2
    monitor-exit v0

    return-void

    .line 284
    :catchall_1
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p0
.end method

.method private static writeBinaryLut(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 510
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object p0

    .line 511
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    mul-int/2addr v0, v1

    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    mul-int/2addr v0, v1

    const/4 v1, 0x3

    mul-int/2addr v0, v1

    .line 512
    mul-int/lit8 v2, v0, 0x4

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 513
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, p2, v4, v0}, Ljava/nio/FloatBuffer;->put([FII)Ljava/nio/FloatBuffer;

    .line 514
    new-instance p2, Ljava/io/DataOutputStream;

    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const p0, 0x8000

    invoke-direct {v0, v3, p0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    invoke-direct {p2, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 516
    const p0, 0x544c5533

    :try_start_0
    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 517
    const/4 p0, 0x1

    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 518
    iget p0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 519
    move p0, v4

    :goto_0
    if-ge p0, v1, :cond_0

    iget-object v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    aget v0, v0, p0

    invoke-virtual {p2, v0}, Ljava/io/DataOutputStream;->writeFloat(F)V

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 520
    :cond_0
    nop

    :goto_1
    if-ge v4, v1, :cond_1

    iget-object p0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    aget p0, p0, v4

    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->writeFloat(F)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 521
    :cond_1
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 522
    invoke-virtual {p2}, Ljava/io/DataOutputStream;->close()V

    .line 523
    return-void

    .line 514
    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {p2}, Ljava/io/DataOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
.end method
