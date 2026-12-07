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

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    .line 68
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->PREVIEW_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    .line 69
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    .line 70
    const/4 v0, 0x6

    new-array v0, v0, [Z

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sBaseDownloadAttempted:[Z

    .line 71
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static binFile(Landroid/content/Context;I)Ljava/io/File;
    .locals 4
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "lookId"    # I

    .line 525
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->lutDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "lut_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".bin"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static buildSyntheticSampleBitmap(I)Landroid/graphics/Bitmap;
    .locals 22
    .param p0, "scene"    # I

    .line 819
    const/16 v0, 0x147

    .line 820
    .local v0, "w":I
    const/16 v1, 0x1c4

    .line 821
    .local v1, "h":I
    const v2, 0x2415c

    new-array v4, v2, [I

    .line 822
    .local v4, "px":[I
    const/4 v2, 0x0

    .local v2, "y":I
    :goto_0
    const/16 v3, 0x1c4

    const/16 v5, 0x147

    if-ge v2, v3, :cond_2

    .line 823
    int-to-float v3, v2

    const v6, 0x43e18000    # 451.0f

    div-float/2addr v3, v6

    .line 824
    .local v3, "ny":F
    const/4 v6, 0x0

    .local v6, "x":I
    :goto_1
    if-ge v6, v5, :cond_1

    .line 825
    int-to-float v7, v6

    const/high16 v8, 0x43a30000    # 326.0f

    div-float/2addr v7, v8

    .line 827
    .local v7, "nx":F
    rem-int/lit8 v8, p0, 0x6

    const v9, 0x3eb851ec    # 0.36f

    const v10, 0x3ed70a3d    # 0.42f

    const v11, 0x3f59999a    # 0.85f

    const v12, 0x3df5c28f    # 0.12f

    const v13, 0x3f333333    # 0.7f

    const v14, 0x3dcccccd    # 0.1f

    const v15, 0x3e8f5c29    # 0.28f

    const v16, 0x3ee66666    # 0.45f

    const v17, 0x3e19999a    # 0.15f

    const v18, 0x3eb33333    # 0.35f

    const v19, 0x3e99999a    # 0.3f

    const/high16 v20, 0x3e800000    # 0.25f

    const/high16 v21, 0x3f800000    # 1.0f

    packed-switch v8, :pswitch_data_0

    .line 860
    const v8, 0x3f666666    # 0.9f

    sub-float v21, v21, v3

    mul-float v21, v21, v8

    const v8, 0x3d4ccccd    # 0.05f

    add-float v21, v21, v8

    .line 861
    .local v21, "l":F
    const/high16 v8, 0x3f000000    # 0.5f

    sub-float v9, v7, v8

    mul-float/2addr v9, v14

    add-float v9, v21, v9

    invoke-static {v9}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v10

    .line 862
    .local v10, "r":F
    move/from16 v9, v21

    .line 863
    .local v9, "g":F
    sub-float v8, v7, v8

    mul-float/2addr v8, v14

    sub-float v8, v21, v8

    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v8

    move/from16 v21, v8

    move v8, v9

    .local v8, "b":F
    goto/16 :goto_2

    .line 855
    .end local v8    # "b":F
    .end local v9    # "g":F
    .end local v10    # "r":F
    .end local v21    # "l":F
    :pswitch_0
    const v8, 0x3f2e147b    # 0.68f

    mul-float v10, v3, v3

    mul-float/2addr v10, v8

    add-float/2addr v10, v12

    .line 856
    .restart local v10    # "r":F
    const v8, 0x3ee147ae    # 0.44f

    mul-float/2addr v8, v3

    add-float/2addr v8, v9

    .line 857
    .local v8, "g":F
    sub-float v21, v21, v3

    mul-float v21, v21, v20

    const v9, 0x3f1eb852    # 0.62f

    add-float v21, v21, v9

    .line 858
    .local v21, "b":F
    goto/16 :goto_2

    .line 850
    .end local v8    # "g":F
    .end local v10    # "r":F
    .end local v21    # "b":F
    :pswitch_1
    sub-float v8, v21, v3

    mul-float/2addr v8, v10

    add-float v10, v8, v16

    .line 851
    .restart local v10    # "r":F
    sub-float v8, v21, v3

    mul-float/2addr v8, v9

    mul-float v9, v7, v19

    add-float/2addr v9, v13

    mul-float/2addr v8, v9

    add-float/2addr v8, v15

    .line 852
    .restart local v8    # "g":F
    sub-float v21, v21, v3

    mul-float v21, v21, v19

    mul-float v21, v21, v7

    const v9, 0x3e4ccccd    # 0.2f

    add-float v21, v21, v9

    .line 853
    .restart local v21    # "b":F
    goto/16 :goto_2

    .line 845
    .end local v8    # "g":F
    .end local v10    # "r":F
    .end local v21    # "b":F
    :pswitch_2
    const v8, 0x3f0ccccd    # 0.55f

    mul-float v9, v3, v8

    sub-float/2addr v11, v9

    mul-float v17, v17, v7

    add-float v10, v11, v17

    .line 846
    .restart local v10    # "r":F
    sub-float v9, v3, v16

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    sub-float v21, v21, v9

    mul-float v21, v21, v18

    add-float v9, v21, v20

    .line 847
    .restart local v9    # "g":F
    mul-float/2addr v8, v3

    add-float v21, v8, v18

    .line 848
    .restart local v21    # "b":F
    move v8, v9

    goto :goto_2

    .line 834
    .end local v9    # "g":F
    .end local v10    # "r":F
    .end local v21    # "b":F
    :pswitch_3
    const v8, 0x3f051eb8    # 0.52f

    cmpg-float v8, v3, v8

    const v9, 0x3e3851ec    # 0.18f

    if-gez v8, :cond_0

    .line 835
    mul-float v16, v16, v3

    add-float v8, v16, v9

    .line 836
    .local v8, "r":F
    const v9, 0x3ea3d70a    # 0.32f

    mul-float/2addr v9, v3

    add-float/2addr v9, v10

    .line 837
    .restart local v9    # "g":F
    const v10, 0x3f6147ae    # 0.88f

    mul-float v17, v17, v3

    sub-float v21, v10, v17

    move v10, v8

    move v8, v9

    .restart local v21    # "b":F
    goto :goto_2

    .line 839
    .end local v8    # "r":F
    .end local v9    # "g":F
    .end local v21    # "b":F
    :cond_0
    mul-float v8, v7, v15

    add-float v10, v8, v9

    .line 840
    .restart local v10    # "r":F
    sub-float v21, v21, v3

    mul-float v21, v21, v15

    const v8, 0x3eeb851f    # 0.46f

    add-float v8, v21, v8

    .line 841
    .local v8, "g":F
    const v9, 0x3e23d70a    # 0.16f

    mul-float/2addr v14, v7

    add-float v21, v14, v9

    .line 843
    .restart local v21    # "b":F
    goto :goto_2

    .line 829
    .end local v8    # "g":F
    .end local v10    # "r":F
    .end local v21    # "b":F
    :pswitch_4
    mul-float/2addr v13, v3

    sub-float v8, v21, v13

    const v9, 0x3f266666    # 0.65f

    mul-float/2addr v8, v9

    add-float v8, v8, v20

    mul-float/2addr v12, v7

    add-float v10, v8, v12

    .line 830
    .restart local v10    # "r":F
    mul-float/2addr v11, v3

    sub-float v8, v21, v11

    const v9, 0x3ef5c28f    # 0.48f

    mul-float/2addr v8, v9

    const v9, 0x3e6147ae    # 0.22f

    add-float/2addr v8, v9

    const v9, 0x3da3d70a    # 0.08f

    sub-float v11, v21, v7

    mul-float/2addr v11, v9

    add-float/2addr v8, v11

    .line 831
    .restart local v8    # "g":F
    mul-float v18, v18, v3

    add-float v18, v18, v19

    sub-float v21, v21, v7

    mul-float v21, v21, v17

    add-float v21, v18, v21

    .line 832
    .restart local v21    # "b":F
    nop

    .line 866
    :goto_2
    invoke-static {v10}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v9

    const/high16 v11, 0x437f0000    # 255.0f

    mul-float/2addr v9, v11

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v9}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v9

    .line 867
    .local v9, "rr":I
    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v12

    mul-float/2addr v12, v11

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v12}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v12

    .line 868
    .local v12, "gg":I
    invoke-static/range {v21 .. v21}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v13

    mul-float/2addr v13, v11

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v11}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v11

    .line 869
    .local v11, "bb":I
    mul-int/lit16 v13, v2, 0x147

    add-int/2addr v13, v6

    shl-int/lit8 v14, v9, 0x10

    const/high16 v15, -0x1000000

    or-int/2addr v14, v15

    shl-int/lit8 v15, v12, 0x8

    or-int/2addr v14, v15

    or-int/2addr v14, v11

    aput v14, v4, v13

    .line 824
    .end local v7    # "nx":F
    .end local v8    # "g":F
    .end local v9    # "rr":I
    .end local v10    # "r":F
    .end local v11    # "bb":I
    .end local v12    # "gg":I
    .end local v21    # "b":F
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_1

    .line 822
    .end local v3    # "ny":F
    .end local v6    # "x":I
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 872
    .end local v2    # "y":I
    :cond_2
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v3, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 873
    .local v3, "bm":Landroid/graphics/Bitmap;
    const/16 v9, 0x147

    const/16 v10, 0x1c4

    const/4 v5, 0x0

    const/16 v6, 0x147

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 874
    return-object v3

    nop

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
    .param p0, "v"    # F

    .line 924
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_0

    :goto_0
    goto :goto_1

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_1

    goto :goto_0

    :cond_1
    move v0, p0

    :goto_1
    return v0
.end method

.method private static clampByte(I)I
    .locals 1
    .param p0, "v"    # I

    .line 508
    if-gez p0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0xff

    if-le p0, v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, p0

    :goto_0
    return v0
.end method

.method private static cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "raw"    # Ljava/lang/String;

    .line 471
    if-nez p0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 472
    .local v0, "s":Ljava/lang/String;
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".cube"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 473
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x5

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 475
    :cond_1
    const/16 v1, 0x5f

    const/16 v3, 0x20

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 476
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v0, "Custom LUT"

    .line 477
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x1c

    if-le v1, v3, :cond_3

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 478
    :cond_3
    return-object v0
.end method

.method public static declared-synchronized commitParsedCube(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;Ljava/lang/String;)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .locals 16
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "parsed"    # Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;
    .param p2, "customName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-class v3, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v3

    .line 247
    :try_start_0
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 248
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v4, 0x14

    if-ge v0, v4, :cond_b

    .line 251
    const/4 v0, -0x1

    .line 252
    .local v0, "freeId":I
    const/16 v4, 0x64

    .local v4, "candidate":I
    :goto_0
    const/16 v5, 0x78

    if-ge v4, v5, :cond_1

    .line 253
    invoke-static {v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v5

    if-nez v5, :cond_0

    .line 254
    move v0, v4

    .line 255
    move v5, v0

    goto :goto_1

    .line 252
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    move v5, v0

    .line 258
    .end local v0    # "freeId":I
    .end local v4    # "candidate":I
    .local v5, "freeId":I
    :goto_1
    if-ltz v5, :cond_a

    .line 262
    if-eqz p2, :cond_2

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_2
    const-string v0, ""

    .line 263
    .local v0, "finalName":Ljava/lang/String;
    :goto_2
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 264
    iget-object v4, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->title:Ljava/lang/String;

    if-eqz v4, :cond_3

    iget-object v4, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->title:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    :cond_3
    const-string v4, "Custom LUT"

    :goto_3
    move-object v0, v4

    .line 266
    :cond_4
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    const-string v4, "Custom LUT"

    move-object v0, v4

    .line 267
    :cond_5
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v14, 0x0

    const/16 v6, 0x1c

    if-le v4, v6, :cond_6

    invoke-virtual {v0, v14, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    move-object v0, v4

    :cond_6
    move-object v6, v0

    .line 269
    .end local v0    # "finalName":Ljava/lang/String;
    .local v6, "finalName":Ljava/lang/String;
    iget-object v0, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->rgbData:[F

    move-object v15, v0

    .line 270
    .local v15, "data":[F
    iget v0, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->size:I

    invoke-static {v0, v15}, Lcom/google/android/patch/cameralooks/TomteLutManager;->computeAccentColor(I[F)I

    move-result v13

    .line 271
    .local v13, "accent":I
    new-instance v4, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v7, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->size:I

    iget-object v0, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->domainMin:[F

    .line 273
    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, [F

    iget-object v0, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->domainMax:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, [F

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nextPreviewVersionLocked()J

    move-result-wide v11

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct/range {v4 .. v13}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;-><init>(ILjava/lang/String;IF[F[FJI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 275
    .local v4, "entry":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    const/4 v7, 0x0

    .line 277
    .local v7, "saved":Z
    :try_start_1
    invoke-static {v1, v4, v15}, Lcom/google/android/patch/cameralooks/TomteLutManager;->writeBinaryLut(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)V

    .line 278
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 279
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 280
    const/4 v0, 0x1

    .line 282
    .end local v7    # "saved":Z
    .local v0, "saved":Z
    if-nez v0, :cond_7

    .line 283
    :try_start_2
    sget-object v7, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v7, v4}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 284
    invoke-static {v1, v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 287
    :cond_7
    invoke-static {v4, v15}, Lcom/google/android/patch/cameralooks/TomteLutManager;->pushSlotToNativeSafe(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)Z

    move-result v7

    if-nez v7, :cond_8

    sput-boolean v14, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z

    .line 288
    :cond_8
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 289
    const/4 v7, 0x1

    sput-boolean v7, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 290
    monitor-exit v3

    return-object v4

    .line 282
    .end local v0    # "saved":Z
    .restart local v7    # "saved":Z
    :catchall_0
    move-exception v0

    if-nez v7, :cond_9

    .line 283
    :try_start_3
    sget-object v8, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v8, v4}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 284
    invoke-static {v1, v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 286
    :cond_9
    throw v0

    .line 259
    .end local v4    # "entry":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .end local v6    # "finalName":Ljava/lang/String;
    .end local v7    # "saved":Z
    .end local v13    # "accent":I
    .end local v15    # "data":[F
    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v4, "No free custom LUT slots remaining."

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 249
    .end local v5    # "freeId":I
    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v4, "Maximum of 20 user 3D LUTs reached."

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 246
    .end local p0    # "ctx":Landroid/content/Context;
    .end local p1    # "parsed":Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;
    .end local p2    # "customName":Ljava/lang/String;
    :catchall_1
    move-exception v0

    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method private static computeAccentColor(I[F)I
    .locals 9
    .param p0, "size"    # I
    .param p1, "rgbData"    # [F

    .line 497
    add-int/lit8 v0, p0, -0x1

    add-int/lit8 v1, p0, -0x1

    int-to-float v1, v1

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 498
    .local v0, "r":I
    add-int/lit8 v1, p0, -0x1

    add-int/lit8 v2, p0, -0x1

    int-to-float v2, v2

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 499
    .local v1, "g":I
    add-int/lit8 v2, p0, -0x1

    add-int/lit8 v3, p0, -0x1

    int-to-float v3, v3

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 500
    .local v2, "b":I
    mul-int v3, v2, p0

    add-int/2addr v3, v1

    mul-int/2addr v3, p0

    add-int/2addr v3, v0

    mul-int/lit8 v3, v3, 0x3

    .line 501
    .local v3, "idx":I
    aget v4, p1, v3

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v4

    .line 502
    .local v4, "rr":I
    add-int/lit8 v6, v3, 0x1

    aget v6, p1, v6

    mul-float/2addr v6, v5

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v6

    .line 503
    .local v6, "gg":I
    add-int/lit8 v7, v3, 0x2

    aget v7, p1, v7

    mul-float/2addr v7, v5

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v5

    .line 504
    .local v5, "bb":I
    shl-int/lit8 v7, v4, 0x10

    const/high16 v8, -0x1000000

    or-int/2addr v7, v8

    shl-int/lit8 v8, v6, 0x8

    or-int/2addr v7, v8

    or-int/2addr v7, v5

    return v7
.end method

.method public static consumeDirtyForUi()Z
    .locals 2

    .line 129
    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 130
    .local v0, "was":Z
    const/4 v1, 0x0

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 131
    return v0
.end method

.method public static declared-synchronized deleteEntry(Landroid/content/Context;I)V
    .locals 5
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "lookId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 344
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 345
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 346
    .local v1, "entry":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 347
    :cond_0
    :try_start_1
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 348
    .local v2, "index":I
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 350
    :try_start_2
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 354
    nop

    .line 355
    :try_start_3
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v3

    .line 356
    .local v3, "bin":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 357
    :cond_1
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->deletePreviewsForId(Landroid/content/Context;I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 359
    :try_start_4
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeClearUserLut(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 360
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v4

    goto :goto_0

    .line 361
    :goto_1
    const/4 v4, 0x1

    :try_start_5
    sput-boolean v4, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 362
    monitor-exit v0

    return-void

    .line 351
    .end local v3    # "bin":Ljava/io/File;
    :catch_0
    move-exception v3

    .line 352
    .local v3, "ex":Ljava/io/IOException;
    :try_start_6
    sget-object v4, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v4, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 353
    throw v3

    .line 343
    .end local v1    # "entry":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .end local v2    # "index":I
    .end local v3    # "ex":Ljava/io/IOException;
    .end local p0    # "ctx":Landroid/content/Context;
    .end local p1    # "lookId":I
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw p0
.end method

.method private static deletePreviewsForId(Landroid/content/Context;I)V
    .locals 6
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "lookId"    # I

    .line 533
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "user_luts/previews"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 534
    .local v0, "files":[Ljava/io/File;
    if-nez v0, :cond_0

    return-void

    .line 535
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "lut_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 536
    .local v1, "prefix":Ljava/lang/String;
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 537
    .local v4, "f":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 536
    .end local v4    # "f":Ljava/io/File;
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 539
    :cond_2
    return-void
.end method

.method private static enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 6
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "entry"    # Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    .line 693
    if-nez p0, :cond_0

    return-void

    .line 694
    :cond_0
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    .line 695
    .local v0, "id":I
    iget-wide v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 696
    .local v1, "version":J
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    sget-object v4, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return-void

    .line 697
    :cond_1
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 698
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->PREVIEW_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda1;

    invoke-direct {v4, v0, v1, v2, p0}, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda1;-><init>(IJLandroid/content/Context;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 714
    return-void
.end method

.method private static ensureBootstrapped()V
    .locals 2

    .line 179
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->resolveAppContext()Landroid/content/Context;

    move-result-object v0

    .line 180
    .local v0, "ctx":Landroid/content/Context;
    if-eqz v0, :cond_0

    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sInitialized:Z

    if-nez v1, :cond_0

    .line 181
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 183
    :cond_0
    return-void
.end method

.method public static declared-synchronized ensureInitialized(Landroid/content/Context;)V
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 139
    if-eqz p0, :cond_0

    .line 140
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 141
    .local v1, "app":Landroid/content/Context;
    if-eqz v1, :cond_0

    .line 142
    sput-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 145
    .end local v1    # "app":Landroid/content/Context;
    :cond_0
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 146
    .local v1, "useCtx":Landroid/content/Context;
    if-nez v1, :cond_1

    monitor-exit v0

    return-void

    .line 147
    :cond_1
    :try_start_1
    sget-boolean v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sInitialized:Z

    if-eqz v2, :cond_2

    sget-boolean v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_2

    monitor-exit v0

    return-void

    .line 148
    :cond_2
    :try_start_2
    sget-boolean v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sInitialized:Z

    if-nez v2, :cond_3

    .line 149
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->loadMetadataLocked(Landroid/content/Context;)V

    .line 150
    const/4 v2, 0x1

    sput-boolean v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sInitialized:Z

    .line 152
    :cond_3
    sget-boolean v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    if-nez v2, :cond_4

    .line 153
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->syncAllToNativeLocked(Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 155
    :cond_4
    monitor-exit v0

    return-void

    .line 138
    .end local v1    # "useCtx":Landroid/content/Context;
    .end local p0    # "ctx":Landroid/content/Context;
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
    .param p0, "lookId"    # I

    .line 512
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

    .line 513
    .local v1, "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    iget v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    if-ne v2, p0, :cond_0

    return-object v1

    .line 514
    .end local v1    # "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    :cond_0
    goto :goto_0

    .line 515
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private static generatePreview(Landroid/content/Context;IJILjava/io/File;)V
    .locals 21
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "id"    # I
    .param p2, "version"    # J
    .param p4, "scene"    # I
    .param p5, "dst"    # Ljava/io/File;

    .line 722
    move-object/from16 v1, p0

    move/from16 v2, p4

    invoke-static {v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->loadBaseSampleBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 723
    .local v3, "base":Landroid/graphics/Bitmap;
    if-nez v3, :cond_0

    return-void

    .line 724
    :cond_0
    const/4 v11, 0x0

    .line 725
    .local v11, "out":Landroid/graphics/Bitmap;
    const/4 v12, 0x0

    .line 727
    .local v12, "temp":Ljava/io/File;
    :try_start_0
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    move/from16 v16, v6

    .line 728
    .local v16, "w":I
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    .line 729
    .local v10, "h":I
    mul-int v0, v16, v10

    new-array v14, v0, [I

    .line 730
    .local v14, "pixels":[I
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    move/from16 v9, v16

    move-object v4, v14

    move/from16 v6, v16

    .end local v14    # "pixels":[I
    .end local v16    # "w":I
    .local v4, "pixels":[I
    .local v6, "w":I
    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 731
    .end local v4    # "pixels":[I
    .restart local v14    # "pixels":[I
    array-length v0, v14
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    move/from16 v4, p1

    :try_start_1
    invoke-static {v4, v14, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeGradeArgbPixels(I[II)Z

    move-result v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    if-nez v0, :cond_3

    .line 747
    if-eqz v12, :cond_1

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 748
    :cond_1
    if-eqz v11, :cond_2

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    .line 749
    :cond_2
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 731
    return-void

    .line 732
    :cond_3
    :try_start_2
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v10, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v13
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    .line 733
    .end local v11    # "out":Landroid/graphics/Bitmap;
    .local v13, "out":Landroid/graphics/Bitmap;
    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v15, 0x0

    move/from16 v19, v6

    move/from16 v16, v6

    move/from16 v20, v10

    .end local v6    # "w":I
    .end local v10    # "h":I
    .restart local v16    # "w":I
    .local v20, "h":I
    :try_start_3
    invoke-virtual/range {v13 .. v20}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 734
    .end local v16    # "w":I
    .end local v20    # "h":I
    .restart local v6    # "w":I
    .restart local v10    # "h":I
    invoke-virtual/range {p5 .. p5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    move-object v5, v0

    .line 735
    .local v5, "dir":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    .line 736
    const-string v0, "preview-"

    const-string v7, ".jpg"

    invoke-static {v0, v7, v5}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    move-object v12, v0

    .line 737
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    move-object v7, v0

    .line 738
    .local v7, "fos":Ljava/io/FileOutputStream;
    :try_start_4
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v8, 0x58

    invoke-virtual {v13, v0, v8, v7}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-nez v0, :cond_6

    .line 739
    :try_start_5
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 747
    if-eqz v12, :cond_4

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 748
    :cond_4
    if-eqz v13, :cond_5

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    .line 749
    :cond_5
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 738
    return-void

    .line 739
    :cond_6
    :try_start_6
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V

    .line 740
    .end local v7    # "fos":Ljava/io/FileOutputStream;
    const-class v7, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v7
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 741
    :try_start_7
    invoke-static/range {p1 .. p3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isCurrentPreviewVersionLocked(IJ)Z

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    if-eqz v0, :cond_7

    move-object/from16 v8, p5

    :try_start_8
    invoke-virtual {v12, v8}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 742
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    goto :goto_0

    .line 741
    :cond_7
    move-object/from16 v8, p5

    .line 744
    :cond_8
    :goto_0
    monitor-exit v7
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 747
    .end local v5    # "dir":Ljava/io/File;
    .end local v6    # "w":I
    .end local v10    # "h":I
    .end local v14    # "pixels":[I
    if-eqz v12, :cond_9

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 748
    :cond_9
    if-eqz v13, :cond_a

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    .line 749
    :cond_a
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 750
    goto :goto_9

    .line 744
    .restart local v5    # "dir":Ljava/io/File;
    .restart local v6    # "w":I
    .restart local v10    # "h":I
    .restart local v14    # "pixels":[I
    :catchall_0
    move-exception v0

    move-object/from16 v8, p5

    :goto_1
    :try_start_9
    monitor-exit v7
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .end local v3    # "base":Landroid/graphics/Bitmap;
    .end local v12    # "temp":Ljava/io/File;
    .end local v13    # "out":Landroid/graphics/Bitmap;
    .end local p0    # "ctx":Landroid/content/Context;
    .end local p1    # "id":I
    .end local p2    # "version":J
    .end local p4    # "scene":I
    .end local p5    # "dst":Ljava/io/File;
    :try_start_a
    throw v0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .restart local v3    # "base":Landroid/graphics/Bitmap;
    .restart local v12    # "temp":Ljava/io/File;
    .restart local v13    # "out":Landroid/graphics/Bitmap;
    .restart local p0    # "ctx":Landroid/content/Context;
    .restart local p1    # "id":I
    .restart local p2    # "version":J
    .restart local p4    # "scene":I
    .restart local p5    # "dst":Ljava/io/File;
    :catchall_1
    move-exception v0

    goto :goto_1

    .line 737
    .restart local v7    # "fos":Ljava/io/FileOutputStream;
    :catchall_2
    move-exception v0

    move-object/from16 v8, p5

    move-object v9, v0

    :try_start_b
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    :try_start_c
    invoke-virtual {v9, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v3    # "base":Landroid/graphics/Bitmap;
    .end local v12    # "temp":Ljava/io/File;
    .end local v13    # "out":Landroid/graphics/Bitmap;
    .end local p0    # "ctx":Landroid/content/Context;
    .end local p1    # "id":I
    .end local p2    # "version":J
    .end local p4    # "scene":I
    .end local p5    # "dst":Ljava/io/File;
    :goto_2
    throw v9
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_c} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_c .. :try_end_c} :catch_0
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 747
    .end local v5    # "dir":Ljava/io/File;
    .end local v6    # "w":I
    .end local v7    # "fos":Ljava/io/FileOutputStream;
    .end local v10    # "h":I
    .end local v14    # "pixels":[I
    .restart local v3    # "base":Landroid/graphics/Bitmap;
    .restart local v12    # "temp":Ljava/io/File;
    .restart local v13    # "out":Landroid/graphics/Bitmap;
    .restart local p0    # "ctx":Landroid/content/Context;
    .restart local p1    # "id":I
    .restart local p2    # "version":J
    .restart local p4    # "scene":I
    .restart local p5    # "dst":Ljava/io/File;
    :catchall_4
    move-exception v0

    goto :goto_3

    .line 745
    :catch_0
    move-exception v0

    goto :goto_4

    .line 747
    :catchall_5
    move-exception v0

    move-object/from16 v8, p5

    :goto_3
    move-object v11, v13

    goto :goto_6

    .line 745
    :catch_1
    move-exception v0

    move-object/from16 v8, p5

    :goto_4
    move-object v11, v13

    goto :goto_8

    .line 747
    .end local v13    # "out":Landroid/graphics/Bitmap;
    .restart local v11    # "out":Landroid/graphics/Bitmap;
    :catchall_6
    move-exception v0

    goto :goto_5

    .line 745
    :catch_2
    move-exception v0

    goto :goto_7

    .line 747
    :catchall_7
    move-exception v0

    move/from16 v4, p1

    :goto_5
    move-object/from16 v8, p5

    :goto_6
    if-eqz v12, :cond_b

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 748
    :cond_b
    if-eqz v11, :cond_c

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    .line 749
    :cond_c
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 750
    throw v0

    .line 745
    :catch_3
    move-exception v0

    move/from16 v4, p1

    :goto_7
    move-object/from16 v8, p5

    .line 747
    :goto_8
    if-eqz v12, :cond_d

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 748
    :cond_d
    if-eqz v11, :cond_e

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    .line 749
    :cond_e
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 750
    move-object v13, v11

    .line 751
    .end local v11    # "out":Landroid/graphics/Bitmap;
    .restart local v13    # "out":Landroid/graphics/Bitmap;
    :goto_9
    return-void
.end method

.method public static declared-synchronized getAccentColor(I)I
    .locals 3
    .param p0, "lookId"    # I

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 216
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 217
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1

    .line 218
    .local v1, "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    if-eqz v1, :cond_0

    iget v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const v2, -0x573806

    :goto_0
    monitor-exit v0

    return v2

    .line 215
    .end local v1    # "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .end local p0    # "lookId":I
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

    .line 186
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 187
    new-instance v0, Ljava/util/ArrayList;

    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 188
    .local v0, "copy":Ljava/util/List;, "Ljava/util/List<Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;>;"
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

    .line 189
    .local v3, "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    new-instance v4, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v5, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget-object v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    iget v7, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    iget v8, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    iget-object v9, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    .line 190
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

    .line 189
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 191
    nop

    .end local v3    # "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    goto :goto_0

    .line 192
    :cond_0
    monitor-exit v1

    return-object v0

    .line 185
    .end local v0    # "copy":Ljava/util/List;, "Ljava/util/List<Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;>;"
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

    .line 196
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 197
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 198
    .local v1, "ids":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 199
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v3, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    aput v3, v1, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 198
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 201
    .end local v2    # "i":I
    :cond_0
    monitor-exit v0

    return-object v1

    .line 195
    .end local v1    # "ids":[I
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static declared-synchronized getLookName(I)Ljava/lang/String;
    .locals 3
    .param p0, "lookId"    # I

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 210
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 211
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1

    .line 212
    .local v1, "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    if-eqz v1, :cond_0

    iget-object v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v2, "Custom LUT"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit v0

    return-object v2

    .line 209
    .end local v1    # "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .end local p0    # "lookId":I
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getPreviewUri(II)Landroid/net/Uri;
    .locals 7
    .param p0, "lookId"    # I
    .param p1, "sceneIdx"    # I

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 222
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 223
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 224
    .local v1, "ctx":Landroid/content/Context;
    if-ltz p1, :cond_1

    const/4 v2, 0x6

    if-lt p1, v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, p1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x0

    .line 225
    .local v2, "clampedScene":I
    :goto_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v3

    .line 226
    .local v3, "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    if-eqz v1, :cond_3

    if-eqz v3, :cond_3

    .line 227
    iget v4, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget-wide v5, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    invoke-static {v1, v4, v5, v6, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->previewFile(Landroid/content/Context;IJI)Ljava/io/File;

    move-result-object v4

    .line 228
    .local v4, "file":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 229
    invoke-static {v4}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v5

    .line 231
    :cond_2
    :try_start_1
    invoke-static {v1, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 233
    .end local v4    # "file":Ljava/io/File;
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "https://www.gstatic.com/aiux/gca/sauce/v1/sauce_onboarding_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "_s0.jpeg"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v4

    .line 221
    .end local v1    # "ctx":Landroid/content/Context;
    .end local v2    # "clampedScene":I
    .end local v3    # "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .end local p0    # "lookId":I
    .end local p1    # "sceneIdx":I
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized hasEntry(I)Z
    .locals 2
    .param p0, "lookId"    # I

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 205
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 206
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    .line 204
    .end local p0    # "lookId":I
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static importCubeUri(Landroid/content/Context;Landroid/net/Uri;)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 294
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseCubeUri(Landroid/content/Context;Landroid/net/Uri;)Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    move-result-object v0

    .line 295
    .local v0, "parsed":Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->commitParsedCube(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;Ljava/lang/String;)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1

    return-object v1
.end method

.method private static isCurrentPreviewVersionLocked(IJ)Z
    .locals 3
    .param p0, "id"    # I
    .param p1, "version"    # J

    .line 717
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v0

    .line 718
    .local v0, "current":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    if-eqz v0, :cond_0

    iget-wide v1, v0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    cmp-long v1, v1, p1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static isUserLutId(I)Z
    .locals 1
    .param p0, "lookId"    # I

    .line 125
    const/16 v0, 0x64

    if-lt p0, v0, :cond_0

    const/16 v0, 0x78

    if-ge p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$enqueuePreviewsLocked$0(IJLandroid/content/Context;)V
    .locals 7
    .param p0, "id"    # I
    .param p1, "version"    # J
    .param p3, "ctx"    # Landroid/content/Context;

    .line 700
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->syncIfContextAvailable()V

    .line 701
    const/4 v0, 0x0

    move v5, v0

    .local v5, "scene":I
    :goto_0
    const/4 v0, 0x6

    if-ge v5, v0, :cond_2

    .line 702
    const-class v1, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 703
    :try_start_1
    invoke-static {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isCurrentPreviewVersionLocked(IJ)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-nez v0, :cond_0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 709
    const-class v2, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v2

    .line 710
    :try_start_3
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 711
    monitor-exit v2

    .line 703
    return-void

    .line 711
    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    .line 704
    :catchall_1
    move-exception v0

    move v2, p0

    move-wide v3, p1

    move-object p0, p3

    goto :goto_2

    :cond_0
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 705
    :try_start_5
    invoke-static {p3, p0, p1, p2, v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->previewFile(Landroid/content/Context;IJI)Ljava/io/File;

    move-result-object v6

    .line 706
    .local v6, "dst":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    if-nez v0, :cond_1

    move v2, p0

    move-wide v3, p1

    move-object v1, p3

    .end local p0    # "id":I
    .end local p1    # "version":J
    .end local p3    # "ctx":Landroid/content/Context;
    .local v1, "ctx":Landroid/content/Context;
    .local v2, "id":I
    .local v3, "version":J
    :try_start_6
    invoke-static/range {v1 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->generatePreview(Landroid/content/Context;IJILjava/io/File;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    move-object p0, v1

    .end local v1    # "ctx":Landroid/content/Context;
    .local p0, "ctx":Landroid/content/Context;
    goto :goto_1

    .line 709
    .end local v5    # "scene":I
    .end local v6    # "dst":Ljava/io/File;
    .end local p0    # "ctx":Landroid/content/Context;
    .restart local v1    # "ctx":Landroid/content/Context;
    :catchall_2
    move-exception v0

    move-object p0, v1

    move-object p1, v0

    .end local v1    # "ctx":Landroid/content/Context;
    .restart local p0    # "ctx":Landroid/content/Context;
    goto :goto_3

    .line 706
    .end local v2    # "id":I
    .end local v3    # "version":J
    .restart local v5    # "scene":I
    .restart local v6    # "dst":Ljava/io/File;
    .local p0, "id":I
    .restart local p1    # "version":J
    .restart local p3    # "ctx":Landroid/content/Context;
    :cond_1
    move v2, p0

    move-wide v3, p1

    move-object p0, p3

    .line 701
    .end local v6    # "dst":Ljava/io/File;
    .end local p1    # "version":J
    .end local p3    # "ctx":Landroid/content/Context;
    .restart local v2    # "id":I
    .restart local v3    # "version":J
    .local p0, "ctx":Landroid/content/Context;
    :goto_1
    add-int/lit8 v5, v5, 0x1

    move-object p3, p0

    move p0, v2

    move-wide p1, v3

    goto :goto_0

    .line 704
    .end local v2    # "id":I
    .end local v3    # "version":J
    .local p0, "id":I
    .restart local p1    # "version":J
    .restart local p3    # "ctx":Landroid/content/Context;
    :catchall_3
    move-exception v0

    move v2, p0

    move-wide v3, p1

    move-object p0, p3

    .end local p1    # "version":J
    .end local p3    # "ctx":Landroid/content/Context;
    .restart local v2    # "id":I
    .restart local v3    # "version":J
    .local p0, "ctx":Landroid/content/Context;
    :goto_2
    :try_start_7
    monitor-exit v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .end local v2    # "id":I
    .end local v3    # "version":J
    .end local p0    # "ctx":Landroid/content/Context;
    :try_start_8
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 709
    .end local v5    # "scene":I
    .restart local v2    # "id":I
    .restart local v3    # "version":J
    .restart local p0    # "ctx":Landroid/content/Context;
    :catchall_4
    move-exception v0

    move-object p1, v0

    goto :goto_3

    .line 704
    .restart local v5    # "scene":I
    :catchall_5
    move-exception v0

    goto :goto_2

    .line 701
    .end local v2    # "id":I
    .end local v3    # "version":J
    .local p0, "id":I
    .restart local p1    # "version":J
    .restart local p3    # "ctx":Landroid/content/Context;
    :cond_2
    move v2, p0

    move-wide v3, p1

    move-object p0, p3

    .line 709
    .end local v5    # "scene":I
    .end local p1    # "version":J
    .end local p3    # "ctx":Landroid/content/Context;
    .restart local v2    # "id":I
    .restart local v3    # "version":J
    .local p0, "ctx":Landroid/content/Context;
    const-class p1, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter p1

    .line 710
    :try_start_9
    sget-object p2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p2, p3, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 711
    monitor-exit p1

    .line 712
    nop

    .line 713
    return-void

    .line 711
    :catchall_6
    move-exception v0

    move-object p2, v0

    monitor-exit p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    throw p2

    .line 709
    .end local v2    # "id":I
    .end local v3    # "version":J
    .local p0, "id":I
    .restart local p1    # "version":J
    .restart local p3    # "ctx":Landroid/content/Context;
    :catchall_7
    move-exception v0

    move v2, p0

    move-wide v3, p1

    move-object p0, p3

    move-object p1, v0

    .end local p1    # "version":J
    .end local p3    # "ctx":Landroid/content/Context;
    .restart local v2    # "id":I
    .restart local v3    # "version":J
    .local p0, "ctx":Landroid/content/Context;
    :goto_3
    const-class p2, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter p2

    .line 710
    :try_start_a
    sget-object p3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p3, v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 711
    monitor-exit p2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    .line 712
    throw p1

    .line 711
    :catchall_8
    move-exception v0

    move-object p1, v0

    :try_start_b
    monitor-exit p2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    throw p1
.end method

.method static synthetic lambda$requestSampleThumbnail$1(Ljava/util/function/Consumer;Ljava/io/File;)V
    .locals 1
    .param p0, "callback"    # Ljava/util/function/Consumer;
    .param p1, "f"    # Ljava/io/File;

    .line 760
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private static loadBaseSampleBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 10
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "scene"    # I

    .line 764
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "user_luts/base"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 765
    .local v0, "baseDir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 766
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "base_s"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".jpg"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 767
    .local v1, "cached":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x400

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    .line 768
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 769
    .local v2, "bm":Landroid/graphics/Bitmap;
    if-eqz v2, :cond_1

    return-object v2

    .line 773
    .end local v2    # "bm":Landroid/graphics/Bitmap;
    :cond_1
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sBaseDownloadAttempted:[Z

    aget-boolean v2, v2, p1

    if-eqz v2, :cond_2

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->buildSyntheticSampleBitmap(I)Landroid/graphics/Bitmap;

    move-result-object v2

    return-object v2

    .line 774
    :cond_2
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sBaseDownloadAttempted:[Z

    const/4 v3, 0x1

    aput-boolean v3, v2, p1

    .line 775
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://www.gstatic.com/aiux/gca/sauce/v1/sauce_onboarding_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_s0.jpeg"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "https://www.gstatic.com/aiux/gca/sauce/sauce_onboarding_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 779
    .local v2, "urls":[Ljava/lang/String;
    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_4

    aget-object v6, v2, v5

    .line 780
    .local v6, "urlStr":Ljava/lang/String;
    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->tryFetchBytes(Ljava/lang/String;)[B

    move-result-object v7

    .line 781
    .local v7, "downloaded":[B
    if-eqz v7, :cond_3

    array-length v8, v7

    const/16 v9, 0x400

    if-le v8, v9, :cond_3

    .line 782
    array-length v8, v7

    invoke-static {v7, v4, v8}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 783
    .local v8, "bm":Landroid/graphics/Bitmap;
    if-eqz v8, :cond_3

    .line 784
    :try_start_0
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 785
    .local v3, "fos":Ljava/io/FileOutputStream;
    :try_start_1
    invoke-virtual {v3, v7}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 786
    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    .line 784
    :catchall_0
    move-exception v4

    :try_start_3
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v5

    :try_start_4
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "baseDir":Ljava/io/File;
    .end local v1    # "cached":Ljava/io/File;
    .end local v2    # "urls":[Ljava/lang/String;
    .end local v6    # "urlStr":Ljava/lang/String;
    .end local v7    # "downloaded":[B
    .end local v8    # "bm":Landroid/graphics/Bitmap;
    .end local p0    # "ctx":Landroid/content/Context;
    .end local p1    # "scene":I
    :goto_1
    throw v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 786
    .end local v3    # "fos":Ljava/io/FileOutputStream;
    .restart local v0    # "baseDir":Ljava/io/File;
    .restart local v1    # "cached":Ljava/io/File;
    .restart local v2    # "urls":[Ljava/lang/String;
    .restart local v6    # "urlStr":Ljava/lang/String;
    .restart local v7    # "downloaded":[B
    .restart local v8    # "bm":Landroid/graphics/Bitmap;
    .restart local p0    # "ctx":Landroid/content/Context;
    .restart local p1    # "scene":I
    :catchall_2
    move-exception v3

    .line 787
    :goto_2
    return-object v8

    .line 779
    .end local v6    # "urlStr":Ljava/lang/String;
    .end local v7    # "downloaded":[B
    .end local v8    # "bm":Landroid/graphics/Bitmap;
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 791
    :cond_4
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->buildSyntheticSampleBitmap(I)Landroid/graphics/Bitmap;

    move-result-object v3

    return-object v3
.end method

.method private static loadMetadataLocked(Landroid/content/Context;)V
    .locals 20
    .param p0, "ctx"    # Landroid/content/Context;

    .line 584
    move-object/from16 v1, p0

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 585
    const-string v0, "tomte_user_luts"

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 586
    .local v3, "prefs":Landroid/content/SharedPreferences;
    const-string v0, "luts_json"

    const-string v4, "[]"

    invoke-interface {v3, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 588
    .local v4, "json":Ljava/lang/String;
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 589
    .local v0, "arr":Lorg/json/JSONArray;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_5

    .line 590
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 591
    .local v6, "o":Lorg/json/JSONObject;
    if-nez v6, :cond_0

    move-object v2, v0

    goto/16 :goto_1

    .line 592
    :cond_0
    const-string v7, "id"

    const/4 v8, -0x1

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    move v9, v7

    .line 593
    .local v9, "id":I
    invoke-static {v9}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isUserLutId(I)Z

    move-result v7

    if-nez v7, :cond_1

    move-object v2, v0

    goto/16 :goto_1

    .line 594
    :cond_1
    const-string v7, "name"

    const-string v8, "Custom LUT"

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 595
    .local v10, "name":Ljava/lang/String;
    const-string v7, "size"

    invoke-virtual {v6, v7, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    .line 596
    .local v11, "size":I
    const/4 v7, 0x2

    if-lt v11, v7, :cond_4

    const/16 v7, 0x41

    if-le v11, v7, :cond_2

    move-object v2, v0

    goto :goto_1

    .line 597
    :cond_2
    const-string v7, "intensity"

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v6, v7, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    double-to-float v12, v7

    .line 598
    .local v12, "intensity":F
    const-string v7, "version"

    const-wide/16 v13, 0x1

    invoke-virtual {v6, v7, v13, v14}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v15

    .line 599
    .local v15, "version":J
    const-string v7, "accent"

    const v8, -0x573806

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v17

    .line 600
    .local v17, "accent":I
    const-string v7, "domMin"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    const/4 v8, 0x0

    invoke-static {v7, v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->readFloatArray(Lorg/json/JSONArray;F)[F

    move-result-object v13

    .line 601
    .local v13, "dmin":[F
    const-string v7, "domMax"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v7, v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->readFloatArray(Lorg/json/JSONArray;F)[F

    move-result-object v14

    .line 602
    .local v14, "dmax":[F
    new-instance v8, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    invoke-direct/range {v8 .. v17}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;-><init>(ILjava/lang/String;IF[F[FJI)V

    move-wide/from16 v18, v15

    move-object v15, v8

    move-wide/from16 v7, v18

    .line 603
    .local v7, "version":J
    .local v15, "entry":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    invoke-static {v1, v9}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->exists()Z

    move-result v16

    if-eqz v16, :cond_3

    .line 604
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 605
    move-object v2, v0

    .end local v0    # "arr":Lorg/json/JSONArray;
    .local v2, "arr":Lorg/json/JSONArray;
    sget-wide v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J

    invoke-static {v0, v1, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    sput-wide v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 603
    .end local v2    # "arr":Lorg/json/JSONArray;
    .restart local v0    # "arr":Lorg/json/JSONArray;
    :cond_3
    move-object v2, v0

    .end local v0    # "arr":Lorg/json/JSONArray;
    .restart local v2    # "arr":Lorg/json/JSONArray;
    goto :goto_1

    .line 596
    .end local v2    # "arr":Lorg/json/JSONArray;
    .end local v7    # "version":J
    .end local v12    # "intensity":F
    .end local v13    # "dmin":[F
    .end local v14    # "dmax":[F
    .end local v15    # "entry":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .end local v17    # "accent":I
    .restart local v0    # "arr":Lorg/json/JSONArray;
    :cond_4
    move-object v2, v0

    .line 589
    .end local v0    # "arr":Lorg/json/JSONArray;
    .end local v6    # "o":Lorg/json/JSONObject;
    .end local v9    # "id":I
    .end local v10    # "name":Ljava/lang/String;
    .end local v11    # "size":I
    .restart local v2    # "arr":Lorg/json/JSONArray;
    :goto_1
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v1, p0

    move-object v0, v2

    const/4 v2, 0x0

    goto/16 :goto_0

    .end local v2    # "arr":Lorg/json/JSONArray;
    .restart local v0    # "arr":Lorg/json/JSONArray;
    :cond_5
    move-object v2, v0

    .end local v0    # "arr":Lorg/json/JSONArray;
    .end local v5    # "i":I
    goto :goto_2

    .line 608
    :catchall_0
    move-exception v0

    :goto_2
    nop

    .line 609
    return-void
.end method

.method private static lutDir(Landroid/content/Context;)Ljava/io/File;
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .line 519
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "user_luts"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 520
    .local v0, "dir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 521
    :cond_0
    return-object v0
.end method

.method public static markDirtyForUi()V
    .locals 1

    .line 135
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 136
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

.method private static nextPreviewVersionLocked()J
    .locals 6

    .line 542
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    sput-wide v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J

    .line 543
    sget-wide v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J

    return-wide v0
.end method

.method public static parseCubeStream(Ljava/io/InputStream;Ljava/lang/String;)Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;
    .locals 20
    .param p0, "is"    # Ljava/io/InputStream;
    .param p1, "fallbackName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 365
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    move-object/from16 v3, p0

    invoke-direct {v1, v3, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    const v2, 0x8000

    invoke-direct {v0, v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v1, v0

    .line 366
    .local v1, "reader":Ljava/io/BufferedReader;
    const/4 v0, 0x0

    .line 367
    .local v0, "title":Ljava/lang/String;
    const/4 v2, -0x1

    .line 368
    .local v2, "size":I
    const/4 v4, 0x3

    new-array v5, v4, [F

    fill-array-data v5, :array_0

    move-object v9, v5

    .line 369
    .local v9, "domMin":[F
    new-array v10, v4, [F

    fill-array-data v10, :array_1

    .line 370
    .local v10, "domMax":[F
    const/4 v5, 0x0

    .line 371
    .local v5, "data":[F
    const/4 v6, 0x0

    .line 372
    .local v6, "floatCursor":I
    const/4 v7, 0x0

    move v8, v2

    move-object v11, v5

    move v5, v6

    move-object v2, v0

    .line 375
    .end local v0    # "title":Ljava/lang/String;
    .end local v6    # "floatCursor":I
    .local v2, "title":Ljava/lang/String;
    .local v5, "floatCursor":I
    .local v7, "expectedFloats":I
    .local v8, "size":I
    .local v11, "data":[F
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    move-object v12, v0

    .local v12, "line":Ljava/lang/String;
    const/4 v6, 0x2

    if-eqz v0, :cond_12

    .line 376
    const/16 v0, 0x23

    invoke-virtual {v12, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v13

    .line 377
    .local v13, "hash":I
    const/4 v0, 0x0

    if-ltz v13, :cond_0

    invoke-virtual {v12, v0, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    .line 378
    :cond_0
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    .line 379
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_1

    goto :goto_0

    .line 381
    :cond_1
    invoke-virtual {v12, v0}, Ljava/lang/String;->charAt(I)C

    move-result v14

    .line 382
    .local v14, "first":C
    const/16 v15, 0x30

    if-lt v14, v15, :cond_3

    const/16 v15, 0x39

    if-le v14, v15, :cond_2

    goto :goto_2

    :cond_2
    :goto_1
    move-object/from16 v19, v1

    move/from16 v17, v4

    goto/16 :goto_4

    :cond_3
    :goto_2
    const/16 v15, 0x2d

    if-eq v14, v15, :cond_f

    const/16 v15, 0x2b

    if-eq v14, v15, :cond_f

    const/16 v15, 0x2e

    if-ne v14, v15, :cond_4

    goto :goto_1

    .line 394
    :cond_4
    const-string v15, "TITLE"

    invoke-virtual {v12, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    move/from16 v16, v0

    const/4 v0, 0x1

    if-eqz v15, :cond_7

    .line 395
    const/4 v15, 0x5

    invoke-virtual {v12, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    .line 396
    .local v15, "rest":Ljava/lang/String;
    move/from16 v17, v4

    const-string v4, "\""

    invoke-virtual {v15, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_5

    invoke-virtual {v15, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v4, v6, :cond_5

    .line 397
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v0

    invoke-virtual {v15, v0, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    .line 399
    :cond_5
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    move-object v2, v15

    .line 400
    .end local v15    # "rest":Ljava/lang/String;
    :cond_6
    move-object/from16 v19, v1

    goto/16 :goto_3

    :cond_7
    move/from16 v17, v4

    const-string v4, "LUT_1D_SIZE"

    invoke-virtual {v12, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_e

    .line 402
    const-string v4, "LUT_3D_SIZE"

    invoke-virtual {v12, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_b

    .line 403
    const/4 v15, -0x1

    if-ne v8, v15, :cond_a

    .line 404
    const-string v15, "\\s+"

    invoke-virtual {v12, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v15

    .line 405
    .local v15, "parts":[Ljava/lang/String;
    move/from16 v18, v0

    array-length v0, v15

    move-object/from16 v19, v1

    .end local v1    # "reader":Ljava/io/BufferedReader;
    .local v19, "reader":Ljava/io/BufferedReader;
    const-string v1, "Invalid LUT_3D_SIZE line."

    if-ne v0, v6, :cond_9

    aget-object v0, v15, v16

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 409
    :try_start_0
    aget-object v0, v15, v18

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 412
    .end local v8    # "size":I
    .local v0, "size":I
    nop

    .line 413
    if-lt v0, v6, :cond_8

    const/16 v1, 0x41

    if-gt v0, v1, :cond_8

    .line 416
    .end local v15    # "parts":[Ljava/lang/String;
    move v8, v0

    goto :goto_3

    .line 414
    .restart local v15    # "parts":[Ljava/lang/String;
    :cond_8
    new-instance v1, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unsupported 3D LUT size "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " (must be 2..65)."

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 410
    .end local v0    # "size":I
    .restart local v8    # "size":I
    :catch_0
    move-exception v0

    .line 411
    .local v0, "ex":Ljava/lang/NumberFormatException;
    new-instance v4, Ljava/io/IOException;

    invoke-direct {v4, v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4

    .line 406
    .end local v0    # "ex":Ljava/lang/NumberFormatException;
    :cond_9
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 403
    .end local v15    # "parts":[Ljava/lang/String;
    .end local v19    # "reader":Ljava/io/BufferedReader;
    .restart local v1    # "reader":Ljava/io/BufferedReader;
    :cond_a
    move-object/from16 v19, v1

    .end local v1    # "reader":Ljava/io/BufferedReader;
    .restart local v19    # "reader":Ljava/io/BufferedReader;
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Duplicate LUT_3D_SIZE in .cube file."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 416
    .end local v19    # "reader":Ljava/io/BufferedReader;
    .restart local v1    # "reader":Ljava/io/BufferedReader;
    :cond_b
    move-object/from16 v19, v1

    .end local v1    # "reader":Ljava/io/BufferedReader;
    .restart local v19    # "reader":Ljava/io/BufferedReader;
    const-string v0, "DOMAIN_MIN"

    invoke-virtual {v12, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0xa

    if-eqz v0, :cond_c

    .line 417
    invoke-virtual {v12, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v9}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseDomainTriple(Ljava/lang/String;[F)V

    goto :goto_3

    .line 418
    :cond_c
    const-string v0, "DOMAIN_MAX"

    invoke-virtual {v12, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 419
    invoke-virtual {v12, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseDomainTriple(Ljava/lang/String;[F)V

    .line 421
    .end local v13    # "hash":I
    .end local v14    # "first":C
    :cond_d
    :goto_3
    move/from16 v4, v17

    move-object/from16 v1, v19

    goto/16 :goto_0

    .line 401
    .end local v19    # "reader":Ljava/io/BufferedReader;
    .restart local v1    # "reader":Ljava/io/BufferedReader;
    .restart local v13    # "hash":I
    .restart local v14    # "first":C
    :cond_e
    move-object/from16 v19, v1

    .end local v1    # "reader":Ljava/io/BufferedReader;
    .restart local v19    # "reader":Ljava/io/BufferedReader;
    new-instance v0, Ljava/io/IOException;

    const-string v1, "1D .cube LUTs are not supported. Select a 3D LUT (LUT_3D_SIZE)."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 382
    .end local v19    # "reader":Ljava/io/BufferedReader;
    .restart local v1    # "reader":Ljava/io/BufferedReader;
    :cond_f
    move-object/from16 v19, v1

    move/from16 v17, v4

    .line 383
    .end local v1    # "reader":Ljava/io/BufferedReader;
    .restart local v19    # "reader":Ljava/io/BufferedReader;
    :goto_4
    if-lt v8, v6, :cond_11

    .line 386
    if-nez v11, :cond_10

    .line 387
    mul-int v0, v8, v8

    mul-int/2addr v0, v8

    mul-int/lit8 v0, v0, 0x3

    .line 388
    .end local v7    # "expectedFloats":I
    .local v0, "expectedFloats":I
    new-array v1, v0, [F

    move v7, v0

    move-object v11, v1

    .line 390
    .end local v0    # "expectedFloats":I
    .restart local v7    # "expectedFloats":I
    :cond_10
    invoke-static {v12, v11, v5, v7}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseThreeFloats(Ljava/lang/String;[FII)I

    move-result v5

    .line 391
    move/from16 v4, v17

    move-object/from16 v1, v19

    goto/16 :goto_0

    .line 384
    :cond_11
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cube data encountered before LUT_3D_SIZE."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 423
    .end local v13    # "hash":I
    .end local v14    # "first":C
    .end local v19    # "reader":Ljava/io/BufferedReader;
    .restart local v1    # "reader":Ljava/io/BufferedReader;
    :cond_12
    move-object/from16 v19, v1

    move/from16 v17, v4

    .end local v1    # "reader":Ljava/io/BufferedReader;
    .restart local v19    # "reader":Ljava/io/BufferedReader;
    if-lt v8, v6, :cond_15

    if-eqz v11, :cond_15

    .line 426
    mul-int v0, v8, v8

    mul-int/2addr v0, v8

    mul-int/lit8 v0, v0, 0x3

    .line 427
    .end local v7    # "expectedFloats":I
    .restart local v0    # "expectedFloats":I
    array-length v1, v11

    if-ne v1, v0, :cond_14

    if-ne v5, v0, :cond_14

    .line 431
    if-eqz v2, :cond_13

    move-object v1, v2

    goto :goto_5

    :cond_13
    move-object/from16 v1, p1

    :goto_5
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 432
    .local v7, "finalName":Ljava/lang/String;
    new-instance v6, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    invoke-direct/range {v6 .. v11}, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;-><init>(Ljava/lang/String;I[F[F[F)V

    return-object v6

    .line 428
    .end local v7    # "finalName":Ljava/lang/String;
    :cond_14
    new-instance v1, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Expected "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    div-int/lit8 v6, v0, 0x3

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " RGB entries for size "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ", found "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    div-int/lit8 v6, v5, 0x3

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "."

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 424
    .end local v0    # "expectedFloats":I
    .local v7, "expectedFloats":I
    :cond_15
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
    .locals 5
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 238
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->queryDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 239
    .local v0, "displayName":Ljava/lang/String;
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 240
    .local v1, "cr":Landroid/content/ContentResolver;
    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    .line 241
    .local v2, "is":Ljava/io/InputStream;
    if-eqz v2, :cond_1

    .line 242
    :try_start_0
    invoke-static {v2, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseCubeStream(Ljava/io/InputStream;Ljava/lang/String;)Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 243
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 242
    :cond_0
    return-object v3

    .line 240
    :catchall_0
    move-exception v3

    goto :goto_0

    .line 241
    :cond_1
    :try_start_1
    new-instance v3, Ljava/io/IOException;

    const-string v4, "Cannot open selected file."

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "displayName":Ljava/lang/String;
    .end local v1    # "cr":Landroid/content/ContentResolver;
    .end local v2    # "is":Ljava/io/InputStream;
    .end local p0    # "ctx":Landroid/content/Context;
    .end local p1    # "uri":Landroid/net/Uri;
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 240
    .restart local v0    # "displayName":Ljava/lang/String;
    .restart local v1    # "cr":Landroid/content/ContentResolver;
    .restart local v2    # "is":Ljava/io/InputStream;
    .restart local p0    # "ctx":Landroid/content/Context;
    .restart local p1    # "uri":Landroid/net/Uri;
    :goto_0
    if-eqz v2, :cond_2

    :try_start_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v4

    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v3
.end method

.method private static parseDomainTriple(Ljava/lang/String;[F)V
    .locals 5
    .param p0, "rest"    # Ljava/lang/String;
    .param p1, "dst"    # [F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 459
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\s+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 460
    .local v0, "parts":[Ljava/lang/String;
    array-length v1, v0

    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    return-void

    .line 462
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    aget-object v2, v0, v1

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    aput v2, p1, v1

    .line 463
    const/4 v1, 0x1

    aget-object v2, v0, v1

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    aput v2, p1, v1

    .line 464
    const/4 v1, 0x2

    aget-object v2, v0, v1

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    aput v2, p1, v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 467
    nop

    .line 468
    return-void

    .line 465
    :catch_0
    move-exception v1

    .line 466
    .local v1, "e":Ljava/lang/NumberFormatException;
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid DOMAIN line: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private static parseThreeFloats(Ljava/lang/String;[FII)I
    .locals 8
    .param p0, "line"    # Ljava/lang/String;
    .param p1, "out"    # [F
    .param p2, "cursor"    # I
    .param p3, "limit"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 436
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 437
    .local v0, "len":I
    const/4 v1, 0x0

    .line 438
    .local v1, "idx":I
    const/4 v2, 0x0

    .local v2, "c":I
    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_6

    .line 439
    :goto_1
    const/16 v3, 0x20

    if-ge v1, v0, :cond_0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-gt v4, v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 440
    :cond_0
    if-ge v1, v0, :cond_5

    .line 441
    move v4, v1

    .line 442
    .local v4, "start":I
    :goto_2
    if-ge v1, v0, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-le v5, v3, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 443
    :cond_1
    if-ge p2, p3, :cond_4

    .line 448
    :try_start_0
    invoke-virtual {p0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 451
    .local v3, "val":F
    nop

    .line 452
    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-static {v3}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v5

    if-eqz v5, :cond_3

    :cond_2
    const/4 v3, 0x0

    .line 453
    :cond_3
    add-int/lit8 v5, p2, 0x1

    .end local p2    # "cursor":I
    .local v5, "cursor":I
    aput v3, p1, p2

    .line 438
    .end local v3    # "val":F
    .end local v4    # "start":I
    add-int/lit8 v2, v2, 0x1

    move p2, v5

    goto :goto_0

    .line 449
    .end local v5    # "cursor":I
    .restart local v4    # "start":I
    .restart local p2    # "cursor":I
    :catch_0
    move-exception v3

    .line 450
    .local v3, "e":Ljava/lang/NumberFormatException;
    new-instance v5, Ljava/io/IOException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Invalid float in .cube LUT: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {p0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 444
    .end local v3    # "e":Ljava/lang/NumberFormatException;
    :cond_4
    new-instance v3, Ljava/io/IOException;

    const-string v5, "Too many RGB entries in .cube LUT."

    invoke-direct {v3, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 440
    .end local v4    # "start":I
    :cond_5
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Malformed RGB row: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 455
    .end local v2    # "c":I
    :cond_6
    return p2
.end method

.method private static previewFile(Landroid/content/Context;IJI)Ljava/io/File;
    .locals 4
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "lookId"    # I
    .param p2, "version"    # J
    .param p4, "scene"    # I

    .line 529
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "user_luts/previews/lut_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_v"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_s"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".jpg"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static pushSlotToNativeSafe(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)Z
    .locals 6
    .param p0, "e"    # Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .param p1, "data"    # [F

    .line 686
    :try_start_0
    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    iget v4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v5, p1

    .end local p1    # "data":[F
    .local v5, "data":[F
    :try_start_1
    invoke-static/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeSetUserLut(II[F[FF[F)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return p1

    .line 687
    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_0

    .end local v5    # "data":[F
    .restart local p1    # "data":[F
    :catchall_1
    move-exception v0

    move-object v5, p1

    move-object p1, v0

    .line 688
    .restart local v5    # "data":[F
    .local p1, "ignored":Ljava/lang/Throwable;
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method private static queryDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 7
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;

    .line 482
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

    .end local p1    # "uri":Landroid/net/Uri;
    .local v2, "uri":Landroid/net/Uri;
    :try_start_1
    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 484
    .local p1, "cursor":Landroid/database/Cursor;
    if-eqz p1, :cond_2

    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 485
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 486
    .local v0, "col":I
    if-ltz v0, :cond_2

    .line 487
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 488
    .local v1, "name":Ljava/lang/String;
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v3, :cond_2

    .line 491
    if-eqz p1, :cond_0

    :try_start_3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 488
    :cond_0
    return-object v1

    .line 482
    .end local v0    # "col":I
    .end local v1    # "name":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz p1, :cond_1

    :try_start_4
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "uri":Landroid/net/Uri;
    .end local p0    # "ctx":Landroid/content/Context;
    :cond_1
    :goto_0
    throw v1

    .line 491
    .restart local v2    # "uri":Landroid/net/Uri;
    .restart local p0    # "ctx":Landroid/content/Context;
    :cond_2
    if-eqz p1, :cond_3

    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_1

    .end local p1    # "cursor":Landroid/database/Cursor;
    :catchall_2
    move-exception v0

    goto :goto_1

    .end local v2    # "uri":Landroid/net/Uri;
    .local p1, "uri":Landroid/net/Uri;
    :catchall_3
    move-exception v0

    move-object v2, p1

    .line 492
    .end local p1    # "uri":Landroid/net/Uri;
    .restart local v2    # "uri":Landroid/net/Uri;
    :cond_3
    :goto_1
    invoke-virtual {v2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p1

    .line 493
    .local p1, "last":Ljava/lang/String;
    if-eqz p1, :cond_4

    move-object v0, p1

    goto :goto_2

    :cond_4
    const-string v0, "Custom LUT"

    :goto_2
    return-object v0
.end method

.method private static readBinaryLut(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)[F
    .locals 10
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "entry"    # Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 563
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v0

    .line 564
    .local v0, "inFile":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 565
    :cond_0
    new-instance v1, Ljava/io/DataInputStream;

    new-instance v3, Ljava/io/BufferedInputStream;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const v5, 0x8000

    invoke-direct {v3, v4, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v1, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 567
    .local v1, "dis":Ljava/io/DataInputStream;
    :try_start_0
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 568
    .local v3, "magic":I
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    .line 569
    .local v4, "ver":I
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    .line 570
    .local v5, "size":I
    const v6, 0x544c5533

    if-ne v3, v6, :cond_4

    const/4 v6, 0x1

    if-ne v4, v6, :cond_4

    iget v6, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    if-eq v5, v6, :cond_1

    goto :goto_2

    .line 571
    :cond_1
    const/4 v2, 0x0

    .local v2, "c":I
    :goto_0
    const/4 v6, 0x3

    if-ge v2, v6, :cond_2

    iget-object v6, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readFloat()F

    move-result v7

    aput v7, v6, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 572
    .end local v2    # "c":I
    :cond_2
    const/4 v2, 0x0

    .restart local v2    # "c":I
    :goto_1
    if-ge v2, v6, :cond_3

    iget-object v7, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readFloat()F

    move-result v8

    aput v8, v7, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 573
    .end local v2    # "c":I
    :cond_3
    mul-int v2, v5, v5

    mul-int/2addr v2, v5

    mul-int/2addr v2, v6

    .line 574
    .local v2, "floatCount":I
    mul-int/lit8 v6, v2, 0x4

    new-array v6, v6, [B

    .line 575
    .local v6, "raw":[B
    invoke-virtual {v1, v6}, Ljava/io/DataInputStream;->readFully([B)V

    .line 576
    new-array v7, v2, [F

    .line 577
    .local v7, "floats":[F
    invoke-static {v6}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v8

    sget-object v9, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v8, v9}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v8

    .line 578
    .local v8, "fb":Ljava/nio/FloatBuffer;
    invoke-virtual {v8, v7}, Ljava/nio/FloatBuffer;->get([F)Ljava/nio/FloatBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 579
    nop

    .line 580
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V

    .line 579
    return-object v7

    .line 580
    .end local v2    # "floatCount":I
    .end local v6    # "raw":[B
    .end local v7    # "floats":[F
    .end local v8    # "fb":Ljava/nio/FloatBuffer;
    :cond_4
    :goto_2
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V

    .line 570
    return-object v2

    .line 565
    .end local v3    # "magic":I
    .end local v4    # "ver":I
    .end local v5    # "size":I
    :catchall_0
    move-exception v2

    :try_start_1
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v2
.end method

.method private static readFloatArray(Lorg/json/JSONArray;F)[F
    .locals 5
    .param p0, "a"    # Lorg/json/JSONArray;
    .param p1, "defVal"    # F

    .line 639
    const/4 v0, 0x3

    new-array v1, v0, [F

    const/4 v2, 0x0

    aput p1, v1, v2

    const/4 v2, 0x1

    aput p1, v1, v2

    const/4 v2, 0x2

    aput p1, v1, v2

    .line 640
    .local v1, "r":[F
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lt v2, v0, :cond_0

    .line 641
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_0

    float-to-double v3, p1

    invoke-virtual {p0, v2, v3, v4}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v3

    double-to-float v3, v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 643
    .end local v2    # "i":I
    :cond_0
    return-object v1
.end method

.method public static declared-synchronized renameEntry(Landroid/content/Context;ILjava/lang/String;)V
    .locals 5
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "lookId"    # I
    .param p2, "newName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 326
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 327
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1

    .line 328
    .local v1, "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    if-eqz v1, :cond_3

    if-nez p2, :cond_0

    goto :goto_0

    .line 329
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 330
    .local v2, "trimmed":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1

    monitor-exit v0

    return-void

    .line 331
    :cond_1
    :try_start_1
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x1c

    if-le v3, v4, :cond_2

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    move-object v2, v3

    .line 332
    :cond_2
    iget-object v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    .line 333
    .local v3, "previousName":Ljava/lang/String;
    iput-object v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 335
    :try_start_2
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 339
    nop

    .line 340
    const/4 v4, 0x1

    :try_start_3
    sput-boolean v4, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 341
    monitor-exit v0

    return-void

    .line 336
    :catch_0
    move-exception v4

    .line 337
    .local v4, "ex":Ljava/io/IOException;
    :try_start_4
    iput-object v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    .line 338
    throw v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 328
    .end local v2    # "trimmed":Ljava/lang/String;
    .end local v3    # "previousName":Ljava/lang/String;
    .end local v4    # "ex":Ljava/io/IOException;
    :cond_3
    :goto_0
    monitor-exit v0

    return-void

    .line 325
    .end local v1    # "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .end local p0    # "ctx":Landroid/content/Context;
    .end local p1    # "lookId":I
    .end local p2    # "newName":Ljava/lang/String;
    :catchall_0
    move-exception p0

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0
.end method

.method public static declared-synchronized requestSampleThumbnail(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Ljava/util/function/Consumer;)V
    .locals 7
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "entry"    # Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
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

    .local p2, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/graphics/Bitmap;>;"
    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 754
    :try_start_0
    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget-wide v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    const/4 v4, 0x0

    invoke-static {p0, v1, v2, v3, v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->previewFile(Landroid/content/Context;IJI)Ljava/io/File;

    move-result-object v1

    .line 755
    .local v1, "f":Ljava/io/File;
    iget v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v2

    .line 756
    .local v2, "current":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    if-eqz v2, :cond_2

    iget-wide v3, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    iget-wide v5, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_0

    goto :goto_0

    .line 757
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    if-eqz v3, :cond_1

    .line 758
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    invoke-static {v3, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 760
    :cond_1
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->PREVIEW_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda0;

    invoke-direct {v4, p2, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Consumer;Ljava/io/File;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 761
    monitor-exit v0

    return-void

    .line 756
    :cond_2
    :goto_0
    monitor-exit v0

    return-void

    .line 753
    .end local v1    # "f":Ljava/io/File;
    .end local v2    # "current":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .end local p0    # "ctx":Landroid/content/Context;
    .end local p1    # "entry":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .end local p2    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/graphics/Bitmap;>;"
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

    .line 166
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    return-object v0

    .line 168
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 169
    .local v1, "at":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 170
    .local v2, "app":Ljava/lang/Object;
    instance-of v3, v2, Landroid/content/Context;

    if-eqz v3, :cond_1

    .line 171
    move-object v3, v2

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    sput-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 172
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 170
    .end local v1    # "at":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "app":Ljava/lang/Object;
    :cond_1
    goto :goto_0

    .line 174
    :catchall_0
    move-exception v1

    :goto_0
    nop

    .line 175
    return-object v0
.end method

.method public static safeLookMapGet(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "originalKey"    # Ljava/lang/Object;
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

    .line 878
    .local p0, "map":Ljava/util/Map;, "Ljava/util/Map<**>;"
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 879
    return-object v0

    .line 881
    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 882
    .local v1, "existing":Ljava/lang/Object;
    if-eqz v1, :cond_1

    .line 883
    return-object v1

    .line 885
    :cond_1
    if-nez p1, :cond_2

    .line 886
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 888
    :cond_2
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    monitor-enter v2

    .line 889
    :try_start_0
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    invoke-virtual {v3, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/IdentityHashMap;

    .line 890
    .local v3, "inner":Ljava/util/IdentityHashMap;, "Ljava/util/IdentityHashMap<Ljava/lang/Object;Ljava/lang/Object;>;"
    if-eqz v3, :cond_3

    .line 891
    invoke-virtual {v3, p1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 892
    .local v4, "cached":Ljava/lang/Object;
    if-eqz v4, :cond_3

    .line 893
    monitor-exit v2

    return-object v4

    .line 896
    .end local v4    # "cached":Ljava/lang/Object;
    :cond_3
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 897
    .local v4, "orig":Ljava/lang/Object;
    if-nez v4, :cond_4

    .line 898
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-object v0

    .line 900
    :cond_4
    move-object v0, v4

    .line 902
    .local v0, "fresh":Ljava/lang/Object;
    :try_start_1
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "c"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 903
    .local v5, "field":Ljava/lang/reflect/Field;
    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 904
    .local v6, "payload":Ljava/lang/Object;
    instance-of v7, v6, [F

    const/4 v8, 0x0

    if-eqz v7, :cond_6

    .line 905
    move-object v7, v6

    check-cast v7, [F

    invoke-virtual {v7}, [F->clone()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [F

    .line 906
    .local v7, "arr":[F
    array-length v9, v7

    const/4 v10, 0x2

    if-ne v9, v10, :cond_5

    .line 907
    const/high16 v9, 0x3f800000    # 1.0f

    aput v9, v7, v8

    .line 909
    :cond_5
    move-object v6, v7

    .line 911
    .end local v7    # "arr":[F
    :cond_6
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const/4 v9, 0x1

    new-array v9, v9, [Ljava/lang/Class;

    const-class v10, Ljava/lang/Object;

    aput-object v10, v9, v8

    invoke-virtual {v7, v9}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v7

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v0, v7

    .line 913
    .end local v5    # "field":Ljava/lang/reflect/Field;
    .end local v6    # "payload":Ljava/lang/Object;
    goto :goto_0

    .line 912
    :catchall_0
    move-exception v5

    .line 914
    :goto_0
    if-nez v3, :cond_7

    .line 915
    :try_start_2
    new-instance v5, Ljava/util/IdentityHashMap;

    invoke-direct {v5}, Ljava/util/IdentityHashMap;-><init>()V

    move-object v3, v5

    .line 916
    sget-object v5, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    invoke-virtual {v5, p0, v3}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 918
    :cond_7
    invoke-virtual {v3, p1, v0}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 919
    monitor-exit v2

    return-object v0

    .line 920
    .end local v0    # "fresh":Ljava/lang/Object;
    .end local v3    # "inner":Ljava/util/IdentityHashMap;, "Ljava/util/IdentityHashMap<Ljava/lang/Object;Ljava/lang/Object;>;"
    .end local v4    # "orig":Ljava/lang/Object;
    :catchall_1
    move-exception v0

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method private static saveMetadataLocked(Landroid/content/Context;)V
    .locals 8
    .param p0, "ctx"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 612
    const-string v0, "Could not save custom looks."

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 614
    .local v1, "arr":Lorg/json/JSONArray;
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

    .line 615
    .local v3, "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 616
    .local v4, "o":Lorg/json/JSONObject;
    const-string v5, "id"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 617
    const-string v5, "name"

    iget-object v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 618
    const-string v5, "size"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 619
    const-string v5, "intensity"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 620
    const-string v5, "version"

    iget-wide v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 621
    const-string v5, "accent"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 622
    const-string v5, "domMin"

    iget-object v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->toJsonArray([F)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 623
    const-string v5, "domMax"

    iget-object v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->toJsonArray([F)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 624
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 625
    nop

    .end local v3    # "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .end local v4    # "o":Lorg/json/JSONObject;
    goto :goto_0

    .line 628
    :cond_0
    nop

    .line 629
    const-string v2, "tomte_user_luts"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 630
    .local v2, "prefs":Landroid/content/SharedPreferences;
    const/4 v3, 0x0

    const-string v4, "luts_json"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 631
    .local v3, "previous":Ljava/lang/String;
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v4, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 636
    return-void

    .line 633
    :cond_1
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 634
    new-instance v4, Ljava/io/IOException;

    invoke-direct {v4, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 626
    .end local v2    # "prefs":Landroid/content/SharedPreferences;
    .end local v3    # "previous":Ljava/lang/String;
    :catch_0
    move-exception v2

    .line 627
    .local v2, "ex":Lorg/json/JSONException;
    new-instance v3, Ljava/io/IOException;

    invoke-direct {v3, v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method private static syncAllToNativeLocked(Landroid/content/Context;)V
    .locals 6
    .param p0, "ctx"    # Landroid/content/Context;

    .line 657
    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    if-eqz v0, :cond_0

    return-void

    .line 658
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 661
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 662
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_0

    .line 663
    :goto_1
    const/4 v1, 0x0

    :try_start_1
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 664
    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 680
    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 665
    return-void

    .line 667
    :cond_1
    const/4 v0, 0x1

    .line 668
    .local v0, "allOk":Z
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

    .line 670
    .local v3, "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    :try_start_3
    invoke-static {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->readBinaryLut(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)[F

    move-result-object v4

    .line 671
    .local v4, "data":[F
    if-eqz v4, :cond_2

    invoke-static {v3, v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->pushSlotToNativeSafe(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)Z

    move-result v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-nez v5, :cond_2

    .line 672
    const/4 v0, 0x0

    .line 676
    .end local v4    # "data":[F
    :cond_2
    goto :goto_3

    .line 674
    :catchall_1
    move-exception v4

    .line 675
    .local v4, "ignored":Ljava/lang/Throwable;
    const/4 v0, 0x0

    .line 677
    .end local v3    # "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .end local v4    # "ignored":Ljava/lang/Throwable;
    :goto_3
    goto :goto_2

    .line 678
    :cond_3
    :try_start_4
    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 680
    .end local v0    # "allOk":Z
    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 681
    nop

    .line 682
    return-void

    .line 680
    :catchall_2
    move-exception v0

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 681
    throw v0
.end method

.method public static syncIfContextAvailable()V
    .locals 1

    .line 158
    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 159
    :cond_0
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 160
    .local v0, "ctx":Landroid/content/Context;
    if-eqz v0, :cond_1

    .line 161
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 163
    :cond_1
    return-void

    .line 158
    .end local v0    # "ctx":Landroid/content/Context;
    :cond_2
    :goto_0
    return-void
.end method

.method private static toJsonArray([F)Lorg/json/JSONArray;
    .locals 6
    .param p0, "values"    # [F

    .line 647
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 648
    .local v0, "a":Lorg/json/JSONArray;
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget v3, p0, v2

    .line 650
    .local v3, "v":F
    float-to-double v4, v3

    :try_start_0
    invoke-virtual {v0, v4, v5}, Lorg/json/JSONArray;->put(D)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 651
    :goto_1
    goto :goto_2

    :catchall_0
    move-exception v4

    goto :goto_1

    .line 648
    .end local v3    # "v":F
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 653
    :cond_0
    return-object v0
.end method

.method private static tryFetchBytes(Ljava/lang/String;)[B
    .locals 7
    .param p0, "urlStr"    # Ljava/lang/String;

    .line 795
    const/4 v0, 0x0

    .line 797
    .local v0, "conn":Ljava/net/HttpURLConnection;
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 798
    .local v1, "url":Ljava/net/URL;
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    move-object v0, v2

    .line 799
    const/16 v2, 0x9c4

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 800
    const/16 v2, 0xdac

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 801
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 802
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_4

    .line 803
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 804
    .local v2, "is":Ljava/io/InputStream;
    :try_start_1
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 805
    .local v3, "baos":Ljava/io/ByteArrayOutputStream;
    const/16 v4, 0x2000

    :try_start_2
    new-array v4, v4, [B

    .line 807
    .local v4, "buf":[B
    :goto_0
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    move v6, v5

    .local v6, "n":I
    if-lez v5, :cond_0

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 808
    :cond_0
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 809
    :try_start_3
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v2, :cond_1

    :try_start_4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 813
    :cond_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 808
    :cond_2
    return-object v5

    .line 803
    .end local v4    # "buf":[B
    .end local v6    # "n":I
    :catchall_0
    move-exception v4

    :try_start_5
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v5

    :try_start_6
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "conn":Ljava/net/HttpURLConnection;
    .end local v1    # "url":Ljava/net/URL;
    .end local v2    # "is":Ljava/io/InputStream;
    .end local p0    # "urlStr":Ljava/lang/String;
    :goto_1
    throw v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .end local v3    # "baos":Ljava/io/ByteArrayOutputStream;
    .restart local v0    # "conn":Ljava/net/HttpURLConnection;
    .restart local v1    # "url":Ljava/net/URL;
    .restart local v2    # "is":Ljava/io/InputStream;
    .restart local p0    # "urlStr":Ljava/lang/String;
    :catchall_2
    move-exception v3

    if-eqz v2, :cond_3

    :try_start_7
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v4

    :try_start_8
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "conn":Ljava/net/HttpURLConnection;
    .end local p0    # "urlStr":Ljava/lang/String;
    :cond_3
    :goto_2
    throw v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 813
    .end local v1    # "url":Ljava/net/URL;
    .end local v2    # "is":Ljava/io/InputStream;
    .restart local v0    # "conn":Ljava/net/HttpURLConnection;
    .restart local p0    # "urlStr":Ljava/lang/String;
    :cond_4
    if-eqz v0, :cond_5

    :goto_3
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_4

    .line 811
    :catchall_4
    move-exception v1

    .line 813
    if-eqz v0, :cond_5

    goto :goto_3

    .line 815
    :cond_5
    :goto_4
    const/4 v1, 0x0

    return-object v1
.end method

.method public static declared-synchronized updateIntensity(Landroid/content/Context;IFZ)V
    .locals 8
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "lookId"    # I
    .param p2, "intensity"    # F
    .param p3, "rebuildPreviews"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 300
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 301
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1

    .line 302
    .local v1, "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    if-eqz v1, :cond_3

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_2

    .line 303
    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 304
    .local v2, "clamped":F
    iget v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 305
    .local v3, "previousIntensity":F
    iget-wide v4, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 306
    .local v4, "previousVersion":J
    iput v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 307
    if-eqz p3, :cond_1

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nextPreviewVersionLocked()J

    move-result-wide v6

    iput-wide v6, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 309
    :cond_1
    :try_start_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 314
    nop

    .line 316
    :try_start_2
    invoke-static {p1, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeSetUserLutIntensity(IF)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 317
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v6

    goto :goto_0

    .line 318
    :goto_1
    if-eqz p3, :cond_2

    .line 319
    :try_start_3
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->deletePreviewsForId(Landroid/content/Context;I)V

    .line 320
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 321
    const/4 v6, 0x1

    sput-boolean v6, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 323
    :cond_2
    monitor-exit v0

    return-void

    .line 310
    :catch_0
    move-exception v6

    .line 311
    .local v6, "ex":Ljava/io/IOException;
    :try_start_4
    iput v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 312
    iput-wide v4, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 313
    throw v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 302
    .end local v2    # "clamped":F
    .end local v3    # "previousIntensity":F
    .end local v4    # "previousVersion":J
    .end local v6    # "ex":Ljava/io/IOException;
    :cond_3
    :goto_2
    monitor-exit v0

    return-void

    .line 299
    .end local v1    # "e":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .end local p0    # "ctx":Landroid/content/Context;
    .end local p1    # "lookId":I
    .end local p2    # "intensity":F
    .end local p3    # "rebuildPreviews":Z
    :catchall_1
    move-exception p0

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p0
.end method

.method private static writeBinaryLut(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)V
    .locals 8
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "entry"    # Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .param p2, "rgb"    # [F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 547
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v0

    .line 548
    .local v0, "outFile":Ljava/io/File;
    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    iget v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    mul-int/2addr v1, v2

    iget v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    mul-int/2addr v1, v2

    const/4 v2, 0x3

    mul-int/2addr v1, v2

    .line 549
    .local v1, "floatCount":I
    mul-int/lit8 v3, v1, 0x4

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 550
    .local v3, "buf":Ljava/nio/ByteBuffer;
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, p2, v5, v1}, Ljava/nio/FloatBuffer;->put([FII)Ljava/nio/FloatBuffer;

    .line 551
    new-instance v4, Ljava/io/DataOutputStream;

    new-instance v5, Ljava/io/BufferedOutputStream;

    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const v7, 0x8000

    invoke-direct {v5, v6, v7}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    invoke-direct {v4, v5}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 553
    .local v4, "dos":Ljava/io/DataOutputStream;
    const v5, 0x544c5533

    :try_start_0
    invoke-virtual {v4, v5}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 554
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 555
    iget v5, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    invoke-virtual {v4, v5}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 556
    const/4 v5, 0x0

    .local v5, "c":I
    :goto_0
    if-ge v5, v2, :cond_0

    iget-object v6, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    aget v6, v6, v5

    invoke-virtual {v4, v6}, Ljava/io/DataOutputStream;->writeFloat(F)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 557
    .end local v5    # "c":I
    :cond_0
    const/4 v5, 0x0

    .restart local v5    # "c":I
    :goto_1
    if-ge v5, v2, :cond_1

    iget-object v6, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    aget v6, v6, v5

    invoke-virtual {v4, v6}, Ljava/io/DataOutputStream;->writeFloat(F)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 558
    .end local v5    # "c":I
    :cond_1
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/io/DataOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 559
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->close()V

    .line 560
    .end local v4    # "dos":Ljava/io/DataOutputStream;
    return-void

    .line 551
    .restart local v4    # "dos":Ljava/io/DataOutputStream;
    :catchall_0
    move-exception v2

    :try_start_1
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v5

    invoke-virtual {v2, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v2
.end method
