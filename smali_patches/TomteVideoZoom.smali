.class public final Lcom/google/android/patch/cameralooks/TomteVideoZoom;
.super Ljava/lang/Object;
.implements Landroid/animation/TimeInterpolator;

.field private static volatile sTelephotoController:Ljava/lang/ref/WeakReference;

.field private final logRatio:D
.field private final span:D

.method private constructor <init>(D)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-wide p1, p0, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->logRatio:D
    invoke-static {p1, p2}, Ljava/lang/Math;->expm1(D)D
    move-result-wide v0
    iput-wide v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->span:D
    return-void
.end method

.method public static resetTelephotoRamp()V
    .locals 1

    const/4 v0, 0x0
    sput-object v0, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->sTelephotoController:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method private static firstTelephotoDuration(Lkmo;FFI)I
    .locals 3

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isFrontCameraActive()Z
    move-result v0
    if-nez v0, :done

    # A zoom beginning in telephoto range means this controller has
    # already reached it. A cancelled initial zoom does not arm this.
    const/high16 v0, 0x40800000    # 4.0f
    cmpl-float v1, p1, v0
    if-ltz v1, :check_entry

    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    sput-object v0, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->sTelephotoController:Ljava/lang/ref/WeakReference;
    return p3

    :check_entry
    cmpl-float v1, p2, v0
    if-ltz v1, :done

    const/high16 v0, 0x3fc00000    # 1.5f
    cmpl-float v1, p1, v0
    if-gtz v1, :done

    const/high16 v0, 0x3f400000    # 0.75f
    cmpg-float v1, p1, v0
    if-ltz v1, :done

    sget-object v2, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->sTelephotoController:Ljava/lang/ref/WeakReference;
    if-eqz v2, :cold_entry

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;
    move-result-object v2
    if-eq p0, v2, :done

    :cold_entry
    add-int/lit16 p3, p3, 0xb4    # 180 ms, only for the first long rear zoom

    :done
    return p3
.end method

.method public static configure(Lkmo;Landroid/animation/ValueAnimator;FFI)I
    .locals 6

    iget-object v0, p0, Lkmo;->e:Lurt;
    invoke-interface {v0}, Lurt;->d()Ljava/lang/Object;
    move-result-object v0
    sget-object v1, Ltbp;->c:Ltbp;
    if-ne v0, v1, :stock_duration

    invoke-static {p2}, Ljava/lang/Float;->isFinite(F)Z
    move-result v0
    if-eqz v0, :stock_duration
    invoke-static {p3}, Ljava/lang/Float;->isFinite(F)Z
    move-result v0
    if-eqz v0, :stock_duration

    const/4 v0, 0x0
    cmpg-float v1, p2, v0
    if-lez v1, :stock_duration
    cmpg-float v1, p3, v0
    if-lez v1, :stock_duration
    cmpl-float v1, p2, p3
    if-eqz v1, :stock_duration

    # Keep the apparent scale change proportional to the current zoom.
    float-to-double v0, p3
    float-to-double v2, p2
    div-double/2addr v0, v2
    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D
    move-result-wide v0

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteVideoZoom;
    invoke-direct {v2, v0, v1}, Lcom/google/android/patch/cameralooks/TomteVideoZoom;-><init>(D)V
    invoke-virtual {p1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    # 310 ms plus 100 ms per doubling, capped at 650 ms.
    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D
    move-result-wide v0
    const-wide v2, 0x3fe62e42fefa39efL    # ln(2)
    div-double/2addr v0, v2
    const-wide/high16 v2, 0x4059000000000000L    # 100.0
    mul-double/2addr v0, v2
    const-wide v2, 0x4073600000000000L    # 310.0
    add-double/2addr v0, v2
    double-to-int v0, v0
    const/16 v1, 0x28a    # 650
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static {p0, p2, p3, v0}, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->firstTelephotoDuration(Lkmo;FFI)I
    move-result v0
    return v0

    :stock_duration
    return p4
.end method

.method public getInterpolation(F)F
    .locals 5

    # Ease the first and last fifth and keep the middle at constant speed.
    const v0, 0x3e4ccccd    # 0.2f
    cmpg-float v1, p1, v0
    if-gez v1, :middle
    mul-float/2addr p1, p1
    const/high16 v0, 0x40480000    # 3.125f
    mul-float/2addr p1, v0
    goto :map_fraction

    :middle
    const v0, 0x3f4ccccd    # 0.8f
    cmpl-float v1, p1, v0
    if-gtz v1, :ease_out
    const/high16 v0, 0x3fa00000    # 1.25f
    mul-float/2addr p1, v0
    const/high16 v0, 0x3e000000    # 0.125f
    sub-float/2addr p1, v0
    goto :map_fraction

    :ease_out
    const/high16 v0, 0x3f800000    # 1.0f
    sub-float p1, v0, p1
    mul-float/2addr p1, p1
    const/high16 v1, 0x40480000    # 3.125f
    mul-float/2addr p1, v1
    sub-float p1, v0, p1

    :map_fraction
    float-to-double v0, p1
    iget-wide v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->logRatio:D
    mul-double/2addr v0, v2
    invoke-static {v0, v1}, Ljava/lang/Math;->expm1(D)D
    move-result-wide v0
    iget-wide v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->span:D
    div-double/2addr v0, v2
    double-to-float v0, v0
    return v0
.end method
