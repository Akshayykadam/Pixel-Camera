.class public final synthetic Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:J

.field public final synthetic f$2:Landroid/content/Context;

.field public final synthetic f$3:F


# direct methods
.method public synthetic constructor <init>(IJLandroid/content/Context;F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda1;->f$0:I

    iput-wide p2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda1;->f$1:J

    iput-object p4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda1;->f$2:Landroid/content/Context;

    iput p5, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda1;->f$3:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda1;->f$0:I

    iget-wide v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda1;->f$1:J

    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda1;->f$2:Landroid/content/Context;

    iget v4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$$ExternalSyntheticLambda1;->f$3:F

    invoke-static {v0, v1, v2, v3, v4}, Lcom/google/android/patch/cameralooks/TomteLutManager;->lambda$enqueuePreviewsLocked$0(IJLandroid/content/Context;F)V

    return-void
.end method
