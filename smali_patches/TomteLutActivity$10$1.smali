.class Lcom/google/android/patch/cameralooks/TomteLutActivity$10$1;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$10;

.field final synthetic val$bm:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$10;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 412
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$10;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10$1;->val$bm:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 415
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10$1;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$10;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;->val$target:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10$1;->val$bm:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 416
    return-void
.end method
