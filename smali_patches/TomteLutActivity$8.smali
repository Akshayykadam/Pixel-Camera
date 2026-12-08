.class Lcom/google/android/patch/cameralooks/TomteLutActivity$8;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity;->showPresetPolishDialog(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

.field final synthetic val$dismissed:[Z

.field final synthetic val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

.field final synthetic val$previewView:Landroid/widget/ImageView;

.field final synthetic val$renderSeq:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic val$vals:[F


# direct methods
.method public static synthetic $r8$lambda$a4510zp-iKtHz2IyjrsGAfhDuDc(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;[ZLjava/util/concurrent/atomic/AtomicInteger;ILandroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->lambda$run$0([ZLjava/util/concurrent/atomic/AtomicInteger;ILandroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wcrfwklHezfRys2sK26ZMt6UCrg(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;Ljava/util/concurrent/atomic/AtomicInteger;I[ZLcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;FFFFLandroid/widget/ImageView;)V
    .locals 0

    invoke-direct/range {p0 .. p9}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->lambda$run$1(Ljava/util/concurrent/atomic/AtomicInteger;I[ZLcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;FFFFLandroid/widget/ImageView;)V

    return-void
.end method

.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/util/concurrent/atomic/AtomicInteger;[F[ZLcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 651
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$renderSeq:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$vals:[F

    iput-object p4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$dismissed:[Z

    iput-object p5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iput-object p6, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$previewView:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$run$0([ZLjava/util/concurrent/atomic/AtomicInteger;ILandroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 662
    const/4 v0, 0x0

    aget-boolean p1, p1, v0

    if-nez p1, :cond_0

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p1

    if-ne p1, p3, :cond_0

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    .line 663
    invoke-virtual {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-virtual {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_0

    .line 664
    invoke-virtual {p4, p5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 666
    :cond_0
    invoke-virtual {p5}, Landroid/graphics/Bitmap;->recycle()V

    .line 668
    :goto_0
    return-void
.end method

.method private synthetic lambda$run$1(Ljava/util/concurrent/atomic/AtomicInteger;I[ZLcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;FFFFLandroid/widget/ImageView;)V
    .locals 10

    .line 657
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-ne v0, p2, :cond_2

    const/4 v0, 0x0

    aget-boolean v0, p3, v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 658
    :cond_0
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget v2, p4, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    move v3, p5

    move/from16 v4, p6

    move/from16 v5, p7

    move/from16 v6, p8

    invoke-static/range {v1 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutManager;->renderSamplePreviewBitmap(Landroid/content/Context;IFFFF)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 660
    if-nez v9, :cond_1

    return-void

    .line 661
    :cond_1
    iget-object p4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    new-instance v3, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$$ExternalSyntheticLambda1;

    move-object v4, p0

    move-object v6, p1

    move v7, p2

    move-object v5, p3

    move-object/from16 v8, p9

    invoke-direct/range {v3 .. v9}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$$ExternalSyntheticLambda1;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;[ZLjava/util/concurrent/atomic/AtomicInteger;ILandroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-virtual {p4, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 669
    return-void

    .line 657
    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 654
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$renderSeq:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v4

    .line 655
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$vals:[F

    const/4 v1, 0x0

    aget v7, v0, v1

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$vals:[F

    const/4 v1, 0x1

    aget v8, v0, v1

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$vals:[F

    const/4 v1, 0x2

    aget v9, v0, v1

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$vals:[F

    const/4 v1, 0x3

    aget v10, v0, v1

    .line 656
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmExecutor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$renderSeq:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$dismissed:[Z

    iget-object v6, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget-object v11, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$previewView:Landroid/widget/ImageView;

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$$ExternalSyntheticLambda0;

    move-object v2, p0

    invoke-direct/range {v1 .. v11}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;Ljava/util/concurrent/atomic/AtomicInteger;I[ZLcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;FFFFLandroid/widget/ImageView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 670
    return-void
.end method
