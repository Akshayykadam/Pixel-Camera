.class Lcom/google/android/patch/cameralooks/TomteLutActivity$8;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity;->attachDragHandle(Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private active:Z

.field private autoScrollTask:Ljava/lang/Runnable;

.field private grabOffsetFromTop:F

.field private lastRawY:F

.field final synthetic this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

.field final synthetic val$handle:Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;

.field final synthetic val$row:Landroid/view/View;


# direct methods
.method public static synthetic $r8$lambda$SsQBwMBoqfq552eHZV31hHQMERU(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;[I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->lambda$finishDrag$1([I)V

    return-void
.end method

.method public static synthetic $r8$lambda$lAvEA43fzxpMhp-Sl1tVFPMoTGM(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;Ljava/io/IOException;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->lambda$finishDrag$0(Ljava/io/IOException;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetactive(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->active:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetgrabOffsetFromTop(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;)F
    .locals 0

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->grabOffsetFromTop:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetlastRawY(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;)F
    .locals 0

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->lastRawY:F

    return p0
.end method

.method static bridge synthetic -$$Nest$mclampDesiredTop(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;F)F
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->clampDesiredTop(F)F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdateDrag(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->updateDrag(F)V

    return-void
.end method

.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 667
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$handle:Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;

    iput-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private clampDesiredTop(F)F
    .locals 6

    .line 690
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    .line 691
    if-nez v0, :cond_0

    return p1

    .line 692
    :cond_0
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 693
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 694
    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v3

    const/4 v4, 0x1

    sub-int/2addr v0, v4

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 695
    invoke-virtual {v2, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 696
    aget v3, v1, v4

    int-to-float v3, v3

    invoke-virtual {v2}, Landroid/view/View;->getTranslationY()F

    move-result v2

    sub-float/2addr v3, v2

    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    const/16 v5, 0x8

    invoke-static {v2, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mdp(Lcom/google/android/patch/cameralooks/TomteLutActivity;I)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v3, v2

    .line 697
    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 698
    aget v1, v1, v4

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v1, v0

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v1, v0

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mdp(Lcom/google/android/patch/cameralooks/TomteLutActivity;I)I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v1, v0

    .line 699
    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method private computeCenterY(Landroid/view/View;[I)F
    .locals 1

    .line 703
    invoke-virtual {p1, p2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 704
    const/4 v0, 0x1

    aget p2, p2, v0

    int-to-float p2, p2

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result v0

    sub-float/2addr p2, v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p1, v0

    add-float/2addr p2, p1

    return p2
.end method

.method private finishDrag()V
    .locals 5

    .line 798
    iget-boolean v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->active:Z

    if-nez v0, :cond_0

    return-void

    .line 799
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->active:Z

    .line 800
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v1, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fputmDraggingRow(Lcom/google/android/patch/cameralooks/TomteLutActivity;Z)V

    .line 801
    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->stopAutoScroll()V

    .line 802
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$handle:Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;

    invoke-virtual {v1, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->setGrabbed(Z)V

    .line 803
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmScrollView(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/ScrollView;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmScrollView(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/ScrollView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->requestDisallowInterceptTouchEvent(Z)V

    .line 805
    :cond_1
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 806
    const-wide/16 v2, 0x96

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 807
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mrefreshCardGroupRadii(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/view/View;)V

    .line 808
    invoke-direct {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->performDragHaptic(Z)V

    .line 810
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    .line 811
    new-array v2, v1, [I

    .line 812
    nop

    :goto_0
    if-ge v0, v1, :cond_3

    .line 813
    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    .line 814
    instance-of v4, v3, Ljava/lang/Integer;

    if-eqz v4, :cond_2

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_1

    :cond_2
    const/4 v3, -0x1

    :goto_1
    aput v3, v2, v0

    .line 812
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 816
    :cond_3
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmExecutor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;[I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 828
    return-void
.end method

.method private synthetic lambda$finishDrag$0(Ljava/io/IOException;)V
    .locals 2

    .line 821
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 822
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    const-string v1, "Couldn\'t reorder looks"

    invoke-static {v0, v1, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mshowErrorDialog(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 823
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mrefreshUi(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    .line 825
    :cond_0
    return-void
.end method

.method private synthetic lambda$finishDrag$1([I)V
    .locals 2

    .line 818
    :try_start_0
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->reorderEntries(Landroid/content/Context;[I)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 826
    goto :goto_0

    .line 819
    :catch_0
    move-exception p1

    .line 820
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$$ExternalSyntheticLambda1;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;Ljava/io/IOException;)V

    invoke-virtual {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 827
    :goto_0
    return-void
.end method

.method private performDragHaptic(Z)V
    .locals 3

    .line 681
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x4

    const/16 v2, 0x22

    if-lt v0, v2, :cond_1

    .line 682
    if-eqz p1, :cond_0

    const/16 p1, 0x19

    goto :goto_0

    :cond_0
    const/16 p1, 0x1b

    goto :goto_0

    .line 683
    :cond_1
    if-eqz p1, :cond_2

    const/4 p1, 0x0

    goto :goto_0

    :cond_2
    move p1, v1

    .line 684
    :goto_0
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$handle:Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;

    invoke-virtual {v0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->performHapticFeedback(I)Z

    move-result p1

    if-nez p1, :cond_3

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v2, :cond_3

    .line 685
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$handle:Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;

    invoke-virtual {p1, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->performHapticFeedback(I)Z

    .line 687
    :cond_3
    return-void
.end method

.method private stopAutoScroll()V
    .locals 2

    .line 674
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->autoScrollTask:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 675
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmScrollView(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->autoScrollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 676
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->autoScrollTask:Ljava/lang/Runnable;

    .line 678
    :cond_0
    return-void
.end method

.method private updateDrag(F)V
    .locals 9

    .line 708
    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->lastRawY:F

    .line 709
    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->grabOffsetFromTop:F

    sub-float/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->clampDesiredTop(F)F

    move-result p1

    .line 710
    const/4 v0, 0x2

    new-array v1, v0, [I

    .line 711
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 712
    const/4 v2, 0x1

    aget v3, v1, v2

    int-to-float v3, v3

    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getTranslationY()F

    move-result v4

    sub-float/2addr v3, v4

    .line 713
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    sub-float v3, p1, v3

    invoke-virtual {v4, v3}, Landroid/view/View;->setTranslationY(F)V

    .line 715
    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    add-float/2addr p1, v3

    .line 716
    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v3

    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v3

    .line 717
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    .line 718
    if-ltz v3, :cond_8

    if-ge v4, v0, :cond_0

    goto/16 :goto_6

    .line 720
    :cond_0
    nop

    .line 721
    add-int/lit8 v0, v3, -0x1

    move v5, v0

    move v6, v3

    :goto_0
    if-ltz v5, :cond_1

    .line 722
    iget-object v7, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    invoke-direct {p0, v7, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->computeCenterY(Landroid/view/View;[I)F

    move-result v7

    cmpg-float v7, p1, v7

    if-gez v7, :cond_1

    .line 723
    nop

    .line 721
    add-int/lit8 v6, v5, -0x1

    move v8, v6

    move v6, v5

    move v5, v8

    goto :goto_0

    .line 728
    :cond_1
    if-ne v6, v3, :cond_2

    .line 729
    add-int/lit8 v5, v3, 0x1

    :goto_1
    if-ge v5, v4, :cond_2

    .line 730
    iget-object v7, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    invoke-direct {p0, v7, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->computeCenterY(Landroid/view/View;[I)F

    move-result v7

    cmpl-float v7, p1, v7

    if-lez v7, :cond_2

    .line 731
    nop

    .line 729
    add-int/lit8 v6, v5, 0x1

    move v8, v6

    move v6, v5

    move v5, v8

    goto :goto_1

    .line 737
    :cond_2
    if-ne v6, v3, :cond_3

    return-void

    .line 739
    :cond_3
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 740
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 741
    if-ge v6, v3, :cond_5

    .line 742
    move v3, v0

    :goto_2
    if-lt v3, v6, :cond_4

    .line 743
    iget-object v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 744
    invoke-virtual {v5, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 745
    invoke-interface {p1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 746
    aget v5, v1, v2

    int-to-float v5, v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 742
    add-int/lit8 v3, v3, -0x1

    goto :goto_2

    .line 750
    :cond_4
    nop

    :goto_3
    if-lt v0, v6, :cond_7

    .line 751
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 752
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 753
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v2

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 750
    add-int/lit8 v0, v0, -0x1

    goto :goto_3

    .line 756
    :cond_5
    add-int/2addr v3, v2

    move v0, v3

    :goto_4
    if-gt v0, v6, :cond_6

    .line 757
    iget-object v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v5

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 758
    invoke-virtual {v5, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 759
    invoke-interface {p1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 760
    aget v5, v1, v2

    int-to-float v5, v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 756
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 762
    :cond_6
    nop

    :goto_5
    if-gt v3, v6, :cond_7

    .line 763
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 764
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 765
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    add-int/lit8 v2, v3, -0x1

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 762
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 769
    :cond_7
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mrefreshCardGroupRadii(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/view/View;)V

    .line 770
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->performDragHaptic(Z)V

    .line 772
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 773
    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;

    invoke-direct {v1, p0, v0, p1, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$1;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;Landroid/view/ViewTreeObserver;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 795
    return-void

    .line 718
    :cond_8
    :goto_6
    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 832
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_0

    .line 889
    return v0

    .line 880
    :pswitch_0
    iget-boolean p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->active:Z

    if-nez p1, :cond_0

    return v0

    .line 881
    :cond_0
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmScrollView(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/ScrollView;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmScrollView(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/ScrollView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->requestDisallowInterceptTouchEvent(Z)V

    .line 882
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->updateDrag(F)V

    .line 883
    return v1

    .line 886
    :pswitch_1
    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->finishDrag()V

    .line 887
    return v1

    .line 834
    :pswitch_2
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmDraggingRow(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Z

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    const/4 v2, 0x2

    if-ge p1, v2, :cond_2

    goto/16 :goto_0

    .line 835
    :cond_2
    iput-boolean v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->active:Z

    .line 836
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {p1, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fputmDraggingRow(Lcom/google/android/patch/cameralooks/TomteLutActivity;Z)V

    .line 837
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$handle:Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;

    invoke-virtual {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 838
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$handle:Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;

    invoke-virtual {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 840
    :cond_3
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmScrollView(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/ScrollView;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmScrollView(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/ScrollView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->requestDisallowInterceptTouchEvent(Z)V

    .line 841
    :cond_4
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 842
    new-array p1, v2, [I

    .line 843
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 844
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    aget p1, p1, v1

    int-to-float p1, p1

    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTranslationY()F

    move-result v2

    sub-float/2addr p1, v2

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->grabOffsetFromTop:F

    .line 845
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->lastRawY:F

    .line 846
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$handle:Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;

    invoke-virtual {p1, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->setGrabbed(Z)V

    .line 847
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    invoke-static {p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mrefreshCardGroupRadii(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/view/View;)V

    .line 848
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    const/16 v0, 0x8

    invoke-static {p2, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mdp(Lcom/google/android/patch/cameralooks/TomteLutActivity;I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationZ(F)V

    .line 849
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$row:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const p2, 0x3f828f5c    # 1.02f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v2, 0x6e

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 850
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 851
    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->performDragHaptic(Z)V

    .line 853
    new-instance p1, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;

    invoke-direct {p1, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;)V

    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->autoScrollTask:Ljava/lang/Runnable;

    .line 876
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmScrollView(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/ScrollView;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmScrollView(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/ScrollView;

    move-result-object p1

    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->autoScrollTask:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/widget/ScrollView;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 877
    :cond_5
    return v1

    .line 834
    :cond_6
    :goto_0
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
