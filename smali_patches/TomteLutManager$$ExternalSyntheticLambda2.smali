.class public final synthetic Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:J

.field public final synthetic f$2:Landroid/content/Context;

.field public final synthetic f$3:F

.field public final synthetic f$4:F

.field public final synthetic f$5:F

.field public final synthetic f$6:F


# direct methods
.method public synthetic constructor <init>(IJLandroid/content/Context;FFFF)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;->f$0:I

    iput-wide p2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;->f$1:J

    iput-object p4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;->f$2:Landroid/content/Context;

    iput p5, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;->f$3:F

    iput p6, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;->f$4:F

    iput p7, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;->f$5:F

    iput p8, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;->f$6:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;->f$0:I

    iget-wide v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;->f$1:J

    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;->f$2:Landroid/content/Context;

    iget v4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;->f$3:F

    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;->f$4:F

    iget v6, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;->f$5:F

    iget v7, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda2;->f$6:F

    invoke-static/range {v0 .. v7}, Lcom/google/android/patch/cameralooks/TomteLutManager;->lambda$enqueuePreviewsLocked$1(IJLandroid/content/Context;FFFF)V

    return-void
.end method
