.class Lcom/google/android/patch/cameralooks/TomteLutActivity$7$2;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$7;

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$7;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 400
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$7;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7$2;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 403
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$7;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->access$100(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 404
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$7;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->access$200(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    .line 405
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$7;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7$2;->val$t:Ljava/lang/Throwable;

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->access$400(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/Throwable;)V

    .line 406
    return-void
.end method
