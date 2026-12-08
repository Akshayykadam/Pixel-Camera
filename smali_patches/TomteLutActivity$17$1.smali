.class Lcom/google/android/patch/cameralooks/TomteLutActivity$17$1;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity$17;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$17;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$17;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1459
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$17$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$17;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$17$1;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1462
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$17$1;->val$name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1463
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1464
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x1c

    if-le v1, v2, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1465
    :cond_0
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$17$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$17;

    iget-object v1, v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$17;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iput-object v0, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    .line 1467
    :cond_1
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$17$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$17;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$17;->val$onRenamed:Ljava/lang/Runnable;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$17$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$17;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$17;->val$onRenamed:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1468
    :cond_2
    return-void
.end method
