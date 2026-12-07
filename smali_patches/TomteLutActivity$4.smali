.class Lcom/google/android/patch/cameralooks/TomteLutActivity$4;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/net/Uri;)V
    .locals 0
    .param p1, "this$0"    # Lcom/google/android/patch/cameralooks/TomteLutActivity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 376
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 380
    :try_start_0
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;->val$uri:Landroid/net/Uri;

    .line 381
    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->importCubeUri(Landroid/content/Context;Landroid/net/Uri;)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v0

    .line 382
    .local v0, "entry":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$1;

    invoke-direct {v2, p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$1;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$4;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    invoke-virtual {v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 403
    .end local v0    # "entry":Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    goto :goto_0

    .line 393
    :catchall_0
    move-exception v0

    .line 394
    .local v0, "t":Ljava/lang/Throwable;
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$2;

    invoke-direct {v2, p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$4$2;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$4;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 404
    .end local v0    # "t":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method
