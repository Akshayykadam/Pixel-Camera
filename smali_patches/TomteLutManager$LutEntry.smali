.class public final Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
.super Ljava/lang/Object;
.source "TomteLutManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/patch/cameralooks/TomteLutManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LutEntry"
.end annotation


# instance fields
.field public accentRgb:I

.field public final domainMax:[F

.field public final domainMin:[F

.field public final id:I

.field public intensity:F

.field public name:Ljava/lang/String;

.field public final size:I

.field public version:J


# direct methods
.method constructor <init>(ILjava/lang/String;IF[F[FJI)V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    .line 78
    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    .line 79
    iput p3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    .line 80
    iput p4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 81
    iput-object p5, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    .line 82
    iput-object p6, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    .line 83
    iput-wide p7, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 84
    iput p9, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I

    .line 85
    return-void
.end method
