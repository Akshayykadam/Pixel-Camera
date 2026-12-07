.class Lcom/google/android/patch/cameralooks/TomteLutActivity$8;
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
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 560
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iput-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$input:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 563
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget p2, p2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$input:Landroid/widget/EditText;

    .line 564
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 563
    invoke-static {p1, p2, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->renameEntry(Landroid/content/Context;ILjava/lang/String;)V

    .line 565
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mrefreshUi(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    .line 566
    return-void
.end method
