.class public final Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
.super Ljava/lang/Object;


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

.field private liveIntensity:F

.field public name:Ljava/lang/String;

.field public final size:I

.field public version:J


# direct methods
.method static bridge synthetic -$$Nest$fgetliveIntensity(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)F
    .locals 0

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveIntensity:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fputliveIntensity(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V
    .locals 0

    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveIntensity:F

    return-void
.end method

.method constructor <init>(ILjava/lang/String;IF[F[FJI)V
    .locals 0

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    .line 89
    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    .line 90
    iput p3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    .line 91
    iput p4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 92
    iput p4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveIntensity:F

    .line 93
    iput-object p5, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    .line 94
    iput-object p6, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    .line 95
    iput-wide p7, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 96
    iput p9, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I

    .line 97
    return-void
.end method
