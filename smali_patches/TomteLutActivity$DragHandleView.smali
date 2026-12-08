.class final Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;
.super Landroid/view/View;
.source "TomteLutActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DragHandleView"
.end annotation


# instance fields
.field private final mPaint:Landroid/graphics/Paint;

.field private mPressed:Z

.field final synthetic this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/content/Context;)V
    .locals 0

    .line 637
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    .line 638
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 634
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->mPaint:Landroid/graphics/Paint;

    .line 639
    invoke-virtual {p0, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->setClickable(Z)V

    .line 640
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 649
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 650
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 651
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    .line 652
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    .line 653
    const v2, 0x40333333    # 2.8f

    mul-float/2addr v2, v0

    .line 654
    const v4, 0x4099999a    # 4.8f

    mul-float/2addr v4, v0

    .line 655
    const v5, 0x3fd33333    # 1.65f

    mul-float/2addr v0, v5

    .line 656
    iget-object v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->mPaint:Landroid/graphics/Paint;

    iget-boolean v6, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->mPressed:Z

    if-eqz v6, :cond_0

    iget-object v6, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmPrimaryColor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)I

    move-result v6

    goto :goto_0

    :cond_0
    iget-object v6, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmOnSurfaceVariantColor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)I

    move-result v6

    :goto_0
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 657
    iget-object v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->mPaint:Landroid/graphics/Paint;

    iget-boolean v6, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->mPressed:Z

    if-eqz v6, :cond_1

    const/16 v6, 0xff

    goto :goto_1

    :cond_1
    const/16 v6, 0xaf

    :goto_1
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 658
    const/4 v5, -0x1

    :goto_2
    const/4 v6, 0x1

    if-gt v5, v6, :cond_2

    .line 659
    int-to-float v6, v5

    mul-float/2addr v6, v4

    add-float/2addr v6, v3

    .line 660
    sub-float v7, v1, v2

    iget-object v8, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v6, v0, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 661
    add-float v7, v1, v2

    iget-object v8, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v6, v0, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 658
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 663
    :cond_2
    return-void
.end method

.method setGrabbed(Z)V
    .locals 0

    .line 643
    iput-boolean p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->mPressed:Z

    .line 644
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->invalidate()V

    .line 645
    return-void
.end method
