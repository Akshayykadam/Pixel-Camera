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

.field private static final INTENSITY_STEPS:I = 0xa

.field private static final KEY_LUTS_JSON:Ljava/lang/String; = "luts_json"

.field private static final MAX_CUBE_SIZE:I = 0x41

.field public static final MAX_SLOTS:I = 0x14

.field private static final MIN_CUBE_SIZE:I = 0x2

.field private static final PREFS_NAME:Ljava/lang/String; = "tomte_user_luts"

.field private static final PREVIEW_EXECUTOR:Ljava/util/concurrent/ExecutorService;

.field public static final SCENE_COUNT:I = 0x6

.field private static final SLIDER_SAVE_EXECUTOR:Ljava/util/concurrent/ExecutorService;

.field public static final SORT_CUSTOMIZED:I = 0x4

.field public static final SORT_NAME_ASC:I = 0x0

.field public static final SORT_NAME_DESC:I = 0x1

.field public static final SORT_NEWEST:I = 0x2

.field public static final SORT_OLDEST:I = 0x3

.field private static final XMP_DC_LI_END:Ljava/lang/String; = "</rdf:li></rdf:Alt></dc:description>"

.field private static final XMP_DC_LI_START:Ljava/lang/String; = "<dc:description><rdf:Alt><rdf:li xml:lang=\"x-default\">"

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

.field private static volatile sSliderSaveGen:I

.field private static volatile sSyncingNative:Z


