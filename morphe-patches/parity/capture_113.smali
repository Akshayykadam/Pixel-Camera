# These methods are assembled into TomteInitHelper for the 11.3 JPEG paths.

.method private static native nativeFinishPhotoJpeg(JIIIIFFZ)V
.end method

.method private static native nativeFinishPhotoJpegNr(JIIIIFFI)V
.end method

# Retain the first snapshot when a capture is rebuilt during processing.
.method public static declared-synchronized captureLookForRequest(Lpfv;Lreq;)[F
    .locals 2

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->captureLookByRequest:Ljava/util/Map;
    if-eqz p1, :snapshot
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [F
    if-nez v1, :done

    :snapshot
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->captureLookForPhoto(Lpcl;)[F
    move-result-object v1
    if-eqz p1, :done
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :done
    return-object v1
.end method

.method public static setCaptureColorSpace([FLaaem;)V
    .locals 2

    if-eqz p0, :done
    if-eqz p1, :done
    array-length v0, p0
    const/16 v1, 0x11
    if-lt v0, v1, :done
    sget-object v0, Laaem;->b:Laaem;
    if-ne p1, v0, :srgb
    const/high16 v0, 0x3f800000
    goto :store
    :srgb
    const/4 v0, 0x0
    :store
    const/16 v1, 0x10
    aput v0, p0, v1
    :done
    return-void
.end method

.method public static restoreCaptureLook(Lcom/google/googlex/gcam/ShotMetadata;Lreq;)V
    .locals 1

    if-eqz p0, :done
    if-eqz p1, :done
    iget-object v0, p0, Lcom/google/googlex/gcam/ShotMetadata;->patchCaptureLook:[F
    if-nez v0, :done

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->captureLookByRequest:Ljava/util/Map;
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [F
    iput-object v0, p0, Lcom/google/googlex/gcam/ShotMetadata;->patchCaptureLook:[F

    :done
    return-void
.end method

# The finisher writes only RGB. It can use the RGBA path for a three-channel
# view with one byte of padding after each pixel.
.method private static jpegRgbPixelStride(Lcom/google/googlex/gcam/InterleavedReadViewU8;)I
    .locals 3

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->a()I
    move-result v0
    const/4 v1, 0x1
    if-ne v0, v1, :unsupported
    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->b()I
    move-result v0
    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->e()I
    move-result v1

    const/4 v2, 0x4
    if-ne v0, v2, :rgb
    if-eq v1, v2, :supported
    goto :unsupported

    :rgb
    const/4 v2, 0x3
    if-ne v0, v2, :unsupported
    if-eq v1, v2, :supported
    const/4 v2, 0x4
    if-ne v1, v2, :unsupported

    :supported
    return v1

    :unsupported
    const/4 v0, 0x0
    return v0
.end method

.method private static getPhotoDenoiseMode([F)I
    .locals 2

    if-eqz p0, :cond_1

    array-length v0, p0

    const/16 v1, 0x10

    if-lt v0, v1, :cond_1

    const/16 v0, 0xf

    aget v0, p0, v0

    float-to-int v0, v0

    if-ltz v0, :cond_1

    const/4 v1, 0x2

    if-gt v0, v1, :cond_0

    return v0

    :cond_0
    return v1

    :cond_1
    const/4 v0, 0x2

    return v0
.end method

.method private static hasCustomPhotoDenoise([F)Z
    .locals 1

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPhotoDenoiseMode([F)I

    move-result p0

    const/4 v0, 0x2

    if-ge p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static hasLightPhotoDenoise([F)Z
    .locals 2

    const/16 v0, 0xf
    aget v0, p0, v0
    float-to-int v0, v0
    const/4 v1, 0x1
    if-ne v0, v1, :off
    return v1

    :off
    const/4 v0, 0x0
    return v0
.end method

.method private static isLookCaptureMode(I)Z
    .locals 2

    const/4 v1, 0x1
    if-eq p0, v1, :photo
    const/4 v1, 0x6
    if-eq p0, v1, :photo
    const/16 v1, 0x9
    if-ne p0, v1, :skip

    :photo
    const/4 v0, 0x1
    return v0

    :skip
    const/4 v0, 0x0
    return v0
.end method

.method private static needsCaptureGrade([F)Z
    .locals 1

    if-eqz p0, :skip
    const/16 v0, 0xa
    aget v0, p0, v0
    float-to-int v0, v0
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isLookCaptureMode(I)Z
    move-result v0
    if-eqz v0, :skip

    const/4 v0, 0x0
    aget v0, p0, v0
    float-to-int v0, v0
    if-nez v0, :grade
    const/16 v0, 0xb
    aget v0, p0, v0
    float-to-int v0, v0
    if-nez v0, :grade
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->hasCaptureFineTuning([F)Z
    move-result v0
    return v0

    :grade
    const/4 v0, 0x1
    return v0

    :skip
    const/4 v0, 0x0
    return v0
.end method

# The caller owns the read view and passes pixels that are writable.
.method private static gradeCapturedRgb(Lcom/google/googlex/gcam/InterleavedReadViewU8;[F)V
    .locals 9

    if-eqz p0, :done
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->needsCaptureGrade([F)Z
    move-result v0
    if-eqz v0, :done

    :try_start
    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->b()I
    move-result v4
    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->e()I
    move-result v0
    if-ne v0, v4, :done
    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->d()I
    move-result v2
    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->c()I
    move-result v3
    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->f()I
    move-result v5
    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->g()Laaev;
    move-result-object v0
    if-eqz v0, :done
    iget-wide v0, v0, Laaev;->a:J
    const/16 v8, 0xb
    aget v8, p1, v8
    float-to-int v8, v8
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V
    if-eqz v8, :grade
    invoke-static/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->nativeProcessFrontBacklightImage(JIIII)V
    :grade
    const/4 v6, 0x0
    aget v6, p1, v6
    float-to-int v6, v6
    move-object v7, p1
    invoke-static/range {v0 .. v7}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->nativeProcessRasterImage(JIIIII[F)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :failed

    :done
    return-void

    :failed
    move-exception v0
    return-void
.end method

.method public static gradeCapturedYuv(Lcom/google/googlex/gcam/YuvImage;Lcom/google/googlex/gcam/ShotMetadata;)V
    .locals 7

    if-eqz p0, :done
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->captureLookState(Lcom/google/googlex/gcam/ShotMetadata;)[F
    move-result-object p1
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->needsCaptureGrade([F)Z
    move-result v0
    if-eqz v0, :done

    const/4 v2, 0x0
    move-object v3, v2
    move-object v4, v2
    :try_start
    invoke-virtual {p0}, Lcom/google/googlex/gcam/YuvImage;->b()I
    move-result v0
    invoke-virtual {p0}, Lcom/google/googlex/gcam/YuvImage;->a()I
    move-result v1
    const/4 v5, 0x3
    new-instance v6, Lcom/google/googlex/gcam/InterleavedImageU8;
    invoke-direct {v6, v0, v1, v5}, Lcom/google/googlex/gcam/InterleavedImageU8;-><init>(III)V
    move-object v2, v6
    invoke-virtual {v2}, Lcom/google/googlex/gcam/InterleavedImageU8;->g()Lcom/google/googlex/gcam/InterleavedWriteViewU8;
    move-result-object v3
    invoke-static {p0, v3}, Lcom/google/googlex/gcam/image/YuvUtils;->c(Lcom/google/googlex/gcam/YuvImage;Lcom/google/googlex/gcam/InterleavedWriteViewU8;)Z
    move-result v0
    if-eqz v0, :close
    invoke-virtual {v2}, Lcom/google/googlex/gcam/InterleavedImageU8;->f()Lcom/google/googlex/gcam/InterleavedReadViewU8;
    move-result-object v4
    invoke-static {v4, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->gradeCapturedRgb(Lcom/google/googlex/gcam/InterleavedReadViewU8;[F)V
    invoke-static {v4, p0}, Lcom/google/googlex/gcam/image/YuvUtils;->a(Lcom/google/googlex/gcam/InterleavedReadViewU8;Lcom/google/googlex/gcam/YuvImage;)Z
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :failed
    goto :close

    :failed
    move-exception v0

    :close
    if-eqz v4, :close_write
    invoke-virtual {v4}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->h()V
    :close_write
    if-eqz v3, :close_image
    invoke-virtual {v3}, Lcom/google/googlex/gcam/InterleavedWriteViewU8;->c()V
    :close_image
    if-eqz v2, :done
    invoke-virtual {v2}, Lcom/google/googlex/gcam/InterleavedImageU8;->h()V
    :done
    return-void
.end method

.method public static captureLookModel(Lqym;Luhf;)Lqym;
    .locals 2

    if-eqz p1, :stock
    iget-object v0, p1, Luhf;->patchCaptureLook:[F
    if-eqz v0, :stock

    const/16 v1, 0xa
    aget v1, v0, v1
    float-to-int v1, v1
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isLookCaptureMode(I)Z
    move-result v1
    if-eqz v1, :stock

    const/4 v1, 0x0
    aget v0, v0, v1
    float-to-int v0, v0
    invoke-static {v0}, Lqwn;->f(I)Lqym;
    move-result-object p0

    :stock
    return-object p0
.end method

.method public static captureLookTypeForNative(ILuhf;)I
    .locals 2

    if-eqz p1, :stock
    iget-object v0, p1, Luhf;->patchCaptureLook:[F
    if-eqz v0, :stock

    const/16 v1, 0xa
    aget v1, v0, v1
    float-to-int v1, v1
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isLookCaptureMode(I)Z
    move-result v1
    if-eqz v1, :neutral

    const/4 v1, 0x0
    aget v0, v0, v1
    float-to-int v0, v0
    const/4 v1, 0x1
    if-eq v0, v1, :base
    const/4 v1, 0x3
    if-eq v0, v1, :base
    const/4 v1, 0x4
    if-eq v0, v1, :base

    # Creative presets are rendered once by the shared JPEG grader.
    :neutral
    const/4 v0, 0x0
    :base
    return v0

    :stock
    return p0
.end method

.method private static shouldRefreshExifThumbnail(Lcom/google/googlex/gcam/ShotMetadata;Luhf;)Z
    .locals 4

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->resolveCaptureLookName(Lcom/google/googlex/gcam/ShotMetadata;Luhf;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :check_state
    :refresh
    const/4 v0, 0x1
    return v0

    :check_state
    if-eqz p0, :check_timestamp
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->captureLookState(Lcom/google/googlex/gcam/ShotMetadata;)[F
    move-result-object v0
    if-eqz v0, :check_timestamp

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->needsCaptureGrade([F)Z
    move-result v1
    if-nez v1, :refresh

    array-length v1, v0
    const/4 v3, 0x0
    const/16 v2, 0x9
    if-le v1, v2, :check_p3
    aget v2, v0, v2
    cmpl-float v2, v2, v3
    if-gtz v2, :refresh

    :check_p3
    const/16 v2, 0x10
    if-le v1, v2, :check_timestamp
    aget v0, v0, v2
    cmpl-float v0, v0, v3
    if-nez v0, :refresh

    :check_timestamp
    if-eqz p0, :skip
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->photoTimestampCaption(Lcom/google/googlex/gcam/ShotMetadata;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :skip
    goto :refresh

    :skip
    const/4 v0, 0x0
    return v0
.end method

# Regenerate the embedded IFD1 EXIF thumbnail from the finished JPEG bytes when
# LUTs/looks, grain, P3 mapping, or photo timestamps change the main image after
# native HDR+ thumbnail encoding.
.method public static refreshExifThumbnail(Lcom/google/android/libraries/camera/exif/ExifInterface;[BLcom/google/googlex/gcam/ShotMetadata;Luhf;)V
    .locals 12

    if-eqz p0, :done
    if-eqz p1, :done

    iget-object v9, p0, Lcom/google/android/libraries/camera/exif/ExifInterface;->e:Lvcx;
    if-eqz v9, :done

    invoke-virtual {v9}, Lvcx;->f()Z
    move-result v0
    if-nez v0, :check_need
    invoke-virtual {v9}, Lvcx;->g()Z
    move-result v0
    if-eqz v0, :done

    :check_need
    invoke-static {p2, p3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->shouldRefreshExifThumbnail(Lcom/google/googlex/gcam/ShotMetadata;Luhf;)Z
    move-result v0
    if-eqz v0, :done

    const/4 v10, 0x0
    const/4 v11, 0x0

    :try_start
    new-instance v8, Landroid/graphics/BitmapFactory$Options;
    invoke-direct {v8}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v0, 0x1
    iput-boolean v0, v8, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    const/4 v1, 0x0
    array-length v2, p1
    invoke-static {p1, v1, v2, v8}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iget v3, v8, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    iget v4, v8, Landroid/graphics/BitmapFactory$Options;->outHeight:I
    if-lez v3, :cleanup
    if-lez v4, :cleanup

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I
    move-result v3

    const/4 v4, 0x1
    const/16 v5, 0x200

    :sample_loop
    mul-int/lit8 v6, v4, 0x2
    div-int v7, v3, v6
    if-lt v7, v5, :decode_full
    move v4, v6
    goto :sample_loop

    :decode_full
    iput-boolean v1, v8, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
    iput v4, v8, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    invoke-static {p1, v1, v2, v8}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object v10
    if-eqz v10, :cleanup

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I
    move-result v2
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I
    move-result v3
    if-lez v2, :cleanup
    if-lez v3, :cleanup

    move v4, v2
    move v6, v3
    if-lt v2, v3, :scale_portrait
    if-le v2, v5, :create_dst
    move v4, v5
    mul-int/lit16 v6, v3, 0x200
    div-int/lit8 v7, v2, 0x2
    add-int/2addr v6, v7
    div-int/2addr v6, v2
    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I
    move-result v6
    goto :create_dst

    :scale_portrait
    if-le v3, v5, :create_dst
    move v6, v5
    mul-int/lit16 v4, v2, 0x200
    div-int/lit8 v7, v3, 0x2
    add-int/2addr v4, v7
    div-int/2addr v4, v3
    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I
    move-result v4

    :create_dst
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static {v4, v6, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v11

    new-instance v0, Landroid/graphics/Canvas;
    invoke-direct {v0, v11}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v2, Landroid/graphics/Rect;
    invoke-direct {v2, v1, v1, v4, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v3, Landroid/graphics/Paint;
    const/4 v4, 0x2
    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v4, 0x0
    invoke-virtual {v0, v10, v4, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V
    const/4 v10, 0x0

    new-instance v0, Ljava/io/ByteArrayOutputStream;
    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;
    const/16 v2, 0x55
    invoke-virtual {v11, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    move-result v2
    if-eqz v2, :cleanup

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v2
    const v3, 0xc000
    array-length v4, v2
    if-lt v4, v3, :check_len

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V
    const/16 v4, 0x46
    invoke-virtual {v11, v1, v4, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    move-result v1
    if-eqz v1, :cleanup
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v2

    :check_len
    array-length v0, v2
    if-lez v0, :cleanup
    if-ge v0, v3, :cleanup

    invoke-virtual {v9}, Lvcx;->e()V
    iput-object v2, v9, Lvcx;->b:[B
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch_all

    goto :cleanup

    :catch_all
    move-exception v0

    :cleanup
    if-eqz v10, :cleanup_dst
    :try_recycle_src
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V
    :try_recycle_src_end
    .catch Ljava/lang/Throwable; {:try_recycle_src .. :try_recycle_src_end} :cleanup_dst

    :cleanup_dst
    if-eqz v11, :done
    :try_recycle_dst
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V
    :try_recycle_dst_end
    .catch Ljava/lang/Throwable; {:try_recycle_dst .. :try_recycle_dst_end} :done

    :done
    return-void
.end method
