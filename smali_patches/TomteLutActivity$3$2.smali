.class Lcom/google/android/patch/cameralooks/TomteLutActivity$3$2;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$3;

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$3;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 171
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$3;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3$2;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 174
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$3;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmImportButton(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 175
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$3;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mrefreshUi(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    .line 176
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$3;

    iget-object v1, v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 177
    const-string v1, "Could not import LUT"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 178
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3$2;->val$t:Ljava/lang/Throwable;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3$2;->val$t:Ljava/lang/Throwable;

    if-eqz v1, :cond_0

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 179
    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 180
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 181
    return-void
.end method
