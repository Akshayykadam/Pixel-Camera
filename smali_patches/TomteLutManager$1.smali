.class Lcom/google/android/patch/cameralooks/TomteLutManager$1;
.super Ljava/lang/Object;
.source "TomteLutManager.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutManager;->sortEntries(Landroid/content/Context;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$mode:I


# direct methods
.method constructor <init>(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 664
    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$1;->val$mode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)I
    .locals 4

    .line 667
    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$1;->val$mode:I

    packed-switch v0, :pswitch_data_0

    .line 686
    sget-object v0, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    iget-object p1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    iget-object p2, p2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-interface {v0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    return p1

    .line 679
    :pswitch_0
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->-$$Nest$smisEntryCustomized(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)Z

    move-result v0

    .line 680
    invoke-static {p2}, Lcom/google/android/patch/cameralooks/TomteLutManager;->-$$Nest$smisEntryCustomized(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)Z

    move-result v1

    .line 681
    if-eq v0, v1, :cond_0

    invoke-static {v1, v0}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1

    .line 682
    :cond_0
    sget-object v0, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    iget-object p1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    iget-object p2, p2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-interface {v0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    return p1

    .line 675
    :pswitch_1
    iget-wide v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->createdAt:J

    iget-wide v2, p2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->createdAt:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    .line 676
    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget p1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget p2, p2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {p1, p2}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    :goto_0
    return v0

    .line 671
    :pswitch_2
    iget-wide v0, p2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->createdAt:J

    iget-wide v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->createdAt:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    .line 672
    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    iget p2, p2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    iget p1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {p2, p1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    :goto_1
    return v0

    .line 669
    :pswitch_3
    sget-object v0, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    iget-object p2, p2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    iget-object p1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-interface {v0, p2, p1}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 664
    check-cast p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    check-cast p2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    invoke-virtual {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutManager$1;->compare(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)I

    move-result p1

    return p1
.end method
