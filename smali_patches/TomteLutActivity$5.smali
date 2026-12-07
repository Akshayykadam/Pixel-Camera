.class Lcom/google/android/patch/cameralooks/TomteLutActivity$5;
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
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 323
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$5;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$5;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 327
    :try_start_0
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$5;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$5;->val$uri:Landroid/net/Uri;

    .line 328
    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->parseCubeUri(Landroid/content/Context;Landroid/net/Uri;)Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    move-result-object v0

    .line 329
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$5;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$5$1;

    invoke-direct {v2, p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$5$1;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$5;Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;)V

    invoke-virtual {v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 346
    goto :goto_0

    .line 337
    :catchall_0
    move-exception v0

    .line 338
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$5;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$5$2;

    invoke-direct {v2, p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$5$2;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$5;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 347
    :goto_0
    return-void
.end method
