.class Lcom/google/android/patch/cameralooks/TomteLutActivity$10;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$OnValueChangeListener;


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

.field final synthetic val$i:I

.field final synthetic val$maxStep:I

.field final synthetic val$schedulePreview:Ljava/lang/Runnable;

.field final synthetic val$valTv:Landroid/widget/TextView;

.field final synthetic val$vals:[F


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;[FIILandroid/widget/TextView;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1042
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;->val$vals:[F

    iput p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;->val$i:I

    iput p4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;->val$maxStep:I

    iput-object p5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;->val$valTv:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;->val$schedulePreview:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStopTracking()V
    .locals 1

    .line 1052
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;->val$schedulePreview:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1053
    return-void
.end method

.method public onValueChanged(IZ)V
    .locals 3

    .line 1045
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;->val$vals:[F

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;->val$i:I

    int-to-float p1, p1

    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;->val$maxStep:I

    int-to-float v2, v2

    div-float/2addr p1, v2

    aput p1, v0, v1

    .line 1046
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;->val$valTv:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;->val$vals:[F

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;->val$i:I

    aget v0, v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1047
    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;->val$schedulePreview:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1048
    :cond_0
    return-void
.end method
