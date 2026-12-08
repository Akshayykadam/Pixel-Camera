.class Lcom/google/android/patch/cameralooks/TomteLutActivity$14;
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
.method public static synthetic $r8$lambda$y3La6KhUHIdn14MrYi2psDRUSMM(Lcom/google/android/patch/cameralooks/TomteLutActivity$14;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$14;->lambda$onClick$0(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/EditText;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1066
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$14;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$14;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$14;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onClick$0(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1071
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$14;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget p1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {v0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->renameEntry(Landroid/content/Context;ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1069
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$14;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1070
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$14;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$14;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$14$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$14$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$14;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Ljava/lang/String;)V

    const/4 p1, 0x0

    const-string v0, "Couldn\'t rename look"

    invoke-static {p2, v0, v1, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mrunLookEdit(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/String;Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;)V

    .line 1073
    return-void
.end method
