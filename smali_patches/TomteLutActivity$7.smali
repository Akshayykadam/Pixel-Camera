.class Lcom/google/android/patch/cameralooks/TomteLutActivity$7;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity;->commitParsedAsync(Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

.field final synthetic val$chosenName:Ljava/lang/String;

.field final synthetic val$parsed:Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 350
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->val$parsed:Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    iput-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->val$chosenName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 354
    :try_start_0
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->val$parsed:Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;

    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->val$chosenName:Ljava/lang/String;

    .line 355
    invoke-static {v0, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->commitParsedCube(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;Ljava/lang/String;)Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    move-result-object v0

    .line 356
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$7$1;

    invoke-direct {v2, p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$7$1;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$7;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    invoke-virtual {v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 375
    goto :goto_0

    .line 366
    :catchall_0
    move-exception v0

    .line 367
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$7$2;

    invoke-direct {v2, p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$7$2;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$7;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 376
    :goto_0
    return-void
.end method
