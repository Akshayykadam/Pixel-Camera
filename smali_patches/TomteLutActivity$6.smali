.class Lcom/google/android/patch/cameralooks/TomteLutActivity$6;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity;->promptNameAndCommit(Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$parsed:Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/EditText;Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 336
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->val$parsed:Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 339
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 340
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->val$parsed:Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    invoke-static {p2, v0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->access$500(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;Ljava/lang/String;)V

    .line 341
    return-void
.end method
