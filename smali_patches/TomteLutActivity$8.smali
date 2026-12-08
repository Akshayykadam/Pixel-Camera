.class Lcom/google/android/patch/cameralooks/TomteLutActivity$8;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity;->confirmDelete(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

.field final synthetic val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 595
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onClick$0$com-google-android-patch-cameralooks-TomteLutActivity$8(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 599
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget p1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {v0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->deleteEntry(Landroid/content/Context;I)V

    return-void
.end method

.method synthetic lambda$onClick$1$com-google-android-patch-cameralooks-TomteLutActivity$8(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 1

    .line 600
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget p1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {v0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onUserLutDeleted(Landroid/content/Context;I)V

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 598
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$$ExternalSyntheticLambda1;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    const-string p2, "Couldn\'t remove look"

    invoke-static {p1, p2, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mrunLookEdit(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/String;Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;)V

    .line 601
    return-void
.end method
