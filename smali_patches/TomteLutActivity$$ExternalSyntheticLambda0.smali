.class public final synthetic Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

.field public final synthetic f$1:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/ImageView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda0;->f$1:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda0;->f$1:Landroid/widget/ImageView;

    check-cast p1, Landroid/graphics/Bitmap;

    invoke-static {v0, v1, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->$r8$lambda$Qu9Sil1xDAEVQnMHxFjciFNxNJ8(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    return-void
.end method
