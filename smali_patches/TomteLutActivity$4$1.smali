.class Lcom/google/android/patch/cameralooks/TomteLutActivity$4$1;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

.field final synthetic val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$4;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 0
    .param p1, "this$1"    # Lcom/google/android/patch/cameralooks/TomteLutActivity$4;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 382
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$1;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 385
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 386
    :cond_0
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->access$100(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 387
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Added \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$1;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget-object v2, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\" to Looks"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 389
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 390
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->access$200(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    .line 391
    return-void

    .line 385
    :cond_1
    :goto_0
    return-void
.end method
