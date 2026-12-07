.class public final Lcom/google/android/patch/cameralooks/TomteLutActivity;
.super Landroid/app/Activity;
.source "TomteLutActivity.java"


# static fields
.field private static final REQ_PICK_CUBE:I = 0x100b


# instance fields
.field private mCardColor:I

.field private final mExecutor:Ljava/util/concurrent/ExecutorService;

.field private mImportButton:Landroid/widget/Button;

.field private mListContainer:Landroid/widget/LinearLayout;

.field private mOnPrimaryContainerColor:I

.field private mOnSurfaceColor:I

.field private mOnSurfaceVariantColor:I

.field private mPrimaryColor:I

.field private mPrimaryContainerColor:I

.field private mStatusLabel:Landroid/widget/TextView;

.field private mSurfaceColor:I

.field private mSurfaceHighColor:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 42
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method static synthetic access$000(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->openCubePicker()V

    return-void
.end method

.method static synthetic access$100(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/Button;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$200(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->refreshUi()V

    return-void
.end method

.method static synthetic access$300(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->promptNameAndCommit(Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;)V

    return-void
.end method

.method static synthetic access$400(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/Throwable;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->showErrorDialog(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$500(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->commitParsedAsync(Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->confirmDelete(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    return-void
.end method

.method private buildCircleBackButton()Landroid/view/View;
    .locals 7

    .line 230
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "gs_arrow_back_vd_theme_24"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 231
    const/16 v1, 0x16

    const/16 v2, 0x2a

    if-eqz v0, :cond_1

    .line 232
    new-instance v3, Landroid/widget/ImageButton;

    invoke-direct {v3, p0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 233
    invoke-virtual {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 234
    if-eqz v0, :cond_0

    .line 235
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 236
    iget v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 237
    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 239
    :cond_0
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 240
    const/16 v0, 0x9

    invoke-direct {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v0

    invoke-virtual {v3, v4, v5, v6, v0}, Landroid/widget/ImageButton;->setPadding(IIII)V

    .line 241
    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceHighColor:I

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 242
    const-string v0, "Back"

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 243
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;

    invoke-direct {v0, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 250
    return-object v3

    .line 252
    :cond_1
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 253
    const-string v3, "\u2190"

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 254
    iget v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 255
    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setTextSize(F)V

    .line 256
    iget v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceHighColor:I

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 257
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 258
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 259
    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

    invoke-direct {v1, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 265
    return-object v0
.end method

.method private buildDeleteButton(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)Landroid/view/View;
    .locals 7

    .line 464
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "gs_delete_vd_theme_24"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 465
    const/16 v1, 0x8

    const/16 v2, 0x14

    if-eqz v0, :cond_1

    .line 466
    new-instance v3, Landroid/widget/ImageButton;

    invoke-direct {v3, p0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 467
    invoke-virtual {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 468
    if-eqz v0, :cond_0

    .line 469
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 470
    iget v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 471
    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 473
    :cond_0
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 474
    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v0

    invoke-virtual {v3, v4, v5, v6, v0}, Landroid/widget/ImageButton;->setPadding(IIII)V

    .line 475
    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceHighColor:I

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 476
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Delete "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 477
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x2a

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 478
    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 479
    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 480
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    invoke-direct {v0, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 486
    return-object v3

    .line 488
    :cond_1
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 489
    const-string v3, "Delete"

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 490
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 491
    iget v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 492
    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setTextSize(F)V

    .line 493
    iget v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceHighColor:I

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v3, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 494
    const/16 v2, 0xe

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 495
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 496
    const/16 v3, 0x26

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    const/4 v4, -0x2

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 497
    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 498
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 499
    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$9;

    invoke-direct {v1, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$9;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 505
    return-object v0
.end method

.method public static buildQuickPanelRow(Landroid/content/Context;)Landroid/view/View;
    .locals 8

    .line 66
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 67
    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 68
    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 69
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 70
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 71
    const/16 v6, 0x10

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 72
    invoke-virtual {v4, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 73
    const/high16 v2, 0x42500000    # 52.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 74
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 75
    const-string v3, "system_surface_container_dark"

    const v6, -0xe0ddd7

    invoke-static {p0, v3, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 76
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 77
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 78
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 80
    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 81
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 84
    const-string v2, "3D LUTs (.cube)"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 85
    const-string v2, "system_on_surface_dark"

    const v6, -0x1c1d1a

    invoke-static {p0, v2, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 86
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 87
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v5, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getIdsSnapshot()[I

    move-result-object v1

    array-length v1, v1

    .line 90
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 91
    if-lez v1, :cond_0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " \u00b7 Manage"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, "Import"

    :goto_0
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 92
    const-string v1, "system_on_primary_container_dark"

    const v5, -0xf9d191

    invoke-static {p0, v1, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 93
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 94
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 95
    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v3, v1, v6, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 96
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 97
    const-string v2, "system_primary_container_dark"

    const v5, -0x573806

    invoke-static {p0, v2, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 98
    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 99
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 100
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 102
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$1;

    invoke-direct {v0, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    return-object v4
.end method

.method private buildSettingsRow(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;ZZ)Landroid/view/View;
    .locals 11

    .line 416
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 417
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 418
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 419
    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xe

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    const/16 v6, 0xc

    invoke-direct {p0, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v7, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 421
    const/16 v3, 0x18

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    .line 422
    const/4 v4, 0x4

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    int-to-float v5, v5

    .line 423
    if-eqz p2, :cond_0

    move p2, v3

    goto :goto_0

    :cond_0
    move p2, v5

    .line 424
    :goto_0
    if-eqz p3, :cond_1

    goto :goto_1

    :cond_1
    move v3, v5

    .line 425
    :goto_1
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 426
    iget v7, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mCardColor:I

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 427
    const/16 v7, 0x8

    new-array v7, v7, [F

    aput p2, v7, v1

    const/4 v8, 0x1

    aput p2, v7, v8

    const/4 v9, 0x2

    aput p2, v7, v9

    const/4 v10, 0x3

    aput p2, v7, v10

    aput v3, v7, v4

    const/4 p2, 0x5

    aput v3, v7, p2

    const/4 p2, 0x6

    aput v3, v7, p2

    const/4 p2, 0x7

    aput v3, v7, p2

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 428
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 430
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {p2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 432
    if-nez p3, :cond_2

    invoke-direct {p0, v9}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 433
    :cond_2
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 435
    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 436
    sget-object p3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 437
    iget p3, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I

    invoke-direct {p0, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p3, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 438
    invoke-virtual {p2, v8}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 439
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x2e

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {p3, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 440
    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    iput v2, p3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 441
    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 442
    invoke-direct {p0, p2, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->loadThumbnailAsync(Landroid/widget/ImageView;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 444
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 445
    invoke-virtual {p2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 446
    new-instance p3, Landroid/widget/TextView;

    invoke-direct {p3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 447
    iget-object v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 448
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 449
    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 450
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 452
    new-instance p3, Landroid/widget/TextView;

    invoke-direct {p3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 453
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u00d7"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v5, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 .cube LUT"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 454
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 455
    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 456
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 457
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p3, v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 459
    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildDeleteButton(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 460
    return-object v0
.end method

.method private commitParsedAsync(Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;Ljava/lang/String;)V
    .locals 2

    .line 348
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 349
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    const-string v1, "Rendering Looks previews..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 350
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;

    invoke-direct {v1, p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 378
    return-void
.end method

.method private confirmDelete(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 3

    .line 526
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dialogTheme()I

    move-result v1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Delete \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\"?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 527
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;

    invoke-direct {v1, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 528
    const-string p1, "Delete"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 536
    const-string v0, "Cancel"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 537
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 538
    return-void
.end method

.method private dialogTheme()I
    .locals 2

    .line 541
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 543
    :goto_0
    if-eqz v0, :cond_1

    const v0, 0x10302d1

    goto :goto_1

    .line 544
    :cond_1
    const v0, 0x10302d2

    .line 543
    :goto_1
    return v0
.end method

.method private dp(I)I
    .locals 1

    .line 555
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private initThemePalette()V
    .locals 4

    .line 120
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 122
    :goto_0
    const v1, -0x152201

    const v2, -0x191f17

    if-eqz v0, :cond_1

    .line 123
    const-string v0, "system_surface_dark"

    const v3, -0xebede8

    invoke-static {p0, v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceColor:I

    .line 124
    const-string v0, "system_surface_container_dark"

    const v3, -0xdee0da

    invoke-static {p0, v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mCardColor:I

    .line 125
    const-string v0, "system_surface_container_high_dark"

    const v3, -0xd4d6d0

    invoke-static {p0, v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceHighColor:I

    .line 126
    const-string v0, "system_primary_dark"

    const v3, -0x2f4301

    invoke-static {p0, v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryColor:I

    .line 127
    const-string v0, "system_primary_container_dark"

    const v3, -0xb0c875

    invoke-static {p0, v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryContainerColor:I

    .line 128
    const-string v0, "system_on_primary_container_dark"

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnPrimaryContainerColor:I

    .line 129
    const-string v0, "system_on_surface_dark"

    invoke-static {p0, v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    .line 130
    const-string v0, "system_on_surface_variant_dark"

    const v1, -0x353b30

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    goto :goto_1

    .line 132
    :cond_1
    const-string v0, "system_surface_container_light"

    const v3, -0xc1209

    invoke-static {p0, v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceColor:I

    .line 133
    const-string v0, "system_surface_container_lowest_light"

    const/4 v3, -0x1

    invoke-static {p0, v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mCardColor:I

    .line 134
    const-string v0, "system_surface_container_high_light"

    invoke-static {p0, v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceHighColor:I

    .line 135
    const-string v0, "system_primary_light"

    const v2, -0x98af5c

    invoke-static {p0, v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryColor:I

    .line 136
    const-string v0, "system_primary_container_light"

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryContainerColor:I

    .line 137
    const-string v0, "system_on_primary_container_light"

    const v1, -0xdeffa3

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnPrimaryContainerColor:I

    .line 138
    const-string v0, "system_on_surface_light"

    const v1, -0xe2e4e0

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    .line 139
    const-string v0, "system_on_surface_variant_light"

    const v1, -0xb6bab1

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    .line 141
    :goto_1
    return-void
.end method

.method public static launch(Landroid/content/Context;)V
    .locals 2

    .line 57
    if-nez p0, :cond_0

    return-void

    .line 58
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 59
    instance-of v1, p0, Landroid/app/Activity;

    if-nez v1, :cond_1

    .line 60
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 62
    :cond_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 63
    return-void
.end method

.method private loadThumbnailAsync(Landroid/widget/ImageView;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 2

    .line 509
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;

    invoke-direct {v1, p0, p2, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Landroid/widget/ImageView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 523
    return-void
.end method

.method private makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 548
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 549
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 550
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 551
    return-object v0
.end method

.method private openCubePicker()V
    .locals 2

    .line 275
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 276
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 277
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 278
    const/16 v1, 0x100b

    invoke-virtual {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 279
    return-void
.end method

.method private promptNameAndCommit(Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;)V
    .locals 7

    .line 319
    iget-object v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->title:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 320
    iget-object v0, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;->title:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, "Custom LUT"

    .line 321
    :goto_0
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 322
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 323
    const/16 v3, 0x18

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    const/4 v6, 0x4

    invoke-direct {p0, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v6

    invoke-virtual {v1, v4, v5, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 325
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 326
    const/16 v4, 0x2001

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setInputType(I)V

    .line 327
    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 328
    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 329
    const/4 v2, 0x0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v3, v2, v0}, Landroid/widget/EditText;->setSelection(II)V

    .line 330
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 332
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dialogTheme()I

    move-result v2

    invoke-direct {v0, p0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 333
    const-string v2, "Name this LUT"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 334
    const-string v2, "This name will be shown in Camera Looks and Looks previews."

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 335
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;

    invoke-direct {v1, p0, v3, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/EditText;Lcom/google/android/patch/cameralooks/TomteLutManager$ParsedCube;)V

    .line 336
    const-string p1, "Add"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 343
    const-string v0, "Cancel"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 344
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 345
    return-void
.end method

.method private refreshUi()V
    .locals 9

    .line 389
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 390
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getEntriesSnapshot()Ljava/util/List;

    move-result-object v0

    .line 392
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/16 v3, 0x14

    if-eqz v2, :cond_0

    .line 393
    const-string v2, "Imported LUTs"

    goto :goto_0

    .line 394
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Imported LUTs \u00b7 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " of "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 392
    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 396
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 397
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 398
    const-string v1, "No .cube 3D LUTs imported yet.\n\nTap + Import to add a .cube file. Imported LUTs appear in Camera Looks without overriding your current look."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 401
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 402
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 403
    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v1, v2, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 404
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mCardColor:I

    const/16 v2, 0x18

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 405
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 406
    return-void

    .line 409
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 410
    const/4 v2, 0x0

    move v3, v2

    :goto_1
    if-ge v3, v1, :cond_4

    .line 411
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    const/4 v6, 0x1

    if-nez v3, :cond_2

    move v7, v6

    goto :goto_2

    :cond_2
    move v7, v2

    :goto_2
    add-int/lit8 v8, v1, -0x1

    if-ne v3, v8, :cond_3

    goto :goto_3

    :cond_3
    move v6, v2

    :goto_3
    invoke-direct {p0, v5, v7, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildSettingsRow(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;ZZ)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 410
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 413
    :cond_4
    return-void
.end method

.method private static resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 3

    .line 113
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "color"

    const-string v2, "android"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 114
    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 115
    :catchall_0
    move-exception p0

    :cond_0
    nop

    .line 116
    return p2
.end method

.method private showErrorDialog(Ljava/lang/Throwable;)V
    .locals 2

    .line 381
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dialogTheme()I

    move-result v1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 382
    const-string v1, "Could not import LUT"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 383
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 384
    const-string v0, "OK"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 385
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 386
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 283
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 284
    const/16 v0, 0x100b

    if-ne p1, v0, :cond_2

    const/4 p1, -0x1

    if-ne p2, p1, :cond_2

    if-nez p3, :cond_0

    goto :goto_0

    .line 285
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 286
    if-nez p1, :cond_1

    return-void

    .line 288
    :cond_1
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 289
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    const-string p3, "Reading .cube 3D LUT..."

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 290
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Lcom/google/android/patch/cameralooks/TomteLutActivity$5;

    invoke-direct {p3, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$5;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/net/Uri;)V

    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 316
    return-void

    .line 284
    :cond_2
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 11

    .line 145
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 146
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->requestWindowFeature(I)Z

    .line 147
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V

    .line 148
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 149
    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->initThemePalette()V

    .line 151
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 152
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 153
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceColor:I

    invoke-virtual {v0, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 154
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceColor:I

    invoke-virtual {v0, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 155
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v2, v2, 0x30

    const/16 v3, 0x20

    if-ne v2, v3, :cond_0

    move v2, p1

    goto :goto_0

    :cond_0
    move v2, v1

    .line 157
    :goto_0
    if-nez v2, :cond_1

    .line 158
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v2, 0x2010

    invoke-virtual {v0, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 163
    :cond_1
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 164
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 165
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceColor:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 166
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setFitsSystemWindows(Z)V

    .line 169
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 170
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 171
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 172
    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xe

    invoke-direct {p0, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v6

    const/16 v7, 0xa

    invoke-direct {p0, v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v8

    invoke-virtual {v2, v4, v5, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 174
    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildCircleBackButton()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 177
    const-string v5, "Custom 3D LUTs"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 178
    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 179
    const/high16 v5, 0x41b00000    # 22.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 180
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 182
    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 183
    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    .line 186
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    const-string v5, "+ Import"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 187
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    invoke-virtual {v4, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 188
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnPrimaryContainerColor:I

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setTextColor(I)V

    .line 189
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setTextSize(F)V

    .line 190
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 191
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryContainerColor:I

    const/16 v6, 0x14

    invoke-direct {p0, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v5, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 192
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x6

    invoke-direct {p0, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v10

    invoke-direct {p0, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v6

    invoke-virtual {v4, v5, v9, v10, v6}, Landroid/widget/Button;->setPadding(IIII)V

    .line 193
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    const/16 v5, 0x26

    invoke-direct {p0, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setMinHeight(I)V

    .line 194
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    invoke-direct {p0, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 195
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    new-instance v5, Lcom/google/android/patch/cameralooks/TomteLutActivity$2;

    invoke-direct {v5, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$2;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 201
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 202
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 204
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 205
    invoke-virtual {v2, p1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 206
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 207
    invoke-virtual {v4, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 208
    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    const/16 v7, 0x18

    invoke-direct {p0, v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v7

    invoke-virtual {v4, v5, v6, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 210
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    .line 211
    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryColor:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 212
    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 213
    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 214
    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v6

    const/4 v7, 0x4

    invoke-direct {p0, v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-virtual {v3, v6, v7, v9, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 215
    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 217
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    .line 218
    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 219
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 221
    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 222
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {p1, v3, v1, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    invoke-virtual {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->setContentView(Landroid/view/View;)V

    .line 226
    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->refreshUi()V

    .line 227
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 270
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 271
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 272
    return-void
.end method
