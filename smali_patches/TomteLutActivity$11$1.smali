.class Lcom/google/android/patch/cameralooks/TomteLutActivity$11$1;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity$11;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$11;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$11;)V
    .locals 0

    .line 1105
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$11$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1108
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$11$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$11;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;->val$dismissed:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$11$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$11;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$11$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$11;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1109
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$11$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$11;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;->val$dialogTitleTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$11$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$11;

    iget-object v1, v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget-object v1, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1111
    :cond_0
    return-void
.end method
