.method private static applyFastNightSightBudget(Lmzd;Lmtm;Lvpd;)V
    .locals 6

    sget-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;
    const-string v1, "husky"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :done

    # The engineering build exposes an ADB-only switch for same-build A/B runs.
    const-string v0, "FastNightSight"
    const/4 v1, 0x3    # Log.DEBUG
    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v0
    if-eqz v0, :done

    iget-object v0, p0, Lmzd;->q:Lmxm;
    sget-object v1, Lmxm;->c:Lmxm;
    if-ne v0, v1, :done

    const-string v0, "FastNightSight"
    const-string v1, "Checking handheld main-camera eligibility"
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    # Only the standard handheld Night Sight branch consumes this budget.
    iget-boolean v0, p1, Lmtm;->e:Z
    if-nez v0, :skip_tripod
    iget-boolean v0, p1, Lmtm;->g:Z
    if-nez v0, :skip_catfish
    iget-boolean v0, p1, Lmtm;->i:Z
    if-nez v0, :skip_layla
    iget-boolean v0, p1, Lmtm;->j:Z
    if-nez v0, :skip_layla_v2
    iget-boolean v0, p1, Lmtm;->k:Z
    if-nez v0, :skip_special_night

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->is50MPActive()Z
    move-result v0
    if-nez v0, :done

    # Keep manual shutter and gain overrides on the original planner budget.
    const/4 v0, 0x0
    iget v1, p1, Lmtm;->n:F
    cmpl-float v1, v1, v0
    if-gtz v1, :done
    iget v1, p1, Lmtm;->o:F
    cmpl-float v1, v1, v0
    if-gtz v1, :done

    # Require both the 1x zoom ratio and the 6.9 mm rear main lens.
    if-eqz p2, :done
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->CONTROL_ZOOM_RATIO:Landroid/hardware/camera2/CaptureResult$Key;
    invoke-interface {p2, v0}, Lvpd;->a(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    if-eqz v0, :done
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F
    move-result v0
    const/high16 v1, 0x3f800000    # 1.0f
    cmpl-float v0, v0, v1
    if-nez v0, :done

    sget-object v0, Landroid/hardware/camera2/CaptureResult;->LENS_FOCAL_LENGTH:Landroid/hardware/camera2/CaptureResult$Key;
    invoke-interface {p2, v0}, Lvpd;->a(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    if-eqz v0, :done
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F
    move-result v0
    const v1, 0x40dccccd    # 6.9f
    cmpl-float v0, v0, v1
    if-nez v0, :done

    sget-object v0, Landroid/hardware/camera2/CaptureResult;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureResult$Key;
    invoke-interface {p2, v0}, Lvpd;->a(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Long;
    if-eqz v0, :done
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J
    move-result-wide v0

    sget-object v2, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;
    invoke-interface {p2, v2}, Lvpd;->a(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Integer;
    if-eqz v2, :done
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I
    move-result v2
    if-lez v2, :done

    # Reject scenes above 0.5 s of ISO-100-equivalent preview exposure.
    const-wide/16 v3, 0x0
    cmp-long v5, v0, v3
    if-lez v5, :done
    int-to-long v2, v2
    const-wide v4, 0xba43b7400    # 50,000,000,000 ns × ISO
    div-long/2addr v4, v2
    cmp-long v2, v0, v4
    if-gtz v2, :skip_dark

    const-wide/16 v0, 0x4b0    # 1200 ms total burst budget
    iget-object v2, p1, Lmtm;->p:Lj$/util/Optional;
    invoke-virtual {v2}, Lj$/util/Optional;->isPresent()Z
    move-result v3
    if-eqz v3, :apply
    invoke-virtual {v2}, Lj$/util/Optional;->get()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Long;
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J
    move-result-wide v2
    const-wide/16 v4, 0x0
    cmp-long v4, v2, v4
    if-lez v4, :apply
    cmp-long v4, v2, v0
    if-lez v4, :done

    :apply
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    invoke-static {v0}, Lj$/util/Optional;->of(Ljava/lang/Object;)Lj$/util/Optional;
    move-result-object v0
    iput-object v0, p1, Lmtm;->p:Lj$/util/Optional;

    const-string v0, "FastNightSight"
    const-string v1, "Applying 1200 ms main-camera burst budget"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :done

    :skip_tripod
    const-string v1, "Skipped tripod capture"
    goto :log_skip

    :skip_catfish
    const-string v1, "Skipped Catfish capture"
    goto :log_skip

    :skip_layla
    const-string v1, "Skipped Layla capture"
    goto :log_skip

    :skip_layla_v2
    const-string v1, "Skipped Layla v2 capture"
    goto :log_skip

    :skip_special_night
    const-string v1, "Skipped special Night Sight capture"
    goto :log_skip

    :skip_dark
    const-string v1, "Skipped scene above exposure threshold"
    goto :log_skip

    :log_skip
    const-string v0, "FastNightSight"
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :done
    return-void
.end method
