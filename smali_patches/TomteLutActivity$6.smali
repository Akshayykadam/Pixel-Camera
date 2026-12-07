.class Lcom/google/android/patch/cameralooks/TomteLutActivity$6;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildSettingsRow(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;ZZ)Landroid/view/View;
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
    .param p1, "this$0"    # Lcom/google/android/patch/cameralooks/TomteLutActivity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 516
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 519
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->access$500(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 520
    return-void
.end method
