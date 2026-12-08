.class Lcom/google/android/patch/cameralooks/TomteLutActivity$15;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$bars:[Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;

.field final synthetic val$schedulePreview:Ljava/lang/Runnable;

.field final synthetic val$steps:[I

.field final synthetic val$valLabels:[Landroid/widget/TextView;

.field final synthetic val$vals:[F


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;[F[Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;[I[Landroid/widget/TextView;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1153
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;->val$vals:[F

    iput-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;->val$bars:[Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;

    iput-object p4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;->val$steps:[I

    iput-object p5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;->val$valLabels:[Landroid/widget/TextView;

    iput-object p6, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;->val$schedulePreview:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 1156
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;->val$vals:[F

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    aput v0, p1, v1

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;->val$vals:[F

    const/4 v0, 0x1

    const/4 v2, 0x0

    aput v2, p1, v0

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;->val$vals:[F

    const/4 v0, 0x2

    aput v2, p1, v0

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;->val$vals:[F

    const/4 v0, 0x3

    aput v2, p1, v0

    .line 1157
    move p1, v1

    :goto_0
    const/4 v0, 0x4

    if-ge p1, v0, :cond_1

    .line 1158
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;->val$bars:[Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;

    aget-object v0, v0, p1

    if-nez p1, :cond_0

    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;->val$steps:[I

    aget v2, v2, v1

    goto :goto_1

    :cond_0
    move v2, v1

    :goto_1
    invoke-virtual {v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->setStepProgress(I)V

    .line 1159
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;->val$valLabels:[Landroid/widget/TextView;

    aget-object v0, v0, p1

    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;->val$vals:[F

    aget v2, v2, p1

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1157
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 1161
    :cond_1
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;->val$schedulePreview:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1162
    return-void
.end method
