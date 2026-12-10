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
