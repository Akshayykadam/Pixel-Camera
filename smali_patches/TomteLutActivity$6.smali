.class Lcom/google/android/patch/cameralooks/TomteLutActivity$6;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildEntryCard(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Z)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

.field final synthetic val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

.field final synthetic val$pctTv:Landroid/widget/TextView;

.field final synthetic val$thumb:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/TextView;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 331
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->val$pctTv:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iput-object p4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->val$thumb:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    .line 334
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->val$pctTv:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Strength "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 335
    if-eqz p3, :cond_0

    .line 336
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget p3, p3, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    int-to-float p2, p2

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p2, v0

    const/4 v0, 0x0

    invoke-static {p1, p3, p2, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->updateIntensity(Landroid/content/Context;IFZ)V

    .line 338
    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 341
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 345
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    .line 346
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmExecutor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$6$1;

    invoke-direct {v1, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$6$1;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$6;F)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 353
    return-void
.end method
