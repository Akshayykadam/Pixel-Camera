.class Lcom/google/android/patch/cameralooks/TomteLutActivity$6;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildSettingsRow(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;ZZZ)Landroid/view/View;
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

    .line 583
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 586
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmDraggingRow(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    invoke-static {p1, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mshowPresetPolishDialog(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 587
    :cond_0
    return-void
.end method
