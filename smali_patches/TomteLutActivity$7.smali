.class Lcom/google/android/patch/cameralooks/TomteLutActivity$7;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity;->promptRename(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

.field final synthetic val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/EditText;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 0
    .param p1, "this$0"    # Lcom/google/android/patch/cameralooks/TomteLutActivity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 578
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onClick$0$com-google-android-patch-cameralooks-TomteLutActivity$7(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Ljava/lang/String;)V
    .locals 2
    .param p1, "entry"    # Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .param p2, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 583
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {v0, v1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->renameEntry(Landroid/content/Context;ILjava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 581
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->val$input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 582
    .local v0, "name":Ljava/lang/String;
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    new-instance v3, Lcom/google/android/patch/cameralooks/TomteLutActivity$7$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v2, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$7$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$7;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Ljava/lang/String;)V

    const/4 v2, 0x0

    const-string v4, "Couldn\'t rename look"

    invoke-static {v1, v4, v3, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->access$600(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/String;Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;)V

    .line 585
    return-void
.end method
