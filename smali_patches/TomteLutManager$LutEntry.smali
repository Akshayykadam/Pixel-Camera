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

.field public createdAt:J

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

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    .line 111
    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    .line 112
    iput-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    .line 113
    iput p3, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    .line 114
    iput p4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 115
    iput p4, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveIntensity:F

    .line 116
    iput-object p5, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMin:[F

    .line 117
    iput-object p6, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->domainMax:[F

    .line 118
    iput-wide p7, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->version:J

    .line 119
    int-to-long p1, p1

    iput-wide p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->createdAt:J

    .line 120
    iput p9, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I

    .line 121
    return-void
.end method


# virtual methods
.method copyTuningFrom(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 2

    .line 124
    iget-wide v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->createdAt:J

    iput-wide v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->createdAt:J

    .line 125
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    .line 126
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveIntensity:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveIntensity:F

    .line 127
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    .line 128
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    .line 129
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    .line 130
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveHalation:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveHalation:F

    .line 131
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveFade:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveFade:F

    .line 132
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveVignette:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->liveVignette:F

    .line 133
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    .line 134
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    .line 135
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    .line 136
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    .line 137
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    .line 138
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    .line 139
    iget v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    .line 140
    iget p1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    .line 141
    return-void
.end method
