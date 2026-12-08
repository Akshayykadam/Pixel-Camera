.class Lcom/google/android/patch/cameralooks/TomteLutActivity$16;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity;->showSortDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

.field final synthetic val$modes:[I


# direct methods
.method public static synthetic $r8$lambda$mRyOLqIiqRg3cn4qObWyg67_-k4(Lcom/google/android/patch/cameralooks/TomteLutActivity$16;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$16;->lambda$onClick$0(I)V

    return-void
.end method

.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;[I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1421
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$16;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$16;->val$modes:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onClick$0(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1427
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$16;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->sortEntries(Landroid/content/Context;I)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1424
    if-ltz p2, :cond_1

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$16;->val$modes:[I

    array-length p1, p1

    if-lt p2, p1, :cond_0

    goto :goto_0

    .line 1425
    :cond_0
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$16;->val$modes:[I

    aget p1, p1, p2

    .line 1426
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$16;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$16$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$16$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$16;I)V

    const/4 p1, 0x0

    const-string v1, "Couldn\'t sort looks"

    invoke-static {p2, v1, v0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mrunLookEdit(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/String;Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;)V

    .line 1429
    return-void

    .line 1424
    :cond_1
    :goto_0
    return-void
.end method
