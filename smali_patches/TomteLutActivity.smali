.class public final Lcom/google/android/patch/cameralooks/TomteLutActivity;
.super Landroid/app/Activity;
.source "TomteLutActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;,
        Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;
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

.field private mInverseOnSurfaceColor:I

.field private mInverseSurfaceColor:I

.field private mListContainer:Landroid/widget/LinearLayout;

.field private mOnPrimaryColor:I

.field private mOnPrimaryContainerColor:I

.field private mOnSurfaceColor:I

.field private mOnSurfaceVariantColor:I

.field private mPrimaryColor:I

.field private mPrimaryContainerColor:I

.field private mSecondaryContainerColor:I

.field private mStatusLabel:Landroid/widget/TextView;

.field private mSurfaceColor:I

.field private mSurfaceHighColor:I


# direct methods
.method public static synthetic $r8$lambda$2LO3b4a1mvXI1pQC_0NskeAAnzs(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/String;Ljava/io/IOException;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->lambda$runLookEdit$3(Ljava/lang/String;Ljava/io/IOException;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Qu9Sil1xDAEVQnMHxFjciFNxNJ8(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->lambda$loadThumbnailAsync$1(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gY4qe_MTWhXs7xASMzXAaJOlxP0(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->lambda$runLookEdit$2(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nHib3xV7M5557JvrwS0gNR-hGLc(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->lambda$loadThumbnailAsync$0(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public static synthetic $r8$lambda$oozUJJPVFNDq62UmteWgX7TK_uA(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->lambda$runLookEdit$4(Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAddButton(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mAddButton:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmExecutor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    iget-object p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFontTitleMedium(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/graphics/Typeface;
    .locals 0

    iget-object p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInverseOnSurfaceColor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)I
    .locals 0

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mInverseOnSurfaceColor:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmInverseSurfaceColor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)I
    .locals 0

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mInverseSurfaceColor:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmOnPrimaryColor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)I
    .locals 0

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnPrimaryColor:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmOnSurfaceVariantColor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)I
    .locals 0

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPrimaryColor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)I
    .locals 0

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryColor:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSecondaryContainerColor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)I
    .locals 0

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSecondaryContainerColor:I

    return p0
.end method

.method static bridge synthetic -$$Nest$mconfirmDelete(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->confirmDelete(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdp(Lcom/google/android/patch/cameralooks/TomteLutActivity;I)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mopenLookPicker(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->openLookPicker()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpromptRename(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->promptRename(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshUi(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->refreshUi()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrunLookEdit(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/String;Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runLookEdit(Ljava/lang/String;Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowErrorDialog(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->showErrorDialog(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowPresetPolishDialog(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->showPresetPolishDialog(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 50
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 54
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V
    .locals 3

    .line 231
    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "style"

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p2, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 232
    if-eqz p2, :cond_0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextAppearance(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 233
    :catchall_0
    move-exception p2

    :cond_0
    :goto_0
    nop

    .line 234
    const/4 p2, 0x2

    invoke-virtual {p1, p2, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 235
    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 236
    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 237
    return-void
.end method

.method private buildAddLookButton()Landroid/view/View;
    .locals 5

    .line 317
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 318
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 319
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 320
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryContainerColor:I

    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 321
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

    .line 322
    const/16 v1, 0x28

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 323
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 324
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 326
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "gs_add_vd_theme_24"

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 327
    if-eqz v1, :cond_0

    .line 328
    invoke-virtual {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 329
    if-eqz v1, :cond_0

    .line 330
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 331
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 332
    iget v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnPrimaryContainerColor:I

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 333
    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 334
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x12

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 335
    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 336
    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 340
    :cond_0
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 341
    const-string v2, "Add look"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 342
    const/4 v2, 0x2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 343
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 344
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnPrimaryContainerColor:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 345
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 347
    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;

    invoke-direct {v1, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 353
    return-object v0
.end method

.method private buildCircleIconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 3

    .line 359
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 360
    if-eqz p1, :cond_1

    .line 361
    new-instance p2, Landroid/widget/ImageButton;

    invoke-direct {p2, p0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 362
    invoke-virtual {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 363
    if-eqz p1, :cond_0

    .line 364
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 365
    invoke-virtual {p1, p4}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 366
    invoke-virtual {p2, p1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 368
    :cond_0
    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p2, p1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 369
    const/16 p1, 0x9

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result p4

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v0

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result p1

    invoke-virtual {p2, p4, v0, v1, p1}, Landroid/widget/ImageButton;->setPadding(IIII)V

    .line 370
    iget p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceHighColor:I

    div-int/lit8 p4, p5, 0x2

    invoke-direct {p0, p1, p4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 371
    invoke-virtual {p2, p3}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 372
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, p5, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 373
    invoke-virtual {p2, p6}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 374
    return-object p2

    .line 376
    :cond_1
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 377
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 378
    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 379
    const/high16 p2, 0x41800000    # 16.0f

    const/4 p4, 0x2

    invoke-virtual {p1, p4, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 380
    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 381
    iget p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceHighColor:I

    div-int/lit8 p4, p5, 0x2

    invoke-direct {p0, p2, p4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 382
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 383
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 384
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 385
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, p5, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 386
    invoke-virtual {p1, p6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 387
    return-object p1
.end method

.method private static buildEntrySummary(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)Ljava/lang/String;
    .locals 5

    .line 605
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 606
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 607
    const/16 v2, 0x64

    if-eq v1, v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Strength "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 608
    :cond_0
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1

    const-string v1, "Warm glow"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 609
    :cond_1
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    const-string v1, "Soft fade"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 610
    :cond_2
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_3

    const-string v1, "Edge shading"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 611
    :cond_3
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v2

    const/4 v3, 0x0

    if-gtz v1, :cond_5

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_5

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    .line 612
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_5

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_5

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    .line 613
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_5

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_5

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->sharpness:F

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v1, v4

    .line 614
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v4, 0x3ca3d70a    # 0.02f

    cmpl-float v1, v1, v4

    if-gtz v1, :cond_5

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    cmpl-float p0, p0, v2

    if-lez p0, :cond_4

    goto :goto_0

    :cond_4
    move p0, v3

    goto :goto_1

    :cond_5
    :goto_0
    const/4 p0, 0x1

    .line 615
    :goto_1
    if-eqz p0, :cond_6

    const-string p0, "Saved tweaks"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 616
    :cond_6
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_7

    const-string p0, "Tap to adjust look \u00b7 Ready in Camera"

    return-object p0

    .line 617
    :cond_7
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 618
    nop

    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v3, v1, :cond_9

    .line 619
    if-lez v3, :cond_8

    const-string v1, " \u00b7 "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 620
    :cond_8
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 618
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 622
    :cond_9
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static buildQuickPanelRow(Landroid/content/Context;)Landroid/view/View;
    .locals 10

    .line 86
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 87
    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 88
    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 89
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 90
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 91
    const/16 v6, 0x10

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 92
    invoke-virtual {v4, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 93
    const/high16 v2, 0x42500000    # 52.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 94
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 95
    const-string v3, "system_surface_container_dark"

    const v6, -0xe0ddd7

    invoke-static {p0, v3, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 96
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 97
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 98
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 100
    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 101
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 104
    const-string v2, "Custom looks"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 105
    const-string v2, "system_on_surface_dark"

    const v6, -0x1c1d1a

    invoke-static {p0, v2, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 106
    const/4 v2, 0x2

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v1, v2, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 107
    const-string v7, "google_sans_text_medium"

    sget-object v8, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p0, v7, v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppFont(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object v7

    .line 108
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 109
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v8, v5, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getIdsSnapshot()[I

    move-result-object v1

    array-length v1, v1

    .line 112
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 113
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
    const-string v1, "Add look"

    :goto_0
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    const-string v1, "system_on_primary_container_dark"

    const v5, -0xf9d191

    invoke-static {p0, v1, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 115
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v3, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 116
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 117
    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v3, v1, v5, v6, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 118
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 119
    const-string v2, "system_primary_container_dark"

    const v5, -0x573806

    invoke-static {p0, v2, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 120
    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 121
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 122
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 124
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$1;

    invoke-direct {v0, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    return-object v4
.end method

.method private buildSettingsRow(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;ZZ)Landroid/view/View;
    .locals 15

    .line 491
    move-object/from16 v7, p1

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 492
    const/4 v6, 0x0

    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 493
    const/16 v1, 0x10

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 494
    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v9

    invoke-virtual {v8, v2, v4, v5, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 496
    const/16 v2, 0x18

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    .line 497
    const/4 v4, 0x4

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    int-to-float v5, v5

    .line 498
    if-eqz p2, :cond_0

    move v9, v2

    goto :goto_0

    :cond_0
    move v9, v5

    .line 499
    :goto_0
    if-eqz p3, :cond_1

    goto :goto_1

    :cond_1
    move v2, v5

    .line 500
    :goto_1
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 501
    iget v10, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mCardColor:I

    invoke-virtual {v5, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 502
    const/16 v10, 0x8

    new-array v11, v10, [F

    aput v9, v11, v6

    const/4 v12, 0x1

    aput v9, v11, v12

    const/4 v13, 0x2

    aput v9, v11, v13

    const/4 v14, 0x3

    aput v9, v11, v14

    aput v2, v11, v4

    const/4 v4, 0x5

    aput v2, v11, v4

    const/4 v4, 0x6

    aput v2, v11, v4

    const/4 v4, 0x7

    aput v2, v11, v4

    invoke-virtual {v5, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 503
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 505
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v9, -0x2

    invoke-direct {v2, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 507
    if-nez p3, :cond_2

    invoke-direct {p0, v13}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 508
    :cond_2
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 510
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 511
    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 512
    iget v4, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v4, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 513
    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 514
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x2c

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 515
    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 516
    invoke-virtual {v8, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 517
    invoke-direct {p0, v2, v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->loadThumbnailAsync(Landroid/widget/ImageView;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 519
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 520
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 521
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 522
    iget-object v2, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 523
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    const-string v2, "TextAppearance.SettingsLib.PreferenceTitle"

    const/high16 v3, 0x41800000    # 16.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 524
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 526
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 527
    invoke-static {v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildEntrySummary(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 528
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontBody:Landroid/graphics/Typeface;

    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    const-string v2, "TextAppearance.SettingsLib.PreferenceSummary"

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 529
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 531
    invoke-direct {p0, v13}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 532
    invoke-virtual {v11, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 533
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v6, v9, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 534
    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 535
    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 536
    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$5;

    invoke-direct {v1, p0, v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity$5;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 543
    iget-object v1, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Rename "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    .line 545
    const/16 v9, 0x28

    invoke-direct {p0, v9}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    new-instance v6, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;

    invoke-direct {v6, p0, v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 543
    const-string v1, "gs_edit_fill1rond100_vd_theme_24"

    const-string v2, "\u270e"

    invoke-direct/range {v0 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildCircleIconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 552
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v9}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v9}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 553
    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 554
    invoke-direct {p0, v10}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 555
    invoke-virtual {v8, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 557
    iget-object v1, v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Remove "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    .line 559
    invoke-direct {p0, v9}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    new-instance v6, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;

    invoke-direct {v6, p0, v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 557
    const-string v1, "gs_delete_vd_theme_24"

    const-string v2, "\u2715"

    invoke-direct/range {v0 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildCircleIconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    .line 566
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 568
    return-object v8
.end method

.method private confirmDelete(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 4

    .line 1080
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dialogTheme()I

    move-result v1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    iget-object v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Remove \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\"?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1081
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1082
    const-string v1, "This look will be removed from Camera Looks."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;

    invoke-direct {v1, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 1083
    const-string p1, "Remove"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1091
    const-string v0, "Cancel"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1092
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1093
    return-void
.end method

.method private dialogTheme()I
    .locals 4

    .line 1097
    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "Theme.DeviceDefault.AlertDialog.SettingsLib.Expressive"

    const-string v2, "style"

    .line 1098
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 1097
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1099
    if-eqz v0, :cond_0

    return v0

    .line 1100
    :catchall_0
    move-exception v0

    :cond_0
    nop

    .line 1101
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1103
    :goto_0
    if-eqz v0, :cond_2

    const v0, 0x10302d1

    goto :goto_1

    .line 1104
    :cond_2
    const v0, 0x10302d2

    .line 1103
    :goto_1
    return v0
.end method

.method private dp(I)I
    .locals 1

    .line 1115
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

.method private initThemeTokens()V
    .locals 7

    .line 161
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

    .line 163
    :goto_0
    nop

    .line 166
    if-eqz v0, :cond_1

    const-string v1, "system_surface_container_dark"

    goto :goto_1

    :cond_1
    const-string v1, "system_surface_container_light"

    .line 167
    :goto_1
    if-eqz v0, :cond_2

    const v2, -0xdee0da

    goto :goto_2

    :cond_2
    const v2, -0xc1209

    .line 163
    :goto_2
    const-string v3, "settingslib_materialColorSurfaceContainer"

    invoke-static {p0, v3, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceColor:I

    .line 168
    nop

    .line 171
    if-eqz v0, :cond_3

    const-string v1, "system_surface_bright_dark"

    goto :goto_3

    :cond_3
    const-string v1, "system_surface_bright_light"

    .line 172
    :goto_3
    const/4 v2, -0x1

    if-eqz v0, :cond_4

    const v3, -0xc4c7c2

    goto :goto_4

    :cond_4
    move v3, v2

    .line 168
    :goto_4
    const-string v4, "settingslib_materialColorSurfaceBright"

    invoke-static {p0, v4, v1, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mCardColor:I

    .line 173
    nop

    .line 176
    if-eqz v0, :cond_5

    const-string v1, "system_surface_container_highest_dark"

    goto :goto_5

    :cond_5
    const-string v1, "system_surface_container_highest_light"

    .line 177
    :goto_5
    const v3, -0x191f17

    if-eqz v0, :cond_6

    const v4, -0xc9cbc5

    goto :goto_6

    :cond_6
    move v4, v3

    .line 173
    :goto_6
    const-string v5, "settingslib_materialColorSurfaceContainerHighest"

    invoke-static {p0, v5, v1, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceHighColor:I

    .line 178
    nop

    .line 181
    if-eqz v0, :cond_7

    const-string v1, "system_primary_dark"

    goto :goto_7

    :cond_7
    const-string v1, "system_primary_light"

    .line 182
    :goto_7
    if-eqz v0, :cond_8

    const v4, -0x2f4301

    goto :goto_8

    :cond_8
    const v4, -0x98af5c

    .line 178
    :goto_8
    const-string v5, "settingslib_materialColorPrimary"

    invoke-static {p0, v5, v1, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryColor:I

    .line 183
    nop

    .line 186
    if-eqz v0, :cond_9

    const-string v1, "system_primary_container_dark"

    goto :goto_9

    :cond_9
    const-string v1, "system_primary_container_light"

    .line 187
    :goto_9
    const v4, -0x152201

    if-eqz v0, :cond_a

    const v5, -0xb0c875

    goto :goto_a

    :cond_a
    move v5, v4

    .line 183
    :goto_a
    const-string v6, "settingslib_materialColorPrimaryContainer"

    invoke-static {p0, v6, v1, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryContainerColor:I

    .line 188
    nop

    .line 191
    if-eqz v0, :cond_b

    const-string v1, "system_on_primary_container_dark"

    goto :goto_b

    :cond_b
    const-string v1, "system_on_primary_container_light"

    .line 192
    :goto_b
    if-eqz v0, :cond_c

    goto :goto_c

    :cond_c
    const v4, -0xdeffa3

    .line 188
    :goto_c
    const-string v5, "settingslib_materialColorOnPrimaryContainer"

    invoke-static {p0, v5, v1, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnPrimaryContainerColor:I

    .line 193
    nop

    .line 196
    if-eqz v0, :cond_d

    const-string v1, "system_on_surface_dark"

    goto :goto_d

    :cond_d
    const-string v1, "system_on_surface_light"

    .line 197
    :goto_d
    if-eqz v0, :cond_e

    move v4, v3

    goto :goto_e

    :cond_e
    const v4, -0xe2e4e0

    .line 193
    :goto_e
    const-string v5, "settingslib_materialColorOnSurface"

    invoke-static {p0, v5, v1, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    .line 198
    nop

    .line 201
    if-eqz v0, :cond_f

    const-string v1, "system_on_surface_variant_dark"

    goto :goto_f

    :cond_f
    const-string v1, "system_on_surface_variant_light"

    .line 202
    :goto_f
    if-eqz v0, :cond_10

    const v4, -0x353b30

    goto :goto_10

    :cond_10
    const v4, -0xb6bab1

    .line 198
    :goto_10
    const-string v5, "settingslib_materialColorOnSurfaceVariant"

    invoke-static {p0, v5, v1, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    .line 203
    nop

    .line 206
    if-eqz v0, :cond_11

    const-string v1, "system_on_primary_dark"

    goto :goto_11

    :cond_11
    const-string v1, "system_on_primary_light"

    .line 207
    :goto_11
    if-eqz v0, :cond_12

    const v2, -0xc7e18e

    .line 203
    :cond_12
    const-string v4, "settingslib_materialColorOnPrimary"

    invoke-static {p0, v4, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnPrimaryColor:I

    .line 208
    nop

    .line 211
    if-eqz v0, :cond_13

    const-string v1, "system_secondary_container_dark"

    goto :goto_12

    :cond_13
    const-string v1, "system_secondary_container_light"

    .line 212
    :goto_12
    if-eqz v0, :cond_14

    const v2, -0xb5bba8

    goto :goto_13

    :cond_14
    const v2, -0x172108

    .line 208
    :goto_13
    const-string v4, "settingslib_materialColorSecondaryContainer"

    invoke-static {p0, v4, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSecondaryContainerColor:I

    .line 213
    nop

    .line 216
    if-eqz v0, :cond_15

    const-string v1, "system_inverse_surface_dark"

    goto :goto_14

    :cond_15
    const-string v1, "system_inverse_surface_light"

    .line 217
    :goto_14
    const v2, -0xcdd0cb

    if-eqz v0, :cond_16

    goto :goto_15

    :cond_16
    move v3, v2

    .line 213
    :goto_15
    const-string v4, "settingslib_materialColorInverseSurface"

    invoke-static {p0, v4, v1, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mInverseSurfaceColor:I

    .line 218
    nop

    .line 221
    if-eqz v0, :cond_17

    const-string v1, "system_inverse_on_surface_dark"

    goto :goto_16

    :cond_17
    const-string v1, "system_inverse_on_surface_light"

    .line 222
    :goto_16
    if-eqz v0, :cond_18

    goto :goto_17

    :cond_18
    const v2, -0xa1009

    .line 218
    :goto_17
    const-string v0, "settingslib_materialColorInverseOnSurface"

    invoke-static {p0, v0, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mInverseOnSurfaceColor:I

    .line 224
    const-string v0, "google_sans"

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppFont(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontHeadline:Landroid/graphics/Typeface;

    .line 225
    const-string v0, "google_sans_text_medium"

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppFont(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    .line 226
    const-string v0, "google_sans_text"

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppFont(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontBody:Landroid/graphics/Typeface;

    .line 227
    return-void
.end method

.method private synthetic lambda$loadThumbnailAsync$0(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 575
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/widget/ImageView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 576
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 578
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 580
    :goto_0
    return-void
.end method

.method private synthetic lambda$loadThumbnailAsync$1(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 573
    if-nez p2, :cond_0

    return-void

    .line 574
    :cond_0
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda3;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 581
    return-void
.end method

.method private synthetic lambda$runLookEdit$2(Ljava/lang/Runnable;)V
    .locals 0

    .line 593
    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 594
    :cond_0
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->refreshUi()V

    .line 595
    :cond_1
    return-void
.end method

.method private synthetic lambda$runLookEdit$3(Ljava/lang/String;Ljava/io/IOException;)V
    .locals 1

    .line 598
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->showErrorDialog(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 599
    :cond_0
    return-void
.end method

.method private synthetic lambda$runLookEdit$4(Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 0

    .line 591
    :try_start_0
    invoke-interface {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;->save()V

    .line 592
    new-instance p1, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda1;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 600
    goto :goto_0

    .line 596
    :catch_0
    move-exception p1

    .line 597
    new-instance p2, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0, p3, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda2;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/String;Ljava/io/IOException;)V

    invoke-virtual {p0, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 601
    :goto_0
    return-void
.end method

.method public static launch(Landroid/content/Context;)V
    .locals 2

    .line 77
    if-nez p0, :cond_0

    return-void

    .line 78
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 79
    instance-of v1, p0, Landroid/app/Activity;

    if-nez v1, :cond_1

    .line 80
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 82
    :cond_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 83
    return-void
.end method

.method private loadThumbnailAsync(Landroid/widget/ImageView;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 1

    .line 572
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/ImageView;)V

    invoke-static {p0, p2, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->requestSampleThumbnail(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Ljava/util/function/Consumer;)V

    .line 582
    return-void
.end method

.method private makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 1108
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1109
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1110
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1111
    return-object v0
.end method

.method private openLookPicker()V
    .locals 2

    .line 397
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 398
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 399
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 400
    const/16 v1, 0x100b

    invoke-virtual {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 401
    return-void
.end method

.method private promptRename(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 5

    .line 1049
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1050
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1051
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

    .line 1053
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1054
    const/16 v2, 0x2001

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 1055
    iget-object v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1056
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1057
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontBody:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1058
    const/4 v2, 0x2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 1059
    iget-object v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/widget/EditText;->setSelection(II)V

    .line 1060
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1062
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dialogTheme()I

    move-result v3

    invoke-direct {v2, p0, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 1063
    const-string v3, "Rename look"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 1064
    const-string v3, "This name is shown in Camera Looks."

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 1065
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$14;

    invoke-direct {v2, p0, v1, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$14;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/EditText;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 1066
    const-string p1, "Save"

    invoke-virtual {v0, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1075
    const-string v0, "Cancel"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1076
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1077
    return-void
.end method

.method private refreshUi()V
    .locals 10

    .line 453
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 454
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getEntriesSnapshot()Ljava/util/List;

    move-result-object v1

    .line 456
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 457
    const-string v3, "Saved looks"

    goto :goto_0

    .line 458
    :cond_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Saved looks \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " of 20"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 456
    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 460
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 461
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 462
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 463
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mCardColor:I

    const/16 v2, 0x18

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 464
    const/16 v1, 0x14

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x12

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-virtual {v6, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 466
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 467
    const-string v2, "No custom looks added yet"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 468
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    const-string v2, "TextAppearance.SettingsLib.PreferenceTitle"

    const/high16 v3, 0x41800000    # 16.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 469
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 471
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 472
    const-string v2, "Tap Add look above to add a color preset. Added looks appear when you scroll Camera Looks without changing your active look."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 473
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontBody:Landroid/graphics/Typeface;

    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    const-string v2, "TextAppearance.SettingsLib.PreferenceSummary"

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 474
    const/4 v2, 0x2

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 475
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 477
    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 478
    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 480
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 481
    return-void

    .line 484
    :cond_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    .line 485
    const/4 v4, 0x0

    move v5, v4

    :goto_1
    if-ge v5, v2, :cond_4

    .line 486
    iget-object v6, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    if-nez v5, :cond_2

    move v8, v3

    goto :goto_2

    :cond_2
    move v8, v4

    :goto_2
    add-int/lit8 v9, v2, -0x1

    if-ne v5, v9, :cond_3

    move v9, v3

    goto :goto_3

    :cond_3
    move v9, v4

    :goto_3
    invoke-direct {p0, v7, v8, v9}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildSettingsRow(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;ZZ)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 485
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 488
    :cond_4
    return-void
.end method

.method private static resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I
    .locals 3

    .line 146
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "color"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 147
    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 148
    :catchall_0
    move-exception p1

    :cond_0
    nop

    .line 149
    invoke-static {p0, p2, p3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private static resolveAppFont(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
    .locals 3

    .line 135
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "font"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 136
    if-eqz p1, :cond_0

    .line 137
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getFont(I)Landroid/graphics/Typeface;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 138
    if-eqz p0, :cond_0

    return-object p0

    .line 140
    :catchall_0
    move-exception p0

    :cond_0
    nop

    .line 141
    return-object p2
.end method

.method private static resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 3

    .line 154
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "color"

    const-string v2, "android"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 155
    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 156
    :catchall_0
    move-exception p0

    :cond_0
    nop

    .line 157
    return p2
.end method

.method private runLookEdit(Ljava/lang/String;Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;)V
    .locals 2

    .line 589
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p2, p3, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda4;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 602
    return-void
.end method

.method private showErrorDialog(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    .line 445
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dialogTheme()I

    move-result v1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 446
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 447
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 448
    const-string p2, "OK"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 449
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 450
    return-void
.end method

.method private showPresetPolishDialog(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 26

    .line 626
    move-object/from16 v0, p0

    move-object/from16 v5, p1

    new-instance v7, Landroid/widget/ScrollView;

    invoke-direct {v7, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 627
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/ScrollView;->setClipChildren(Z)V

    .line 628
    invoke-virtual {v7, v8}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 629
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 630
    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 631
    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 632
    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 633
    const/16 v11, 0x14

    invoke-direct {v0, v11}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    const/16 v2, 0xc

    invoke-direct {v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v11}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    const/16 v12, 0x8

    invoke-direct {v0, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-virtual {v9, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 634
    invoke-virtual {v7, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 636
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 637
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 638
    iget v1, v5, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I

    const/16 v2, 0x12

    invoke-direct {v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 639
    invoke-virtual {v6, v10}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 640
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 641
    const/16 v2, 0xdc

    invoke-direct {v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    const/4 v13, -0x1

    invoke-direct {v1, v13, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 642
    const/16 v14, 0x10

    invoke-direct {v0, v14}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 643
    invoke-virtual {v9, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 645
    iget v1, v5, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    iget v2, v5, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    iget v3, v5, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    iget v4, v5, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    const/4 v15, 0x4

    move/from16 v16, v3

    new-array v3, v15, [F

    aput v1, v3, v8

    aput v2, v3, v10

    const/4 v1, 0x2

    aput v16, v3, v1

    const/4 v1, 0x3

    aput v4, v3, v1

    .line 648
    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v2, v8}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 649
    new-array v4, v10, [Z

    aput-boolean v8, v4, v8

    .line 651
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/util/concurrent/atomic/AtomicInteger;[F[ZLcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Landroid/widget/ImageView;)V

    .line 673
    move-object/from16 v16, v0

    move-object v0, v1

    move-object v6, v3

    new-array v1, v15, [Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;

    .line 674
    new-array v2, v15, [Landroid/widget/TextView;

    .line 675
    const-string v3, "Soft fade"

    const-string v5, "Edge shading"

    const-string v10, "Strength"

    const-string v12, "Warm glow"

    filled-new-array {v10, v12, v3, v5}, [Ljava/lang/String;

    move-result-object v10

    .line 678
    const-string v3, "Gently softens dark shadows like film"

    const-string v5, "Lightly darkens corners to frame your shot"

    const-string v12, "How strong this color style looks"

    const-string v13, "Soft golden glow around bright lights"

    filled-new-array {v12, v13, v3, v5}, [Ljava/lang/String;

    move-result-object v12

    .line 684
    const/16 v3, 0xa

    filled-new-array {v3, v11, v11, v11}, [I

    move-result-object v11

    .line 685
    new-array v13, v15, [Z

    fill-array-data v13, :array_0

    .line 687
    move v3, v8

    :goto_0
    const-string v14, "%"

    const/high16 v19, 0x42c80000    # 100.0f

    if-ge v3, v15, :cond_1

    .line 688
    nop

    .line 689
    aget v15, v11, v3

    .line 690
    move/from16 v20, v3

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 691
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 692
    const/16 v8, 0x10

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 693
    move-object/from16 v18, v1

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 694
    aget-object v5, v10, v20

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 695
    move-object v5, v4

    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    move-object/from16 v23, v5

    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    move-object/from16 v24, v2

    const-string v2, "TextAppearance.SettingsLib.PreferenceTitle"

    move-object/from16 v25, v3

    const/high16 v3, 0x41700000    # 15.0f

    move-object/from16 v22, v6

    move-object/from16 v8, v23

    move-object/from16 v6, v25

    move-object/from16 v23, v10

    const/4 v10, -0x2

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 696
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-direct {v2, v4, v10, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 698
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 699
    aget v2, v22, v20

    mul-float v2, v2, v19

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 700
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryColor:I

    const-string v2, "TextAppearance.SettingsLib.PreferenceSummary"

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 701
    move-object v14, v1

    invoke-virtual {v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 702
    aput-object v14, v24, v20

    .line 704
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 706
    if-nez v20, :cond_0

    const/4 v4, 0x0

    goto :goto_1

    :cond_0
    const/16 v2, 0x8

    invoke-direct {v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    :goto_1
    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 707
    invoke-virtual {v9, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 709
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 710
    aget-object v2, v12, v20

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 711
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontBody:Landroid/graphics/Typeface;

    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    const-string v2, "TextAppearance.SettingsLib.PreferenceSummary"

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 712
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 714
    const/4 v3, 0x1

    invoke-direct {v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 715
    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 717
    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;

    aget-boolean v2, v13, v20

    invoke-direct {v1, v0, v0, v15, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/content/Context;IZ)V

    .line 718
    aget v2, v22, v20

    int-to-float v4, v15

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v15, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v4, 0x0

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->setStepProgress(I)V

    .line 719
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$9;

    move/from16 v17, v3

    move/from16 v21, v4

    move-object v5, v14

    move v4, v15

    move-object/from16 v6, v16

    move/from16 v3, v20

    move-object/from16 v2, v22

    move-object/from16 v15, p1

    move-object v14, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity$9;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;[FIILandroid/widget/TextView;Ljava/lang/Runnable;)V

    move-object/from16 v16, v1

    move-object v1, v0

    move-object/from16 v0, v16

    move-object/from16 v16, v6

    move-object v6, v2

    invoke-virtual {v14, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->setOnValueChangeListener(Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$OnValueChangeListener;)V

    .line 732
    aput-object v14, v18, v20

    .line 733
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 735
    invoke-virtual {v9, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 687
    add-int/lit8 v3, v20, 0x1

    move-object v4, v8

    move-object/from16 v1, v18

    move/from16 v8, v21

    move-object/from16 v10, v23

    move-object/from16 v2, v24

    const/16 v14, 0x10

    const/4 v15, 0x4

    goto/16 :goto_0

    .line 738
    :cond_1
    move-object/from16 v15, p1

    move-object/from16 v18, v1

    move-object/from16 v24, v2

    move/from16 v21, v8

    const/4 v10, -0x2

    move-object v8, v4

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 739
    iget v2, v15, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3c23d70a    # 0.01f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_2

    iget v2, v15, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    mul-float v2, v2, v19

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Contrast "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 740
    :cond_2
    iget v2, v15, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v3

    if-lez v2, :cond_3

    iget v2, v15, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    mul-float v2, v2, v19

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Shadows "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 741
    :cond_3
    iget v2, v15, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v3

    if-lez v2, :cond_4

    iget v2, v15, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    mul-float v2, v2, v19

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Highlights "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 742
    :cond_4
    iget v2, v15, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v3

    if-lez v2, :cond_5

    iget v2, v15, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    mul-float v2, v2, v19

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Color pop "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 743
    :cond_5
    iget v2, v15, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v3

    if-lez v2, :cond_6

    iget v2, v15, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    mul-float v2, v2, v19

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Warmth "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 744
    :cond_6
    iget v2, v15, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v3

    if-lez v2, :cond_7

    iget v2, v15, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    mul-float v2, v2, v19

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Tint "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 745
    :cond_7
    iget v2, v15, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_8

    iget v2, v15, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    mul-float v2, v2, v19

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Grain "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 746
    :cond_8
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b

    .line 747
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 748
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Saved Camera tweaks: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 749
    move/from16 v4, v21

    :goto_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_a

    .line 750
    if-lez v4, :cond_9

    const-string v5, ", "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 751
    :cond_9
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 749
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 753
    :cond_a
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 754
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontBody:Landroid/graphics/Typeface;

    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    move-object v1, v2

    const-string v2, "TextAppearance.SettingsLib.PreferenceSummary"

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 755
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 757
    const/16 v3, 0x8

    invoke-direct {v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 758
    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 761
    :cond_b
    invoke-interface/range {v16 .. v16}, Ljava/lang/Runnable;->run()V

    .line 763
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dialogTheme()I

    move-result v2

    invoke-direct {v1, v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    iget-object v2, v15, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    .line 764
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 765
    invoke-virtual {v1, v7}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;

    invoke-direct {v2, v0, v8, v15, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;[ZLcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)V

    .line 766
    const-string v3, "Save"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 777
    const-string v2, "Reset"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;

    invoke-direct {v2, v0, v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;[Z)V

    .line 778
    const-string v3, "Cancel"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 784
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 785
    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$12;

    invoke-direct {v2, v0, v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity$12;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;[Z)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 791
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 792
    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    .line 793
    if-eqz v2, :cond_c

    .line 794
    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v3, v3

    const v4, 0x3f70a3d7    # 0.94f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 795
    invoke-virtual {v2, v3, v10}, Landroid/view/Window;->setLayout(II)V

    .line 797
    :cond_c
    const/4 v2, -0x3

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v7

    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$13;

    move-object/from16 v1, p0

    move-object v2, v6

    move-object v4, v11

    move-object/from16 v6, v16

    move-object/from16 v3, v18

    move-object/from16 v5, v24

    invoke-direct/range {v0 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity$13;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;[F[Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;[I[Landroid/widget/TextView;Ljava/lang/Runnable;)V

    invoke-virtual {v7, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 808
    return-void

    nop

    :array_0
    .array-data 1
        0x1t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 405
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 406
    const/16 v0, 0x100b

    if-ne p1, v0, :cond_2

    const/4 p1, -0x1

    if-ne p2, p1, :cond_2

    if-nez p3, :cond_0

    goto :goto_0

    .line 407
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 408
    if-nez p1, :cond_1

    return-void

    .line 410
    :cond_1
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mAddButton:Landroid/view/View;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/view/View;->setEnabled(Z)V

    .line 411
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    const-string p3, "Adding look..."

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 412
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

    invoke-direct {p3, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/net/Uri;)V

    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 442
    return-void

    .line 406
    :cond_2
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 14

    .line 241
    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 242
    const/4 v7, 0x1

    invoke-virtual {p0, v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->requestWindowFeature(I)Z

    .line 243
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V

    .line 244
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 245
    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->initThemeTokens()V

    .line 247
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 248
    const/4 v8, 0x0

    if-eqz v1, :cond_1

    .line 249
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceColor:I

    invoke-virtual {v1, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 250
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceColor:I

    invoke-virtual {v1, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 251
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v2, v2, 0x30

    const/16 v3, 0x20

    if-ne v2, v3, :cond_0

    move v2, v7

    goto :goto_0

    :cond_0
    move v2, v8

    .line 253
    :goto_0
    if-nez v2, :cond_1

    .line 254
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x2010

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 259
    :cond_1
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 260
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 261
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceColor:I

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 262
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->setFitsSystemWindows(Z)V

    .line 265
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 266
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 267
    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 268
    const/16 v1, 0x40

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 269
    const/16 v1, 0x14

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    const/16 v12, 0xc

    invoke-direct {p0, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-virtual {v10, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 271
    iget v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    .line 273
    const/16 v1, 0x28

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    new-instance v6, Lcom/google/android/patch/cameralooks/TomteLutActivity$2;

    invoke-direct {v6, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$2;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    .line 271
    const-string v1, "gs_arrow_back_vd_theme_24"

    const-string v2, "\u2190"

    const-string v3, "Back"

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildCircleIconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 281
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 282
    const-string v2, "Custom looks"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontHeadline:Landroid/graphics/Typeface;

    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    const-string v2, "TextAppearance.SettingsLib.TitleLarge.Emphasized"

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 284
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v2, v8, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 286
    invoke-direct {p0, v11}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 287
    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 289
    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildAddLookButton()Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mAddButton:Landroid/view/View;

    .line 290
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mAddButton:Landroid/view/View;

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 291
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 293
    new-instance v10, Landroid/widget/ScrollView;

    invoke-direct {v10, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 294
    invoke-virtual {v10, v7}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 295
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 296
    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 297
    invoke-direct {p0, v11}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v11}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x1c

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-virtual {v13, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 299
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    .line 300
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryColor:I

    const-string v2, "TextAppearance.SettingsLib.BodyMedium"

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 301
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    invoke-direct {p0, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 302
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 304
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    .line 305
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 306
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 308
    invoke-virtual {v10, v13}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 309
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    invoke-virtual {p0, v9}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->setContentView(Landroid/view/View;)V

    .line 313
    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->refreshUi()V

    .line 314
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 392
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 393
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 394
    return-void
.end method
