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

.field public contrast:F

.field public final domainMax:[F

.field public final domainMin:[F

.field public fade:F

.field public grain:F

.field public halation:F

.field public highlights:F

.field public final id:I

.field public intensity:F

.field private liveFade:F

.field private liveHalation:F

.field private liveIntensity:F

.field private liveVignette:F

.field public name:Ljava/lang/String;

.field public shadows:F

.field public sharpness:F

.field public final size:I

.field public tint:F

.field public version:J

.field public vibrance:F

.field public vignette:F

.field public warmth:F


# direct methods
.method static bridge synthetic -$$Nest$fgetliveFade(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)F
    .locals 0

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveFade:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetliveHalation(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)F
    .locals 0

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveHalation:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetliveIntensity(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)F
    .locals 0

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveIntensity:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetliveVignette(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)F
    .locals 0

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveVignette:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fputliveFade(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V
    .locals 0

    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveFade:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputliveHalation(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V
    .locals 0

    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveHalation:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputliveIntensity(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V
    .locals 0

    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveIntensity:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputliveVignette(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;F)V
    .locals 0

    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveVignette:F

    return-void
.end method

.method constructor <init>(ILjava/lang/String;IF[F[FJI)V
    .locals 1

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    .line 104
    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    .line 105
    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    .line 106
    iput p3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    .line 107
    iput p4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 108
    iput p4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveIntensity:F

    .line 109
    iput-object p5, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    .line 110
    iput-object p6, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    .line 111
    iput-wide p7, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 112
    iput p9, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I

    .line 113
    return-void
.end method


# virtual methods
.method copyTuningFrom(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 1

    .line 116
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 117
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveIntensity:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveIntensity:F

    .line 118
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    .line 119
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    .line 120
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    .line 121
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveHalation:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveHalation:F

    .line 122
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveFade:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveFade:F

    .line 123
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveVignette:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveVignette:F

    .line 124
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    .line 125
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    .line 126
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    .line 127
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    .line 128
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    .line 129
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    .line 130
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    .line 131
    iget p1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    .line 132
    return-void
.end method
