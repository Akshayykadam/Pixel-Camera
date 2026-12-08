.class public final Lcom/google/android/patch/cameralooks/TomteLutPolishControl;
.super Lqzm;
.source "TomteLutPolishControl.java"

# interfaces
.implements Ljava/lang/Runnable;

# instance fields
.field private final kind:I

.field private final labels:Lyuu;

.field private final obs:Luvk;

.field private final ticks:Lyvx;


# direct methods
.method public constructor <init>(Luun;Lrtd;Lrrw;Lqzh;Lqzd;I)V
    .locals 3

    invoke-direct/range {p0 .. p5}, Lqzm;-><init>(Luun;Lrtd;Lrrw;Lqzh;Lqzd;)V

    iput p6, p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->kind:I

    const-string v0, "0"

    const-string v1, "5"

    const-string v2, "10"

    invoke-static {v0, v1, v2}, Lyuu;->n(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyuu;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->labels:Lyuu;

    new-instance v0, Ladzn;

    const/4 v1, 0x0

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Ladzn;-><init>(II)V

    const/4 v2, 0x5

    invoke-static {v0, v2}, Ladyd;->m(Ladzl;I)Ladzl;

    move-result-object v0

    invoke-static {v0}, Lzek;->ad(Ljava/lang/Iterable;)Lyvx;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->ticks:Lyvx;

    const/4 v0, 0x1

    new-array v0, v0, [F

    const/4 v2, 0x0

    aput v2, v0, v1

    new-instance v1, Luvk;

    invoke-direct {v1, v0}, Luvk;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->obs:Luvk;

    return-void
.end method


# virtual methods
.method public final C()Lyuu;
    .locals 1

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->labels:Lyuu;

    return-object v0
.end method

.method public final D()Lyvx;
    .locals 1

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->ticks:Lyvx;

    return-object v0
.end method

.method public final E(Landroid/content/res/Resources;F)Ljava/lang/String;
    .locals 1

    invoke-static {p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->formatIntensityLevel(F)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final I()I
    .locals 1

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->kind:I

    add-int/lit8 v0, v0, 0x1b

    return v0
.end method

.method public final getKind()I
    .locals 1

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->kind:I

    return v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 2

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->kind:I

    if-nez v0, :cond_check_fade

    const-string v0, "Warm glow"

    return-object v0

    :cond_check_fade
    const/4 v1, 0x1

    if-ne v0, v1, :cond_edge

    const-string v0, "Soft fade"

    return-object v0

    :cond_edge
    const-string v0, "Edge shading"

    return-object v0
.end method

.method public final l()F
    .locals 2

    iget-object v0, p0, Lqzm;->k:Lqzh;

    invoke-interface {v0}, Lqzh;->e()Luvs;

    move-result-object v0

    invoke-interface {v0}, Luvs;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lqym;

    if-eqz v0, :cond_def

    invoke-virtual {v0}, Lqym;->a()I

    move-result v0

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->kind:I

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getPolishStep(II)F

    move-result v0

    return v0

    :cond_def
    const/4 v0, 0x0

    return v0
.end method

.method protected final n()Luvs;
    .locals 1

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->obs:Luvk;

    return-object v0
.end method

.method public final o(FZ)V
    .locals 4

    iget-object v0, p0, Lqzm;->k:Lqzh;

    invoke-interface {v0}, Lqzh;->e()Luvs;

    move-result-object v0

    invoke-interface {v0}, Luvs;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lqym;

    if-eqz v0, :cond_done

    invoke-virtual {v0}, Lqym;->a()I

    move-result v0

    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->kind:I

    const/4 v1, 0x0

    :try_start_save
    invoke-static {v1, v0, v2, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->setPolishStep(Landroid/content/Context;IIFZ)V
    :try_end_save
    .catch Ljava/io/IOException; {:try_start_save .. :try_end_save} :catch_save

    if-eqz p2, :cond_done

    goto :publish

    :catch_save
    move-exception v1

    iget-object v1, p0, Lqzm;->e:Landroid/view/View;

    if-eqz v1, :publish

    invoke-virtual {v1, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "Couldn\'t save look adjustment"

    const/4 v2, 0x0

    invoke-static {v1, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :publish
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->kind:I

    invoke-static {v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getPolishStep(II)F

    move-result p1

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->obs:Luvk;

    iget-object v2, v1, Luvk;->c:Ljava/lang/Object;

    check-cast v2, [F

    if-eqz v2, :cond_emit

    array-length v0, v2

    if-lez v0, :cond_emit

    const/4 v0, 0x0

    aget v2, v2, v0

    invoke-static {v2, p1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-eqz v0, :cond_done

    :cond_emit
    const/4 v0, 0x1

    new-array v0, v0, [F

    const/4 v2, 0x0

    aput p1, v0, v2

    invoke-virtual {v1, v0}, Luvk;->a(Ljava/lang/Object;)V

    :cond_done
    return-void
.end method

.method public final p(F)F
    .locals 1

    invoke-super {p0, p1}, Lqzm;->p(F)F

    move-result v0

    invoke-static {v0}, Ladza;->r(F)I

    move-result v0

    int-to-float v0, v0

    return v0
.end method

.method public final q()F
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final r()F
    .locals 1

    const/high16 v0, 0x41200000    # 10.0f

    return v0
.end method

.method public final s()F
    .locals 1

    const/high16 v0, 0x41200000    # 10.0f

    return v0
.end method

.method public final t()F
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final u()F
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final v()I
    .locals 1

    const v0, 0x7f130b21

    return v0
.end method

.method public final w()I
    .locals 1

    const/16 v0, 0xb

    return v0
.end method

.method public final x()I
    .locals 2

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->kind:I

    if-nez v0, :cond_fade

    const v0, 0x7f0a0673

    return v0

    :cond_fade
    const/4 v1, 0x1

    if-ne v0, v1, :cond_edge

    const v0, 0x7f0a0675

    return v0

    :cond_edge
    const v0, 0x7f0a0677

    return v0
.end method

.method public final y()I
    .locals 1

    const v0, 0x7f130b20

    return v0
.end method

.method public final run()V
    .locals 1

    iget-boolean v0, p0, Lqzm;->g:Z

    if-eqz v0, :done

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->l()F

    move-result v0

    invoke-virtual {p0, v0}, Lqzm;->H(F)V

    :done
    return-void
.end method
