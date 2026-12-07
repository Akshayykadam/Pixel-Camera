.class Lcom/google/android/patch/cameralooks/TomteLutActivity$6$1;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->onStopTrackingTouch(Landroid/widget/SeekBar;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$6;

.field final synthetic val$val:F


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$6;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 346
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$6;

    iput p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6$1;->val$val:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 349
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$6;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$6;

    iget-object v1, v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v1, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6$1;->val$val:F

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lcom/google/android/patch/cameralooks/TomteLutManager;->updateIntensity(Landroid/content/Context;IFZ)V

    .line 350
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$6;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$6;

    iget-object v1, v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->val$thumb:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$6;

    iget-object v2, v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    invoke-static {v0, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mloadThumbnailAsync(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/ImageView;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 351
    return-void
.end method
