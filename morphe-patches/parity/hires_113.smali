# These methods are assembled into the native sensor metadata builder.

.method private static patchMaxPixelArray(Lvkn;)Landroid/util/Size;
    .locals 3

    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PIXEL_ARRAY_SIZE_MAXIMUM_RESOLUTION:Landroid/hardware/camera2/CameraCharacteristics$Key;
    invoke-interface {p0, v0}, Lvkn;->n(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/util/Size;
    if-eqz v0, :binned
    return-object v0

    :binned
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PIXEL_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;
    invoke-interface {p0, v0}, Lvkn;->p(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/util/Size;
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I
    move-result v1
    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I
    move-result v2
    shl-int/lit8 v1, v1, 0x1
    shl-int/lit8 v2, v2, 0x1
    new-instance v0, Landroid/util/Size;
    invoke-direct {v0, v1, v2}, Landroid/util/Size;-><init>(II)V
    return-object v0
.end method

.method private static patchMaxActiveArray(Lvkn;Landroid/util/Size;)Landroid/graphics/Rect;
    .locals 5

    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PRE_CORRECTION_ACTIVE_ARRAY_SIZE_MAXIMUM_RESOLUTION:Landroid/hardware/camera2/CameraCharacteristics$Key;
    invoke-interface {p0, v0}, Lvkn;->n(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/Rect;
    if-eqz v0, :active_max
    return-object v0

    :active_max
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_ACTIVE_ARRAY_SIZE_MAXIMUM_RESOLUTION:Landroid/hardware/camera2/CameraCharacteristics$Key;
    invoke-interface {p0, v0}, Lvkn;->n(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/Rect;
    if-eqz v0, :binned
    return-object v0

    :binned
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PIXEL_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;
    invoke-interface {p0, v0}, Lvkn;->p(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/util/Size;
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PRE_CORRECTION_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;
    invoke-interface {p0, v0}, Lvkn;->p(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/Rect;
    new-instance v2, Landroid/graphics/Rect;
    invoke-direct {v2, v0}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V
    move-object v0, v2
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I
    move-result v2
    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I
    move-result v3
    iget v4, v0, Landroid/graphics/Rect;->left:I
    mul-int/2addr v4, v2
    div-int/2addr v4, v3
    iput v4, v0, Landroid/graphics/Rect;->left:I
    iget v4, v0, Landroid/graphics/Rect;->right:I
    mul-int/2addr v4, v2
    div-int/2addr v4, v3
    iput v4, v0, Landroid/graphics/Rect;->right:I
    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I
    move-result v2
    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I
    move-result v3
    iget v4, v0, Landroid/graphics/Rect;->top:I
    mul-int/2addr v4, v2
    div-int/2addr v4, v3
    iput v4, v0, Landroid/graphics/Rect;->top:I
    iget v4, v0, Landroid/graphics/Rect;->bottom:I
    mul-int/2addr v4, v2
    div-int/2addr v4, v3
    iput v4, v0, Landroid/graphics/Rect;->bottom:I
    return-object v0
.end method
