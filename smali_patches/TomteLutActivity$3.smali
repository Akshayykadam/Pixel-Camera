.class Lcom/google/android/patch/cameralooks/TomteLutActivity$3;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildAddLookButton()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/google/android/patch/cameralooks/TomteLutActivity;

    .line 311
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 314
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->access$000(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    .line 315
    return-void
.end method
