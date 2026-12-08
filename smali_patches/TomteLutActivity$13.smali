.class Lcom/google/android/patch/cameralooks/TomteLutActivity$13;
.super Ljava/lang/Object;
.source "TomteLutActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity;->showPresetPolishDialog(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

.field final synthetic val$dismissed:[Z

.field final synthetic val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

.field final synthetic val$vals:[F


# direct methods
.method public static synthetic $r8$lambda$bYXII3jHjE8GkxBVK6gEOu7XOVI(Lcom/google/android/patch/cameralooks/TomteLutActivity$13;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$13;->lambda$onClick$0(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)V

    return-void
.end method

.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;[ZLcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1122
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$13;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$13;->val$dismissed:[Z

    iput-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$13;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iput-object p4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$13;->val$vals:[F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onClick$0(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1127
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$13;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    const/4 p1, 0x0

    aget v2, p2, p1

    const/4 p1, 0x1

    aget v3, p2, p1

    const/4 p1, 0x2

    aget v4, p2, p1

    const/4 p1, 0x3

    aget v5, p2, p1

    invoke-static/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->updatePresetPolish(Landroid/content/Context;IFFFF)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1125
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$13;->val$dismissed:[Z

    const/4 p2, 0x0

    const/4 v0, 0x1

    aput-boolean v0, p1, p2

    .line 1126
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$13;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$13;->val$entry:Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$13;->val$vals:[F

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$13$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$13$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$13;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)V

    const/4 p2, 0x0

    const-string v0, "Couldn\'t save changes"

    invoke-static {p1, v0, v1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mrunLookEdit(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/String;Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;)V

    .line 1131
    return-void
.end method
