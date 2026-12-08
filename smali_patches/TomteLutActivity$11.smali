.class Lcom/google/android/patch/cameralooks/TomteLutActivity$11;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity;->showPresetPolishDialog(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

.field final synthetic val$dialogTitleTv:Landroid/widget/TextView;

.field final synthetic val$dismissed:[Z

.field final synthetic val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[ZLandroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1102
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iput-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;->val$dismissed:[Z

    iput-object p4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;->val$dialogTitleTv:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1105
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$11$1;

    invoke-direct {v1, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$11$1;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$11;)V

    invoke-static {p1, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mpromptRename(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Ljava/lang/Runnable;)V

    .line 1113
    return-void
.end method
