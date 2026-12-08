.class public final Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp;
.super Ljava/lang/Object;
.source "TomtePhotoTimestamp.java"


# static fields
.field private static final DATE:Ljava/lang/String; = "pref_camera_timestamp_date_key"

.field private static final ENABLED:Ljava/lang/String; = "pref_camera_timestamp_enabled_key"

.field private static final LOOK:Ljava/lang/String; = "pref_camera_timestamp_look_key"

.field private static final MODEL:Ljava/lang/String; = "pref_camera_timestamp_model_key"

.field private static final SEPARATOR:C = '\u0001'

.field private static final TIME:Ljava/lang/String; = "pref_camera_timestamp_time_key"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native blend(JIIIIJIII[BIII)V
.end method

.method public static caption(Landroid/content/Context;J)Ljava/lang/String;
    .locals 1

    .line 30
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp;->caption(Landroid/content/Context;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static caption(Landroid/content/Context;JLjava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 34
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 35
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_preferences"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 36
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 37
    const-string v4, "pref_camera_timestamp_enabled_key"

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 38
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "_camera"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 40
    :cond_1
    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_2

    return-object v0

    .line 42
    :cond_2
    const-string v1, "pref_camera_timestamp_model_key"

    const/4 v4, 0x1

    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v5, ""

    if-eqz v1, :cond_3

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    goto :goto_0

    :cond_3
    move-object v1, v5

    .line 43
    :goto_0
    nop

    .line 44
    nop

    .line 45
    const-wide/16 v6, 0x0

    cmp-long v6, p1, v6

    if-lez v6, :cond_7

    .line 46
    new-instance v6, Ljava/util/Date;

    const-wide/16 v7, 0x3e8

    div-long/2addr p1, v7

    invoke-direct {v6, p1, p2}, Ljava/util/Date;-><init>(J)V

    .line 47
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    .line 48
    if-nez p0, :cond_4

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    .line 49
    :cond_4
    const-string p1, "pref_camera_timestamp_date_key"

    invoke-interface {v3, p1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 50
    const-string p1, "yMMMMd"

    invoke-static {p0, p1}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 51
    new-instance p2, Ljava/text/SimpleDateFormat;

    invoke-direct {p2, p1, p0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {p2, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 49
    :cond_5
    move-object p1, v5

    .line 53
    :goto_1
    const-string p2, "pref_camera_timestamp_time_key"

    invoke-interface {v3, p2, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 54
    new-instance p2, Ljava/text/SimpleDateFormat;

    const-string v4, "HH:mm"

    invoke-direct {p2, v4, p0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {p2, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    move-object p0, v5

    move-object v5, p1

    goto :goto_2

    .line 53
    :cond_6
    move-object p0, v5

    move-object v5, p1

    goto :goto_2

    .line 45
    :cond_7
    move-object p0, v5

    .line 57
    :goto_2
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_9

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_8

    goto :goto_3

    :cond_8
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " at "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    goto :goto_4

    :cond_9
    :goto_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    :goto_4
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 58
    const-string p1, "pref_camera_timestamp_look_key"

    invoke-interface {v3, p1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_b

    .line 59
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_a

    goto :goto_5

    :cond_a
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "  |  "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :goto_5
    move-object p0, p3

    .line 61
    :cond_b
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_c

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_c

    return-object v0

    .line 62
    :cond_c
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u0001"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static draw(JIIIIJIILjava/lang/String;)V
    .locals 21

    .line 67
    move-object/from16 v0, p10

    const-wide/16 v1, 0x0

    cmp-long v1, p0, v1

    if-eqz v1, :cond_8

    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/16 v2, 0x40

    if-lt v1, v2, :cond_8

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 68
    :cond_0
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 69
    if-gez v2, :cond_1

    return-void

    .line 70
    :cond_1
    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 71
    add-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 72
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  |  "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 74
    :cond_2
    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 75
    int-to-float v2, v2

    const v5, 0x3d0f5c29    # 0.035f

    mul-float/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v16

    .line 76
    const/4 v5, 0x5

    move/from16 v15, p9

    if-lt v15, v5, :cond_3

    move/from16 v5, p3

    goto :goto_0

    :cond_3
    move/from16 v5, p2

    .line 77
    :goto_0
    mul-int/lit8 v6, v16, 0x2

    sub-int/2addr v5, v6

    .line 78
    const/4 v6, 0x4

    if-gt v5, v6, :cond_4

    return-void

    .line 80
    :cond_4
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 81
    const/4 v1, -0x1

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 82
    const v1, 0x3cd4fdf4    # 0.026f

    mul-float/2addr v2, v1

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 83
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/16 v2, 0x2bc

    invoke-static {v1, v2, v3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 84
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v6}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    .line 85
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/16 v7, 0x12c

    invoke-static {v2, v7, v3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 87
    invoke-virtual {v6}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    .line 88
    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    .line 89
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    .line 90
    const v8, 0x3fb9999a    # 1.45f

    mul-float v9, v2, v8

    add-float/2addr v9, v3

    add-float/2addr v9, v7

    .line 91
    add-int/lit8 v7, v5, -0x2

    int-to-float v7, v7

    cmpl-float v10, v9, v7

    if-lez v10, :cond_5

    .line 92
    div-float/2addr v7, v9

    .line 93
    invoke-virtual {v6}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    mul-float/2addr v2, v7

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 94
    invoke-virtual {v6}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 95
    invoke-virtual {v6}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    .line 96
    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    .line 97
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    .line 98
    mul-float v9, v2, v8

    add-float/2addr v9, v3

    add-float/2addr v9, v7

    .line 101
    :cond_5
    invoke-virtual {v6}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v7

    .line 102
    invoke-virtual {v1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v10

    .line 103
    iget v11, v7, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v12, v10, Landroid/graphics/Paint$FontMetrics;->ascent:F

    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v11

    .line 104
    iget v7, v7, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v10, v10, Landroid/graphics/Paint$FontMetrics;->descent:F

    invoke-static {v7, v10}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 105
    float-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v9

    double-to-int v9, v9

    add-int/lit8 v9, v9, 0x2

    invoke-static {v5, v9}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 106
    sub-float/2addr v7, v11

    float-to-double v9, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v9

    double-to-int v7, v9

    add-int/lit8 v7, v7, 0x2

    .line 107
    sget-object v9, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v7, v9}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 109
    :try_start_0
    new-instance v10, Landroid/graphics/Canvas;

    invoke-direct {v10, v9}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 110
    invoke-virtual {v10}, Landroid/graphics/Canvas;->save()I

    .line 111
    int-to-float v12, v7

    sub-float/2addr v12, v2

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v12, v13

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-virtual {v10, v13, v12}, Landroid/graphics/Canvas;->translate(FF)V

    .line 112
    const/high16 v12, 0x41c00000    # 24.0f

    div-float v12, v2, v12

    invoke-virtual {v10, v12, v12}, Landroid/graphics/Canvas;->scale(FF)V

    .line 113
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp;->googleMark()Landroid/graphics/Path;

    move-result-object v12

    invoke-virtual {v10, v12, v6}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 114
    invoke-virtual {v10}, Landroid/graphics/Canvas;->restore()V

    .line 116
    mul-float/2addr v2, v8

    add-float/2addr v2, v13

    .line 117
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_6

    sub-float v8, v13, v11

    invoke-virtual {v10, v4, v2, v8, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 118
    :cond_6
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7

    add-float/2addr v2, v3

    sub-float/2addr v13, v11

    invoke-virtual {v10, v0, v2, v13, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 120
    :cond_7
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 121
    invoke-virtual {v9, v0}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 122
    nop

    .line 123
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v17

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getRowBytes()I

    move-result v20
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 122
    move/from16 v8, p2

    move/from16 v10, p4

    move/from16 v11, p5

    move-wide/from16 v12, p6

    move/from16 v14, p8

    move/from16 v18, v5

    move/from16 v19, v7

    move-object v1, v9

    move-wide/from16 v6, p0

    move/from16 v9, p3

    :try_start_1
    invoke-static/range {v6 .. v20}, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp;->blend(JIIIIJIII[BIII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 125
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 126
    nop

    .line 127
    return-void

    .line 125
    :catchall_0
    move-exception v0

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v1, v9

    :goto_1
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 126
    throw v0

    .line 67
    :cond_8
    :goto_2
    return-void
.end method

.method private static googleMark()Landroid/graphics/Path;
    .locals 7

    .line 130
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 131
    const v1, 0x41b4cccd    # 22.6f

    const v2, 0x41433333    # 12.2f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 132
    const v5, 0x41b33333    # 22.4f

    const v6, 0x41233333    # 10.2f

    const/high16 v2, 0x41380000    # 11.5f

    const/high16 v3, 0x41b40000    # 22.5f

    const v4, 0x412ccccd    # 10.8f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 133
    const v1, 0x41233333    # 10.2f

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 134
    const v1, 0x41666666    # 14.4f

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 135
    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 136
    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v6, 0x41980000    # 19.0f

    const/high16 v1, 0x418c0000    # 17.5f

    const v2, 0x418a6666    # 17.3f

    const v3, 0x4171999a    # 15.1f

    const/high16 v4, 0x41980000    # 19.0f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 137
    const v5, 0x40a33333    # 5.1f

    const/high16 v6, 0x41400000    # 12.0f

    const v1, 0x41033333    # 8.2f

    const/high16 v2, 0x41980000    # 19.0f

    const v3, 0x40a33333    # 5.1f

    const v4, 0x417e6666    # 15.9f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 138
    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v6, 0x40a00000    # 5.0f

    const v1, 0x40a33333    # 5.1f

    const v2, 0x4101999a    # 8.1f

    const v3, 0x41033333    # 8.2f

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 139
    const/high16 v5, 0x41840000    # 16.5f

    const v6, 0x40d9999a    # 6.8f

    const v1, 0x415ccccd    # 13.8f

    const/high16 v2, 0x40a00000    # 5.0f

    const v3, 0x4174cccd    # 15.3f

    const v4, 0x40b66666    # 5.7f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 140
    const v1, 0x419ccccd    # 19.6f

    const v2, 0x406ccccd    # 3.7f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 141
    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v6, 0x3f800000    # 1.0f

    const v1, 0x418ccccd    # 17.6f

    const v2, 0x3ff33333    # 1.9f

    const/high16 v3, 0x41700000    # 15.0f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 142
    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x41400000    # 12.0f

    const v1, 0x40bccccd    # 5.9f

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x40bccccd    # 5.9f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 143
    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v6, 0x41b80000    # 23.0f

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x4190cccd    # 18.1f

    const v3, 0x40bccccd    # 5.9f

    const/high16 v4, 0x41b80000    # 23.0f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 144
    const v5, 0x41b4cccd    # 22.6f

    const v6, 0x41433333    # 12.2f

    const/high16 v1, 0x41940000    # 18.5f

    const/high16 v2, 0x41b80000    # 23.0f

    const v3, 0x41b4cccd    # 22.6f

    const/high16 v4, 0x41940000    # 18.5f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 145
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 146
    return-object v0
.end method
