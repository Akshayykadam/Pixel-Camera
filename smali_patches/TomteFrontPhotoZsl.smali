.class public final Lcom/google/android/patch/cameralooks/TomteFrontPhotoZsl;
.super Ljava/lang/Object;
.implements Lpkg;

.field private final stock:Lpkg;
.field private final buffered:Lpkg;

.method private constructor <init>(Lpkg;Lpkg;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteFrontPhotoZsl;->stock:Lpkg;
    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteFrontPhotoZsl;->buffered:Lpkg;
    return-void
.end method

.method public static wrap(Lpkg;Lpkg;)Lpkg;
    .locals 1

    new-instance v0, Lcom/google/android/patch/cameralooks/TomteFrontPhotoZsl;
    invoke-direct {v0, p0, p1}, Lcom/google/android/patch/cameralooks/TomteFrontPhotoZsl;-><init>(Lpkg;Lpkg;)V
    return-object v0
.end method

.method public final a()Lurt;
    .locals 1

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteFrontPhotoZsl;->stock:Lpkg;
    invoke-interface {v0}, Lpkg;->a()Lurt;
    move-result-object v0
    return-object v0
.end method

.method public final b()Lurt;
    .locals 1

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteFrontPhotoZsl;->stock:Lpkg;
    invoke-interface {v0}, Lpkg;->b()Lurt;
    move-result-object v0
    return-object v0
.end method

.method public final c(Lpkf;Luec;)V
    .locals 3

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isFrontPhoto()Z
    move-result v0
    if-eqz v0, :stock

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteFrontPhotoZsl;->buffered:Lpkg;
    # The buffered command reports the availability of its native HDR+ fallback.
    invoke-interface {v0}, Lpkg;->a()Lurt;
    move-result-object v1
    invoke-interface {v1}, Lurt;->d()Ljava/lang/Object;
    move-result-object v1
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;
    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :stock
    invoke-interface {v0, p1, p2}, Lpkg;->c(Lpkf;Luec;)V
    return-void

    :stock
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteFrontPhotoZsl;->stock:Lpkg;
    invoke-interface {v0, p1, p2}, Lpkg;->c(Lpkf;Luec;)V
    return-void
.end method
