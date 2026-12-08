.class Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->updateDrag(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

.field final synthetic val$displacedOldTops:Ljava/util/List;

.field final synthetic val$displacedViews:Ljava/util/List;

.field final synthetic val$vto:Landroid/view/ViewTreeObserver;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;Landroid/view/ViewTreeObserver;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 773
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;->val$vto:Landroid/view/ViewTreeObserver;

    iput-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;->val$displacedViews:Ljava/util/List;

    iput-object p4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;->val$displacedOldTops:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 6

    .line 776
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;->val$vto:Landroid/view/ViewTreeObserver;

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;->val$vto:Landroid/view/ViewTreeObserver;

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 777
    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 778
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->-$$Nest$fgetlastRawY(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;)F

    move-result v2

    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->-$$Nest$fgetgrabOffsetFromTop(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;)F

    move-result v3

    sub-float/2addr v2, v3

    invoke-static {v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->-$$Nest$mclampDesiredTop(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;F)F

    move-result v1

    .line 779
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    iget-object v2, v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 780
    const/4 v2, 0x1

    aget v3, v0, v2

    int-to-float v3, v3

    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    iget-object v4, v4, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getTranslationY()F

    move-result v4

    sub-float/2addr v3, v4

    .line 781
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    iget-object v4, v4, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    sub-float/2addr v1, v3

    invoke-virtual {v4, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 783
    const/4 v1, 0x0

    :goto_0
    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;->val$displacedViews:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_1

    .line 784
    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;->val$displacedViews:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 785
    invoke-virtual {v3, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 786
    aget v4, v0, v2

    int-to-float v4, v4

    invoke-virtual {v3}, Landroid/view/View;->getTranslationY()F

    move-result v5

    sub-float/2addr v4, v5

    .line 787
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 788
    iget-object v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;->val$displacedOldTops:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    sub-float/2addr v5, v4

    invoke-virtual {v3, v5}, Landroid/view/View;->setTranslationY(F)V

    .line 789
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const-wide/16 v4, 0x8c

    invoke-virtual {v3, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    new-instance v4, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v4}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 790
    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 783
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 792
    :cond_1
    return v2
.end method
