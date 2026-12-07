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

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->title:Ljava/lang/String;

    .line 91
    iput p2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->size:I

    .line 92
    iput-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->domainMin:[F

    .line 93
    iput-object p4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->domainMax:[F

    .line 94
    iput-object p5, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->rgbData:[F

    .line 95
    return-void
.end method
