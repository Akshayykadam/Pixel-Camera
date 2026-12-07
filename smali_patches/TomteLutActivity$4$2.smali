.class Lcom/google/android/patch/cameralooks/TomteLutActivity$4$2;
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

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$4;Ljava/lang/Throwable;)V
    .locals 0
    .param p1, "this$1"    # Lcom/google/android/patch/cameralooks/TomteLutActivity$4;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 394
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$2;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 397
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 398
    :cond_0
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->access$100(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 399
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->access$200(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    .line 400
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    const-string v1, "Couldn\'t add look"

    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$2;->val$t:Ljava/lang/Throwable;

    invoke-static {v0, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->access$300(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 401
    return-void

    .line 397
    :cond_1
    :goto_0
    return-void
.end method
