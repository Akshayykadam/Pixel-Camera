.class public final Lcom/google/android/patch/cameralooks/TomteLutActivity;
.super Landroid/app/Activity;
.source "TomteLutActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;
    }
.end annotation


# static fields
.field private static final REQ_PICK_CUBE:I = 0x100b


# instance fields
.field private mAddButton:Landroid/view/View;

.field private mCardColor:I

.field private final mExecutor:Ljava/util/concurrent/ExecutorService;

.field private mFontBody:Landroid/graphics/Typeface;

.field private mFontHeadline:Landroid/graphics/Typeface;

.field private mFontTitleMedium:Landroid/graphics/Typeface;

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
    .param p0, "x0"    # Lcom/google/android/patch/cameralooks/TomteLutActivity;

    .line 38
    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->openLookPicker()V

    return-void
.end method

.method static synthetic access$100(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/view/View;
    .locals 1
    .param p0, "x0"    # Lcom/google/android/patch/cameralooks/TomteLutActivity;

    .line 38
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mAddButton:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$200(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V
    .locals 0
    .param p0, "x0"    # Lcom/google/android/patch/cameralooks/TomteLutActivity;

    .line 38
    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->refreshUi()V

    return-void
.end method

.method static synthetic access$300(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0
    .param p0, "x0"    # Lcom/google/android/patch/cameralooks/TomteLutActivity;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/Throwable;

    .line 38
    invoke-direct {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->showErrorDialog(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$400(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 0
    .param p0, "x0"    # Lcom/google/android/patch/cameralooks/TomteLutActivity;
    .param p1, "x1"    # Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    .line 38
    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->promptRename(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    return-void
.end method

.method static synthetic access$500(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 0
    .param p0, "x0"    # Lcom/google/android/patch/cameralooks/TomteLutActivity;
    .param p1, "x1"    # Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    .line 38
    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->confirmDelete(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    return-void
.end method

.method static synthetic access$600(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/String;Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;)V
    .locals 0
    .param p0, "x0"    # Lcom/google/android/patch/cameralooks/TomteLutActivity;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;
    .param p3, "x3"    # Ljava/lang/Runnable;

    .line 38
    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runLookEdit(Ljava/lang/String;Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;)V

    return-void
.end method

.method private applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V
    .locals 3
    .param p1, "tv"    # Landroid/widget/TextView;
    .param p2, "styleResName"    # Ljava/lang/String;
    .param p3, "sp"    # F
    .param p4, "tf"    # Landroid/graphics/Typeface;
    .param p5, "color"    # I

    .line 195
    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "style"

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p2, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 196
    .local v0, "sid":I
    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextAppearance(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 197
    .end local v0    # "sid":I
    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    nop

    .line 198
    const/4 v0, 0x2

    invoke-virtual {p1, v0, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 199
    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 200
    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 201
    return-void
.end method

.method private buildAddLookButton()Landroid/view/View;
    .locals 7

    .line 281
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 282
    .local v0, "pill":Landroid/widget/LinearLayout;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 283
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 284
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryContainerColor:I

    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 285
    const/16 v1, 0xe

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x10

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 286
    const/16 v1, 0x28

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 287
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 288
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 290
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "gs_add_vd_theme_24"

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 291
    .local v1, "addId":I
    if-eqz v1, :cond_0

    .line 292
    invoke-virtual {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 293
    .local v2, "d":Landroid/graphics/drawable/Drawable;
    if-eqz v2, :cond_0

    .line 294
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 295
    .local v3, "iv":Landroid/widget/ImageView;
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 296
    iget v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnPrimaryContainerColor:I

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 297
    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 298
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x12

    invoke-direct {p0, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 299
    .local v4, "ilp":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, 0x6

    invoke-direct {p0, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 300
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 304
    .end local v2    # "d":Landroid/graphics/drawable/Drawable;
    .end local v3    # "iv":Landroid/widget/ImageView;
    .end local v4    # "ilp":Landroid/widget/LinearLayout$LayoutParams;
    :cond_0
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 305
    .local v2, "tv":Landroid/widget/TextView;
    const-string v3, "Add look"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 306
    const/4 v3, 0x2

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 307
    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 308
    iget v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnPrimaryContainerColor:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 309
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 311
    new-instance v3, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;

    invoke-direct {v3, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 317
    return-object v0
.end method

.method private buildCircleIconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 7
    .param p1, "drawableName"    # Ljava/lang/String;
    .param p2, "fallbackGlyph"    # Ljava/lang/String;
    .param p3, "contentDesc"    # Ljava/lang/String;
    .param p4, "tintColor"    # I
    .param p5, "sizePx"    # I
    .param p6, "listener"    # Landroid/view/View$OnClickListener;

    .line 323
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 324
    .local v0, "resId":I
    if-eqz v0, :cond_1

    .line 325
    new-instance v1, Landroid/widget/ImageButton;

    invoke-direct {v1, p0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 326
    .local v1, "ib":Landroid/widget/ImageButton;
    invoke-virtual {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 327
    .local v2, "d":Landroid/graphics/drawable/Drawable;
    if-eqz v2, :cond_0

    .line 328
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 329
    invoke-virtual {v2, p4}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 330
    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 332
    :cond_0
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v3}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 333
    const/16 v3, 0x9

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-virtual {v1, v4, v5, v6, v3}, Landroid/widget/ImageButton;->setPadding(IIII)V

    .line 334
    iget v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceHighColor:I

    div-int/lit8 v4, p5, 0x2

    invoke-direct {p0, v3, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 335
    invoke-virtual {v1, p3}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 336
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, p5, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 337
    invoke-virtual {v1, p6}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 338
    return-object v1

    .line 340
    .end local v1    # "ib":Landroid/widget/ImageButton;
    .end local v2    # "d":Landroid/graphics/drawable/Drawable;
    :cond_1
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 341
    .local v1, "tv":Landroid/widget/TextView;
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 342
    invoke-virtual {v1, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 343
    const/high16 v2, 0x41800000    # 16.0f

    const/4 v3, 0x2

    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 344
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 345
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceHighColor:I

    div-int/lit8 v3, p5, 0x2

    invoke-direct {p0, v2, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 346
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 347
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 348
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 349
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, p5, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 350
    invoke-virtual {v1, p6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 351
    return-object v1
.end method

.method public static buildQuickPanelRow(Landroid/content/Context;)Landroid/view/View;
    .locals 14
    .param p0, "ctx"    # Landroid/content/Context;

    .line 70
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 71
    .local v0, "d":F
    const/high16 v1, 0x41800000    # 16.0f

    mul-float v2, v0, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 72
    .local v2, "hPad":I
    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 73
    .local v3, "vPad":I
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 74
    .local v4, "row":Landroid/widget/LinearLayout;
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 75
    const/16 v6, 0x10

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 76
    invoke-virtual {v4, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 77
    const/high16 v6, 0x42500000    # 52.0f

    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 78
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 79
    .local v6, "rowBg":Landroid/graphics/drawable/GradientDrawable;
    const-string v7, "system_surface_container_dark"

    const v8, -0xe0ddd7

    invoke-static {p0, v7, v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 80
    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v6, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 81
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 82
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 84
    .local v1, "rlp":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v7, 0x41000000    # 8.0f

    mul-float/2addr v7, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 85
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 88
    .local v7, "label":Landroid/widget/TextView;
    const-string v9, "Custom looks"

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    const-string v9, "system_on_surface_dark"

    const v10, -0x1c1d1a

    invoke-static {p0, v9, v10}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 90
    const/4 v9, 0x2

    const/high16 v10, 0x41600000    # 14.0f

    invoke-virtual {v7, v9, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 91
    const-string v11, "google_sans_text_medium"

    sget-object v12, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p0, v11, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppFont(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object v11

    .line 92
    .local v11, "med":Landroid/graphics/Typeface;
    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 93
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v12, v5, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getIdsSnapshot()[I

    move-result-object v5

    array-length v5, v5

    .line 96
    .local v5, "count":I
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 97
    .local v8, "pill":Landroid/widget/TextView;
    if-lez v5, :cond_0

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " \u00b7 Manage"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_0

    :cond_0
    const-string v12, "Add look"

    :goto_0
    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    const-string v12, "system_on_primary_container_dark"

    const v13, -0xf9d191

    invoke-static {p0, v12, v13}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v12

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 99
    const/high16 v12, 0x41400000    # 12.0f

    invoke-virtual {v8, v9, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 100
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 101
    mul-float v9, v0, v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    const/high16 v12, 0x40c00000    # 6.0f

    mul-float v13, v0, v12

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    mul-float/2addr v10, v0

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    mul-float/2addr v12, v0

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-virtual {v8, v9, v13, v10, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 102
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 103
    .local v9, "pillBg":Landroid/graphics/drawable/GradientDrawable;
    const-string v10, "system_primary_container_dark"

    const v12, -0x573806

    invoke-static {p0, v10, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 104
    const/high16 v10, 0x41900000    # 18.0f

    mul-float/2addr v10, v0

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 105
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 106
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    new-instance v10, Lcom/google/android/patch/cameralooks/TomteLutActivity$1;

    invoke-direct {v10, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    return-object v4
.end method

.method private buildSettingsRow(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;ZZ)Landroid/view/View;
    .locals 23
    .param p1, "entry"    # Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;
    .param p2, "isFirst"    # Z
    .param p3, "isLast"    # Z

    .line 455
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v8, v1

    .line 456
    .local v8, "row":Landroid/widget/LinearLayout;
    const/4 v6, 0x0

    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 457
    const/16 v1, 0x10

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 458
    invoke-direct {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xe

    invoke-direct {v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v9

    invoke-virtual {v8, v2, v4, v5, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 460
    const/16 v2, 0x18

    invoke-direct {v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    int-to-float v9, v2

    .line 461
    .local v9, "outer":F
    const/4 v2, 0x4

    invoke-direct {v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    int-to-float v10, v4

    .line 462
    .local v10, "inner":F
    if-eqz p2, :cond_0

    move v4, v9

    goto :goto_0

    :cond_0
    move v4, v10

    :goto_0
    move v11, v4

    .line 463
    .local v11, "topR":F
    if-eqz p3, :cond_1

    move v4, v9

    goto :goto_1

    :cond_1
    move v4, v10

    :goto_1
    move v12, v4

    .line 464
    .local v12, "botR":F
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object v13, v4

    .line 465
    .local v13, "bg":Landroid/graphics/drawable/GradientDrawable;
    iget v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mCardColor:I

    invoke-virtual {v13, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 466
    const/16 v14, 0x8

    new-array v4, v14, [F

    aput v11, v4, v6

    const/4 v5, 0x1

    aput v11, v4, v5

    const/4 v15, 0x2

    aput v11, v4, v15

    const/16 v16, 0x3

    aput v11, v4, v16

    aput v12, v4, v2

    const/4 v2, 0x5

    aput v12, v4, v2

    const/4 v2, 0x6

    aput v12, v4, v2

    const/4 v2, 0x7

    aput v12, v4, v2

    invoke-virtual {v13, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 467
    invoke-virtual {v8, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 469
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v14, -0x2

    invoke-direct {v2, v4, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 471
    .local v2, "rlp":Landroid/widget/LinearLayout$LayoutParams;
    if-nez p3, :cond_2

    invoke-direct {v0, v15}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 472
    :cond_2
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 474
    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 475
    .local v4, "thumb":Landroid/widget/ImageView;
    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 476
    iget v6, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I

    invoke-direct {v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v6, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 477
    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 478
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x2c

    invoke-direct {v0, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v6

    invoke-direct {v3, v15, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v15, v3

    .line 479
    .local v15, "thumbLp":Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    iput v1, v15, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 480
    invoke-virtual {v8, v4, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 481
    invoke-direct {v0, v4, v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->loadThumbnailAsync(Landroid/widget/ImageView;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 483
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v6, v1

    .line 484
    .local v6, "textCol":Landroid/widget/LinearLayout;
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 485
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 486
    .local v1, "titleTv":Landroid/widget/TextView;
    iget-object v3, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 487
    move-object v3, v4

    .end local v4    # "thumb":Landroid/widget/ImageView;
    .local v3, "thumb":Landroid/widget/ImageView;
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    move-object/from16 v19, v2

    .end local v2    # "rlp":Landroid/widget/LinearLayout$LayoutParams;
    .local v19, "rlp":Landroid/widget/LinearLayout$LayoutParams;
    const-string v2, "TextAppearance.SettingsLib.PreferenceTitle"

    move-object/from16 v20, v3

    .end local v3    # "thumb":Landroid/widget/ImageView;
    .local v20, "thumb":Landroid/widget/ImageView;
    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 488
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 490
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 491
    .local v2, "subTv":Landroid/widget/TextView;
    const-string v3, "Available in Camera Looks & photos"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 492
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontBody:Landroid/graphics/Typeface;

    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    move-object v3, v1

    move-object v1, v2

    .end local v2    # "subTv":Landroid/widget/TextView;
    .local v1, "subTv":Landroid/widget/TextView;
    .local v3, "titleTv":Landroid/widget/TextView;
    const-string v2, "TextAppearance.SettingsLib.PreferenceSummary"

    move-object/from16 v21, v3

    .end local v3    # "titleTv":Landroid/widget/TextView;
    .local v21, "titleTv":Landroid/widget/TextView;
    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 493
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 495
    .local v2, "stLp":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, 0x2

    invoke-direct {v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 496
    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 497
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v3, v5, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 499
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Rename "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    .line 501
    const/16 v14, 0x28

    invoke-direct {v0, v14}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    move-object/from16 v17, v6

    .end local v6    # "textCol":Landroid/widget/LinearLayout;
    .local v17, "textCol":Landroid/widget/LinearLayout;
    new-instance v6, Lcom/google/android/patch/cameralooks/TomteLutActivity$5;

    invoke-direct {v6, v0, v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity$5;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 499
    move-object/from16 v18, v1

    .end local v1    # "subTv":Landroid/widget/TextView;
    .local v18, "subTv":Landroid/widget/TextView;
    const-string v1, "gs_edit_fill1rond100_vd_theme_24"

    move-object/from16 v22, v2

    .end local v2    # "stLp":Landroid/widget/LinearLayout$LayoutParams;
    .local v22, "stLp":Landroid/widget/LinearLayout$LayoutParams;
    const-string v2, "\u270e"

    invoke-direct/range {v0 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildCircleIconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 508
    .local v1, "editBtn":Landroid/view/View;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v14}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v14}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 509
    .local v2, "editLp":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v3, 0xa

    invoke-direct {v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 510
    const/16 v3, 0x8

    invoke-direct {v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 511
    invoke-virtual {v8, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 513
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Remove "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    .line 515
    invoke-direct {v0, v14}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    new-instance v6, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;

    invoke-direct {v6, v0, v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 513
    move-object v14, v1

    .end local v1    # "editBtn":Landroid/view/View;
    .local v14, "editBtn":Landroid/view/View;
    const-string v1, "gs_delete_vd_theme_24"

    move-object/from16 v16, v2

    .end local v2    # "editLp":Landroid/widget/LinearLayout$LayoutParams;
    .local v16, "editLp":Landroid/widget/LinearLayout$LayoutParams;
    const-string v2, "\u2715"

    invoke-direct/range {v0 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildCircleIconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 522
    .local v1, "delBtn":Landroid/view/View;
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 524
    return-object v8
.end method

.method private confirmDelete(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 3
    .param p1, "entry"    # Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    .line 592
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dialogTheme()I

    move-result v1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Remove \""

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

    .line 593
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 594
    const-string v1, "This look will be removed from Camera Looks."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    invoke-direct {v1, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 595
    const-string v2, "Remove"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 603
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 604
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 605
    return-void
.end method

.method private dialogTheme()I
    .locals 4

    .line 609
    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "Theme.DeviceDefault.AlertDialog.SettingsLib.Expressive"

    const-string v2, "style"

    .line 610
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 609
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 611
    .local v0, "id":I
    if-eqz v0, :cond_0

    return v0

    .end local v0    # "id":I
    :cond_0
    goto :goto_0

    .line 612
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 613
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 615
    .local v0, "dark":Z
    :goto_1
    if-eqz v0, :cond_2

    const v1, 0x10302d1

    goto :goto_2

    .line 616
    :cond_2
    const v1, 0x10302d2

    .line 615
    :goto_2
    return v1
.end method

.method private dp(I)I
    .locals 2
    .param p1, "v"    # I

    .line 627
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private initThemeTokens()V
    .locals 6

    .line 145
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

    .line 147
    .local v0, "dark":Z
    :goto_0
    nop

    .line 150
    if-eqz v0, :cond_1

    const-string v1, "system_surface_container_dark"

    goto :goto_1

    :cond_1
    const-string v1, "system_surface_container_light"

    .line 151
    :goto_1
    if-eqz v0, :cond_2

    const v2, -0xdee0da

    goto :goto_2

    :cond_2
    const v2, -0xc1209

    .line 147
    :goto_2
    const-string v3, "settingslib_materialColorSurfaceContainer"

    invoke-static {p0, v3, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceColor:I

    .line 152
    nop

    .line 155
    if-eqz v0, :cond_3

    const-string v1, "system_surface_bright_dark"

    goto :goto_3

    :cond_3
    const-string v1, "system_surface_bright_light"

    .line 156
    :goto_3
    if-eqz v0, :cond_4

    const v2, -0xc4c7c2

    goto :goto_4

    :cond_4
    const/4 v2, -0x1

    .line 152
    :goto_4
    const-string v3, "settingslib_materialColorSurfaceBright"

    invoke-static {p0, v3, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mCardColor:I

    .line 157
    nop

    .line 160
    if-eqz v0, :cond_5

    const-string v1, "system_surface_container_highest_dark"

    goto :goto_5

    :cond_5
    const-string v1, "system_surface_container_highest_light"

    .line 161
    :goto_5
    const v2, -0x191f17

    if-eqz v0, :cond_6

    const v3, -0xc9cbc5

    goto :goto_6

    :cond_6
    move v3, v2

    .line 157
    :goto_6
    const-string v4, "settingslib_materialColorSurfaceContainerHighest"

    invoke-static {p0, v4, v1, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceHighColor:I

    .line 162
    nop

    .line 165
    if-eqz v0, :cond_7

    const-string v1, "system_primary_dark"

    goto :goto_7

    :cond_7
    const-string v1, "system_primary_light"

    .line 166
    :goto_7
    if-eqz v0, :cond_8

    const v3, -0x2f4301

    goto :goto_8

    :cond_8
    const v3, -0x98af5c

    .line 162
    :goto_8
    const-string v4, "settingslib_materialColorPrimary"

    invoke-static {p0, v4, v1, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryColor:I

    .line 167
    nop

    .line 170
    if-eqz v0, :cond_9

    const-string v1, "system_primary_container_dark"

    goto :goto_9

    :cond_9
    const-string v1, "system_primary_container_light"

    .line 171
    :goto_9
    const v3, -0x152201

    if-eqz v0, :cond_a

    const v4, -0xb0c875

    goto :goto_a

    :cond_a
    move v4, v3

    .line 167
    :goto_a
    const-string v5, "settingslib_materialColorPrimaryContainer"

    invoke-static {p0, v5, v1, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryContainerColor:I

    .line 172
    nop

    .line 175
    if-eqz v0, :cond_b

    const-string v1, "system_on_primary_container_dark"

    goto :goto_b

    :cond_b
    const-string v1, "system_on_primary_container_light"

    .line 176
    :goto_b
    if-eqz v0, :cond_c

    goto :goto_c

    :cond_c
    const v3, -0xdeffa3

    .line 172
    :goto_c
    const-string v4, "settingslib_materialColorOnPrimaryContainer"

    invoke-static {p0, v4, v1, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnPrimaryContainerColor:I

    .line 177
    nop

    .line 180
    if-eqz v0, :cond_d

    const-string v1, "system_on_surface_dark"

    goto :goto_d

    :cond_d
    const-string v1, "system_on_surface_light"

    .line 181
    :goto_d
    if-eqz v0, :cond_e

    goto :goto_e

    :cond_e
    const v2, -0xe2e4e0

    .line 177
    :goto_e
    const-string v3, "settingslib_materialColorOnSurface"

    invoke-static {p0, v3, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    .line 182
    nop

    .line 185
    if-eqz v0, :cond_f

    const-string v1, "system_on_surface_variant_dark"

    goto :goto_f

    :cond_f
    const-string v1, "system_on_surface_variant_light"

    .line 186
    :goto_f
    if-eqz v0, :cond_10

    const v2, -0x353b30

    goto :goto_10

    :cond_10
    const v2, -0xb6bab1

    .line 182
    :goto_10
    const-string v3, "settingslib_materialColorOnSurfaceVariant"

    invoke-static {p0, v3, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    .line 188
    const-string v1, "google_sans"

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p0, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppFont(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontHeadline:Landroid/graphics/Typeface;

    .line 189
    const-string v1, "google_sans_text_medium"

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p0, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppFont(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    .line 190
    const-string v1, "google_sans_text"

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p0, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppFont(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontBody:Landroid/graphics/Typeface;

    .line 191
    return-void
.end method

.method public static launch(Landroid/content/Context;)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;

    .line 61
    if-nez p0, :cond_0

    return-void

    .line 62
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 63
    .local v0, "intent":Landroid/content/Intent;
    instance-of v1, p0, Landroid/app/Activity;

    if-nez v1, :cond_1

    .line 64
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 66
    :cond_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 67
    return-void
.end method

.method private loadThumbnailAsync(Landroid/widget/ImageView;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 1
    .param p1, "target"    # Landroid/widget/ImageView;
    .param p2, "entry"    # Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    .line 528
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/ImageView;)V

    invoke-static {p0, p2, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->requestSampleThumbnail(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Ljava/util/function/Consumer;)V

    .line 538
    return-void
.end method

.method private makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 2
    .param p1, "color"    # I
    .param p2, "radiusPx"    # I

    .line 620
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 621
    .local v0, "d":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 622
    int-to-float v1, p2

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 623
    return-object v0
.end method

.method private openLookPicker()V
    .locals 2

    .line 361
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 362
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 363
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 364
    const/16 v1, 0x100b

    invoke-virtual {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 365
    return-void
.end method

.method private promptRename(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 5
    .param p1, "entry"    # Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    .line 561
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 562
    .local v0, "box":Landroid/widget/LinearLayout;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 563
    const/16 v1, 0x18

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    const/4 v4, 0x4

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 565
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 566
    .local v1, "input":Landroid/widget/EditText;
    const/16 v2, 0x2001

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 567
    iget-object v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 568
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 569
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontBody:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 570
    const/4 v2, 0x2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 571
    iget-object v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/widget/EditText;->setSelection(II)V

    .line 572
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 574
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dialogTheme()I

    move-result v3

    invoke-direct {v2, p0, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 575
    const-string v3, "Rename look"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 576
    const-string v3, "This name is shown in Camera Looks."

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 577
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;

    invoke-direct {v3, p0, v1, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/EditText;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 578
    const-string v4, "Save"

    invoke-virtual {v2, v4, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 587
    const-string v3, "Cancel"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 588
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 589
    return-void
.end method

.method private refreshUi()V
    .locals 15

    .line 417
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 418
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getEntriesSnapshot()Ljava/util/List;

    move-result-object v0

    .line 420
    .local v0, "entries":Ljava/util/List;, "Ljava/util/List<Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;>;"
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/16 v3, 0x14

    if-eqz v2, :cond_0

    .line 421
    const-string v2, "Saved looks"

    goto :goto_0

    .line 422
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Saved looks \u00b7 "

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

    .line 420
    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 424
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 425
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 426
    .local v1, "card":Landroid/widget/LinearLayout;
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 427
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mCardColor:I

    const/16 v4, 0x18

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 428
    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    const/16 v4, 0x12

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 430
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v4, v2

    .line 431
    .local v4, "head":Landroid/widget/TextView;
    const-string v2, "No custom looks added yet"

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 432
    iget-object v7, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    iget v8, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    const-string v5, "TextAppearance.SettingsLib.PreferenceTitle"

    const/high16 v6, 0x41800000    # 16.0f

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 433
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 435
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 436
    .local v10, "sub":Landroid/widget/TextView;
    const-string v2, "Tap Add look above to add a color preset. Added looks appear when you scroll Camera Looks without changing your active look."

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 437
    iget-object v13, v3, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontBody:Landroid/graphics/Typeface;

    iget v14, v3, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    const-string v11, "TextAppearance.SettingsLib.PreferenceSummary"

    const/high16 v12, 0x41600000    # 14.0f

    move-object v9, v3

    invoke-direct/range {v9 .. v14}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 438
    const/4 v2, 0x2

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v10, v2, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 439
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 441
    .local v2, "slp":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, 0x4

    invoke-direct {p0, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 442
    invoke-virtual {v1, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 444
    iget-object v5, v3, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 445
    return-void

    .line 448
    .end local v1    # "card":Landroid/widget/LinearLayout;
    .end local v2    # "slp":Landroid/widget/LinearLayout$LayoutParams;
    .end local v4    # "head":Landroid/widget/TextView;
    .end local v10    # "sub":Landroid/widget/TextView;
    :cond_1
    move-object v3, p0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 449
    .local v1, "count":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    if-ge v4, v1, :cond_4

    .line 450
    iget-object v5, v3, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    const/4 v7, 0x0

    if-nez v4, :cond_2

    move v8, v2

    goto :goto_2

    :cond_2
    move v8, v7

    :goto_2
    add-int/lit8 v9, v1, -0x1

    if-ne v4, v9, :cond_3

    move v7, v2

    :cond_3
    invoke-direct {p0, v6, v8, v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildSettingsRow(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;ZZ)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 449
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 452
    .end local v4    # "i":I
    :cond_4
    return-void
.end method

.method private static resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "appResName"    # Ljava/lang/String;
    .param p2, "sysFallbackName"    # Ljava/lang/String;
    .param p3, "fallback"    # I

    .line 130
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "color"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 131
    .local v0, "id":I
    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v1

    .end local v0    # "id":I
    :cond_0
    goto :goto_0

    .line 132
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 133
    invoke-static {p0, p2, p3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private static resolveAppFont(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "fontName"    # Ljava/lang/String;
    .param p2, "fallback"    # Landroid/graphics/Typeface;

    .line 119
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "font"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 120
    .local v0, "id":I
    if-eqz v0, :cond_0

    .line 121
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getFont(I)Landroid/graphics/Typeface;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 122
    .local v1, "tf":Landroid/graphics/Typeface;
    if-eqz v1, :cond_0

    return-object v1

    .line 124
    .end local v0    # "id":I
    .end local v1    # "tf":Landroid/graphics/Typeface;
    :catchall_0
    move-exception v0

    :cond_0
    nop

    .line 125
    return-object p2
.end method

.method private static resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "fallback"    # I

    .line 138
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "color"

    const-string v2, "android"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 139
    .local v0, "id":I
    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v1

    .end local v0    # "id":I
    :cond_0
    goto :goto_0

    .line 140
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 141
    return p2
.end method

.method private runLookEdit(Ljava/lang/String;Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;)V
    .locals 2
    .param p1, "errorTitle"    # Ljava/lang/String;
    .param p2, "edit"    # Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;
    .param p3, "onSaved"    # Ljava/lang/Runnable;

    .line 545
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p2, p3, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda4;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 558
    return-void
.end method

.method private showErrorDialog(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 3
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "t"    # Ljava/lang/Throwable;

    .line 409
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dialogTheme()I

    move-result v1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 410
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 411
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 412
    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 413
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 414
    return-void
.end method


# virtual methods
.method synthetic lambda$loadThumbnailAsync$0$com-google-android-patch-cameralooks-TomteLutActivity(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 1
    .param p1, "target"    # Landroid/widget/ImageView;
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;

    .line 531
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/widget/ImageView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 532
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 534
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 536
    :goto_0
    return-void
.end method

.method synthetic lambda$loadThumbnailAsync$1$com-google-android-patch-cameralooks-TomteLutActivity(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 1
    .param p1, "target"    # Landroid/widget/ImageView;
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;

    .line 529
    if-nez p2, :cond_0

    return-void

    .line 530
    :cond_0
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda3;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 537
    return-void
.end method

.method synthetic lambda$runLookEdit$2$com-google-android-patch-cameralooks-TomteLutActivity(Ljava/lang/Runnable;)V
    .locals 1
    .param p1, "onSaved"    # Ljava/lang/Runnable;

    .line 549
    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 550
    :cond_0
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->refreshUi()V

    .line 551
    :cond_1
    return-void
.end method

.method synthetic lambda$runLookEdit$3$com-google-android-patch-cameralooks-TomteLutActivity(Ljava/lang/String;Ljava/io/IOException;)V
    .locals 1
    .param p1, "errorTitle"    # Ljava/lang/String;
    .param p2, "ex"    # Ljava/io/IOException;

    .line 554
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->showErrorDialog(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 555
    :cond_0
    return-void
.end method

.method synthetic lambda$runLookEdit$4$com-google-android-patch-cameralooks-TomteLutActivity(Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 2
    .param p1, "edit"    # Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;
    .param p2, "onSaved"    # Ljava/lang/Runnable;
    .param p3, "errorTitle"    # Ljava/lang/String;

    .line 547
    :try_start_0
    invoke-interface {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;->save()V

    .line 548
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda1;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 556
    goto :goto_0

    .line 552
    :catch_0
    move-exception v0

    .line 553
    .local v0, "ex":Ljava/io/IOException;
    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p3, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda2;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/String;Ljava/io/IOException;)V

    invoke-virtual {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 557
    .end local v0    # "ex":Ljava/io/IOException;
    :goto_0
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .line 369
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 370
    const/16 v0, 0x100b

    if-ne p1, v0, :cond_2

    const/4 v0, -0x1

    if-ne p2, v0, :cond_2

    if-nez p3, :cond_0

    goto :goto_0

    .line 371
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 372
    .local v0, "uri":Landroid/net/Uri;
    if-nez v0, :cond_1

    return-void

    .line 374
    :cond_1
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mAddButton:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 375
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    const-string v2, "Adding look..."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 376
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

    invoke-direct {v2, p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/net/Uri;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 406
    return-void

    .line 370
    .end local v0    # "uri":Landroid/net/Uri;
    :cond_2
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 17
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 205
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 206
    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->requestWindowFeature(I)Z

    .line 207
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V

    .line 208
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 209
    invoke-direct {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->initThemeTokens()V

    .line 211
    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getWindow()Landroid/view/Window;

    move-result-object v8

    .line 212
    .local v8, "w":Landroid/view/Window;
    const/4 v9, 0x0

    if-eqz v8, :cond_1

    .line 213
    iget v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceColor:I

    invoke-virtual {v8, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 214
    iget v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceColor:I

    invoke-virtual {v8, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 215
    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    const/16 v2, 0x20

    if-ne v1, v2, :cond_0

    move v1, v7

    goto :goto_0

    :cond_0
    move v1, v9

    .line 217
    .local v1, "dark":Z
    :goto_0
    if-nez v1, :cond_1

    .line 218
    invoke-virtual {v8}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    const/16 v3, 0x2010

    invoke-virtual {v2, v3}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 223
    .end local v1    # "dark":Z
    :cond_1
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v10, v1

    .line 224
    .local v10, "root":Landroid/widget/LinearLayout;
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 225
    iget v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceColor:I

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 226
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setFitsSystemWindows(Z)V

    .line 229
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v11, v1

    .line 230
    .local v11, "header":Landroid/widget/LinearLayout;
    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 231
    const/16 v12, 0x10

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 232
    const/16 v1, 0x40

    invoke-direct {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 233
    const/16 v1, 0x14

    invoke-direct {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    const/16 v13, 0xc

    invoke-direct {v0, v13}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-direct {v0, v13}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-virtual {v11, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 235
    iget v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    .line 237
    const/16 v1, 0x28

    invoke-direct {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    new-instance v6, Lcom/google/android/patch/cameralooks/TomteLutActivity$2;

    invoke-direct {v6, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$2;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    .line 235
    const-string v1, "gs_arrow_back_vd_theme_24"

    const-string v2, "\u2190"

    const-string v3, "Back"

    invoke-direct/range {v0 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildCircleIconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 245
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 246
    .local v1, "title":Landroid/widget/TextView;
    const-string v2, "Custom looks"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontHeadline:Landroid/graphics/Typeface;

    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    const-string v2, "TextAppearance.SettingsLib.TitleLarge.Emphasized"

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 248
    move-object v6, v1

    .end local v1    # "title":Landroid/widget/TextView;
    .local v6, "title":Landroid/widget/TextView;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v1, v9, v2, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object v15, v1

    .line 250
    .local v15, "titleLp":Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v0, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    iput v1, v15, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 251
    invoke-virtual {v11, v6, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    invoke-direct {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildAddLookButton()Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mAddButton:Landroid/view/View;

    .line 254
    iget-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mAddButton:Landroid/view/View;

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 255
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 257
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 258
    .local v1, "scroll":Landroid/widget/ScrollView;
    invoke-virtual {v1, v7}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 259
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 260
    .local v2, "scrollBody":Landroid/widget/LinearLayout;
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 261
    invoke-direct {v0, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {v0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    const/16 v12, 0x1c

    invoke-direct {v0, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v12

    invoke-virtual {v2, v3, v4, v5, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 263
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    .line 264
    move-object v3, v1

    .end local v1    # "scroll":Landroid/widget/ScrollView;
    .local v3, "scroll":Landroid/widget/ScrollView;
    iget-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryColor:I

    move-object v12, v2

    .end local v2    # "scrollBody":Landroid/widget/LinearLayout;
    .local v12, "scrollBody":Landroid/widget/LinearLayout;
    const-string v2, "TextAppearance.SettingsLib.BodyMedium"

    move-object/from16 v16, v3

    .end local v3    # "scroll":Landroid/widget/ScrollView;
    .local v16, "scroll":Landroid/widget/ScrollView;
    const/high16 v3, 0x41600000    # 14.0f

    move-object v9, v12

    move-object/from16 v12, v16

    .end local v16    # "scroll":Landroid/widget/ScrollView;
    .local v9, "scrollBody":Landroid/widget/LinearLayout;
    .local v12, "scroll":Landroid/widget/ScrollView;
    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 265
    iget-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    invoke-direct {v0, v13}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x4

    invoke-direct {v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v13}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v13}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 266
    iget-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 268
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    .line 269
    iget-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 270
    iget-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 272
    invoke-virtual {v12, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 273
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    invoke-virtual {v0, v10}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->setContentView(Landroid/view/View;)V

    .line 277
    invoke-direct {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->refreshUi()V

    .line 278
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 356
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 357
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 358
    return-void
.end method