# direct methods
.method static bridge synthetic -$$Nest$smisEntryCustomized(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)Z
    .locals 0

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isEntryCustomized(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    .line 75
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->PREVIEW_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    .line 76
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->SLIDER_SAVE_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    .line 78
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    .line 79
    const/4 v0, 0x6

    new-array v0, v0, [Z

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sBaseDownloadAttempted:[Z

    .line 80
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 160
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyLiveIntensityLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V
    .locals 0

    .line 391
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveIntensity(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 393
    :try_start_0
    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeSetUserLutIntensity(IF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 394
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 395
    return-void
.end method

.method private static applyLivePolishLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 3

    .line 508
    :try_start_0
    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fgetliveHalation(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)F

    move-result v1

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fgetliveFade(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)F

    move-result v2

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fgetliveVignette(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)F

    move-result p0

    invoke-static {v0, v1, v2, p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeSetUserLutPolish(IFFF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 509
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 510
    return-void
.end method

.method private static binFile(Landroid/content/Context;I)Ljava/io/File;
    .locals 3

    .line 897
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

    .line 1267
    const v0, 0x2415c

    new-array v2, v0, [I

    .line 1268
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v3, 0x1c4

    const/16 v4, 0x147

    if-ge v1, v3, :cond_2

    .line 1269
    int-to-float v3, v1

    const v5, 0x43e18000    # 451.0f

    div-float/2addr v3, v5

    .line 1270
    move v5, v0

    :goto_1
    if-ge v5, v4, :cond_1

    .line 1271
    int-to-float v6, v5

    const/high16 v7, 0x43a30000    # 326.0f

    div-float/2addr v6, v7

    .line 1273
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

    .line 1306
    const v7, 0x3f666666    # 0.9f

    sub-float v20, v20, v3

    mul-float v20, v20, v7

    const v7, 0x3d4ccccd    # 0.05f

    add-float v7, v20, v7

    .line 1307
    const/high16 v9, 0x3f000000    # 0.5f

    sub-float/2addr v6, v9

    mul-float/2addr v6, v8

    add-float v8, v7, v6

    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v8

    .line 1308
    nop

    .line 1309
    sub-float v6, v7, v6

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v20

    move v6, v7

    move v7, v8

    goto/16 :goto_2

    .line 1301
    :pswitch_0
    const v6, 0x3f2e147b    # 0.68f

    mul-float v7, v3, v3

    mul-float/2addr v7, v6

    add-float/2addr v7, v12

    .line 1302
    const v6, 0x3ee147ae    # 0.44f

    mul-float/2addr v6, v3

    add-float/2addr v6, v9

    .line 1303
    sub-float v20, v20, v3

    mul-float v20, v20, v19

    const v8, 0x3f1eb852    # 0.62f

    add-float v20, v20, v8

    .line 1304
    goto/16 :goto_2

    .line 1296
    :pswitch_1
    sub-float v20, v20, v3

    mul-float v10, v10, v20

    add-float v7, v10, v15

    .line 1297
    mul-float v9, v9, v20

    mul-float v8, v6, v18

    add-float/2addr v8, v13

    mul-float/2addr v9, v8

    add-float v8, v9, v14

    .line 1298
    mul-float v20, v20, v18

    mul-float v20, v20, v6

    const v6, 0x3e4ccccd    # 0.2f

    add-float v20, v20, v6

    .line 1299
    move v6, v8

    goto :goto_2

    .line 1291
    :pswitch_2
    const v7, 0x3f0ccccd    # 0.55f

    mul-float/2addr v7, v3

    sub-float/2addr v11, v7

    mul-float v6, v6, v16

    add-float/2addr v6, v11

    .line 1292
    sub-float v8, v3, v15

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    sub-float v20, v20, v8

    mul-float v20, v20, v17

    add-float v8, v20, v19

    .line 1293
    add-float v20, v7, v17

    .line 1294
    move v7, v6

    move v6, v8

    goto :goto_2

    .line 1280
    :pswitch_3
    const v7, 0x3f051eb8    # 0.52f

    cmpg-float v7, v3, v7

    const v9, 0x3e3851ec    # 0.18f

    if-gez v7, :cond_0

    .line 1281
    mul-float/2addr v15, v3

    add-float v7, v15, v9

    .line 1282
    const v6, 0x3ea3d70a    # 0.32f

    mul-float/2addr v6, v3

    add-float/2addr v6, v10

    .line 1283
    const v8, 0x3f6147ae    # 0.88f

    mul-float v16, v16, v3

    sub-float v20, v8, v16

    goto :goto_2

    .line 1285
    :cond_0
    mul-float v7, v6, v14

    add-float/2addr v7, v9

    .line 1286
    sub-float v20, v20, v3

    mul-float v20, v20, v14

    const v9, 0x3eeb851f    # 0.46f

    add-float v9, v20, v9

    .line 1287
    const v10, 0x3e23d70a    # 0.16f

    mul-float/2addr v6, v8

    add-float v20, v6, v10

    .line 1289
    move v6, v9

    goto :goto_2

    .line 1275
    :pswitch_4
    mul-float/2addr v13, v3

    sub-float v7, v20, v13

    const v8, 0x3f266666    # 0.65f

    mul-float/2addr v7, v8

    add-float v7, v7, v19

    mul-float/2addr v12, v6

    add-float/2addr v7, v12

    .line 1276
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

    .line 1277
    mul-float v17, v17, v3

    add-float v17, v17, v18

    mul-float v20, v20, v16

    add-float v20, v17, v20

    .line 1278
    nop

    .line 1312
    :goto_2
    invoke-static {v7}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v7

    const/high16 v8, 0x437f0000    # 255.0f

    mul-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v7}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v7

    .line 1313
    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v6

    mul-float/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v6

    .line 1314
    invoke-static/range {v20 .. v20}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v9

    mul-float/2addr v9, v8

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v8

    .line 1315
    mul-int/lit16 v9, v1, 0x147

    add-int/2addr v9, v5

    shl-int/lit8 v7, v7, 0x10

    const/high16 v10, -0x1000000

    or-int/2addr v7, v10

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v6, v7

    or-int/2addr v6, v8

    aput v6, v2, v9

    .line 1270
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    .line 1268
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 1318
    :cond_2
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v3, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1319
    const/16 v7, 0x147

    const/16 v8, 0x1c4

    const/4 v3, 0x0

    const/16 v4, 0x147

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1320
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

    .line 1393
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

.method private static clamp01Or(FF)F
    .locals 1

    .line 571
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result p1

    :goto_0
    return p1
.end method

.method private static clampByte(I)I
    .locals 1

    .line 880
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

    .line 367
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

.method private static clampSignedOr(FF)F
    .locals 1

    .line 575
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/high16 p1, -0x40800000    # -1.0f

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    :goto_0
    return p1
.end method

.method private static cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 843
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 844
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".cube"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 845
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x5

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 847
    :cond_1
    const/16 v0, 0x5f

    const/16 v2, 0x20

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 848
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "Custom LUT"

    .line 849
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x1c

    if-le v0, v2, :cond_3

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 850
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

    .line 304
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 305
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v2, 0x14

    if-ge v0, v2, :cond_9

    .line 308
    nop

    .line 309
    const/16 v0, 0x64

    :goto_0
    const/16 v2, 0x78

    if-ge v0, v2, :cond_1

    .line 310
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v2

    if-nez v2, :cond_0

    .line 311
    nop

    .line 312
    move v3, v0

    goto :goto_1

    .line 309
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    move v3, v0

    .line 315
    :goto_1
    if-ltz v3, :cond_8

    .line 319
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    :cond_2
    const-string p2, ""

    .line 320
    :goto_2
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 321
    iget-object p2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->title:Ljava/lang/String;

    if-eqz p2, :cond_3

    iget-object p2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->title:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_3

    :cond_3
    const-string p2, "Custom LUT"

    .line 323
    :cond_4
    :goto_3
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p2, "Custom LUT"

    .line 324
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

    .line 326
    iget-object p2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->rgbData:[F

    .line 327
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->size:I

    invoke-static {v0, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->computeAccentColor(I[F)I

    move-result v11

    .line 328
    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v5, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->size:I

    iget-object v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->domainMin:[F

    .line 330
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

    .line 331
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->createdAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 333
    nop

    .line 335
    :try_start_1
    invoke-static {p0, v2, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->writeBinaryLut(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)V

    .line 336
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 337
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 338
    nop

    .line 340
    nop

    .line 345
    :try_start_2
    invoke-static {v2, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->pushSlotToNativeSafe(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)Z

    move-result p1

    if-nez p1, :cond_7

    sput-boolean v12, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z

    .line 346
    :cond_7
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 347
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 348
    monitor-exit v1

    return-object v2

    .line 340
    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 341
    :try_start_3
    sget-object p2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {p2, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 342
    invoke-static {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 344
    throw p1

    .line 316
    :cond_8
    new-instance p0, Ljava/io/IOException;

    const-string p1, "No free custom LUT slots remaining."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 306
    :cond_9
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Maximum of 20 user 3D LUTs reached."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 303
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

    .line 869
    add-int/lit8 v0, p0, -0x1

    int-to-float v1, v0

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 870
    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 871
    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 872
    mul-int/2addr v0, p0

    add-int/2addr v0, v3

    mul-int/2addr v0, p0

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x3

    .line 873
    aget p0, p1, v0

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result p0

    .line 874
    add-int/lit8 v2, v0, 0x1

    aget v2, p1, v2

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v2

    .line 875
    add-int/lit8 v0, v0, 0x2

    aget p1, p1, v0

    mul-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result p1

    .line 876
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

    .line 184
    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 185
    const/4 v1, 0x0

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 186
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

    .line 716
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 717
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 718
    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 719
    :cond_0
    :try_start_1
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 720
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 722
    :try_start_2
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 726
    nop

    .line 727
    :try_start_3
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v1

    .line 728
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 729
    :cond_1
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->deletePreviewsForId(Landroid/content/Context;I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 731
    :try_start_4
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeClearUserLut(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 732
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 733
    :goto_1
    const/4 p0, 0x1

    :try_start_5
    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 734
    monitor-exit v0

    return-void

    .line 723
    :catch_0
    move-exception p0

    .line 724
    :try_start_6
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {p1, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 725
    throw p0

    .line 715
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw p0
.end method

.method private static deletePreviewsForId(Landroid/content/Context;I)V
    .locals 4

    .line 905
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "user_luts/previews"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 906
    if-nez p0, :cond_0

    return-void

    .line 907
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

    .line 908
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 909
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 908
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 911
    :cond_2
    return-void
.end method

.method private static enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 9

    .line 1099
    if-nez p0, :cond_0

    return-void

    .line 1100
    :cond_0
    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    .line 1101
    iget-wide v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 1102
    iget v5, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 1103
    iget v6, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    .line 1104
    iget v7, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    .line 1105
    iget v8, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    .line 1106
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

    .line 1107
    :cond_1
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {p1, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1108
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->PREVIEW_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;

    move-object v4, p0

    invoke-direct/range {v0 .. v8}, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;-><init>(IJLandroid/content/Context;FFFF)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1124
    return-void
.end method

.method private static ensureBootstrapped()V
    .locals 2

    .line 234
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->resolveAppContext()Landroid/content/Context;

    move-result-object v0

    .line 235
    if-eqz v0, :cond_0

    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sInitialized:Z

    if-nez v1, :cond_0

    .line 236
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 238
    :cond_0
    return-void
.end method

.method public static declared-synchronized ensureInitialized(Landroid/content/Context;)V
    .locals 2

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 194
    if-eqz p0, :cond_0

    .line 195
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 196
    if-eqz p0, :cond_0

    .line 197
    sput-object p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 200
    :cond_0
    sget-object p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 201
    if-nez p0, :cond_1

    monitor-exit v0

    return-void

    .line 202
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

    .line 203
    :cond_2
    :try_start_2
    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sInitialized:Z

    if-nez v1, :cond_3

    .line 204
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->loadMetadataLocked(Landroid/content/Context;)V

    .line 205
    const/4 v1, 0x1

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sInitialized:Z

    .line 207
    :cond_3
    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    if-nez v1, :cond_4

    .line 208
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->syncAllToNativeLocked(Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 210
    :cond_4
    monitor-exit v0

    return-void

    .line 193
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method public static escapeXmlText(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1400
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 1401
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1402
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 1403
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 1404
    sparse-switch v2, :sswitch_data_0

    .line 1411
    const/16 v3, 0x20

    if-ge v2, v3, :cond_1

    const/16 v3, 0x9

    if-eq v2, v3, :cond_1

    const/16 v3, 0xa

    if-eq v2, v3, :cond_1

    const/16 v3, 0xd

    if-ne v2, v3, :cond_2

    goto :goto_1

    .line 1407
    :sswitch_0
    const-string v2, "&gt;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 1406
    :sswitch_1
    const-string v2, "&lt;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 1409
    :sswitch_2
    const-string v2, "&apos;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 1405
    :sswitch_3
    const-string v2, "&amp;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 1408
    :sswitch_4
    const-string v2, "&quot;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 1411
    :cond_1
    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1402
    :cond_2
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1415
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x22 -> :sswitch_4
        0x26 -> :sswitch_3
        0x27 -> :sswitch_2
        0x3c -> :sswitch_1
        0x3e -> :sswitch_0
    .end sparse-switch
.end method

.method public static extractLookDescriptionFromXmp(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1447
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1448
    :cond_0
    const-string v1, "<dc:description><rdf:Alt><rdf:li xml:lang=\"x-default\">"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 1449
    if-gez v2, :cond_1

    return-object v0

    .line 1450
    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v2, v1

    .line 1451
    const-string v1, "</rdf:li></rdf:Alt></dc:description>"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    .line 1452
    if-gt v1, v2, :cond_2

    return-object v0

    .line 1453
    :cond_2
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->unescapeXmlText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1454
    const-string v1, "Look: "

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    move-object v0, p0

    :cond_3
    return-object v0

    .line 1447
    :cond_4
    :goto_0
    return-object v0
.end method

.method private static findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .locals 3

    .line 884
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

    .line 885
    iget v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    if-ne v2, p0, :cond_0

    return-object v1

    .line 886
    :cond_0
    goto :goto_0

    .line 887
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static formatIntensityLevel(F)Ljava/lang/String;
    .locals 0

    .line 363
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampIntensityStep(F)I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static generatePreview(Landroid/content/Context;IJFFFFILjava/io/File;)V
    .locals 18

    .line 1162
    move-object/from16 v0, p0

    move/from16 v1, p8

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->loadBaseSampleBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1163
    if-nez v1, :cond_0

    return-void

    .line 1164
    :cond_0
    nop

    .line 1165
    nop

    .line 1167
    const/4 v9, 0x0

    :try_start_0
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    .line 1168
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    .line 1169
    mul-int v10, v12, v8

    new-array v11, v10, [I

    .line 1170
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move v7, v12

    move-object v2, v11

    move v4, v12

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 1173
    move/from16 v14, p4

    move/from16 v15, p5

    move/from16 v16, p6

    move/from16 v17, p7

    move v13, v8

    move v2, v10

    move/from16 v10, p1

    :try_start_1
    invoke-static/range {v10 .. v17}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeGradePreviewPixelsPolished(I[IIIFFFF)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1176
    move/from16 v3, p1

    goto :goto_0

    .line 1174
    :catchall_0
    move-exception v0

    move v8, v13

    .line 1175
    move/from16 v3, p1

    move/from16 v14, p4

    :try_start_2
    invoke-static {v3, v11, v2, v14}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeGradePreviewPixels(I[IIF)Z

    move-result v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 1177
    :goto_0
    if-nez v0, :cond_1

    .line 1193
    nop

    .line 1194
    nop

    .line 1195
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1177
    return-void

    .line 1178
    :cond_1
    :try_start_3
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v12, v8, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    .line 1179
    const/4 v14, 0x0

    const/4 v15, 0x0

    move v13, v12

    const/4 v12, 0x0

    move/from16 v16, v13

    move/from16 v17, v8

    :try_start_4
    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1180
    invoke-virtual/range {p9 .. p9}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 1181
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1182
    const-string v2, "preview-"

    const-string v4, ".jpg"

    invoke-static {v2, v4, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v9

    .line 1183
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 1184
    :try_start_5
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x58

    invoke-virtual {v10, v0, v4, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-nez v0, :cond_4

    .line 1185
    :try_start_6
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 1193
    if-eqz v9, :cond_2

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 1194
    :cond_2
    if-eqz v10, :cond_3

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 1195
    :cond_3
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1184
    return-void

    .line 1185
    :cond_4
    :try_start_7
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 1186
    const-class v2, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v2
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 1187
    :try_start_8
    invoke-static/range {p1 .. p3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isCurrentPreviewVersionLocked(IJ)Z

    move-result v0

    if-eqz v0, :cond_5

    move-object/from16 v3, p9

    invoke-virtual {v9, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1188
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 1190
    :cond_5
    monitor-exit v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 1193
    if-eqz v9, :cond_6

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 1194
    :cond_6
    if-eqz v10, :cond_a

    goto :goto_4

    .line 1190
    :catchall_1
    move-exception v0

    :try_start_9
    monitor-exit v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :try_start_a
    throw v0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 1183
    :catchall_2
    move-exception v0

    move-object v3, v0

    :try_start_b
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v0

    :try_start_c
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v3
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_c} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_c .. :try_end_c} :catch_0
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 1193
    :catchall_4
    move-exception v0

    goto :goto_2

    .line 1191
    :catch_0
    move-exception v0

    goto :goto_3

    .line 1193
    :catchall_5
    move-exception v0

    move-object v10, v9

    :goto_2
    if-eqz v9, :cond_7

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 1194
    :cond_7
    if-eqz v10, :cond_8

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 1195
    :cond_8
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1196
    throw v0

    .line 1191
    :catch_1
    move-exception v0

    move-object v10, v9

    .line 1193
    :goto_3
    if-eqz v9, :cond_9

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 1194
    :cond_9
    if-eqz v10, :cond_a

    :goto_4
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 1195
    :cond_a
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1196
    nop

    .line 1197
    return-void
.end method

.method public static declared-synchronized getAccentColor(I)I
    .locals 1

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 273
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 274
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 275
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

    .line 272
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

    .line 241
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 242
    new-instance v0, Ljava/util/ArrayList;

    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 243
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

    .line 244
    new-instance v4, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v5, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget-object v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    iget v7, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    iget v8, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    iget-object v9, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    .line 245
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

    .line 246
    invoke-virtual {v4, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->copyTuningFrom(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 247
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 248
    goto :goto_0

    .line 249
    :cond_0
    monitor-exit v1

    return-object v0

    .line 240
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

    .line 253
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 254
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 255
    const/4 v2, 0x0

    :goto_0
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 256
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v3, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    aput v3, v1, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 255
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 258
    :cond_0
    monitor-exit v0

    return-object v1

    .line 252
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

    .line 357
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 358
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 359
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

    .line 356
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

    .line 267
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 268
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 269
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

    .line 266
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getPolishStep(II)F
    .locals 2

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 398
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 399
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 400
    if-nez p0, :cond_0

    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 401
    :cond_0
    if-nez p1, :cond_1

    :try_start_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fgetliveHalation(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)F

    move-result p0

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    if-ne p1, v1, :cond_2

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fgetliveFade(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)F

    move-result p0

    goto :goto_0

    :cond_2
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fgetliveVignette(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)F

    move-result p0

    .line 402
    :goto_0
    const/high16 p1, 0x41200000    # 10.0f

    mul-float/2addr p0, p1

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampIntensityStep(F)I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-float p0, p0

    monitor-exit v0

    return p0

    .line 397
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getPresetSliders(I)[F
    .locals 10

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 513
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isUserLutId(I)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-nez v1, :cond_0

    monitor-exit v0

    return-object v2

    .line 514
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 515
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 516
    if-nez p0, :cond_1

    monitor-exit v0

    return-object v2

    .line 517
    :cond_1
    :try_start_2
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    iget v3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    iget v4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    iget v6, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    iget v7, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    const/16 v8, 0x8

    new-array v8, v8, [F

    const/4 v9, 0x0

    aput v1, v8, v9

    const/4 v1, 0x1

    aput v2, v8, v1

    const/4 v1, 0x2

    aput v3, v8, v1

    const/4 v1, 0x3

    aput v4, v8, v1

    const/4 v1, 0x4

    aput v5, v8, v1

    const/4 v1, 0x5

    aput v6, v8, v1

    const/4 v1, 0x6

    aput v7, v8, v1

    const/4 v1, 0x7

    aput p0, v8, v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object v8

    .line 512
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getPreviewUri(II)Landroid/net/Uri;
    .locals 5

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 279
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 280
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 281
    if-ltz p1, :cond_0

    const/4 v2, 0x6

    if-lt p1, v2, :cond_1

    :cond_0
    const/4 p1, 0x0

    .line 282
    :cond_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 283
    if-eqz v1, :cond_3

    if-eqz p0, :cond_3

    .line 284
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget-wide v3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    invoke-static {v1, v2, v3, v4, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->previewFile(Landroid/content/Context;IJI)Ljava/io/File;

    move-result-object v2

    .line 285
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 286
    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 288
    :cond_2
    :try_start_1
    invoke-static {v1, p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 290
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

    .line 278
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

    .line 262
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 263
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

    .line 261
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

    .line 352
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseCubeUri(Landroid/content/Context;Landroid/net/Uri;)Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    move-result-object p1

    .line 353
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->commitParsedCube(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;Ljava/lang/String;)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    return-object p0
.end method

.method private static isCurrentPreviewVersionLocked(IJ)Z
    .locals 2

    .line 1127
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 1128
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

.method private static isEntryCustomized(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)Z
    .locals 3

    .line 701
    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v1, 0x64

    if-ne v0, v1, :cond_1

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    .line 705
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    .line 706
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    .line 707
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    .line 708
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    .line 709
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    .line 710
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v0, v2

    .line 711
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v2, 0x3ca3d70a    # 0.02f

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_1

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    cmpl-float p0, p0, v1

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 701
    :goto_1
    return p0
.end method

.method public static isUserLutId(I)Z
    .locals 1

    .line 180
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

.method static synthetic lambda$enqueuePreviewsLocked$1(IJLandroid/content/Context;FFFF)V
    .locals 11

    .line 1110
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->syncIfContextAvailable()V

    .line 1111
    const/4 v0, 0x0

    move v9, v0

    :goto_0
    const/4 v0, 0x6

    if-ge v9, v0, :cond_2

    .line 1112
    const-class v1, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 1113
    :try_start_1
    invoke-static/range {p0 .. p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isCurrentPreviewVersionLocked(IJ)Z

    move-result v0

    if-nez v0, :cond_0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1119
    const-class p3, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter p3

    .line 1120
    :try_start_2
    sget-object p4, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p4, p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1121
    monitor-exit p3

    .line 1113
    return-void

    .line 1121
    :catchall_0
    move-exception v0

    move-object p0, v0

    monitor-exit p3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    .line 1114
    :cond_0
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1115
    :try_start_4
    invoke-static {p3, p0, p1, p2, v9}, Lcom/google/android/patch/cameralooks/TomteLutManager;->previewFile(Landroid/content/Context;IJI)Ljava/io/File;

    move-result-object v10

    .line 1116
    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    move v2, p0

    move-wide v3, p1

    move-object v1, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-static/range {v1 .. v10}, Lcom/google/android/patch/cameralooks/TomteLutManager;->generatePreview(Landroid/content/Context;IJFFFFILjava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 1111
    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 1114
    :catchall_1
    move-exception v0

    move-object p3, v0

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw p3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 1119
    :cond_2
    const-class p3, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter p3

    .line 1120
    :try_start_7
    sget-object p4, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p4, p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1121
    monitor-exit p3

    .line 1122
    nop

    .line 1123
    return-void

    .line 1121
    :catchall_2
    move-exception v0

    move-object p0, v0

    monitor-exit p3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    throw p0

    .line 1119
    :catchall_3
    move-exception v0

    move-object p3, v0

    const-class p4, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter p4

    .line 1120
    :try_start_8
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1121
    monitor-exit p4
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 1122
    throw p3

    .line 1121
    :catchall_4
    move-exception v0

    move-object p0, v0

    :try_start_9
    monitor-exit p4
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    throw p0
.end method

.method static synthetic lambda$requestSampleThumbnail$2(Ljava/util/function/Consumer;Ljava/io/File;)V
    .locals 0

    .line 1206
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$savePresetSlidersAsync$0(ILandroid/content/Context;)V
    .locals 2

    .line 558
    const-wide/16 v0, 0x118

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 559
    :goto_0
    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    .line 560
    :goto_1
    sget v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSliderSaveGen:I

    if-eq v0, p0, :cond_0

    return-void

    .line 561
    :cond_0
    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 562
    :try_start_1
    sget v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSliderSaveGen:I

    if-eq v1, p0, :cond_1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    .line 564
    :cond_1
    :try_start_2
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 565
    :goto_2
    goto :goto_3

    :catch_1
    move-exception p0

    goto :goto_2

    .line 566
    :goto_3
    :try_start_3
    monitor-exit v0

    .line 567
    return-void

    .line 566
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method private static loadBaseSampleBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 6

    .line 1210
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "user_luts/base"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1211
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1212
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

    .line 1213
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x400

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    .line 1214
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1215
    if-eqz v0, :cond_1

    return-object v0

    .line 1219
    :cond_1
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sBaseDownloadAttempted:[Z

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_2

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->buildSyntheticSampleBitmap(I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 1220
    :cond_2
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sBaseDownloadAttempted:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p1

    .line 1221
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

    .line 1225
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_4

    aget-object v3, v0, v2

    .line 1226
    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->tryFetchBytes(Ljava/lang/String;)[B

    move-result-object v3

    .line 1227
    if-eqz v3, :cond_3

    array-length v4, v3

    const/16 v5, 0x400

    if-le v4, v5, :cond_3

    .line 1228
    array-length v4, v3

    invoke-static {v3, v1, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 1229
    if-eqz v4, :cond_3

    .line 1230
    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1231
    :try_start_1
    invoke-virtual {p1, v3}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1232
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    .line 1230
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

    .line 1232
    :catchall_2
    move-exception p0

    .line 1233
    :goto_2
    return-object v4

    .line 1225
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1237
    :cond_4
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->buildSyntheticSampleBitmap(I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private static loadMetadataLocked(Landroid/content/Context;)V
    .locals 20

    .line 956
    move-object/from16 v0, p0

    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 957
    const-string v1, "tomte_user_luts"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 958
    const-string v3, "luts_json"

    const-string v4, "[]"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 960
    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 961
    move v1, v2

    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_5

    .line 962
    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 963
    if-nez v4, :cond_0

    move/from16 v17, v1

    goto/16 :goto_1

    .line 964
    :cond_0
    const-string v5, "id"

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 965
    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isUserLutId(I)Z

    move-result v5

    if-nez v5, :cond_1

    move/from16 v17, v1

    goto/16 :goto_1

    .line 966
    :cond_1
    const-string v5, "name"

    const-string v6, "Custom LUT"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 967
    const-string v5, "size"

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    .line 968
    const/4 v5, 0x2

    if-lt v10, v5, :cond_3

    const/16 v5, 0x41

    if-le v10, v5, :cond_2

    move/from16 v17, v1

    goto/16 :goto_1

    .line 969
    :cond_2
    const-string v5, "intensity"

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    double-to-float v11, v11

    .line 970
    const-string v5, "version"

    const-wide/16 v12, 0x1

    invoke-virtual {v4, v5, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    .line 971
    const-string v5, "createdAt"

    int-to-long v12, v8

    invoke-virtual {v4, v5, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    .line 972
    const-string v5, "accent"

    const v2, -0x573806

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v16

    .line 973
    const-string v2, "domMin"

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    const/4 v5, 0x0

    invoke-static {v2, v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->readFloatArray(Lorg/json/JSONArray;F)[F

    move-result-object v2

    .line 974
    const-string v6, "domMax"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v6, v7}, Lcom/google/android/patch/cameralooks/TomteLutManager;->readFloatArray(Lorg/json/JSONArray;F)[F

    move-result-object v6

    .line 975
    new-instance v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-wide/from16 v18, v12

    move-object v13, v6

    move-wide/from16 v5, v18

    move/from16 v17, v1

    move-object v12, v2

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-direct/range {v7 .. v16}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;-><init>(ILjava/lang/String;IF[F[FJI)V

    .line 976
    iput-wide v5, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->createdAt:J

    .line 977
    const-string v5, "halation"

    const-wide/16 v9, 0x0

    invoke-virtual {v4, v5, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v5, v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result v5

    iput v5, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    .line 978
    const-string v5, "fade"

    invoke-virtual {v4, v5, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v5, v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result v5

    iput v5, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    .line 979
    const-string v5, "vignette"

    invoke-virtual {v4, v5, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v5, v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result v5

    iput v5, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    .line 980
    iget v5, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    invoke-static {v7, v5}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveHalation(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 981
    iget v5, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    invoke-static {v7, v5}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveFade(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 982
    iget v5, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    invoke-static {v7, v5}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveVignette(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 983
    const-string v5, "contrast"

    invoke-virtual {v4, v5, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v5, v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result v5

    iput v5, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    .line 984
    const-string v5, "shadows"

    invoke-virtual {v4, v5, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v5, v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result v5

    iput v5, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    .line 985
    const-string v5, "highlights"

    invoke-virtual {v4, v5, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v5, v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result v5

    iput v5, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    .line 986
    const-string v5, "vibrance"

    invoke-virtual {v4, v5, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v5, v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result v5

    iput v5, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    .line 987
    const-string v5, "tint"

    invoke-virtual {v4, v5, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v5, v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result v5

    iput v5, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    .line 988
    const-string v5, "warmth"

    invoke-virtual {v4, v5, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v5, v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result v5

    iput v5, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    .line 989
    const-string v5, "sharpness"

    invoke-virtual {v4, v5, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    double-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v6, 0x0

    invoke-static {v6, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    .line 990
    const-string v1, "grain"

    invoke-virtual {v4, v1, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    double-to-float v1, v1

    const/4 v6, 0x0

    invoke-static {v1, v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result v1

    iput v1, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    .line 991
    invoke-static {v0, v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 992
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 993
    sget-wide v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J

    invoke-static {v1, v2, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    sput-wide v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 968
    :cond_3
    move/from16 v17, v1

    .line 961
    :cond_4
    :goto_1
    add-int/lit8 v1, v17, 0x1

    const/4 v2, 0x0

    goto/16 :goto_0

    .line 996
    :catchall_0
    move-exception v0

    :cond_5
    nop

    .line 997
    return-void
.end method

.method private static lutDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 891
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "user_luts"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 892
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 893
    :cond_0
    return-object v0
.end method

.method public static markDirtyForUi()V
    .locals 1

    .line 190
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 191
    return-void
.end method

.method public static mergeLookDescriptionIntoXmp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1428
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1429
    :cond_0
    nop

    .line 1430
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->escapeXmlText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<rdf:Description rdf:about=\"\" xmlns:dc=\"http://purl.org/dc/elements/1.1/\"><dc:description><rdf:Alt><rdf:li xml:lang=\"x-default\">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "</rdf:li></rdf:Alt></dc:description></rdf:Description>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1432
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 1438
    :cond_1
    const-string v0, "dc:description"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-object p0

    .line 1439
    :cond_2
    const-string v0, "</rdf:RDF>"

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    .line 1440
    if-ltz v0, :cond_3

    .line 1441
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1443
    :cond_3
    return-object p0

    .line 1433
    :cond_4
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "<x:xmpmeta xmlns:x=\"adobe:ns:meta/\"><rdf:RDF xmlns:rdf=\"http://www.w3.org/1999/02/22-rdf-syntax-ns#\">"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "</rdf:RDF></x:xmpmeta>"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1428
    :cond_5
    :goto_1
    return-object p0
.end method

.method public static declared-synchronized moveEntry(Landroid/content/Context;II)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 637
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 638
    nop

    .line 639
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 640
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v3, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    if-ne v3, p1, :cond_0

    .line 641
    nop

    .line 642
    goto :goto_1

    .line 639
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, -0x1

    .line 645
    :goto_1
    add-int/2addr p2, v2

    .line 646
    if-ltz v2, :cond_3

    if-ltz p2, :cond_3

    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge p2, p1, :cond_3

    if-ne p2, v2, :cond_2

    goto :goto_2

    .line 649
    :cond_2
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-static {p1, v2, p2}, Ljava/util/Collections;->swap(Ljava/util/List;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 651
    :try_start_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 655
    nop

    .line 656
    const/4 p0, 0x1

    :try_start_2
    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 657
    monitor-exit v0

    return p0

    .line 652
    :catch_0
    move-exception p0

    .line 653
    :try_start_3
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-static {p1, v2, p2}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    .line 654
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 647
    :cond_3
    :goto_2
    monitor-exit v0

    return v1

    .line 636
    :catchall_0
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method public static native nativeClearUserLut(I)V
.end method

.method private static native nativeGradePreviewPixels(I[IIF)Z
.end method

.method private static native nativeGradePreviewPixelsPolished(I[IIIFFFF)Z
.end method

.method public static native nativeSetUserLut(II[F[FF[F)Z
.end method

.method public static native nativeSetUserLutIntensity(IF)V
.end method

.method public static native nativeSetUserLutPolish(IFFF)V
.end method

.method private static nextPreviewVersionLocked()J
    .locals 6

    .line 914
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    sput-wide v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J

    .line 915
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

    .line 737
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    move-object/from16 v3, p0

    invoke-direct {v1, v3, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    const v2, 0x8000

    invoke-direct {v0, v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 738
    nop

    .line 739
    nop

    .line 740
    const/4 v1, 0x3

    new-array v5, v1, [F

    fill-array-data v5, :array_0

    .line 741
    new-array v6, v1, [F

    fill-array-data v6, :array_1

    .line 742
    nop

    .line 743
    nop

    .line 744
    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x0

    move-object v7, v2

    move v8, v3

    move v9, v4

    move v10, v9

    .line 747
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x2

    if-eqz v11, :cond_11

    .line 748
    const/16 v13, 0x23

    invoke-virtual {v11, v13}, Ljava/lang/String;->indexOf(I)I

    move-result v13

    .line 749
    if-ltz v13, :cond_0

    invoke-virtual {v11, v4, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    .line 750
    :cond_0
    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 751
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_1

    goto :goto_0

    .line 753
    :cond_1
    invoke-virtual {v11, v4}, Ljava/lang/String;->charAt(I)C

    move-result v13

    .line 754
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

    .line 766
    :cond_3
    const-string v13, "TITLE"

    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    const/4 v14, 0x1

    if-eqz v13, :cond_6

    .line 767
    const/4 v13, 0x5

    invoke-virtual {v11, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 768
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

    .line 769
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    sub-int/2addr v12, v14

    invoke-virtual {v11, v14, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 771
    :cond_4
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_5

    move-object v2, v11

    .line 772
    :cond_5
    goto/16 :goto_1

    :cond_6
    const-string v13, "LUT_1D_SIZE"

    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_d

    .line 774
    const-string v13, "LUT_3D_SIZE"

    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_a

    .line 775
    if-ne v8, v3, :cond_9

    .line 776
    const-string v8, "\\s+"

    invoke-virtual {v11, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 777
    array-length v11, v8

    const-string v15, "Invalid LUT_3D_SIZE line."

    if-ne v11, v12, :cond_8

    aget-object v11, v8, v4

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    .line 781
    :try_start_0
    aget-object v8, v8, v14

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 784
    nop

    .line 785
    if-lt v8, v12, :cond_7

    const/16 v11, 0x41

    if-gt v8, v11, :cond_7

    .line 788
    goto :goto_1

    .line 786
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

    .line 782
    :catch_0
    move-exception v0

    .line 783
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v15, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 778
    :cond_8
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v15}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 775
    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Duplicate LUT_3D_SIZE in .cube file."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 788
    :cond_a
    const-string v12, "DOMAIN_MIN"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    const/16 v13, 0xa

    if-eqz v12, :cond_b

    .line 789
    invoke-virtual {v11, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseDomainTriple(Ljava/lang/String;[F)V

    goto :goto_1

    .line 790
    :cond_b
    const-string v12, "DOMAIN_MAX"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_c

    .line 791
    invoke-virtual {v11, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseDomainTriple(Ljava/lang/String;[F)V

    .line 793
    :cond_c
    :goto_1
    goto/16 :goto_0

    .line 773
    :cond_d
    new-instance v0, Ljava/io/IOException;

    const-string v1, "1D .cube LUTs are not supported. Select a 3D LUT (LUT_3D_SIZE)."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 755
    :cond_e
    :goto_2
    if-lt v8, v12, :cond_10

    .line 758
    if-nez v7, :cond_f

    .line 759
    mul-int v7, v8, v8

    mul-int/2addr v7, v8

    mul-int/lit8 v10, v7, 0x3

    .line 760
    new-array v7, v10, [F

    .line 762
    :cond_f
    invoke-static {v11, v7, v9, v10}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseThreeFloats(Ljava/lang/String;[FII)I

    move-result v9

    .line 763
    goto/16 :goto_0

    .line 756
    :cond_10
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cube data encountered before LUT_3D_SIZE."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 795
    :cond_11
    if-lt v8, v12, :cond_14

    if-eqz v7, :cond_14

    .line 798
    mul-int v0, v8, v8

    mul-int/2addr v0, v8

    mul-int/2addr v0, v1

    .line 799
    array-length v3, v7

    if-ne v3, v0, :cond_13

    if-ne v9, v0, :cond_13

    .line 803
    if-eqz v2, :cond_12

    goto :goto_3

    :cond_12
    move-object/from16 v2, p1

    :goto_3
    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 804
    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    move v4, v8

    invoke-direct/range {v2 .. v7}, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;-><init>(Ljava/lang/String;I[F[F[F)V

    return-object v2

    .line 799
    :cond_13
    move v4, v8

    .line 800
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

    .line 796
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

    .line 295
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->queryDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 296
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 297
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    .line 298
    if-eqz p0, :cond_1

    .line 299
    :try_start_0
    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseCubeStream(Ljava/io/InputStream;Ljava/lang/String;)Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 300
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 299
    :cond_0
    return-object p1

    .line 297
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 298
    :cond_1
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Cannot open selected file."

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 297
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

    .line 831
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\s+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 832
    array-length v1, v0

    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    return-void

    .line 834
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    aget-object v2, v0, v1

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    aput v2, p1, v1

    .line 835
    const/4 v1, 0x1

    aget-object v2, v0, v1

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    aput v2, p1, v1

    .line 836
    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    aput v0, p1, v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 839
    nop

    .line 840
    return-void

    .line 837
    :catch_0
    move-exception p1

    .line 838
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

    .line 808
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 809
    nop

    .line 810
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v1, v3, :cond_6

    .line 811
    :goto_1
    const/16 v3, 0x20

    if-ge v2, v0, :cond_0

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-gt v4, v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 812
    :cond_0
    if-ge v2, v0, :cond_5

    .line 813
    move v4, v2

    .line 814
    :goto_2
    if-ge v4, v0, :cond_1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-le v5, v3, :cond_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 815
    :cond_1
    if-ge p2, p3, :cond_4

    .line 820
    :try_start_0
    invoke-virtual {p0, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 823
    nop

    .line 824
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-static {v2}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_2
    const/4 v2, 0x0

    .line 825
    :cond_3
    add-int/lit8 v3, p2, 0x1

    aput v2, p1, p2

    .line 810
    add-int/lit8 v1, v1, 0x1

    move p2, v3

    move v2, v4

    goto :goto_0

    .line 821
    :catch_0
    move-exception p1

    .line 822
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

    .line 816
    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Too many RGB entries in .cube LUT."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 812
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

    .line 827
    :cond_6
    return p2
.end method

.method private static previewFile(Landroid/content/Context;IJI)Ljava/io/File;
    .locals 3

    .line 901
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

    .line 1086
    :try_start_0
    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fgetliveIntensity(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)F

    move-result v4

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeSetUserLut(II[F[FF[F)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1087
    if-eqz p1, :cond_0

    .line 1089
    :try_start_1
    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    invoke-static {v0, v1, v2, p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeSetUserLutPolish(IFFF)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1090
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 1092
    :cond_0
    return p1

    .line 1093
    :catchall_1
    move-exception v0

    .line 1094
    const/4 p0, 0x0

    return p0
.end method

.method private static queryDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 7

    .line 854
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

    .line 856
    if-eqz p0, :cond_2

    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 857
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    .line 858
    if-ltz p1, :cond_2

    .line 859
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 860
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v0, :cond_2

    .line 863
    if-eqz p0, :cond_0

    :try_start_3
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 860
    :cond_0
    return-object p1

    .line 854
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

    .line 863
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

    .line 864
    :cond_3
    :goto_1
    invoke-virtual {v2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    .line 865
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

    .line 935
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object p0

    .line 936
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 937
    :cond_0
    new-instance v0, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const p0, 0x8000

    invoke-direct {v2, v3, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v0, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 939
    :try_start_0
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result p0

    .line 940
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    .line 941
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 942
    const v4, 0x544c5533

    if-ne p0, v4, :cond_4

    const/4 p0, 0x1

    if-ne v2, p0, :cond_4

    iget p0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    if-eq v3, p0, :cond_1

    goto :goto_2

    .line 943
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

    .line 944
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

    .line 945
    :cond_3
    mul-int p0, v3, v3

    mul-int/2addr p0, v3

    mul-int/2addr p0, v2

    .line 946
    mul-int/lit8 p1, p0, 0x4

    new-array p1, p1, [B

    .line 947
    invoke-virtual {v0, p1}, Ljava/io/DataInputStream;->readFully([B)V

    .line 948
    new-array p0, p0, [F

    .line 949
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p1

    .line 950
    invoke-virtual {p1, p0}, Ljava/nio/FloatBuffer;->get([F)Ljava/nio/FloatBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 951
    nop

    .line 952
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 951
    return-object p0

    .line 952
    :cond_4
    :goto_2
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 942
    return-object v1

    .line 937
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

    .line 1039
    const/4 v0, 0x3

    new-array v1, v0, [F

    const/4 v2, 0x0

    aput p1, v1, v2

    const/4 v3, 0x1

    aput p1, v1, v3

    const/4 v3, 0x2

    aput p1, v1, v3

    .line 1040
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lt v3, v0, :cond_0

    .line 1041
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

    .line 1043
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

    .line 579
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 580
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p1

    .line 581
    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_0

    .line 582
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 583
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    .line 584
    :cond_1
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x1c

    if-le v1, v2, :cond_2

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 585
    :cond_2
    iget-object v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    .line 586
    iput-object p2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 588
    :try_start_2
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 592
    nop

    .line 593
    const/4 p0, 0x1

    :try_start_3
    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 594
    monitor-exit v0

    return-void

    .line 589
    :catch_0
    move-exception p0

    .line 590
    :try_start_4
    iput-object v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    .line 591
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 581
    :cond_3
    :goto_0
    monitor-exit v0

    return-void

    .line 578
    :catchall_0
    move-exception p0

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0
.end method

.method public static renderSamplePreviewBitmap(Landroid/content/Context;IFFFF)Landroid/graphics/Bitmap;
    .locals 11

    .line 1133
    const/4 v1, 0x0

    if-nez p0, :cond_0

    return-object v1

    .line 1134
    :cond_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 1135
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->loadBaseSampleBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 1136
    if-nez v2, :cond_1

    return-object v1

    .line 1138
    :cond_1
    :try_start_0
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    .line 1139
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    .line 1140
    mul-int p0, v5, v10

    new-array v4, p0, [I

    .line 1141
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, v4

    const/4 v4, 0x0

    move v8, v5

    move v9, v10

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1144
    move v7, p2

    move v8, p3

    move v9, p4

    move-object v4, v3

    move v6, v10

    move v3, p1

    move/from16 v10, p5

    :try_start_1
    invoke-static/range {v3 .. v10}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeGradePreviewPixelsPolished(I[IIIFFFF)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v3, v4

    move v10, v6

    .line 1147
    goto :goto_0

    .line 1145
    :catchall_0
    move-exception v0

    move-object v3, v4

    move v10, v6

    .line 1146
    :try_start_2
    invoke-static {p1, v3, p0, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeGradePreviewPixels(I[IIF)Z

    move-result p0
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1148
    :goto_0
    if-nez p0, :cond_2

    .line 1155
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1148
    return-object v1

    .line 1149
    :cond_2
    :try_start_3
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v10, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 1150
    const/4 v7, 0x0

    const/4 v8, 0x0

    move v6, v5

    const/4 v5, 0x0

    move v9, v6

    move-object v4, v3

    move-object v3, p0

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1151
    nop

    .line 1155
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1151
    return-object v3

    .line 1155
    :catchall_1
    move-exception v0

    move-object p0, v0

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1156
    throw p0

    .line 1152
    :catch_0
    move-exception v0

    .line 1153
    nop

    .line 1155
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1153
    return-object v1
.end method

.method public static declared-synchronized reorderEntries(Landroid/content/Context;[I)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 597
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 598
    const/4 v1, 0x0

    if-eqz p1, :cond_a

    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_0

    goto/16 :goto_6

    .line 599
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 600
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 601
    sget-object v4, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    .line 602
    iget v6, v5, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 603
    goto :goto_0

    .line 604
    :cond_1
    new-instance v4, Ljava/util/ArrayList;

    sget-object v5, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 605
    array-length v5, p1

    move v6, v1

    :goto_1
    if-ge v6, v5, :cond_3

    aget v7, p1, v6

    .line 606
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    .line 607
    if-eqz v7, :cond_2

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 605
    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 609
    :cond_3
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    .line 610
    iget v6, v5, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_4

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 611
    :cond_4
    goto :goto_2

    .line 612
    :cond_5
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result p1

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/4 v5, 0x1

    if-ne p1, v3, :cond_6

    move p1, v5

    goto :goto_3

    :cond_6
    move p1, v1

    .line 613
    :goto_3
    if-eqz p1, :cond_9

    .line 614
    nop

    .line 615
    move p1, v1

    :goto_4
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ge p1, v3, :cond_8

    .line 616
    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v3, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v6, v6, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq v3, v6, :cond_7

    .line 617
    nop

    .line 618
    move p1, v5

    goto :goto_5

    .line 615
    :cond_7
    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_8
    move p1, v1

    .line 621
    :goto_5
    if-nez p1, :cond_9

    monitor-exit v0

    return v1

    .line 623
    :cond_9
    :try_start_1
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 624
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {p1, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 626
    :try_start_2
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 631
    nop

    .line 632
    :try_start_3
    sput-boolean v5, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 633
    monitor-exit v0

    return v5

    .line 627
    :catch_0
    move-exception p0

    .line 628
    :try_start_4
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 629
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 630
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 598
    :cond_a
    :goto_6
    monitor-exit v0

    return v1

    .line 596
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

    .line 1200
    :try_start_0
    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget-wide v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    const/4 v4, 0x0

    invoke-static {p0, v1, v2, v3, v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->previewFile(Landroid/content/Context;IJI)Ljava/io/File;

    move-result-object p0

    .line 1201
    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1

    .line 1202
    if-eqz v1, :cond_2

    iget-wide v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    iget-wide v4, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    cmp-long p1, v2, v4

    if-eqz p1, :cond_0

    goto :goto_0

    .line 1203
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_1

    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    if-eqz p1, :cond_1

    .line 1204
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    invoke-static {p1, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 1206
    :cond_1
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->PREVIEW_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p2, p0}, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda1;-><init>(Ljava/util/function/Consumer;Ljava/io/File;)V

    invoke-interface {p1, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1207
    monitor-exit v0

    return-void

    .line 1202
    :cond_2
    :goto_0
    monitor-exit v0

    return-void

    .line 1199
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

    .line 221
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    return-object v0

    .line 223
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 224
    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 225
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_1

    .line 226
    check-cast v1, Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 227
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 229
    :catchall_0
    move-exception v1

    :cond_1
    nop

    .line 230
    return-object v0
.end method

.method public static safeLookMapGet(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10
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

    .line 1324
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1325
    return-object v0

    .line 1327
    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1328
    if-eqz v1, :cond_1

    .line 1329
    return-object v1

    .line 1331
    :cond_1
    if-nez p1, :cond_2

    .line 1332
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1334
    :cond_2
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    monitor-enter v1

    .line 1335
    :try_start_0
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/IdentityHashMap;

    .line 1336
    if-eqz v2, :cond_3

    .line 1337
    invoke-virtual {v2, p1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 1338
    if-eqz v3, :cond_3

    .line 1339
    monitor-exit v1

    return-object v3

    .line 1342
    :cond_3
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 1343
    if-nez p2, :cond_4

    .line 1344
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    return-object v0

    .line 1346
    :cond_4
    nop

    .line 1348
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "c"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 1349
    invoke-virtual {v3, p2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 1350
    instance-of v4, v3, [F

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_a

    .line 1351
    check-cast v3, [F

    invoke-virtual {v3}, [F->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1352
    nop

    .line 1354
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v7, "d"

    invoke-virtual {v4, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    .line 1355
    invoke-static {v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isUserLutId(I)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 1356
    const-class v7, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1357
    :try_start_3
    invoke-static {v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v0

    .line 1358
    monitor-exit v7

    goto :goto_0

    :catchall_0
    move-exception v4

    monitor-exit v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 1360
    :catchall_1
    move-exception v4

    :cond_5
    :goto_0
    nop

    .line 1361
    const/4 v4, 0x2

    if-eqz v0, :cond_8

    .line 1362
    :try_start_5
    array-length v7, v3

    const/4 v8, 0x3

    if-ne v7, v8, :cond_6

    .line 1363
    iget v7, v0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    aput v7, v3, v6

    .line 1364
    iget v7, v0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    aput v7, v3, v5

    .line 1365
    iget v0, v0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    aput v0, v3, v4

    goto :goto_1

    .line 1366
    :cond_6
    array-length v7, v3

    const/4 v9, 0x4

    if-ne v7, v9, :cond_7

    .line 1367
    iget v7, v0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    aput v7, v3, v6

    .line 1368
    iget v7, v0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    aput v7, v3, v5

    .line 1369
    iget v0, v0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    aput v0, v3, v4

    .line 1370
    const/4 v0, 0x0

    aput v0, v3, v8

    goto :goto_1

    .line 1371
    :cond_7
    array-length v7, v3

    if-ne v7, v4, :cond_9

    .line 1372
    iget v4, v0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    aput v4, v3, v6

    .line 1373
    iget v0, v0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    aput v0, v3, v5

    goto :goto_1

    .line 1375
    :cond_8
    array-length v0, v3

    if-ne v0, v4, :cond_9

    .line 1376
    const/high16 v0, 0x3f800000    # 1.0f

    aput v0, v3, v6

    .line 1378
    :cond_9
    :goto_1
    nop

    .line 1380
    :cond_a
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-array v4, v5, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Object;

    aput-object v5, v4, v6

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 1382
    goto :goto_2

    .line 1381
    :catchall_2
    move-exception v0

    .line 1383
    :goto_2
    if-nez v2, :cond_b

    .line 1384
    :try_start_6
    new-instance v2, Ljava/util/IdentityHashMap;

    invoke-direct {v2}, Ljava/util/IdentityHashMap;-><init>()V

    .line 1385
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1387
    :cond_b
    invoke-virtual {v2, p1, p2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1388
    monitor-exit v1

    return-object p2

    .line 1389
    :catchall_3
    move-exception p0

    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    throw p0
.end method

.method private static saveMetadataLocked(Landroid/content/Context;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1000
    const-string v0, "Could not save custom looks."

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 1002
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

    .line 1003
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 1004
    const-string v5, "id"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1005
    const-string v5, "name"

    iget-object v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1006
    const-string v5, "size"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1007
    const-string v5, "intensity"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1008
    const-string v5, "version"

    iget-wide v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1009
    const-string v5, "createdAt"

    iget-wide v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->createdAt:J

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1010
    const-string v5, "accent"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1011
    const-string v5, "domMin"

    iget-object v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->toJsonArray([F)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1012
    const-string v5, "domMax"

    iget-object v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->toJsonArray([F)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1013
    const-string v5, "halation"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1014
    const-string v5, "fade"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1015
    const-string v5, "vignette"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1016
    const-string v5, "contrast"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1017
    const-string v5, "shadows"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1018
    const-string v5, "highlights"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1019
    const-string v5, "vibrance"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1020
    const-string v5, "tint"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1021
    const-string v5, "warmth"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1022
    const-string v5, "sharpness"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1023
    const-string v5, "grain"

    iget v3, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    float-to-double v6, v3

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1024
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1025
    goto/16 :goto_0

    .line 1028
    :cond_0
    nop

    .line 1029
    const-string v2, "tomte_user_luts"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 1030
    const/4 v2, 0x0

    const-string v3, "luts_json"

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1031
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1036
    return-void

    .line 1033
    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1034
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1026
    :catch_0
    move-exception p0

    .line 1027
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static declared-synchronized savePresetSlidersAsync(IFFFFFFFF)V
    .locals 2

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 527
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isUserLutId(I)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 528
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 529
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 530
    if-nez p0, :cond_1

    monitor-exit v0

    return-void

    .line 531
    :cond_1
    :try_start_2
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    invoke-static {p1, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result p1

    .line 532
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    invoke-static {p2, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result p2

    .line 533
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    invoke-static {p3, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result p3

    .line 534
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    invoke-static {p4, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result p4

    .line 535
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    invoke-static {p5, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result p5

    .line 536
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    invoke-static {p6, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result p6

    .line 537
    invoke-static {p7}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_2

    iget p7, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    goto :goto_0

    :cond_2
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v1, p7}, Ljava/lang/Math;->min(FF)F

    move-result p7

    const/4 v1, 0x0

    invoke-static {v1, p7}, Ljava/lang/Math;->max(FF)F

    move-result p7

    .line 538
    :goto_0
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    invoke-static {p8, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result p8

    .line 539
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    cmpl-float v1, p1, v1

    if-nez v1, :cond_3

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    cmpl-float v1, p2, v1

    if-nez v1, :cond_3

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    cmpl-float v1, p3, v1

    if-nez v1, :cond_3

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    cmpl-float v1, p4, v1

    if-nez v1, :cond_3

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    cmpl-float v1, p5, v1

    if-nez v1, :cond_3

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    cmpl-float v1, p6, v1

    if-nez v1, :cond_3

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    cmpl-float v1, p7, v1

    if-nez v1, :cond_3

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    cmpl-float v1, p8, v1

    if-nez v1, :cond_3

    .line 542
    monitor-exit v0

    return-void

    .line 544
    :cond_3
    :try_start_3
    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    .line 545
    iput p2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    .line 546
    iput p3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    .line 547
    iput p4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    .line 548
    iput p5, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    .line 549
    iput p6, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    .line 550
    iput p7, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    .line 551
    iput p8, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    .line 553
    sget p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSliderSaveGen:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSliderSaveGen:I

    .line 554
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->resolveAppContext()Landroid/content/Context;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 555
    if-nez p1, :cond_4

    monitor-exit v0

    return-void

    .line 556
    :cond_4
    :try_start_4
    sget-object p2, Lcom/google/android/patch/cameralooks/TomteLutManager;->SLIDER_SAVE_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda0;-><init>(ILandroid/content/Context;)V

    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 568
    monitor-exit v0

    return-void

    .line 526
    :catchall_0
    move-exception p0

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0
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

    .line 372
    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->resolveAppContext()Landroid/content/Context;

    move-result-object p0

    .line 373
    :goto_0
    if-eqz p0, :cond_1

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 374
    :cond_1
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1

    .line 375
    if-eqz v1, :cond_6

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_3

    .line 376
    :cond_2
    invoke-static {p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampIntensityStep(F)I

    move-result p2

    int-to-float p2, p2

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr p2, v2

    .line 377
    if-eqz p3, :cond_5

    iget p3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmpl-float p3, p2, p3

    if-nez p3, :cond_3

    goto :goto_2

    .line 382
    :cond_3
    if-eqz p0, :cond_4

    .line 383
    const/4 p3, 0x1

    :try_start_1
    invoke-static {p0, p1, p2, p3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->updateIntensity(Landroid/content/Context;IFZ)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 387
    nop

    .line 388
    monitor-exit v0

    return-void

    .line 384
    :catch_0
    move-exception p0

    goto :goto_1

    .line 382
    :cond_4
    :try_start_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not save look intensity."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 385
    :goto_1
    :try_start_3
    iget p1, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    invoke-static {v1, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->applyLiveIntensityLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 386
    throw p0

    .line 378
    :cond_5
    :goto_2
    invoke-static {v1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->applyLiveIntensityLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 379
    monitor-exit v0

    return-void

    .line 375
    :cond_6
    :goto_3
    monitor-exit v0

    return-void

    .line 371
    :catchall_0
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method public static declared-synchronized setPolishStep(Landroid/content/Context;IIFZ)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 407
    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->resolveAppContext()Landroid/content/Context;

    move-result-object p0

    .line 408
    :goto_0
    if-eqz p0, :cond_1

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 409
    :cond_1
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1

    .line 410
    if-eqz v1, :cond_e

    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_7

    .line 411
    :cond_2
    invoke-static {p3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampIntensityStep(F)I

    move-result p3

    int-to-float p3, p3

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr p3, v2

    .line 412
    const/4 v2, 0x1

    if-nez p2, :cond_3

    iget v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    goto :goto_1

    :cond_3
    if-ne p2, v2, :cond_4

    iget v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    goto :goto_1

    :cond_4
    iget v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    .line 413
    :goto_1
    if-nez p2, :cond_5

    invoke-static {v1, p3}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveHalation(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    goto :goto_2

    .line 414
    :cond_5
    if-ne p2, v2, :cond_6

    invoke-static {v1, p3}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveFade(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    goto :goto_2

    .line 415
    :cond_6
    invoke-static {v1, p3}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveVignette(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 416
    :goto_2
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->applyLivePolishLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 417
    if-eqz p4, :cond_d

    cmpl-float p4, p3, v3

    if-nez p4, :cond_7

    goto :goto_6

    .line 419
    :cond_7
    iget-wide v4, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 420
    if-nez p2, :cond_8

    iput p3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    goto :goto_3

    .line 421
    :cond_8
    if-ne p2, v2, :cond_9

    iput p3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    goto :goto_3

    .line 422
    :cond_9
    iput p3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    .line 423
    :goto_3
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nextPreviewVersionLocked()J

    move-result-wide p3

    iput-wide p3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 425
    if-eqz p0, :cond_a

    .line 426
    :try_start_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 441
    nop

    .line 442
    :try_start_2
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->deletePreviewsForId(Landroid/content/Context;I)V

    .line 443
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 444
    sput-boolean v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 445
    monitor-exit v0

    return-void

    .line 427
    :catch_0
    move-exception p0

    goto :goto_4

    .line 425
    :cond_a
    :try_start_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not save look settings."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 428
    :goto_4
    if-eqz p2, :cond_c

    .line 431
    if-ne p2, v2, :cond_b

    .line 432
    :try_start_4
    iput v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    .line 433
    invoke-static {v1, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveFade(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    goto :goto_5

    .line 435
    :cond_b
    iput v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    .line 436
    invoke-static {v1, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveVignette(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    goto :goto_5

    .line 429
    :cond_c
    iput v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    .line 430
    invoke-static {v1, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveHalation(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 438
    :goto_5
    iput-wide v4, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 439
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->applyLivePolishLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 440
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 417
    :cond_d
    :goto_6
    monitor-exit v0

    return-void

    .line 410
    :cond_e
    :goto_7
    monitor-exit v0

    return-void

    .line 406
    :catchall_0
    move-exception p0

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0
.end method

.method public static declared-synchronized sortEntries(Landroid/content/Context;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 661
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 662
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    monitor-exit v0

    return-void

    .line 663
    :cond_0
    :try_start_1
    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 664
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    new-instance v3, Lcom/google/android/patch/cameralooks/TomteLutManager$1;

    invoke-direct {v3, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager$1;-><init>(I)V

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 691
    :try_start_2
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 696
    nop

    .line 697
    const/4 p0, 0x1

    :try_start_3
    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 698
    monitor-exit v0

    return-void

    .line 692
    :catch_0
    move-exception p0

    .line 693
    :try_start_4
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 694
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 695
    throw p0

    .line 660
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method private static syncAllToNativeLocked(Landroid/content/Context;)V
    .locals 5

    .line 1057
    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    if-eqz v0, :cond_0

    return-void

    .line 1058
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 1061
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1062
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_0

    .line 1063
    :goto_1
    const/4 v1, 0x0

    :try_start_1
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1064
    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1080
    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 1065
    return-void

    .line 1067
    :cond_1
    nop

    .line 1068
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

    .line 1070
    :try_start_3
    invoke-static {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->readBinaryLut(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)[F

    move-result-object v4

    .line 1071
    if-eqz v4, :cond_2

    invoke-static {v3, v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->pushSlotToNativeSafe(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)Z

    move-result v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-nez v3, :cond_2

    .line 1072
    move v0, v1

    .line 1076
    :cond_2
    goto :goto_3

    .line 1074
    :catchall_1
    move-exception v0

    .line 1075
    move v0, v1

    .line 1077
    :goto_3
    goto :goto_2

    .line 1078
    :cond_3
    :try_start_4
    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1080
    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 1081
    nop

    .line 1082
    return-void

    .line 1080
    :catchall_2
    move-exception p0

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 1081
    throw p0
.end method

.method public static syncIfContextAvailable()V
    .locals 1

    .line 213
    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 214
    :cond_0
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 215
    if-eqz v0, :cond_1

    .line 216
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 218
    :cond_1
    return-void

    .line 213
    :cond_2
    :goto_0
    return-void
.end method

.method private static toJsonArray([F)Lorg/json/JSONArray;
    .locals 5

    .line 1047
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 1048
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget v3, p0, v2

    .line 1050
    float-to-double v3, v3

    :try_start_0
    invoke-virtual {v0, v3, v4}, Lorg/json/JSONArray;->put(D)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1051
    :goto_1
    goto :goto_2

    :catchall_0
    move-exception v3

    goto :goto_1

    .line 1048
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1053
    :cond_0
    return-object v0
.end method

.method private static tryFetchBytes(Ljava/lang/String;)[B
    .locals 6

    .line 1241
    nop

    .line 1243
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1244
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 1245
    const/16 v1, 0x9c4

    :try_start_1
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1246
    const/16 v1, 0xdac

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1247
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1248
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_4

    .line 1249
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 1250
    :try_start_2
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1251
    const/16 v3, 0x2000

    :try_start_3
    new-array v3, v3, [B

    .line 1253
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1254
    :cond_0
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1255
    :try_start_4
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v1, :cond_1

    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 1259
    :cond_1
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1254
    :cond_2
    return-object v3

    .line 1249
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

    .line 1259
    :cond_4
    if-eqz p0, :cond_5

    goto :goto_4

    .line 1257
    :catchall_4
    move-exception v1

    goto :goto_3

    :catchall_5
    move-exception p0

    move-object p0, v0

    .line 1259
    :goto_3
    if-eqz p0, :cond_5

    :goto_4
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1261
    :cond_5
    return-object v0
.end method

.method private static unescapeXmlText(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1419
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1420
    :cond_0
    const-string v0, "&apos;"

    const-string v1, "\'"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1421
    const-string v0, "&quot;"

    const-string v1, "\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1422
    const-string v0, "&gt;"

    const-string v1, ">"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1423
    const-string v0, "&lt;"

    const-string v1, "<"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1424
    const-string v0, "&amp;"

    const-string v1, "&"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1420
    return-object p0

    .line 1419
    :cond_1
    :goto_0
    return-object p0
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

    .line 449
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 450
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1

    .line 451
    if-eqz v1, :cond_3

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 452
    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v2, 0x0

    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 453
    iget v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 454
    iget-wide v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 455
    iput p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 456
    if-eqz p3, :cond_1

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nextPreviewVersionLocked()J

    move-result-wide v5

    iput-wide v5, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 458
    :cond_1
    :try_start_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 463
    nop

    .line 464
    :try_start_2
    invoke-static {v1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->applyLiveIntensityLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 465
    if-eqz p3, :cond_2

    .line 466
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->deletePreviewsForId(Landroid/content/Context;I)V

    .line 467
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 468
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 470
    :cond_2
    monitor-exit v0

    return-void

    .line 459
    :catch_0
    move-exception p0

    .line 460
    :try_start_3
    iput v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 461
    iput-wide v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 462
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 451
    :cond_3
    :goto_0
    monitor-exit v0

    return-void

    .line 448
    :catchall_0
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method public static declared-synchronized updatePresetPolish(Landroid/content/Context;IFFFF)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 475
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 476
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 477
    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 478
    :cond_0
    :try_start_1
    iget v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    iget v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    iget v4, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    iget v5, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    .line 479
    iget-wide v6, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 481
    invoke-static {p2, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result p2

    iput p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 482
    invoke-static {p3, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result p2

    iput p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    .line 483
    invoke-static {p4, v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result p2

    iput p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    .line 484
    invoke-static {p5, v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result p2

    iput p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    .line 485
    iget p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    invoke-static {v1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveHalation(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 486
    iget p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    invoke-static {v1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveFade(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 487
    iget p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    invoke-static {v1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveVignette(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 488
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nextPreviewVersionLocked()J

    move-result-wide p2

    iput-wide p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 490
    :try_start_2
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 498
    nop

    .line 499
    :try_start_3
    iget p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    invoke-static {v1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->applyLiveIntensityLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 500
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->applyLivePolishLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 501
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->deletePreviewsForId(Landroid/content/Context;I)V

    .line 502
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 503
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 504
    monitor-exit v0

    return-void

    .line 491
    :catch_0
    move-exception p0

    .line 492
    :try_start_4
    iput v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 493
    iput v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    .line 494
    iput v4, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    .line 495
    iput v5, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    .line 496
    iput-wide v6, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 497
    throw p0

    .line 474
    :catchall_0
    move-exception p0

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

    .line 919
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object p0

    .line 920
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    mul-int/2addr v0, v1

    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    mul-int/2addr v0, v1

    const/4 v1, 0x3

    mul-int/2addr v0, v1

    .line 921
    mul-int/lit8 v2, v0, 0x4

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 922
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, p2, v4, v0}, Ljava/nio/FloatBuffer;->put([FII)Ljava/nio/FloatBuffer;

    .line 923
    new-instance p2, Ljava/io/DataOutputStream;

    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const p0, 0x8000

    invoke-direct {v0, v3, p0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    invoke-direct {p2, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 925
    const p0, 0x544c5533

    :try_start_0
    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 926
    const/4 p0, 0x1

    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 927
    iget p0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 928
    move p0, v4

    :goto_0
    if-ge p0, v1, :cond_0

    iget-object v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    aget v0, v0, p0

    invoke-virtual {p2, v0}, Ljava/io/DataOutputStream;->writeFloat(F)V

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 929
    :cond_0
    nop

    :goto_1
    if-ge v4, v1, :cond_1

    iget-object p0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    aget p0, p0, v4

    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->writeFloat(F)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 930
    :cond_1
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 931
    invoke-virtual {p2}, Ljava/io/DataOutputStream;->close()V

    .line 932
    return-void

    .line 923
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
