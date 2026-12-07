.class Lcom/google/android/patch/cameralooks/TomteLutActivity$3$1;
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

.field final synthetic val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$3;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 160
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$3;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3$1;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 163
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$3;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmImportButton(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 164
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$3;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3$1;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget-object v1, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3$1;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget v2, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Imported \""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\" ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u00b3)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 166
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 167
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$3;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mrefreshUi(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    .line 168
    return-void
.end method
