.class public final Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;
.super Ljava/lang/Object;
.source "TomteLutManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/patch/cameralooks/TomteLutManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ParsedCube"
.end annotation


# instance fields
.field public final domainMax:[F

.field public final domainMin:[F

.field public final rgbData:[F

.field public final size:I

.field public final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;I[F[F[F)V
    .locals 0
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "size"    # I
    .param p3, "domainMin"    # [F
    .param p4, "domainMax"    # [F
    .param p5, "rgbData"    # [F

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->title:Ljava/lang/String;

    .line 106
    iput p2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->size:I

    .line 107
    iput-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->domainMin:[F

    .line 108
    iput-object p4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->domainMax:[F

    .line 109
    iput-object p5, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->rgbData:[F

    .line 110
    return-void
.end method
