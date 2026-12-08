.class Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;


# direct methods
.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;)V
    .locals 0

    .line 853
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 856
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->-$$Nest$fgetactive(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmScrollView(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 857
    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 858
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    iget-object v1, v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmScrollView(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/ScrollView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->getLocationOnScreen([I)V

    .line 859
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    iget-object v1, v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    const/16 v2, 0x38

    invoke-static {v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mdp(Lcom/google/android/patch/cameralooks/TomteLutActivity;I)I

    move-result v1

    .line 860
    nop

    .line 861
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->-$$Nest$fgetlastRawY(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;)F

    move-result v2

    const/4 v3, 0x1

    aget v4, v0, v3

    add-int/2addr v4, v1

    int-to-float v4, v4

    cmpg-float v2, v2, v4

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-gez v2, :cond_1

    .line 862
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mdp(Lcom/google/android/patch/cameralooks/TomteLutActivity;I)I

    move-result v0

    neg-int v0, v0

    goto :goto_0

    .line 863
    :cond_1
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->-$$Nest$fgetlastRawY(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;)F

    move-result v2

    aget v0, v0, v3

    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    iget-object v3, v3, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmScrollView(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/ScrollView;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/ScrollView;->getHeight()I

    move-result v3

    add-int/2addr v0, v3

    sub-int/2addr v0, v1

    int-to-float v0, v0

    cmpl-float v0, v2, v0

    if-lez v0, :cond_2

    .line 864
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mdp(Lcom/google/android/patch/cameralooks/TomteLutActivity;I)I

    move-result v0

    goto :goto_0

    .line 863
    :cond_2
    move v0, v5

    .line 866
    :goto_0
    if-eqz v0, :cond_3

    .line 867
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    iget-object v1, v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmScrollView(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/ScrollView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v1

    .line 868
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    iget-object v2, v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmScrollView(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/ScrollView;

    move-result-object v2

    invoke-virtual {v2, v5, v0}, Landroid/widget/ScrollView;->scrollBy(II)V

    .line 869
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmScrollView(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v0

    if-eq v0, v1, :cond_3

    .line 870
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->-$$Nest$fgetlastRawY(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;)F

    move-result v1

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->-$$Nest$mupdateDrag(Lcom/google/android/patch/cameralooks/TomteLutActivity$8;F)V

    .line 873
    :cond_3
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8$2;->this$1:Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmScrollView(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/widget/ScrollView;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 874
    return-void

    .line 856
    :cond_4
    :goto_1
    return-void
.end method
