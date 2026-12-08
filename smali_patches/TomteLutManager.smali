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
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->SLIDER_SAVE_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    .line 72
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    .line 73
    const/4 v0, 0x6

    new-array v0, v0, [Z

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sBaseDownloadAttempted:[Z

    .line 74
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyLiveIntensityLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V
    .locals 0

    .line 381
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveIntensity(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 383
    :try_start_0
    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeSetUserLutIntensity(IF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 384
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 385
    return-void
.end method

.method private static applyLivePolishLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 3

    .line 498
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

    .line 499
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 500
    return-void
.end method

.method private static binFile(Landroid/content/Context;I)Ljava/io/File;
    .locals 3

    .line 768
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

    .line 1135
    const v0, 0x2415c

    new-array v2, v0, [I

    .line 1136
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v3, 0x1c4

    const/16 v4, 0x147

    if-ge v1, v3, :cond_2

    .line 1137
    int-to-float v3, v1

    const v5, 0x43e18000    # 451.0f

    div-float/2addr v3, v5

    .line 1138
    move v5, v0

    :goto_1
    if-ge v5, v4, :cond_1

    .line 1139
    int-to-float v6, v5

    const/high16 v7, 0x43a30000    # 326.0f

    div-float/2addr v6, v7

    .line 1141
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

    .line 1174
    const v7, 0x3f666666    # 0.9f

    sub-float v20, v20, v3

    mul-float v20, v20, v7

    const v7, 0x3d4ccccd    # 0.05f

    add-float v7, v20, v7

    .line 1175
    const/high16 v9, 0x3f000000    # 0.5f

    sub-float/2addr v6, v9

    mul-float/2addr v6, v8

    add-float v8, v7, v6

    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v8

    .line 1176
    nop

    .line 1177
    sub-float v6, v7, v6

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v20

    move v6, v7

    move v7, v8

    goto/16 :goto_2

    .line 1169
    :pswitch_0
    const v6, 0x3f2e147b    # 0.68f

    mul-float v7, v3, v3

    mul-float/2addr v7, v6

    add-float/2addr v7, v12

    .line 1170
    const v6, 0x3ee147ae    # 0.44f

    mul-float/2addr v6, v3

    add-float/2addr v6, v9

    .line 1171
    sub-float v20, v20, v3

    mul-float v20, v20, v19

    const v8, 0x3f1eb852    # 0.62f

    add-float v20, v20, v8

    .line 1172
    goto/16 :goto_2

    .line 1164
    :pswitch_1
    sub-float v20, v20, v3

    mul-float v10, v10, v20

    add-float v7, v10, v15

    .line 1165
    mul-float v9, v9, v20

    mul-float v8, v6, v18

    add-float/2addr v8, v13

    mul-float/2addr v9, v8

    add-float v8, v9, v14

    .line 1166
    mul-float v20, v20, v18

    mul-float v20, v20, v6

    const v6, 0x3e4ccccd    # 0.2f

    add-float v20, v20, v6

    .line 1167
    move v6, v8

    goto :goto_2

    .line 1159
    :pswitch_2
    const v7, 0x3f0ccccd    # 0.55f

    mul-float/2addr v7, v3

    sub-float/2addr v11, v7

    mul-float v6, v6, v16

    add-float/2addr v6, v11

    .line 1160
    sub-float v8, v3, v15

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    sub-float v20, v20, v8

    mul-float v20, v20, v17

    add-float v8, v20, v19

    .line 1161
    add-float v20, v7, v17

    .line 1162
    move v7, v6

    move v6, v8

    goto :goto_2

    .line 1148
    :pswitch_3
    const v7, 0x3f051eb8    # 0.52f

    cmpg-float v7, v3, v7

    const v9, 0x3e3851ec    # 0.18f

    if-gez v7, :cond_0

    .line 1149
    mul-float/2addr v15, v3

    add-float v7, v15, v9

    .line 1150
    const v6, 0x3ea3d70a    # 0.32f

    mul-float/2addr v6, v3

    add-float/2addr v6, v10

    .line 1151
    const v8, 0x3f6147ae    # 0.88f

    mul-float v16, v16, v3

    sub-float v20, v8, v16

    goto :goto_2

    .line 1153
    :cond_0
    mul-float v7, v6, v14

    add-float/2addr v7, v9

    .line 1154
    sub-float v20, v20, v3

    mul-float v20, v20, v14

    const v9, 0x3eeb851f    # 0.46f

    add-float v9, v20, v9

    .line 1155
    const v10, 0x3e23d70a    # 0.16f

    mul-float/2addr v6, v8

    add-float v20, v6, v10

    .line 1157
    move v6, v9

    goto :goto_2

    .line 1143
    :pswitch_4
    mul-float/2addr v13, v3

    sub-float v7, v20, v13

    const v8, 0x3f266666    # 0.65f

    mul-float/2addr v7, v8

    add-float v7, v7, v19

    mul-float/2addr v12, v6

    add-float/2addr v7, v12

    .line 1144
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

    .line 1145
    mul-float v17, v17, v3

    add-float v17, v17, v18

    mul-float v20, v20, v16

    add-float v20, v17, v20

    .line 1146
    nop

    .line 1180
    :goto_2
    invoke-static {v7}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v7

    const/high16 v8, 0x437f0000    # 255.0f

    mul-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v7}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v7

    .line 1181
    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v6

    mul-float/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v6

    .line 1182
    invoke-static/range {v20 .. v20}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01(F)F

    move-result v9

    mul-float/2addr v9, v8

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v8

    .line 1183
    mul-int/lit16 v9, v1, 0x147

    add-int/2addr v9, v5

    shl-int/lit8 v7, v7, 0x10

    const/high16 v10, -0x1000000

    or-int/2addr v7, v10

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v6, v7

    or-int/2addr v6, v8

    aput v6, v2, v9

    .line 1138
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    .line 1136
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 1186
    :cond_2
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v3, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1187
    const/16 v7, 0x147

    const/16 v8, 0x1c4

    const/4 v3, 0x0

    const/16 v4, 0x147

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1188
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

    .line 1261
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

    .line 561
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

    .line 751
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

    .line 357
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

    .line 565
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

    .line 714
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 715
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".cube"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 716
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x5

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 718
    :cond_1
    const/16 v0, 0x5f

    const/16 v2, 0x20

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 719
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "Custom LUT"

    .line 720
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x1c

    if-le v0, v2, :cond_3

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 721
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

    .line 295
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 296
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v2, 0x14

    if-ge v0, v2, :cond_9

    .line 299
    nop

    .line 300
    const/16 v0, 0x64

    :goto_0
    const/16 v2, 0x78

    if-ge v0, v2, :cond_1

    .line 301
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v2

    if-nez v2, :cond_0

    .line 302
    nop

    .line 303
    move v3, v0

    goto :goto_1

    .line 300
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    move v3, v0

    .line 306
    :goto_1
    if-ltz v3, :cond_8

    .line 310
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    :cond_2
    const-string p2, ""

    .line 311
    :goto_2
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 312
    iget-object p2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->title:Ljava/lang/String;

    if-eqz p2, :cond_3

    iget-object p2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->title:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_3

    :cond_3
    const-string p2, "Custom LUT"

    .line 314
    :cond_4
    :goto_3
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p2, "Custom LUT"

    .line 315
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

    .line 317
    iget-object p2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->rgbData:[F

    .line 318
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->size:I

    invoke-static {v0, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->computeAccentColor(I[F)I

    move-result v11

    .line 319
    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v5, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->size:I

    iget-object v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->domainMin:[F

    .line 321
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

    .line 323
    nop

    .line 325
    :try_start_1
    invoke-static {p0, v2, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->writeBinaryLut(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)V

    .line 326
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 327
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 328
    nop

    .line 330
    nop

    .line 335
    :try_start_2
    invoke-static {v2, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->pushSlotToNativeSafe(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)Z

    move-result p1

    if-nez p1, :cond_7

    sput-boolean v12, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z

    .line 336
    :cond_7
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 337
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 338
    monitor-exit v1

    return-object v2

    .line 330
    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 331
    :try_start_3
    sget-object p2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {p2, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 332
    invoke-static {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 334
    throw p1

    .line 307
    :cond_8
    new-instance p0, Ljava/io/IOException;

    const-string p1, "No free custom LUT slots remaining."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 297
    :cond_9
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Maximum of 20 user 3D LUTs reached."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 294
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

    .line 740
    add-int/lit8 v0, p0, -0x1

    int-to-float v1, v0

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 741
    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 742
    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 743
    mul-int/2addr v0, p0

    add-int/2addr v0, v3

    mul-int/2addr v0, p0

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x3

    .line 744
    aget p0, p1, v0

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result p0

    .line 745
    add-int/lit8 v2, v0, 0x1

    aget v2, p1, v2

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result v2

    .line 746
    add-int/lit8 v0, v0, 0x2

    aget p1, p1, v0

    mul-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampByte(I)I

    move-result p1

    .line 747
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

    .line 175
    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 176
    const/4 v1, 0x0

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 177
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

    .line 587
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 588
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 589
    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 590
    :cond_0
    :try_start_1
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 591
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 593
    :try_start_2
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 597
    nop

    .line 598
    :try_start_3
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v1

    .line 599
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 600
    :cond_1
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->deletePreviewsForId(Landroid/content/Context;I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 602
    :try_start_4
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeClearUserLut(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 603
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 604
    :goto_1
    const/4 p0, 0x1

    :try_start_5
    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 605
    monitor-exit v0

    return-void

    .line 594
    :catch_0
    move-exception p0

    .line 595
    :try_start_6
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {p1, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 596
    throw p0

    .line 586
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw p0
.end method

.method private static deletePreviewsForId(Landroid/content/Context;I)V
    .locals 4

    .line 776
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "user_luts/previews"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 777
    if-nez p0, :cond_0

    return-void

    .line 778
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

    .line 779
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 780
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 779
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 782
    :cond_2
    return-void
.end method

.method private static enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 9

    .line 967
    if-nez p0, :cond_0

    return-void

    .line 968
    :cond_0
    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    .line 969
    iget-wide v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 970
    iget v5, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 971
    iget v6, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    .line 972
    iget v7, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    .line 973
    iget v8, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    .line 974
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

    .line 975
    :cond_1
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {p1, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 976
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->PREVIEW_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;

    move-object v4, p0

    invoke-direct/range {v0 .. v8}, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;-><init>(IJLandroid/content/Context;FFFF)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 992
    return-void
.end method

.method private static ensureBootstrapped()V
    .locals 2

    .line 225
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->resolveAppContext()Landroid/content/Context;

    move-result-object v0

    .line 226
    if-eqz v0, :cond_0

    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sInitialized:Z

    if-nez v1, :cond_0

    .line 227
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 229
    :cond_0
    return-void
.end method

.method public static declared-synchronized ensureInitialized(Landroid/content/Context;)V
    .locals 2

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 185
    if-eqz p0, :cond_0

    .line 186
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 187
    if-eqz p0, :cond_0

    .line 188
    sput-object p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 191
    :cond_0
    sget-object p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 192
    if-nez p0, :cond_1

    monitor-exit v0

    return-void

    .line 193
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

    .line 194
    :cond_2
    :try_start_2
    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sInitialized:Z

    if-nez v1, :cond_3

    .line 195
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->loadMetadataLocked(Landroid/content/Context;)V

    .line 196
    const/4 v1, 0x1

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sInitialized:Z

    .line 198
    :cond_3
    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    if-nez v1, :cond_4

    .line 199
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->syncAllToNativeLocked(Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 201
    :cond_4
    monitor-exit v0

    return-void

    .line 184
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

    .line 755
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

    .line 756
    iget v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    if-ne v2, p0, :cond_0

    return-object v1

    .line 757
    :cond_0
    goto :goto_0

    .line 758
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static formatIntensityLevel(F)Ljava/lang/String;
    .locals 0

    .line 353
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampIntensityStep(F)I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static generatePreview(Landroid/content/Context;IJFFFFILjava/io/File;)V
    .locals 18

    .line 1030
    move-object/from16 v0, p0

    move/from16 v1, p8

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->loadBaseSampleBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1031
    if-nez v1, :cond_0

    return-void

    .line 1032
    :cond_0
    nop

    .line 1033
    nop

    .line 1035
    const/4 v9, 0x0

    :try_start_0
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    .line 1036
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    .line 1037
    mul-int v10, v12, v8

    new-array v11, v10, [I

    .line 1038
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

    .line 1041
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

    .line 1044
    move/from16 v3, p1

    goto :goto_0

    .line 1042
    :catchall_0
    move-exception v0

    move v8, v13

    .line 1043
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

    .line 1045
    :goto_0
    if-nez v0, :cond_1

    .line 1061
    nop

    .line 1062
    nop

    .line 1063
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1045
    return-void

    .line 1046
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

    .line 1047
    const/4 v14, 0x0

    const/4 v15, 0x0

    move v13, v12

    const/4 v12, 0x0

    move/from16 v16, v13

    move/from16 v17, v8

    :try_start_4
    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1048
    invoke-virtual/range {p9 .. p9}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 1049
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1050
    const-string v2, "preview-"

    const-string v4, ".jpg"

    invoke-static {v2, v4, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v9

    .line 1051
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 1052
    :try_start_5
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x58

    invoke-virtual {v10, v0, v4, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-nez v0, :cond_4

    .line 1053
    :try_start_6
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 1061
    if-eqz v9, :cond_2

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 1062
    :cond_2
    if-eqz v10, :cond_3

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 1063
    :cond_3
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1052
    return-void

    .line 1053
    :cond_4
    :try_start_7
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 1054
    const-class v2, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v2
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 1055
    :try_start_8
    invoke-static/range {p1 .. p3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isCurrentPreviewVersionLocked(IJ)Z

    move-result v0

    if-eqz v0, :cond_5

    move-object/from16 v3, p9

    invoke-virtual {v9, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1056
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 1058
    :cond_5
    monitor-exit v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 1061
    if-eqz v9, :cond_6

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 1062
    :cond_6
    if-eqz v10, :cond_a

    goto :goto_4

    .line 1058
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

    .line 1051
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

    .line 1061
    :catchall_4
    move-exception v0

    goto :goto_2

    .line 1059
    :catch_0
    move-exception v0

    goto :goto_3

    .line 1061
    :catchall_5
    move-exception v0

    move-object v10, v9

    :goto_2
    if-eqz v9, :cond_7

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 1062
    :cond_7
    if-eqz v10, :cond_8

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 1063
    :cond_8
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1064
    throw v0

    .line 1059
    :catch_1
    move-exception v0

    move-object v10, v9

    .line 1061
    :goto_3
    if-eqz v9, :cond_9

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 1062
    :cond_9
    if-eqz v10, :cond_a

    :goto_4
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 1063
    :cond_a
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1064
    nop

    .line 1065
    return-void
.end method

.method public static declared-synchronized getAccentColor(I)I
    .locals 1

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 264
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 265
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 266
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

    .line 263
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

    .line 232
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 233
    new-instance v0, Ljava/util/ArrayList;

    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 234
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

    .line 235
    new-instance v4, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v5, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget-object v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    iget v7, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    iget v8, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    iget-object v9, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    .line 236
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

    .line 237
    invoke-virtual {v4, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->copyTuningFrom(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 238
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 239
    goto :goto_0

    .line 240
    :cond_0
    monitor-exit v1

    return-object v0

    .line 231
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

    .line 244
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 245
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 246
    const/4 v2, 0x0

    :goto_0
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 247
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v3, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    aput v3, v1, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 246
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 249
    :cond_0
    monitor-exit v0

    return-object v1

    .line 243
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

    .line 347
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 348
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 349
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

    .line 346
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

    .line 258
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 259
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 260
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

    .line 257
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

    .line 388
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 389
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 390
    if-nez p0, :cond_0

    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 391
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

    .line 392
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

    .line 387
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

    .line 503
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isUserLutId(I)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-nez v1, :cond_0

    monitor-exit v0

    return-object v2

    .line 504
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 505
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 506
    if-nez p0, :cond_1

    monitor-exit v0

    return-object v2

    .line 507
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

    .line 502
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

    .line 270
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 271
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 272
    if-ltz p1, :cond_0

    const/4 v2, 0x6

    if-lt p1, v2, :cond_1

    :cond_0
    const/4 p1, 0x0

    .line 273
    :cond_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 274
    if-eqz v1, :cond_3

    if-eqz p0, :cond_3

    .line 275
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget-wide v3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    invoke-static {v1, v2, v3, v4, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->previewFile(Landroid/content/Context;IJI)Ljava/io/File;

    move-result-object v2

    .line 276
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 277
    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 279
    :cond_2
    :try_start_1
    invoke-static {v1, p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 281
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

    .line 269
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

    .line 253
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 254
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

    .line 252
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

    .line 342
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseCubeUri(Landroid/content/Context;Landroid/net/Uri;)Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    move-result-object p1

    .line 343
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->commitParsedCube(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;Ljava/lang/String;)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    return-object p0
.end method

.method private static isCurrentPreviewVersionLocked(IJ)Z
    .locals 2

    .line 995
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0

    .line 996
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

    .line 171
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

    .line 978
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->syncIfContextAvailable()V

    .line 979
    const/4 v0, 0x0

    move v9, v0

    :goto_0
    const/4 v0, 0x6

    if-ge v9, v0, :cond_2

    .line 980
    const-class v1, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 981
    :try_start_1
    invoke-static/range {p0 .. p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isCurrentPreviewVersionLocked(IJ)Z

    move-result v0

    if-nez v0, :cond_0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 987
    const-class p3, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter p3

    .line 988
    :try_start_2
    sget-object p4, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p4, p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 989
    monitor-exit p3

    .line 981
    return-void

    .line 989
    :catchall_0
    move-exception v0

    move-object p0, v0

    monitor-exit p3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    .line 982
    :cond_0
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 983
    :try_start_4
    invoke-static {p3, p0, p1, p2, v9}, Lcom/google/android/patch/cameralooks/TomteLutManager;->previewFile(Landroid/content/Context;IJI)Ljava/io/File;

    move-result-object v10

    .line 984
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

    .line 979
    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 982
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

    .line 987
    :cond_2
    const-class p3, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter p3

    .line 988
    :try_start_7
    sget-object p4, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p4, p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 989
    monitor-exit p3

    .line 990
    nop

    .line 991
    return-void

    .line 989
    :catchall_2
    move-exception v0

    move-object p0, v0

    monitor-exit p3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    throw p0

    .line 987
    :catchall_3
    move-exception v0

    move-object p3, v0

    const-class p4, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter p4

    .line 988
    :try_start_8
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sPendingPreviews:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 989
    monitor-exit p4
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 990
    throw p3

    .line 989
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

    .line 1074
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$savePresetSlidersAsync$0(ILandroid/content/Context;)V
    .locals 2

    .line 548
    const-wide/16 v0, 0x118

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 549
    :goto_0
    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    .line 550
    :goto_1
    sget v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSliderSaveGen:I

    if-eq v0, p0, :cond_0

    return-void

    .line 551
    :cond_0
    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 552
    :try_start_1
    sget v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSliderSaveGen:I

    if-eq v1, p0, :cond_1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    .line 554
    :cond_1
    :try_start_2
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 555
    :goto_2
    goto :goto_3

    :catch_1
    move-exception p0

    goto :goto_2

    .line 556
    :goto_3
    :try_start_3
    monitor-exit v0

    .line 557
    return-void

    .line 556
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method private static loadBaseSampleBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 6

    .line 1078
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "user_luts/base"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1079
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1080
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

    .line 1081
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x400

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    .line 1082
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1083
    if-eqz v0, :cond_1

    return-object v0

    .line 1087
    :cond_1
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sBaseDownloadAttempted:[Z

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_2

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->buildSyntheticSampleBitmap(I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 1088
    :cond_2
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sBaseDownloadAttempted:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p1

    .line 1089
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

    .line 1093
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_4

    aget-object v3, v0, v2

    .line 1094
    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->tryFetchBytes(Ljava/lang/String;)[B

    move-result-object v3

    .line 1095
    if-eqz v3, :cond_3

    array-length v4, v3

    const/16 v5, 0x400

    if-le v4, v5, :cond_3

    .line 1096
    array-length v4, v3

    invoke-static {v3, v1, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 1097
    if-eqz v4, :cond_3

    .line 1098
    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1099
    :try_start_1
    invoke-virtual {p1, v3}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1100
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    .line 1098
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

    .line 1100
    :catchall_2
    move-exception p0

    .line 1101
    :goto_2
    return-object v4

    .line 1093
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1105
    :cond_4
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->buildSyntheticSampleBitmap(I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private static loadMetadataLocked(Landroid/content/Context;)V
    .locals 19

    .line 827
    move-object/from16 v0, p0

    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 828
    const-string v1, "tomte_user_luts"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 829
    const-string v3, "luts_json"

    const-string v4, "[]"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 831
    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 832
    move v1, v2

    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_4

    .line 833
    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 834
    if-nez v4, :cond_0

    goto/16 :goto_1

    .line 835
    :cond_0
    const-string v5, "id"

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 836
    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isUserLutId(I)Z

    move-result v5

    if-nez v5, :cond_1

    goto/16 :goto_1

    .line 837
    :cond_1
    const-string v5, "name"

    const-string v6, "Custom LUT"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 838
    const-string v5, "size"

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    .line 839
    const/4 v5, 0x2

    if-lt v10, v5, :cond_3

    const/16 v5, 0x41

    if-le v10, v5, :cond_2

    goto/16 :goto_1

    .line 840
    :cond_2
    const-string v5, "intensity"

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    double-to-float v11, v11

    .line 841
    const-string v5, "version"

    const-wide/16 v12, 0x1

    invoke-virtual {v4, v5, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    .line 842
    const-string v5, "accent"

    const v12, -0x573806

    invoke-virtual {v4, v5, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v16

    .line 843
    const-string v5, "domMin"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    const/4 v12, 0x0

    invoke-static {v5, v12}, Lcom/google/android/patch/cameralooks/TomteLutManager;->readFloatArray(Lorg/json/JSONArray;F)[F

    move-result-object v5

    .line 844
    const-string v13, "domMax"

    invoke-virtual {v4, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v13, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->readFloatArray(Lorg/json/JSONArray;F)[F

    move-result-object v13

    .line 845
    move-wide/from16 v17, v6

    new-instance v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move v2, v12

    move-object v12, v5

    move-wide/from16 v5, v17

    invoke-direct/range {v7 .. v16}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;-><init>(ILjava/lang/String;IF[F[FJI)V

    .line 846
    const-string v9, "halation"

    const-wide/16 v10, 0x0

    invoke-virtual {v4, v9, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    double-to-float v9, v12

    invoke-static {v9, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result v9

    iput v9, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    .line 847
    const-string v9, "fade"

    invoke-virtual {v4, v9, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    double-to-float v9, v12

    invoke-static {v9, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result v9

    iput v9, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    .line 848
    const-string v9, "vignette"

    invoke-virtual {v4, v9, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    double-to-float v9, v12

    invoke-static {v9, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result v9

    iput v9, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    .line 849
    iget v9, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    invoke-static {v7, v9}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveHalation(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 850
    iget v9, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    invoke-static {v7, v9}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveFade(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 851
    iget v9, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    invoke-static {v7, v9}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveVignette(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 852
    const-string v9, "contrast"

    invoke-virtual {v4, v9, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    double-to-float v9, v12

    invoke-static {v9, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result v9

    iput v9, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    .line 853
    const-string v9, "shadows"

    invoke-virtual {v4, v9, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    double-to-float v9, v12

    invoke-static {v9, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result v9

    iput v9, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    .line 854
    const-string v9, "highlights"

    invoke-virtual {v4, v9, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    double-to-float v9, v12

    invoke-static {v9, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result v9

    iput v9, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    .line 855
    const-string v9, "vibrance"

    invoke-virtual {v4, v9, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    double-to-float v9, v12

    invoke-static {v9, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result v9

    iput v9, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    .line 856
    const-string v9, "tint"

    invoke-virtual {v4, v9, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    double-to-float v9, v12

    invoke-static {v9, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result v9

    iput v9, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    .line 857
    const-string v9, "warmth"

    invoke-virtual {v4, v9, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    double-to-float v9, v12

    invoke-static {v9, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result v9

    iput v9, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    .line 858
    const-string v9, "sharpness"

    invoke-virtual {v4, v9, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iput v5, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    .line 859
    const-string v5, "grain"

    invoke-virtual {v4, v5, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-static {v4, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result v2

    iput v2, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    .line 860
    invoke-static {v0, v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 861
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 862
    sget-wide v4, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J

    invoke-static {v4, v5, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    sput-wide v4, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 832
    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    const/4 v2, 0x0

    goto/16 :goto_0

    .line 865
    :catchall_0
    move-exception v0

    :cond_4
    nop

    .line 866
    return-void
.end method

.method private static lutDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 762
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "user_luts"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 763
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 764
    :cond_0
    return-object v0
.end method

.method public static markDirtyForUi()V
    .locals 1

    .line 181
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z

    .line 182
    return-void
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

    .line 785
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    sput-wide v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sLastPreviewVersion:J

    .line 786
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

    .line 608
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    move-object/from16 v3, p0

    invoke-direct {v1, v3, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    const v2, 0x8000

    invoke-direct {v0, v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 609
    nop

    .line 610
    nop

    .line 611
    const/4 v1, 0x3

    new-array v5, v1, [F

    fill-array-data v5, :array_0

    .line 612
    new-array v6, v1, [F

    fill-array-data v6, :array_1

    .line 613
    nop

    .line 614
    nop

    .line 615
    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x0

    move-object v7, v2

    move v8, v3

    move v9, v4

    move v10, v9

    .line 618
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x2

    if-eqz v11, :cond_11

    .line 619
    const/16 v13, 0x23

    invoke-virtual {v11, v13}, Ljava/lang/String;->indexOf(I)I

    move-result v13

    .line 620
    if-ltz v13, :cond_0

    invoke-virtual {v11, v4, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    .line 621
    :cond_0
    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 622
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_1

    goto :goto_0

    .line 624
    :cond_1
    invoke-virtual {v11, v4}, Ljava/lang/String;->charAt(I)C

    move-result v13

    .line 625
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

    .line 637
    :cond_3
    const-string v13, "TITLE"

    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    const/4 v14, 0x1

    if-eqz v13, :cond_6

    .line 638
    const/4 v13, 0x5

    invoke-virtual {v11, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 639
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

    .line 640
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    sub-int/2addr v12, v14

    invoke-virtual {v11, v14, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 642
    :cond_4
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_5

    move-object v2, v11

    .line 643
    :cond_5
    goto/16 :goto_1

    :cond_6
    const-string v13, "LUT_1D_SIZE"

    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_d

    .line 645
    const-string v13, "LUT_3D_SIZE"

    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_a

    .line 646
    if-ne v8, v3, :cond_9

    .line 647
    const-string v8, "\\s+"

    invoke-virtual {v11, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 648
    array-length v11, v8

    const-string v15, "Invalid LUT_3D_SIZE line."

    if-ne v11, v12, :cond_8

    aget-object v11, v8, v4

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    .line 652
    :try_start_0
    aget-object v8, v8, v14

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 655
    nop

    .line 656
    if-lt v8, v12, :cond_7

    const/16 v11, 0x41

    if-gt v8, v11, :cond_7

    .line 659
    goto :goto_1

    .line 657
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

    .line 653
    :catch_0
    move-exception v0

    .line 654
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v15, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 649
    :cond_8
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v15}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 646
    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Duplicate LUT_3D_SIZE in .cube file."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 659
    :cond_a
    const-string v12, "DOMAIN_MIN"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    const/16 v13, 0xa

    if-eqz v12, :cond_b

    .line 660
    invoke-virtual {v11, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseDomainTriple(Ljava/lang/String;[F)V

    goto :goto_1

    .line 661
    :cond_b
    const-string v12, "DOMAIN_MAX"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_c

    .line 662
    invoke-virtual {v11, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseDomainTriple(Ljava/lang/String;[F)V

    .line 664
    :cond_c
    :goto_1
    goto/16 :goto_0

    .line 644
    :cond_d
    new-instance v0, Ljava/io/IOException;

    const-string v1, "1D .cube LUTs are not supported. Select a 3D LUT (LUT_3D_SIZE)."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 626
    :cond_e
    :goto_2
    if-lt v8, v12, :cond_10

    .line 629
    if-nez v7, :cond_f

    .line 630
    mul-int v7, v8, v8

    mul-int/2addr v7, v8

    mul-int/lit8 v10, v7, 0x3

    .line 631
    new-array v7, v10, [F

    .line 633
    :cond_f
    invoke-static {v11, v7, v9, v10}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseThreeFloats(Ljava/lang/String;[FII)I

    move-result v9

    .line 634
    goto/16 :goto_0

    .line 627
    :cond_10
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cube data encountered before LUT_3D_SIZE."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 666
    :cond_11
    if-lt v8, v12, :cond_14

    if-eqz v7, :cond_14

    .line 669
    mul-int v0, v8, v8

    mul-int/2addr v0, v8

    mul-int/2addr v0, v1

    .line 670
    array-length v3, v7

    if-ne v3, v0, :cond_13

    if-ne v9, v0, :cond_13

    .line 674
    if-eqz v2, :cond_12

    goto :goto_3

    :cond_12
    move-object/from16 v2, p1

    :goto_3
    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 675
    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    move v4, v8

    invoke-direct/range {v2 .. v7}, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;-><init>(Ljava/lang/String;I[F[F[F)V

    return-object v2

    .line 670
    :cond_13
    move v4, v8

    .line 671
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

    .line 667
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

    .line 286
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->queryDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 287
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 288
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    .line 289
    if-eqz p0, :cond_1

    .line 290
    :try_start_0
    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseCubeStream(Ljava/io/InputStream;Ljava/lang/String;)Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 291
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 290
    :cond_0
    return-object p1

    .line 288
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 289
    :cond_1
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Cannot open selected file."

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 288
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

    .line 702
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\s+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 703
    array-length v1, v0

    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    return-void

    .line 705
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    aget-object v2, v0, v1

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    aput v2, p1, v1

    .line 706
    const/4 v1, 0x1

    aget-object v2, v0, v1

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    aput v2, p1, v1

    .line 707
    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    aput v0, p1, v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 710
    nop

    .line 711
    return-void

    .line 708
    :catch_0
    move-exception p1

    .line 709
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

    .line 679
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 680
    nop

    .line 681
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v1, v3, :cond_6

    .line 682
    :goto_1
    const/16 v3, 0x20

    if-ge v2, v0, :cond_0

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-gt v4, v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 683
    :cond_0
    if-ge v2, v0, :cond_5

    .line 684
    move v4, v2

    .line 685
    :goto_2
    if-ge v4, v0, :cond_1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-le v5, v3, :cond_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 686
    :cond_1
    if-ge p2, p3, :cond_4

    .line 691
    :try_start_0
    invoke-virtual {p0, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 694
    nop

    .line 695
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-static {v2}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_2
    const/4 v2, 0x0

    .line 696
    :cond_3
    add-int/lit8 v3, p2, 0x1

    aput v2, p1, p2

    .line 681
    add-int/lit8 v1, v1, 0x1

    move p2, v3

    move v2, v4

    goto :goto_0

    .line 692
    :catch_0
    move-exception p1

    .line 693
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

    .line 687
    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Too many RGB entries in .cube LUT."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 683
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

    .line 698
    :cond_6
    return p2
.end method

.method private static previewFile(Landroid/content/Context;IJI)Ljava/io/File;
    .locals 3

    .line 772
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

    .line 954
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

    .line 955
    if-eqz p1, :cond_0

    .line 957
    :try_start_1
    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    invoke-static {v0, v1, v2, p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeSetUserLutPolish(IFFF)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 958
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 960
    :cond_0
    return p1

    .line 961
    :catchall_1
    move-exception v0

    .line 962
    const/4 p0, 0x0

    return p0
.end method

.method private static queryDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 7

    .line 725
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

    .line 727
    if-eqz p0, :cond_2

    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 728
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    .line 729
    if-ltz p1, :cond_2

    .line 730
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 731
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v0, :cond_2

    .line 734
    if-eqz p0, :cond_0

    :try_start_3
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 731
    :cond_0
    return-object p1

    .line 725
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

    .line 734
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

    .line 735
    :cond_3
    :goto_1
    invoke-virtual {v2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    .line 736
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

    .line 806
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object p0

    .line 807
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 808
    :cond_0
    new-instance v0, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const p0, 0x8000

    invoke-direct {v2, v3, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v0, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 810
    :try_start_0
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result p0

    .line 811
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    .line 812
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 813
    const v4, 0x544c5533

    if-ne p0, v4, :cond_4

    const/4 p0, 0x1

    if-ne v2, p0, :cond_4

    iget p0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    if-eq v3, p0, :cond_1

    goto :goto_2

    .line 814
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

    .line 815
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

    .line 816
    :cond_3
    mul-int p0, v3, v3

    mul-int/2addr p0, v3

    mul-int/2addr p0, v2

    .line 817
    mul-int/lit8 p1, p0, 0x4

    new-array p1, p1, [B

    .line 818
    invoke-virtual {v0, p1}, Ljava/io/DataInputStream;->readFully([B)V

    .line 819
    new-array p0, p0, [F

    .line 820
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p1

    .line 821
    invoke-virtual {p1, p0}, Ljava/nio/FloatBuffer;->get([F)Ljava/nio/FloatBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 822
    nop

    .line 823
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 822
    return-object p0

    .line 823
    :cond_4
    :goto_2
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 813
    return-object v1

    .line 808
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

    .line 907
    const/4 v0, 0x3

    new-array v1, v0, [F

    const/4 v2, 0x0

    aput p1, v1, v2

    const/4 v3, 0x1

    aput p1, v1, v3

    const/4 v3, 0x2

    aput p1, v1, v3

    .line 908
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lt v3, v0, :cond_0

    .line 909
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

    .line 911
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

    .line 569
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 570
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p1

    .line 571
    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_0

    .line 572
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 573
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    .line 574
    :cond_1
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x1c

    if-le v1, v2, :cond_2

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 575
    :cond_2
    iget-object v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    .line 576
    iput-object p2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 578
    :try_start_2
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 582
    nop

    .line 583
    const/4 p0, 0x1

    :try_start_3
    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 584
    monitor-exit v0

    return-void

    .line 579
    :catch_0
    move-exception p0

    .line 580
    :try_start_4
    iput-object v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    .line 581
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 571
    :cond_3
    :goto_0
    monitor-exit v0

    return-void

    .line 568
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

    .line 1001
    const/4 v1, 0x0

    if-nez p0, :cond_0

    return-object v1

    .line 1002
    :cond_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 1003
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->loadBaseSampleBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 1004
    if-nez v2, :cond_1

    return-object v1

    .line 1006
    :cond_1
    :try_start_0
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    .line 1007
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    .line 1008
    mul-int p0, v5, v10

    new-array v4, p0, [I

    .line 1009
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

    .line 1012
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

    .line 1015
    goto :goto_0

    .line 1013
    :catchall_0
    move-exception v0

    move-object v3, v4

    move v10, v6

    .line 1014
    :try_start_2
    invoke-static {p1, v3, p0, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nativeGradePreviewPixels(I[IIF)Z

    move-result p0
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1016
    :goto_0
    if-nez p0, :cond_2

    .line 1023
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1016
    return-object v1

    .line 1017
    :cond_2
    :try_start_3
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v10, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 1018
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

    .line 1019
    nop

    .line 1023
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1019
    return-object v3

    .line 1023
    :catchall_1
    move-exception v0

    move-object p0, v0

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1024
    throw p0

    .line 1020
    :catch_0
    move-exception v0

    .line 1021
    nop

    .line 1023
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1021
    return-object v1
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

    .line 1068
    :try_start_0
    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget-wide v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    const/4 v4, 0x0

    invoke-static {p0, v1, v2, v3, v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->previewFile(Landroid/content/Context;IJI)Ljava/io/File;

    move-result-object p0

    .line 1069
    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1

    .line 1070
    if-eqz v1, :cond_2

    iget-wide v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    iget-wide v4, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    cmp-long p1, v2, v4

    if-eqz p1, :cond_0

    goto :goto_0

    .line 1071
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_1

    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    if-eqz p1, :cond_1

    .line 1072
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    invoke-static {p1, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 1074
    :cond_1
    sget-object p1, Lcom/google/android/patch/cameralooks/TomteLutManager;->PREVIEW_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p2, p0}, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda1;-><init>(Ljava/util/function/Consumer;Ljava/io/File;)V

    invoke-interface {p1, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1075
    monitor-exit v0

    return-void

    .line 1070
    :cond_2
    :goto_0
    monitor-exit v0

    return-void

    .line 1067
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

    .line 212
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    return-object v0

    .line 214
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 215
    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 216
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_1

    .line 217
    check-cast v1, Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 218
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 220
    :catchall_0
    move-exception v1

    :cond_1
    nop

    .line 221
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

    .line 1192
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1193
    return-object v0

    .line 1195
    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1196
    if-eqz v1, :cond_1

    .line 1197
    return-object v1

    .line 1199
    :cond_1
    if-nez p1, :cond_2

    .line 1200
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1202
    :cond_2
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    monitor-enter v1

    .line 1203
    :try_start_0
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/IdentityHashMap;

    .line 1204
    if-eqz v2, :cond_3

    .line 1205
    invoke-virtual {v2, p1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 1206
    if-eqz v3, :cond_3

    .line 1207
    monitor-exit v1

    return-object v3

    .line 1210
    :cond_3
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 1211
    if-nez p2, :cond_4

    .line 1212
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    return-object v0

    .line 1214
    :cond_4
    nop

    .line 1216
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "c"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 1217
    invoke-virtual {v3, p2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 1218
    instance-of v4, v3, [F

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_a

    .line 1219
    check-cast v3, [F

    invoke-virtual {v3}, [F->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1220
    nop

    .line 1222
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v7, "d"

    invoke-virtual {v4, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    .line 1223
    invoke-static {v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isUserLutId(I)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 1224
    const-class v7, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1225
    :try_start_3
    invoke-static {v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v0

    .line 1226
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

    .line 1228
    :catchall_1
    move-exception v4

    :cond_5
    :goto_0
    nop

    .line 1229
    const/4 v4, 0x2

    if-eqz v0, :cond_8

    .line 1230
    :try_start_5
    array-length v7, v3

    const/4 v8, 0x3

    if-ne v7, v8, :cond_6

    .line 1231
    iget v7, v0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    aput v7, v3, v6

    .line 1232
    iget v7, v0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    aput v7, v3, v5

    .line 1233
    iget v0, v0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    aput v0, v3, v4

    goto :goto_1

    .line 1234
    :cond_6
    array-length v7, v3

    const/4 v9, 0x4

    if-ne v7, v9, :cond_7

    .line 1235
    iget v7, v0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    aput v7, v3, v6

    .line 1236
    iget v7, v0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    aput v7, v3, v5

    .line 1237
    iget v0, v0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    aput v0, v3, v4

    .line 1238
    const/4 v0, 0x0

    aput v0, v3, v8

    goto :goto_1

    .line 1239
    :cond_7
    array-length v7, v3

    if-ne v7, v4, :cond_9

    .line 1240
    iget v4, v0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    aput v4, v3, v6

    .line 1241
    iget v0, v0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    aput v0, v3, v5

    goto :goto_1

    .line 1243
    :cond_8
    array-length v0, v3

    if-ne v0, v4, :cond_9

    .line 1244
    const/high16 v0, 0x3f800000    # 1.0f

    aput v0, v3, v6

    .line 1246
    :cond_9
    :goto_1
    nop

    .line 1248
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

    .line 1250
    goto :goto_2

    .line 1249
    :catchall_2
    move-exception v0

    .line 1251
    :goto_2
    if-nez v2, :cond_b

    .line 1252
    :try_start_6
    new-instance v2, Ljava/util/IdentityHashMap;

    invoke-direct {v2}, Ljava/util/IdentityHashMap;-><init>()V

    .line 1253
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sFallbackLookMaps:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1255
    :cond_b
    invoke-virtual {v2, p1, p2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1256
    monitor-exit v1

    return-object p2

    .line 1257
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

    .line 869
    const-string v0, "Could not save custom looks."

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 871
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

    .line 872
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 873
    const-string v5, "id"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 874
    const-string v5, "name"

    iget-object v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 875
    const-string v5, "size"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 876
    const-string v5, "intensity"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 877
    const-string v5, "version"

    iget-wide v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 878
    const-string v5, "accent"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 879
    const-string v5, "domMin"

    iget-object v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->toJsonArray([F)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 880
    const-string v5, "domMax"

    iget-object v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->toJsonArray([F)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 881
    const-string v5, "halation"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 882
    const-string v5, "fade"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 883
    const-string v5, "vignette"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 884
    const-string v5, "contrast"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 885
    const-string v5, "shadows"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 886
    const-string v5, "highlights"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 887
    const-string v5, "vibrance"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 888
    const-string v5, "tint"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 889
    const-string v5, "warmth"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 890
    const-string v5, "sharpness"

    iget v6, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    float-to-double v6, v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 891
    const-string v5, "grain"

    iget v3, v3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    float-to-double v6, v3

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 892
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 893
    goto/16 :goto_0

    .line 896
    :cond_0
    nop

    .line 897
    const-string v2, "tomte_user_luts"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 898
    const/4 v2, 0x0

    const-string v3, "luts_json"

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 899
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 904
    return-void

    .line 901
    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 902
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 894
    :catch_0
    move-exception p0

    .line 895
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static declared-synchronized savePresetSlidersAsync(IFFFFFFFF)V
    .locals 2

    const-class v0, Lcom/google/android/patch/cameralooks/TomteLutManager;

    monitor-enter v0

    .line 517
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isUserLutId(I)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 518
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureBootstrapped()V

    .line 519
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 520
    if-nez p0, :cond_1

    monitor-exit v0

    return-void

    .line 521
    :cond_1
    :try_start_2
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    invoke-static {p1, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result p1

    .line 522
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    invoke-static {p2, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result p2

    .line 523
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    invoke-static {p3, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result p3

    .line 524
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    invoke-static {p4, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result p4

    .line 525
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    invoke-static {p5, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result p5

    .line 526
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    invoke-static {p6, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampSignedOr(FF)F

    move-result p6

    .line 527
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

    .line 528
    :goto_0
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    invoke-static {p8, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result p8

    .line 529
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

    .line 532
    monitor-exit v0

    return-void

    .line 534
    :cond_3
    :try_start_3
    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    .line 535
    iput p2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    .line 536
    iput p3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    .line 537
    iput p4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    .line 538
    iput p5, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    .line 539
    iput p6, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    .line 540
    iput p7, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    .line 541
    iput p8, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    .line 543
    sget p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSliderSaveGen:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSliderSaveGen:I

    .line 544
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->resolveAppContext()Landroid/content/Context;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 545
    if-nez p1, :cond_4

    monitor-exit v0

    return-void

    .line 546
    :cond_4
    :try_start_4
    sget-object p2, Lcom/google/android/patch/cameralooks/TomteLutManager;->SLIDER_SAVE_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda0;-><init>(ILandroid/content/Context;)V

    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 558
    monitor-exit v0

    return-void

    .line 516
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

    .line 362
    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->resolveAppContext()Landroid/content/Context;

    move-result-object p0

    .line 363
    :goto_0
    if-eqz p0, :cond_1

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 364
    :cond_1
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1

    .line 365
    if-eqz v1, :cond_6

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_3

    .line 366
    :cond_2
    invoke-static {p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampIntensityStep(F)I

    move-result p2

    int-to-float p2, p2

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr p2, v2

    .line 367
    if-eqz p3, :cond_5

    iget p3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmpl-float p3, p2, p3

    if-nez p3, :cond_3

    goto :goto_2

    .line 372
    :cond_3
    if-eqz p0, :cond_4

    .line 373
    const/4 p3, 0x1

    :try_start_1
    invoke-static {p0, p1, p2, p3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->updateIntensity(Landroid/content/Context;IFZ)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 377
    nop

    .line 378
    monitor-exit v0

    return-void

    .line 374
    :catch_0
    move-exception p0

    goto :goto_1

    .line 372
    :cond_4
    :try_start_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not save look intensity."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 375
    :goto_1
    :try_start_3
    iget p1, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    invoke-static {v1, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->applyLiveIntensityLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 376
    throw p0

    .line 368
    :cond_5
    :goto_2
    invoke-static {v1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->applyLiveIntensityLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 369
    monitor-exit v0

    return-void

    .line 365
    :cond_6
    :goto_3
    monitor-exit v0

    return-void

    .line 361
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

    .line 397
    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->resolveAppContext()Landroid/content/Context;

    move-result-object p0

    .line 398
    :goto_0
    if-eqz p0, :cond_1

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 399
    :cond_1
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1

    .line 400
    if-eqz v1, :cond_e

    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_7

    .line 401
    :cond_2
    invoke-static {p3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clampIntensityStep(F)I

    move-result p3

    int-to-float p3, p3

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr p3, v2

    .line 402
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

    .line 403
    :goto_1
    if-nez p2, :cond_5

    invoke-static {v1, p3}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveHalation(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    goto :goto_2

    .line 404
    :cond_5
    if-ne p2, v2, :cond_6

    invoke-static {v1, p3}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveFade(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    goto :goto_2

    .line 405
    :cond_6
    invoke-static {v1, p3}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveVignette(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 406
    :goto_2
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->applyLivePolishLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 407
    if-eqz p4, :cond_d

    cmpl-float p4, p3, v3

    if-nez p4, :cond_7

    goto :goto_6

    .line 409
    :cond_7
    iget-wide v4, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 410
    if-nez p2, :cond_8

    iput p3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    goto :goto_3

    .line 411
    :cond_8
    if-ne p2, v2, :cond_9

    iput p3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    goto :goto_3

    .line 412
    :cond_9
    iput p3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    .line 413
    :goto_3
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nextPreviewVersionLocked()J

    move-result-wide p3

    iput-wide p3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 415
    if-eqz p0, :cond_a

    .line 416
    :try_start_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 431
    nop

    .line 432
    :try_start_2
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->deletePreviewsForId(Landroid/content/Context;I)V

    .line 433
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 434
    sput-boolean v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 435
    monitor-exit v0

    return-void

    .line 417
    :catch_0
    move-exception p0

    goto :goto_4

    .line 415
    :cond_a
    :try_start_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not save look settings."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 418
    :goto_4
    if-eqz p2, :cond_c

    .line 421
    if-ne p2, v2, :cond_b

    .line 422
    :try_start_4
    iput v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    .line 423
    invoke-static {v1, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveFade(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    goto :goto_5

    .line 425
    :cond_b
    iput v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    .line 426
    invoke-static {v1, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveVignette(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    goto :goto_5

    .line 419
    :cond_c
    iput v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    .line 420
    invoke-static {v1, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveHalation(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 428
    :goto_5
    iput-wide v4, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 429
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->applyLivePolishLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 430
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 407
    :cond_d
    :goto_6
    monitor-exit v0

    return-void

    .line 400
    :cond_e
    :goto_7
    monitor-exit v0

    return-void

    .line 396
    :catchall_0
    move-exception p0

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0
.end method

.method private static syncAllToNativeLocked(Landroid/content/Context;)V
    .locals 5

    .line 925
    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    if-eqz v0, :cond_0

    return-void

    .line 926
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 929
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 930
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_0

    .line 931
    :goto_1
    const/4 v1, 0x0

    :try_start_1
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteLutManager;->sEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 932
    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 948
    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 933
    return-void

    .line 935
    :cond_1
    nop

    .line 936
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

    .line 938
    :try_start_3
    invoke-static {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->readBinaryLut(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)[F

    move-result-object v4

    .line 939
    if-eqz v4, :cond_2

    invoke-static {v3, v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->pushSlotToNativeSafe(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)Z

    move-result v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-nez v3, :cond_2

    .line 940
    move v0, v1

    .line 944
    :cond_2
    goto :goto_3

    .line 942
    :catchall_1
    move-exception v0

    .line 943
    move v0, v1

    .line 945
    :goto_3
    goto :goto_2

    .line 946
    :cond_3
    :try_start_4
    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 948
    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 949
    nop

    .line 950
    return-void

    .line 948
    :catchall_2
    move-exception p0

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    .line 949
    throw p0
.end method

.method public static syncIfContextAvailable()V
    .locals 1

    .line 204
    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sNativeSynced:Z

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sSyncingNative:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 205
    :cond_0
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sAppContext:Landroid/content/Context;

    .line 206
    if-eqz v0, :cond_1

    .line 207
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 209
    :cond_1
    return-void

    .line 204
    :cond_2
    :goto_0
    return-void
.end method

.method private static toJsonArray([F)Lorg/json/JSONArray;
    .locals 5

    .line 915
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 916
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget v3, p0, v2

    .line 918
    float-to-double v3, v3

    :try_start_0
    invoke-virtual {v0, v3, v4}, Lorg/json/JSONArray;->put(D)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 919
    :goto_1
    goto :goto_2

    :catchall_0
    move-exception v3

    goto :goto_1

    .line 916
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 921
    :cond_0
    return-object v0
.end method

.method private static tryFetchBytes(Ljava/lang/String;)[B
    .locals 6

    .line 1109
    nop

    .line 1111
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1112
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 1113
    const/16 v1, 0x9c4

    :try_start_1
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1114
    const/16 v1, 0xdac

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1115
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1116
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_4

    .line 1117
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 1118
    :try_start_2
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1119
    const/16 v3, 0x2000

    :try_start_3
    new-array v3, v3, [B

    .line 1121
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1122
    :cond_0
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1123
    :try_start_4
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v1, :cond_1

    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 1127
    :cond_1
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1122
    :cond_2
    return-object v3

    .line 1117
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

    .line 1127
    :cond_4
    if-eqz p0, :cond_5

    goto :goto_4

    .line 1125
    :catchall_4
    move-exception v1

    goto :goto_3

    :catchall_5
    move-exception p0

    move-object p0, v0

    .line 1127
    :goto_3
    if-eqz p0, :cond_5

    :goto_4
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1129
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

    .line 439
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 440
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1

    .line 441
    if-eqz v1, :cond_3

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 442
    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v2, 0x0

    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 443
    iget v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 444
    iget-wide v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 445
    iput p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 446
    if-eqz p3, :cond_1

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nextPreviewVersionLocked()J

    move-result-wide v5

    iput-wide v5, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 448
    :cond_1
    :try_start_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 453
    nop

    .line 454
    :try_start_2
    invoke-static {v1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->applyLiveIntensityLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 455
    if-eqz p3, :cond_2

    .line 456
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->deletePreviewsForId(Landroid/content/Context;I)V

    .line 457
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 458
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 460
    :cond_2
    monitor-exit v0

    return-void

    .line 449
    :catch_0
    move-exception p0

    .line 450
    :try_start_3
    iput v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 451
    iput-wide v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 452
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 441
    :cond_3
    :goto_0
    monitor-exit v0

    return-void

    .line 438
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

    .line 465
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 466
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->findEntryLocked(I)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 467
    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 468
    :cond_0
    :try_start_1
    iget v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    iget v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    iget v4, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    iget v5, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    .line 469
    iget-wide v6, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 471
    invoke-static {p2, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result p2

    iput p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 472
    invoke-static {p3, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result p2

    iput p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    .line 473
    invoke-static {p4, v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result p2

    iput p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    .line 474
    invoke-static {p5, v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->clamp01Or(FF)F

    move-result p2

    iput p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    .line 475
    iget p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    invoke-static {v1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveHalation(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 476
    iget p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    invoke-static {v1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveFade(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 477
    iget p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    invoke-static {v1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->-$$Nest$fputliveVignette(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 478
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->nextPreviewVersionLocked()J

    move-result-wide p2

    iput-wide p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 480
    :try_start_2
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->saveMetadataLocked(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 488
    nop

    .line 489
    :try_start_3
    iget p2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    invoke-static {v1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->applyLiveIntensityLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V

    .line 490
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->applyLivePolishLocked(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 491
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->deletePreviewsForId(Landroid/content/Context;I)V

    .line 492
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->enqueuePreviewsLocked(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 493
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteLutManager;->sDirtyForUi:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 494
    monitor-exit v0

    return-void

    .line 481
    :catch_0
    move-exception p0

    .line 482
    :try_start_4
    iput v2, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 483
    iput v3, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    .line 484
    iput v4, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    .line 485
    iput v5, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    .line 486
    iput-wide v6, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 487
    throw p0

    .line 464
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

    .line 790
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->binFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object p0

    .line 791
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    mul-int/2addr v0, v1

    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    mul-int/2addr v0, v1

    const/4 v1, 0x3

    mul-int/2addr v0, v1

    .line 792
    mul-int/lit8 v2, v0, 0x4

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 793
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, p2, v4, v0}, Ljava/nio/FloatBuffer;->put([FII)Ljava/nio/FloatBuffer;

    .line 794
    new-instance p2, Ljava/io/DataOutputStream;

    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const p0, 0x8000

    invoke-direct {v0, v3, p0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    invoke-direct {p2, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 796
    const p0, 0x544c5533

    :try_start_0
    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 797
    const/4 p0, 0x1

    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 798
    iget p0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 799
    move p0, v4

    :goto_0
    if-ge p0, v1, :cond_0

    iget-object v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    aget v0, v0, p0

    invoke-virtual {p2, v0}, Ljava/io/DataOutputStream;->writeFloat(F)V

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 800
    :cond_0
    nop

    :goto_1
    if-ge v4, v1, :cond_1

    iget-object p0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    aget p0, p0, v4

    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->writeFloat(F)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 801
    :cond_1
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/DataOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 802
    invoke-virtual {p2}, Ljava/io/DataOutputStream;->close()V

    .line 803
    return-void

    .line 794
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
