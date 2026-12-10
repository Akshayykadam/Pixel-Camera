.method private static tuneTelephotoPortrait(Lcom/google/googlex/gcam/PortraitRequest;Ljava/lang/String;)V
    .locals 4

    sget-boolean v0, Lqiq;->backportTelephotoPortrait:Z
    if-eqz v0, :done

    invoke-virtual {p0}, Lcom/google/googlex/gcam/PortraitRequest;->b()Lcom/google/googlex/gcam/StringStaticMetadataMap;
    move-result-object v0
    invoke-virtual {v0, p1}, Lcom/google/googlex/gcam/StringStaticMetadataMap;->a(Ljava/lang/String;)Lcom/google/googlex/gcam/StaticMetadata;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0}, Lcom/google/googlex/gcam/StaticMetadata;->g()Laaew;
    move-result-object v0
    sget-object v1, Laaew;->j:Laaew;
    if-eq v0, v1, :telephoto
    sget-object v1, Laaew;->k:Laaew;
    if-ne v0, v1, :done

    :telephoto
    const/4 v1, 0x3
    const-string v0, "TelePortraitEdges"
    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v2
    if-eqz v2, :check_opencl

    iget-wide v2, p0, Lcom/google/googlex/gcam/PortraitRequest;->a:J
    const/4 v0, 0x1
    invoke-static {v2, v3, p0, v0}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_apply_portrait_matting_set(JLcom/google/googlex/gcam/PortraitRequest;Z)V
    invoke-static {v2, v3, p0, v0}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_enable_edge_cleanup_set(JLcom/google/googlex/gcam/PortraitRequest;Z)V
    const-string v0, "TelephotoPortrait"
    const-string v2, "Enabled portrait matting and edge cleanup"
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :check_opencl
    const-string v0, "TelePortraitOpenCL"
    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v0
    if-eqz v0, :done
    const-string v0, "husky"
    sget-object v1, Landroid/os/Build;->DEVICE:Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :done

    iget-wide v2, p0, Lcom/google/googlex/gcam/PortraitRequest;->a:J
    const/4 v0, 0x1
    invoke-static {v2, v3, p0, v0}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_use_opencl_depth_set(JLcom/google/googlex/gcam/PortraitRequest;Z)V
    const-string v0, "TelephotoPortrait"
    const-string v2, "Enabled OpenCL depth"
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :done
    return-void
.end method
