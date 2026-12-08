.class public final Lcom/google/android/patch/cameralooks/TomteLutManager;
.super Ljava/lang/Object;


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

.field private static final INTENSITY_STEPS:I = 0xa

.field private static final KEY_LUTS_JSON:Ljava/lang/String; = "luts_json"

.field private static final MAX_CUBE_SIZE:I = 0x41

.field public static final MAX_SLOTS:I = 0x14

.field private static final MIN_CUBE_SIZE:I = 0x2

.field private static final PREFS_NAME:Ljava/lang/String; = "tomte_user_luts"

.field private static final PREVIEW_EXECUTOR:Ljava/util/concurrent/ExecutorService;

.field public static final SCENE_COUNT:I = 0x6

.field private static volatile sAppContext:Landroid/content/Context;

.field private static final sBaseDownloadAttempted:[Z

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

.field private static sLastPreviewVersion:J

.field private static volatile sNativeSynced:Z

.field private static final sPendingPreviews:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sSyncingNative:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    .line 69
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->PREVIEW_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    .line 70
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    .line 71
    const/4 v0, 0x6

    new-array v0, v0, [Z

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sBaseDownloadAttempted:[Z

    .line 72
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyLiveIntensityLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V
    .locals 0

    .line 337
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveIntensity(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 339
    :try_start_0
    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeSetUserLutIntensity(IF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 340
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 341
    return-void
.end method

.method private static binFile(Landroid/content/Context;I)Ljava/io/File;
    .locals 3

    .line 568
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

    .line 866
    const v0, 0x2415c

    new-array v2, v0, [I

    .line 867
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v3, 0x1c4

    const/16 v4, 0x147

    if-ge v1, v3, :cond_2

    .line 868
    int-to-float v3, v1

    const v5, 0x43e18000    # 451.0f

    div-float/2addr v3, v5

    .line 869
    move v5, v0

    :goto_1
    if-ge v5, v4, :cond_1

    .line 870
    int-to-float v6, v5

    const/high16 v7, 0x43a30000    # 326.0f

    div-float/2addr v6, v7

    .line 872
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

    .line 905
    const v7, 0x3f666666    # 0.9f

    sub-float v20, v20, v3

    mul-float v20, v20, v7

    const v7, 0x3d4ccccd    # 0.05f

    add-float v7, v20, v7

    .line 906
    const/high16 v9, 0x3f000000    # 0.5f

    sub-float/2addr v6, v9

    mul-float/2addr v6, v8

    add-float v8, v7, v6

    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v8

    .line 907
    nop

    .line 908
    sub-float v6, v7, v6

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v20

    move v6, v7

    move v7, v8

    goto/16 :goto_2

    .line 900
    :pswitch_0
    const v6, 0x3f2e147b    # 0.68f

    mul-float v7, v3, v3

    mul-float/2addr v7, v6

    add-float/2addr v7, v12

    .line 901
    const v6, 0x3ee147ae    # 0.44f

    mul-float/2addr v6, v3

    add-float/2addr v6, v9

    .line 902
    sub-float v20, v20, v3

    mul-float v20, v20, v19

    const v8, 0x3f1eb852    # 0.62f

    add-float v20, v20, v8

    .line 903
    goto/16 :goto_2

    .line 895
    :pswitch_1
    sub-float v20, v20, v3

    mul-float v10, v10, v20

    add-float v7, v10, v15

    .line 896
    mul-float v9, v9, v20

    mul-float v8, v6, v18

    add-float/2addr v8, v13

    mul-float/2addr v9, v8

    add-float v8, v9, v14

    .line 897
    mul-float v20, v20, v18

    mul-float v20, v20, v6

    const v6, 0x3e4ccccd    # 0.2f

    add-float v20, v20, v6

    .line 898
    move v6, v8

    goto :goto_2

    .line 890
    :pswitch_2
    const v7, 0x3f0ccccd    # 0.55f

    mul-float/2addr v7, v3

    sub-float/2addr v11, v7

    mul-float v6, v6, v16

    add-float/2addr v6, v11

    .line 891
    sub-float v8, v3, v15

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    sub-float v20, v20, v8

    mul-float v20, v20, v17

    add-float v8, v20, v19

    .line 892
    add-float v20, v7, v17

    .line 893
    move v7, v6

    move v6, v8

    goto :goto_2

    .line 879
    :pswitch_3
    const v7, 0x3f051eb8    # 0.52f

    cmpg-float v7, v3, v7

    const v9, 0x3e3851ec    # 0.18f

    if-gez v7, :cond_0

    .line 880
    mul-float/2addr v15, v3

    add-float v7, v15, v9

    .line 881
    const v6, 0x3ea3d70a    # 0.32f

    mul-float/2addr v6, v3

    add-float/2addr v6, v10

    .line 882
    const v8, 0x3f6147ae    # 0.88f

    mul-float v16, v16, v3

    sub-float v20, v8, v16

    goto :goto_2

    .line 884
    :cond_0
    mul-float v7, v6, v14

    add-float/2addr v7, v9

    .line 885
    sub-float v20, v20, v3

    mul-float v20, v20, v14

    const v9, 0x3eeb851f    # 0.46f

    add-float v9, v20, v9

    .line 886
    const v10, 0x3e23d70a    # 0.16f

    mul-float/2addr v6, v8

    add-float v20, v6, v10

    .line 888
    move v6, v9

    goto :goto_2

    .line 874
    :pswitch_4
    mul-float/2addr v13, v3

    sub-float v7, v20, v13

    const v8, 0x3f266666    # 0.65f

    mul-float/2addr v7, v8

    add-float v7, v7, v19

    mul-float/2addr v12, v6

    add-float/2addr v7, v12

    .line 875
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

    .line 876
    mul-float v17, v17, v3

    add-float v17, v17, v18

    mul-float v20, v20, v16

    add-float v20, v17, v20

    .line 877
    nop

    .line 911
    :goto_2
    invoke-static {v7}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v7

    const/high16 v8, 0x437f0000    # 255.0f

    mul-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v7}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v7

    .line 912
    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v6

    mul-float/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v6

    .line 913
    invoke-static/range {v20 .. v20}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v9

    mul-float/2addr v9, v8

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v8

    .line 914
    mul-int/lit16 v9, v1, 0x147

    add-int/2addr v9, v5

    shl-int/lit8 v7, v7, 0x10

    const/high16 v10, -0x1000000

    or-int/2addr v7, v10

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v6, v7

    or-int/2addr v6, v8

    aput v6, v2, v9

    .line 869
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    .line 867
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 917
    :cond_2
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v3, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 918
    const/16 v7, 0x147

    const/16 v8, 0x1c4

    const/4 v3, 0x0

    const/16 v4, 0x147

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 919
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

    .line 969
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

    .line 551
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

.method private static clampIntensityStep(F)I
    .locals 1

    .line 313
    const/16 v0, 0xa

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 514
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 515
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".cube"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 516
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x5

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 518
    :cond_1
    const/16 v0, 0x5f

    const/16 v2, 0x20

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 519
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "Custom LUT"

    .line 520
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x1c

    if-le v0, v2, :cond_3

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 521
    :cond_3
    return-object p0
.end method

.method public static declared-synchronized commitParsedCube(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;Ljava/lang/String;)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v1, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v1

    .line 251
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 252
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v2, 0x14

    if-ge v0, v2, :cond_9

    .line 255
    nop

    .line 256
    const/16 v0, 0x64

    :goto_0
    const/16 v2, 0x78

    if-ge v0, v2, :cond_1

    .line 257
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v2

    if-nez v2, :cond_0

    .line 258
    nop

    .line 259
    move v3, v0

    goto :goto_1

    .line 256
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    move v3, v0

    .line 262
    :goto_1
    if-ltz v3, :cond_8

    .line 266
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    :cond_2
    const-string p2, ""

    .line 267
    :goto_2
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 268
    iget-object p2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->title:Ljava/lang/String;

    if-eqz p2, :cond_3

    iget-object p2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->title:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_3

    :cond_3
    const-string p2, "Custom LUT"

    .line 270
    :cond_4
    :goto_3
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p2, "Custom LUT"

    .line 271
    :cond_5
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v12, 0x0

    const/16 v2, 0x1c

    if-le v0, v2, :cond_6

    invoke-virtual {p2, v12, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    :cond_6
    move-object v4, p2

    .line 273
    iget-object p2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->rgbData:[F

    .line 274
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->size:I

    invoke-static {v0, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->computeAccentColor(I[F)I

    move-result v11

    .line 275
    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v5, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->size:I

    iget-object v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->domainMin:[F

    .line 277
    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, [F

    iget-object p1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->domainMax:[F

    invoke-virtual {p1}, [F->clone()Ljava/lang/Object;

    move-result-object p1

    move-object v8, p1

    check-cast v8, [F

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nextPreviewVersionLocked()J

    move-result-wide v9

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct/range {v2 .. v11}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;-><init>(ILjava/lang/String;IF[F[FJI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 279
    nop

    .line 281
    :try_start_1
    invoke-static {p0, v2, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->writeBinaryLut(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)V

    .line 282
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 283
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 284
    nop

    .line 286
    nop

    .line 291
    :try_start_2
    invoke-static {v2, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->pushSlotToNativeSafe(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)Z

    move-result p1

    if-nez p1, :cond_7

    sput-boolean v12, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z

    .line 292
    :cond_7
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 293
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 294
    monitor-exit v1

    return-object v2

    .line 286
    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 287
    :try_start_3
    sget-object p2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {p2, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 288
    invoke-static {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 290
    throw p1

    .line 263
    :cond_8
    new-instance p0, Ljava/io/IOException;

    const-string p1, "No free custom LUT slots remaining."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 253
    :cond_9
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Maximum of 20 user 3D LUTs reached."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 250
    :catchall_1
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method private static computeAccentColor(I[F)I
    .locals 5

    .line 540
    add-int/lit8 v0, p0, -0x1

    int-to-float v1, v0

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 541
    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 542
    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 543
    mul-int/2addr v0, p0

    add-int/2addr v0, v3

    mul-int/2addr v0, p0

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x3

    .line 544
    aget p0, p1, v0

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result p0

    .line 545
    add-int/lit8 v2, v0, 0x1

    aget v2, p1, v2

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v2

    .line 546
    add-int/lit8 v0, v0, 0x2

    aget p1, p1, v0

    mul-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result p1

    .line 547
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

    .line 133
    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 134
    const/4 v1, 0x0

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 135
    return v0
.end method

.method public static declared-synchronized deleteEntry(Landroid/content/Context;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 387
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 388
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 389
    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 390
    :cond_0
    :try_start_1
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 391
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 393
    :try_start_2
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 397
    nop

    .line 398
    :try_start_3
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v1

    .line 399
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 400
    :cond_1
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->deletePreviewsForId(Landroid/content/Context;I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 402
    :try_start_4
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeClearUserLut(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 403
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 404
    :goto_1
    const/4 p0, 0x1

    :try_start_5
    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 405
    monitor-exit v0

    return-void

    .line 394
    :catch_0
    move-exception p0

    .line 395
    :try_start_6
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {p1, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 396
    throw p0

    .line 386
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw p0
.end method

.method private static deletePreviewsForId(Landroid/content/Context;I)V
    .locals 4

    .line 576
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "user_luts/previews"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 577
    if-nez p0, :cond_0

    return-void

    .line 578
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

    .line 579
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 580
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 579
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 582
    :cond_2
    return-void
.end method

.method private static enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 6

    .line 736
    if-nez p0, :cond_0

    return-void

    .line 737
    :cond_0
    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    .line 738
    iget-wide v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 739
    iget v5, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 740
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    .line 741
    :cond_1
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {p1, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 742
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->PREVIEW_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda1;

    move-object v4, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda1;-><init>(IJLandroid/content/Context;F)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 758
    return-void
.end method

.method private static ensureBootstrapped()V
    .locals 2

    .line 183
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->resolveAppContext()Landroid/content/Context;

    move-result-object v0

    .line 184
    if-eqz v0, :cond_0

    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sInitialized:Z

    if-nez v1, :cond_0

    .line 185
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 187
    :cond_0
    return-void
.end method

.method public static declared-synchronized ensureInitialized(Landroid/content/Context;)V
    .locals 2

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 143
    if-eqz p0, :cond_0

    .line 144
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 145
    if-eqz p0, :cond_0

    .line 146
    sput-object p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 149
    :cond_0
    sget-object p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 150
    if-nez p0, :cond_1

    monitor-exit v0

    return-void

    .line 151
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

    .line 152
    :cond_2
    :try_start_2
    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sInitialized:Z

    if-nez v1, :cond_3

    .line 153
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->loadMetadataLocked(Landroid/content/Context;)V

    .line 154
    const/4 v1, 0x1

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sInitialized:Z

    .line 156
    :cond_3
    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    if-nez v1, :cond_4

    .line 157
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->syncAllToNativeLocked(Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 159
    :cond_4
    monitor-exit v0

    return-void

    .line 142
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

    .line 555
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

    .line 556
    iget v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    if-ne v2, p0, :cond_0

    return-object v1

    .line 557
    :cond_0
    goto :goto_0

    .line 558
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static formatIntensityLevel(F)Ljava/lang/String;
    .locals 0

    .line 309
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampIntensityStep(F)I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static generatePreview(Landroid/content/Context;IJFILjava/io/File;)V
    .locals 18

    .line 767
    move-object/from16 v0, p0

    move/from16 v1, p5

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->loadBaseSampleBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 768
    if-nez v1, :cond_0

    return-void

    .line 769
    :cond_0
    nop

    .line 770
    nop

    .line 772
    const/4 v9, 0x0

    :try_start_0
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    .line 773
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v17

    .line 774
    mul-int v0, v13, v17

    new-array v11, v0, [I

    .line 775
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move v7, v13

    move-object v2, v11

    move v4, v13

    move/from16 v8, v17

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 776
    move/from16 v2, p1

    move/from16 v3, p4

    invoke-static {v2, v11, v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeGradePreviewPixels(I[IIF)Z

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-nez v0, :cond_1

    .line 792
    nop

    .line 793
    nop

    .line 794
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 776
    return-void

    .line 777
    :cond_1
    :try_start_1
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v13, v8, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 778
    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v12, 0x0

    move/from16 v16, v13

    move/from16 v17, v8

    :try_start_2
    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 779
    invoke-virtual/range {p6 .. p6}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 780
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 781
    const-string v3, "preview-"

    const-string v4, ".jpg"

    invoke-static {v3, v4, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v9

    .line 782
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 783
    :try_start_3
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x58

    invoke-virtual {v10, v0, v4, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-nez v0, :cond_4

    .line 784
    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 792
    if-eqz v9, :cond_2

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 793
    :cond_2
    if-eqz v10, :cond_3

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 794
    :cond_3
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 783
    return-void

    .line 784
    :cond_4
    :try_start_5
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 785
    const-class v3, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v3
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 786
    :try_start_6
    invoke-static/range {p1 .. p3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isCurrentPreviewVersionLocked(IJ)Z

    move-result v0

    if-eqz v0, :cond_5

    move-object/from16 v0, p6

    invoke-virtual {v9, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 787
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 789
    :cond_5
    monitor-exit v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 792
    if-eqz v9, :cond_6

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 793
    :cond_6
    if-eqz v10, :cond_a

    goto :goto_3

    .line 789
    :catchall_0
    move-exception v0

    :try_start_7
    monitor-exit v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :try_start_8
    throw v0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 782
    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_9
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    :try_start_a
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v2
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 792
    :catchall_3
    move-exception v0

    goto :goto_1

    .line 790
    :catch_0
    move-exception v0

    goto :goto_2

    .line 792
    :catchall_4
    move-exception v0

    move-object v10, v9

    :goto_1
    if-eqz v9, :cond_7

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 793
    :cond_7
    if-eqz v10, :cond_8

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 794
    :cond_8
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 795
    throw v0

    .line 790
    :catch_1
    move-exception v0

    move-object v10, v9

    .line 792
    :goto_2
    if-eqz v9, :cond_9

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 793
    :cond_9
    if-eqz v10, :cond_a

    :goto_3
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 794
    :cond_a
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 795
    nop

    .line 796
    return-void
.end method

.method public static declared-synchronized getAccentColor(I)I
    .locals 1

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 220
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 221
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 222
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

    .line 219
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

    .line 190
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 191
    new-instance v0, Ljava/util/ArrayList;

    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 192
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

    .line 193
    new-instance v4, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v5, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget-object v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    iget v7, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    iget v8, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    iget-object v9, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    .line 194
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

    .line 193
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 195
    goto :goto_0

    .line 196
    :cond_0
    monitor-exit v1

    return-object v0

    .line 189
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

    .line 200
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 201
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 202
    const/4 v2, 0x0

    :goto_0
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 203
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v3, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    aput v3, v1, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 202
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 205
    :cond_0
    monitor-exit v0

    return-object v1

    .line 199
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static declared-synchronized getIntensityStep(I)F
    .locals 2

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 303
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 304
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 305
    const/high16 v1, 0x41200000    # 10.0f

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fgetliveIntensity(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)F

    move-result p0

    mul-float/2addr p0, v1

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampIntensityStep(F)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-float v1, p0

    :goto_0
    monitor-exit v0

    return v1

    .line 302
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getLookName(I)Ljava/lang/String;
    .locals 1

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 214
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 215
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 216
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

    .line 213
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

    .line 226
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 227
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 228
    if-ltz p1, :cond_0

    const/4 v2, 0x6

    if-lt p1, v2, :cond_1

    :cond_0
    const/4 p1, 0x0

    .line 229
    :cond_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 230
    if-eqz v1, :cond_3

    if-eqz p0, :cond_3

    .line 231
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget-wide v3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    invoke-static {v1, v2, v3, v4, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->previewFile(Landroid/content/Context;IJI)Ljava/io/File;

    move-result-object v2

    .line 232
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 233
    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 235
    :cond_2
    :try_start_1
    invoke-static {v1, p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 237
    :cond_3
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

    .line 225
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

    .line 209
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 210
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

    .line 208
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static importCubeUri(Landroid/content/Context;Landroid/net/Uri;)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 298
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseCubeUri(Landroid/content/Context;Landroid/net/Uri;)Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    move-result-object p1

    .line 299
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->commitParsedCube(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;Ljava/lang/String;)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    return-object p0
.end method

.method private static isCurrentPreviewVersionLocked(IJ)Z
    .locals 2

    .line 761
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 762
    if-eqz p0, :cond_0

    iget-wide v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    cmp-long p0, v0, p1

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isUserLutId(I)Z
    .locals 1

    .line 129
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

.method static synthetic lambda$enqueuePreviewsLocked$0(IJLandroid/content/Context;F)V
    .locals 8

    .line 744
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->syncIfContextAvailable()V

    .line 745
    const/4 v0, 0x0

    move v6, v0

    :goto_0
    const/4 v0, 0x6

    if-ge v6, v0, :cond_2

    .line 746
    const-class v1, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 747
    :try_start_1
    invoke-static {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isCurrentPreviewVersionLocked(IJ)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-nez v0, :cond_0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 753
    const-class p3, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter p3

    .line 754
    :try_start_3
    sget-object p4, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p4, p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 755
    monitor-exit p3

    .line 747
    return-void

    .line 755
    :catchall_0
    move-exception v0

    move-object p0, v0

    monitor-exit p3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0

    .line 748
    :catchall_1
    move-exception v0

    move-object p3, v0

    move v2, p0

    move-wide v3, p1

    goto :goto_3

    :cond_0
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 749
    :try_start_5
    invoke-static {p3, p0, p1, p2, v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->previewFile(Landroid/content/Context;IJI)Ljava/io/File;

    move-result-object v7

    .line 750
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    if-nez v0, :cond_1

    move v2, p0

    move-wide v3, p1

    move-object v1, p3

    move v5, p4

    :try_start_6
    invoke-static/range {v1 .. v7}, Lcom/google/android/patch/cameralooks/TomteLutManager;->generatePreview(Landroid/content/Context;IJFILjava/io/File;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_1

    :cond_1
    move v2, p0

    move-wide v3, p1

    move-object v1, p3

    move v5, p4

    .line 745
    :goto_1
    add-int/lit8 v6, v6, 0x1

    move-object p3, v1

    move p0, v2

    move-wide p1, v3

    move p4, v5

    goto :goto_0

    .line 748
    :catchall_2
    move-exception v0

    move v2, p0

    move-wide v3, p1

    :goto_2
    move-object p3, v0

    :goto_3
    :try_start_7
    monitor-exit v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :try_start_8
    throw p3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 753
    :catchall_3
    move-exception v0

    goto :goto_4

    .line 748
    :catchall_4
    move-exception v0

    goto :goto_2

    .line 753
    :cond_2
    move v2, p0

    move-wide v3, p1

    const-class p0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter p0

    .line 754
    :try_start_9
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 755
    monitor-exit p0

    .line 756
    nop

    .line 757
    return-void

    .line 755
    :catchall_5
    move-exception v0

    move-object p1, v0

    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    throw p1

    .line 753
    :catchall_6
    move-exception v0

    move v2, p0

    move-wide v3, p1

    :goto_4
    move-object p0, v0

    const-class p1, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter p1

    .line 754
    :try_start_a
    sget-object p2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-interface {p2, p3, p4}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 755
    monitor-exit p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 756
    throw p0

    .line 755
    :catchall_7
    move-exception v0

    move-object p0, v0

    :try_start_b
    monitor-exit p1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    throw p0
.end method

.method static synthetic lambda$requestSampleThumbnail$1(Ljava/util/function/Consumer;Ljava/io/File;)V
    .locals 0

    .line 805
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private static loadBaseSampleBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 6

    .line 809
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "user_luts/base"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 810
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 811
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

    .line 812
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x400

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    .line 813
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 814
    if-eqz v0, :cond_1

    return-object v0

    .line 818
    :cond_1
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sBaseDownloadAttempted:[Z

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_2

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->buildSyntheticSampleBitmap(I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 819
    :cond_2
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sBaseDownloadAttempted:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p1

    .line 820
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

    .line 824
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_4

    aget-object v3, v0, v2

    .line 825
    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->tryFetchBytes(Ljava/lang/String;)[B

    move-result-object v3

    .line 826
    if-eqz v3, :cond_3

    array-length v4, v3

    const/16 v5, 0x400

    if-le v4, v5, :cond_3

    .line 827
    array-length v4, v3

    invoke-static {v3, v1, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 828
    if-eqz v4, :cond_3

    .line 829
    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 830
    :try_start_1
    invoke-virtual {p1, v3}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 831
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    .line 829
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

    .line 831
    :catchall_2
    move-exception p0

    .line 832
    :goto_2
    return-object v4

    .line 824
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 836
    :cond_4
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->buildSyntheticSampleBitmap(I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private static loadMetadataLocked(Landroid/content/Context;)V
    .locals 17

    .line 627
    move-object/from16 v0, p0

    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 628
    const-string v1, "tomte_user_luts"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 629
    const-string v3, "luts_json"

    const-string v4, "[]"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 631
    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 632
    move v1, v2

    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_4

    .line 633
    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 634
    if-nez v4, :cond_0

    goto :goto_1

    .line 635
    :cond_0
    const-string v5, "id"

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 636
    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isUserLutId(I)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    .line 637
    :cond_1
    const-string v5, "name"

    const-string v6, "Custom LUT"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 638
    const-string v5, "size"

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    .line 639
    const/4 v5, 0x2

    if-lt v10, v5, :cond_3

    const/16 v5, 0x41

    if-le v10, v5, :cond_2

    goto :goto_1

    .line 640
    :cond_2
    const-string v5, "intensity"

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v11, v5

    .line 641
    const-string v5, "version"

    const-wide/16 v6, 0x1

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    .line 642
    const-string v5, "accent"

    const v6, -0x573806

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v16

    .line 643
    const-string v5, "domMin"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->readFloatArray(Lorg/json/JSONArray;F)[F

    move-result-object v12

    .line 644
    const-string v5, "domMax"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4, v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->readFloatArray(Lorg/json/JSONArray;F)[F

    move-result-object v13

    .line 645
    new-instance v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    invoke-direct/range {v7 .. v16}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;-><init>(ILjava/lang/String;IF[F[FJI)V

    .line 646
    invoke-static {v0, v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 647
    sget-object v4, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 648
    sget-wide v4, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J

    invoke-static {v4, v5, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    sput-wide v4, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 632
    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 651
    :catchall_0
    move-exception v0

    :cond_4
    nop

    .line 652
    return-void
.end method

.method private static lutDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 562
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "user_luts"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 563
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 564
    :cond_0
    return-object v0
.end method

.method public static markDirtyForUi()V
    .locals 1

    .line 139
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 140
    return-void
.end method

.method public static native nativeClearUserLut(I)V
.end method

.method private static native nativeGradePreviewPixels(I[IIF)Z
.end method

.method public static native nativeSetUserLut(II[F[FF[F)Z
.end method

.method public static native nativeSetUserLutIntensity(IF)V
.end method

.method private static nextPreviewVersionLocked()J
    .locals 6

    .line 585
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    sput-wide v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J

    .line 586
    sget-wide v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J

    return-wide v0
.end method

.method public static parseCubeStream(Ljava/io/InputStream;Ljava/lang/String;)Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 408
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    move-object/from16 v3, p0

    invoke-direct {v1, v3, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    const v2, 0x8000

    invoke-direct {v0, v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 409
    nop

    .line 410
    nop

    .line 411
    const/4 v1, 0x3

    new-array v5, v1, [F

    fill-array-data v5, :array_0

    .line 412
    new-array v6, v1, [F

    fill-array-data v6, :array_1

    .line 413
    nop

    .line 414
    nop

    .line 415
    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x0

    move-object v7, v2

    move v8, v3

    move v9, v4

    move v10, v9

    .line 418
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x2

    if-eqz v11, :cond_11

    .line 419
    const/16 v13, 0x23

    invoke-virtual {v11, v13}, Ljava/lang/String;->indexOf(I)I

    move-result v13

    .line 420
    if-ltz v13, :cond_0

    invoke-virtual {v11, v4, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    .line 421
    :cond_0
    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 422
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_1

    goto :goto_0

    .line 424
    :cond_1
    invoke-virtual {v11, v4}, Ljava/lang/String;->charAt(I)C

    move-result v13

    .line 425
    const/16 v14, 0x30

    if-lt v13, v14, :cond_2

    const/16 v14, 0x39

    if-le v13, v14, :cond_e

    :cond_2
    const/16 v14, 0x2d

    if-eq v13, v14, :cond_e

    const/16 v14, 0x2b

    if-eq v13, v14, :cond_e

    const/16 v14, 0x2e

    if-ne v13, v14, :cond_3

    goto/16 :goto_2

    .line 437
    :cond_3
    const-string v13, "TITLE"

    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    const/4 v14, 0x1

    if-eqz v13, :cond_6

    .line 438
    const/4 v13, 0x5

    invoke-virtual {v11, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 439
    const-string v13, "\""

    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_4

    invoke-virtual {v11, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_4

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v13

    if-lt v13, v12, :cond_4

    .line 440
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    sub-int/2addr v12, v14

    invoke-virtual {v11, v14, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 442
    :cond_4
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_5

    move-object v2, v11

    .line 443
    :cond_5
    goto/16 :goto_1

    :cond_6
    const-string v13, "LUT_1D_SIZE"

    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_d

    .line 445
    const-string v13, "LUT_3D_SIZE"

    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_a

    .line 446
    if-ne v8, v3, :cond_9

    .line 447
    const-string v8, "\\s+"

    invoke-virtual {v11, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 448
    array-length v11, v8

    const-string v15, "Invalid LUT_3D_SIZE line."

    if-ne v11, v12, :cond_8

    aget-object v11, v8, v4

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    .line 452
    :try_start_0
    aget-object v8, v8, v14

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 455
    nop

    .line 456
    if-lt v8, v12, :cond_7

    const/16 v11, 0x41

    if-gt v8, v11, :cond_7

    .line 459
    goto :goto_1

    .line 457
    :cond_7
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported 3D LUT size "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " (must be 2..65)."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 453
    :catch_0
    move-exception v0

    .line 454
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v15, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 449
    :cond_8
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v15}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 446
    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Duplicate LUT_3D_SIZE in .cube file."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 459
    :cond_a
    const-string v12, "DOMAIN_MIN"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    const/16 v13, 0xa

    if-eqz v12, :cond_b

    .line 460
    invoke-virtual {v11, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseDomainTriple(Ljava/lang/String;[F)V

    goto :goto_1

    .line 461
    :cond_b
    const-string v12, "DOMAIN_MAX"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_c

    .line 462
    invoke-virtual {v11, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseDomainTriple(Ljava/lang/String;[F)V

    .line 464
    :cond_c
    :goto_1
    goto/16 :goto_0

    .line 444
    :cond_d
    new-instance v0, Ljava/io/IOException;

    const-string v1, "1D .cube LUTs are not supported. Select a 3D LUT (LUT_3D_SIZE)."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 426
    :cond_e
    :goto_2
    if-lt v8, v12, :cond_10

    .line 429
    if-nez v7, :cond_f

    .line 430
    mul-int v7, v8, v8

    mul-int/2addr v7, v8

    mul-int/lit8 v10, v7, 0x3

    .line 431
    new-array v7, v10, [F

    .line 433
    :cond_f
    invoke-static {v11, v7, v9, v10}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseThreeFloats(Ljava/lang/String;[FII)I

    move-result v9

    .line 434
    goto/16 :goto_0

    .line 427
    :cond_10
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cube data encountered before LUT_3D_SIZE."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 466
    :cond_11
    if-lt v8, v12, :cond_14

    if-eqz v7, :cond_14

    .line 469
    mul-int v0, v8, v8

    mul-int/2addr v0, v8

    mul-int/2addr v0, v1

    .line 470
    array-length v3, v7

    if-ne v3, v0, :cond_13

    if-ne v9, v0, :cond_13

    .line 474
    if-eqz v2, :cond_12

    goto :goto_3

    :cond_12
    move-object/from16 v2, p1

    :goto_3
    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 475
    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    move v4, v8

    invoke-direct/range {v2 .. v7}, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;-><init>(Ljava/lang/String;I[F[F[F)V

    return-object v2

    .line 470
    :cond_13
    move v4, v8

    .line 471
    new-instance v2, Ljava/io/IOException;

    div-int/2addr v0, v1

    div-int/2addr v9, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Expected "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " RGB entries for size "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", found "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 467
    :cond_14
    new-instance v0, Ljava/io/IOException;

    const-string v1, "No valid LUT_3D_SIZE table found in file."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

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

    .line 242
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->queryDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 243
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 244
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    .line 245
    if-eqz p0, :cond_1

    .line 246
    :try_start_0
    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseCubeStream(Ljava/io/InputStream;Ljava/lang/String;)Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 247
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 246
    :cond_0
    return-object p1

    .line 244
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 245
    :cond_1
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Cannot open selected file."

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 244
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

    .line 502
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\s+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 503
    array-length v1, v0

    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    return-void

    .line 505
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    aget-object v2, v0, v1

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    aput v2, p1, v1

    .line 506
    const/4 v1, 0x1

    aget-object v2, v0, v1

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    aput v2, p1, v1

    .line 507
    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    aput v0, p1, v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 510
    nop

    .line 511
    return-void

    .line 508
    :catch_0
    move-exception p1

    .line 509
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

    .line 479
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 480
    nop

    .line 481
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v1, v3, :cond_6

    .line 482
    :goto_1
    const/16 v3, 0x20

    if-ge v2, v0, :cond_0

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-gt v4, v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 483
    :cond_0
    if-ge v2, v0, :cond_5

    .line 484
    move v4, v2

    .line 485
    :goto_2
    if-ge v4, v0, :cond_1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-le v5, v3, :cond_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 486
    :cond_1
    if-ge p2, p3, :cond_4

    .line 491
    :try_start_0
    invoke-virtual {p0, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 494
    nop

    .line 495
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-static {v2}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_2
    const/4 v2, 0x0

    .line 496
    :cond_3
    add-int/lit8 v3, p2, 0x1

    aput v2, p1, p2

    .line 481
    add-int/lit8 v1, v1, 0x1

    move p2, v3

    move v2, v4

    goto :goto_0

    .line 492
    :catch_0
    move-exception p1

    .line 493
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

    .line 487
    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Too many RGB entries in .cube LUT."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 483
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

    .line 498
    :cond_6
    return p2
.end method

.method private static previewFile(Landroid/content/Context;IJI)Ljava/io/File;
    .locals 3

    .line 572
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "user_luts/previews/lut_"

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

    .line 729
    :try_start_0
    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fgetliveIntensity(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)F

    move-result v4

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeSetUserLut(II[F[FF[F)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 730
    :catchall_0
    move-exception v0

    .line 731
    const/4 p0, 0x0

    return p0
.end method

.method private static queryDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 7

    .line 525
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

    .line 527
    if-eqz p0, :cond_2

    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 528
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    .line 529
    if-ltz p1, :cond_2

    .line 530
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 531
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v0, :cond_2

    .line 534
    if-eqz p0, :cond_0

    :try_start_3
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 531
    :cond_0
    return-object p1

    .line 525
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

    .line 534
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

    .line 535
    :cond_3
    :goto_1
    invoke-virtual {v2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    .line 536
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

    .line 606
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object p0

    .line 607
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 608
    :cond_0
    new-instance v0, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const p0, 0x8000

    invoke-direct {v2, v3, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v0, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 610
    :try_start_0
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result p0

    .line 611
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    .line 612
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 613
    const v4, 0x544c5533

    if-ne p0, v4, :cond_4

    const/4 p0, 0x1

    if-ne v2, p0, :cond_4

    iget p0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    if-eq v3, p0, :cond_1

    goto :goto_2

    .line 614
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

    .line 615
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

    .line 616
    :cond_3
    mul-int p0, v3, v3

    mul-int/2addr p0, v3

    mul-int/2addr p0, v2

    .line 617
    mul-int/lit8 p1, p0, 0x4

    new-array p1, p1, [B

    .line 618
    invoke-virtual {v0, p1}, Ljava/io/DataInputStream;->readFully([B)V

    .line 619
    new-array p0, p0, [F

    .line 620
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p1

    .line 621
    invoke-virtual {p1, p0}, Ljava/nio/FloatBuffer;->get([F)Ljava/nio/FloatBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 622
    nop

    .line 623
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 622
    return-object p0

    .line 623
    :cond_4
    :goto_2
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 613
    return-object v1

    .line 608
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

    .line 682
    const/4 v0, 0x3

    new-array v1, v0, [F

    const/4 v2, 0x0

    aput p1, v1, v2

    const/4 v3, 0x1

    aput p1, v1, v3

    const/4 v3, 0x2

    aput p1, v1, v3

    .line 683
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lt v3, v0, :cond_0

    .line 684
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

    .line 686
    :cond_0
    return-object v1
.end method

.method public static declared-synchronized renameEntry(Landroid/content/Context;ILjava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 369
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 370
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p1

    .line 371
    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_0

    .line 372
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 373
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    .line 374
    :cond_1
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x1c

    if-le v1, v2, :cond_2

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 375
    :cond_2
    iget-object v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    .line 376
    iput-object p2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 378
    :try_start_2
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 382
    nop

    .line 383
    const/4 p0, 0x1

    :try_start_3
    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 384
    monitor-exit v0

    return-void

    .line 379
    :catch_0
    move-exception p0

    .line 380
    :try_start_4
    iput-object v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    .line 381
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 371
    :cond_3
    :goto_0
    monitor-exit v0

    return-void

    .line 368
    :catchall_0
    move-exception p0

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0
.end method

.method public static declared-synchronized requestSampleThumbnail(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Ljava/util/function/Consumer;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;",
            "Ljava/util/function/Consumer<",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 799
    :try_start_0
    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget-wide v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    const/4 v4, 0x0

    invoke-static {p0, v1, v2, v3, v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->previewFile(Landroid/content/Context;IJI)Ljava/io/File;

    move-result-object p0

    .line 800
    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1

    .line 801
    if-eqz v1, :cond_2

    iget-wide v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    iget-wide v4, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    cmp-long p1, v2, v4

    if-eqz p1, :cond_0

    goto :goto_0

    .line 802
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_1

    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    if-eqz p1, :cond_1

    .line 803
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    invoke-static {p1, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 805
    :cond_1
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->PREVIEW_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2, p0}, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Consumer;Ljava/io/File;)V

    invoke-interface {p1, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 806
    monitor-exit v0

    return-void

    .line 801
    :cond_2
    :goto_0
    monitor-exit v0

    return-void

    .line 798
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static resolveAppContext()Landroid/content/Context;
    .locals 5

    .line 170
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    return-object v0

    .line 172
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 173
    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 174
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_1

    .line 175
    check-cast v1, Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 176
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 178
    :catchall_0
    move-exception v1

    :cond_1
    nop

    .line 179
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

    .line 923
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 924
    return-object v0

    .line 926
    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 927
    if-eqz v1, :cond_1

    .line 928
    return-object v1

    .line 930
    :cond_1
    if-nez p1, :cond_2

    .line 931
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 933
    :cond_2
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    monitor-enter v1

    .line 934
    :try_start_0
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/IdentityHashMap;

    .line 935
    if-eqz v2, :cond_3

    .line 936
    invoke-virtual {v2, p1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 937
    if-eqz v3, :cond_3

    .line 938
    monitor-exit v1

    return-object v3

    .line 941
    :cond_3
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 942
    if-nez p2, :cond_4

    .line 943
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-object v0

    .line 945
    :cond_4
    nop

    .line 947
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "c"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 948
    invoke-virtual {v0, p2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 949
    instance-of v3, v0, [F

    const/4 v4, 0x0

    if-eqz v3, :cond_6

    .line 950
    check-cast v0, [F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 951
    array-length v3, v0

    const/4 v5, 0x2

    if-ne v3, v5, :cond_5

    .line 952
    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v0, v4

    .line 954
    :cond_5
    nop

    .line 956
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

    .line 958
    goto :goto_0

    .line 957
    :catchall_0
    move-exception v0

    .line 959
    :goto_0
    if-nez v2, :cond_7

    .line 960
    :try_start_2
    new-instance v2, Ljava/util/IdentityHashMap;

    invoke-direct {v2}, Ljava/util/IdentityHashMap;-><init>()V

    .line 961
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 963
    :cond_7
    invoke-virtual {v2, p1, p2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 964
    monitor-exit v1

    return-object p2

    .line 965
    :catchall_1
    move-exception p0

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method private static saveMetadataLocked(Landroid/content/Context;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 655
    const-string v0, "Could not save custom looks."

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 657
    :try_start_0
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

    .line 658
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 659
    const-string v5, "id"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 660
    const-string v5, "name"

    iget-object v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 661
    const-string v5, "size"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 662
    const-string v5, "intensity"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 663
    const-string v5, "version"

    iget-wide v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 664
    const-string v5, "accent"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 665
    const-string v5, "domMin"

    iget-object v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->toJsonArray([F)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 666
    const-string v5, "domMax"

    iget-object v3, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->toJsonArray([F)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 667
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 668
    goto :goto_0

    .line 671
    :cond_0
    nop

    .line 672
    const-string v2, "tomte_user_luts"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 673
    const/4 v2, 0x0

    const-string v3, "luts_json"

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 674
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 679
    return-void

    .line 676
    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 677
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 669
    :catch_0
    move-exception p0

    .line 670
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static declared-synchronized setIntensityStep(Landroid/content/Context;IFZ)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 318
    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->resolveAppContext()Landroid/content/Context;

    move-result-object p0

    .line 319
    :goto_0
    if-eqz p0, :cond_1

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 320
    :cond_1
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1

    .line 321
    if-eqz v1, :cond_6

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_3

    .line 322
    :cond_2
    invoke-static {p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampIntensityStep(F)I

    move-result p2

    int-to-float p2, p2

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr p2, v2

    .line 323
    if-eqz p3, :cond_5

    iget p3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmpl-float p3, p2, p3

    if-nez p3, :cond_3

    goto :goto_2

    .line 328
    :cond_3
    if-eqz p0, :cond_4

    .line 329
    const/4 p3, 0x1

    :try_start_1
    invoke-static {p0, p1, p2, p3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->updateIntensity(Landroid/content/Context;IFZ)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 333
    nop

    .line 334
    monitor-exit v0

    return-void

    .line 330
    :catch_0
    move-exception p0

    goto :goto_1

    .line 328
    :cond_4
    :try_start_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not save look intensity."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 331
    :goto_1
    :try_start_3
    iget p1, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    invoke-static {v1, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->applyLiveIntensityLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 332
    throw p0

    .line 324
    :cond_5
    :goto_2
    invoke-static {v1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->applyLiveIntensityLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 325
    monitor-exit v0

    return-void

    .line 321
    :cond_6
    :goto_3
    monitor-exit v0

    return-void

    .line 317
    :catchall_0
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method private static syncAllToNativeLocked(Landroid/content/Context;)V
    .locals 5

    .line 700
    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    if-eqz v0, :cond_0

    return-void

    .line 701
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 704
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 705
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_0

    .line 706
    :goto_1
    const/4 v1, 0x0

    :try_start_1
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 707
    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 723
    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 708
    return-void

    .line 710
    :cond_1
    nop

    .line 711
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

    .line 713
    :try_start_3
    invoke-static {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->readBinaryLut(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)[F

    move-result-object v4

    .line 714
    if-eqz v4, :cond_2

    invoke-static {v3, v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->pushSlotToNativeSafe(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)Z

    move-result v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-nez v3, :cond_2

    .line 715
    move v0, v1

    .line 719
    :cond_2
    goto :goto_3

    .line 717
    :catchall_1
    move-exception v0

    .line 718
    move v0, v1

    .line 720
    :goto_3
    goto :goto_2

    .line 721
    :cond_3
    :try_start_4
    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 723
    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 724
    nop

    .line 725
    return-void

    .line 723
    :catchall_2
    move-exception p0

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 724
    throw p0
.end method

.method public static syncIfContextAvailable()V
    .locals 1

    .line 162
    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 163
    :cond_0
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 164
    if-eqz v0, :cond_1

    .line 165
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 167
    :cond_1
    return-void

    .line 162
    :cond_2
    :goto_0
    return-void
.end method

.method private static toJsonArray([F)Lorg/json/JSONArray;
    .locals 5

    .line 690
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 691
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget v3, p0, v2

    .line 693
    float-to-double v3, v3

    :try_start_0
    invoke-virtual {v0, v3, v4}, Lorg/json/JSONArray;->put(D)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 694
    :goto_1
    goto :goto_2

    :catchall_0
    move-exception v3

    goto :goto_1

    .line 691
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 696
    :cond_0
    return-object v0
.end method

.method private static tryFetchBytes(Ljava/lang/String;)[B
    .locals 6

    .line 840
    nop

    .line 842
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 843
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 844
    const/16 v1, 0x9c4

    :try_start_1
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 845
    const/16 v1, 0xdac

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 846
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 847
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_4

    .line 848
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 849
    :try_start_2
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 850
    const/16 v3, 0x2000

    :try_start_3
    new-array v3, v3, [B

    .line 852
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 853
    :cond_0
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 854
    :try_start_4
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v1, :cond_1

    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 858
    :cond_1
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 853
    :cond_2
    return-object v3

    .line 848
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

    .line 858
    :cond_4
    if-eqz p0, :cond_5

    goto :goto_4

    .line 856
    :catchall_4
    move-exception v1

    goto :goto_3

    :catchall_5
    move-exception p0

    move-object p0, v0

    .line 858
    :goto_3
    if-eqz p0, :cond_5

    :goto_4
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 860
    :cond_5
    return-object v0
.end method

.method public static declared-synchronized updateIntensity(Landroid/content/Context;IFZ)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 345
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 346
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1

    .line 347
    if-eqz v1, :cond_3

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 348
    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v2, 0x0

    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 349
    iget v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 350
    iget-wide v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 351
    iput p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 352
    if-eqz p3, :cond_1

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nextPreviewVersionLocked()J

    move-result-wide v5

    iput-wide v5, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 354
    :cond_1
    :try_start_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 359
    nop

    .line 360
    :try_start_2
    invoke-static {v1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->applyLiveIntensityLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 361
    if-eqz p3, :cond_2

    .line 362
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->deletePreviewsForId(Landroid/content/Context;I)V

    .line 363
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 364
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 366
    :cond_2
    monitor-exit v0

    return-void

    .line 355
    :catch_0
    move-exception p0

    .line 356
    :try_start_3
    iput v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 357
    iput-wide v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 358
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 347
    :cond_3
    :goto_0
    monitor-exit v0

    return-void

    .line 344
    :catchall_0
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method private static writeBinaryLut(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 590
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object p0

    .line 591
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    mul-int/2addr v0, v1

    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    mul-int/2addr v0, v1

    const/4 v1, 0x3

    mul-int/2addr v0, v1

    .line 592
    mul-int/lit8 v2, v0, 0x4

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 593
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, p2, v4, v0}, Ljava/nio/FloatBuffer;->put([FII)Ljava/nio/FloatBuffer;

    .line 594
    new-instance p2, Ljava/io/DataOutputStream;

    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const p0, 0x8000

    invoke-direct {v0, v3, p0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    invoke-direct {p2, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 596
    const p0, 0x544c5533

    :try_start_0
    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 597
    const/4 p0, 0x1

    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 598
    iget p0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 599
    move p0, v4

    :goto_0
    if-ge p0, v1, :cond_0

    iget-object v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    aget v0, v0, p0

    invoke-virtual {p2, v0}, Ljava/io/DataOutputStream;->writeFloat(F)V

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 600
    :cond_0
    nop

    :goto_1
    if-ge v4, v1, :cond_1

    iget-object p0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    aget p0, p0, v4

    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->writeFloat(F)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 601
    :cond_1
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 602
    invoke-virtual {p2}, Ljava/io/DataOutputStream;->close()V

    .line 603
    return-void

    .line 594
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
