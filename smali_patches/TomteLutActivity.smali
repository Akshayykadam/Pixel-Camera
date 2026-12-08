.class public final Lcom/google/android/patch/cameralooks/TomteLutActivity;
.super Landroid/app/Activity;
.source "TomteLutActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;,
        Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;,
        Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;
    }
.end annotation


# static fields
.field private static final REQ_PICK_CUBE:I = 0x100b


# instance fields
.field private mAddButton:Landroid/view/View;

.field private mCardColor:I

.field private mDraggingRow:Z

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

.field private mScrollView:Landroid/widget/ScrollView;

.field private mSecondaryContainerColor:I

.field private mSortPill:Landroid/widget/TextView;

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

.method static bridge synthetic -$$Nest$fgetmDraggingRow(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mDraggingRow:Z

    return p0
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

.method static bridge synthetic -$$Nest$fgetmListContainer(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    return-object p0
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

.method static bridge synthetic -$$Nest$fgetmScrollView(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/ScrollView;
    .locals 0

    iget-object p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mScrollView:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSecondaryContainerColor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)I
    .locals 0

    iget p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSecondaryContainerColor:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmDraggingRow(Lcom/google/android/patch/cameralooks/TomteLutActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mDraggingRow:Z

    return-void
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

.method static bridge synthetic -$$Nest$mpromptRename(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->promptRename(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshCardGroupRadii(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->refreshCardGroupRadii(Landroid/view/View;)V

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

.method static bridge synthetic -$$Nest$mshowSortDialog(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->showSortDialog()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 56
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private applyRowCardStyle(Landroid/view/View;ZZZ)V
    .locals 3

    .line 607
    const/16 v0, 0x18

    invoke-direct {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v0

    int-to-float v0, v0

    .line 608
    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    .line 609
    if-eqz p2, :cond_0

    move p2, v0

    goto :goto_0

    :cond_0
    move p2, v2

    .line 610
    :goto_0
    if-eqz p3, :cond_1

    goto :goto_1

    :cond_1
    move v0, v2

    .line 611
    :goto_1
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 612
    if-eqz p4, :cond_2

    iget p4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceHighColor:I

    goto :goto_2

    :cond_2
    iget p4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mCardColor:I

    :goto_2
    invoke-virtual {p3, p4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 613
    const/16 p4, 0x8

    new-array p4, p4, [F

    const/4 v2, 0x0

    aput p2, p4, v2

    const/4 v2, 0x1

    aput p2, p4, v2

    const/4 v2, 0x2

    aput p2, p4, v2

    const/4 v2, 0x3

    aput p2, p4, v2

    aput v0, p4, v1

    const/4 p2, 0x5

    aput v0, p4, p2

    const/4 p2, 0x6

    aput v0, p4, p2

    const/4 p2, 0x7

    aput v0, p4, p2

    invoke-virtual {p3, p4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 614
    invoke-virtual {p1, p3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 615
    return-void
.end method

.method private applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V
    .locals 3

    .line 236
    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "style"

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p2, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 237
    if-eqz p2, :cond_0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextAppearance(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 238
    :catchall_0
    move-exception p2

    :cond_0
    :goto_0
    nop

    .line 239
    const/4 p2, 0x2

    invoke-virtual {p1, p2, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 240
    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 241
    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 242
    return-void
.end method

.method private attachDragHandle(Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;Landroid/view/View;)V
    .locals 1

    .line 667
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    invoke-direct {v0, p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 892
    return-void
.end method

.method private buildAddLookButton()Landroid/view/View;
    .locals 5

    .line 344
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 345
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 346
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 347
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryContainerColor:I

    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 348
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

    .line 349
    const/16 v1, 0x28

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 350
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 351
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 353
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "gs_add_vd_theme_24"

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 354
    if-eqz v1, :cond_0

    .line 355
    invoke-virtual {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 356
    if-eqz v1, :cond_0

    .line 357
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 358
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 359
    iget v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnPrimaryContainerColor:I

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 360
    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 361
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x12

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 362
    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 363
    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 367
    :cond_0
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 368
    const-string v2, "Add look"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 369
    const/4 v2, 0x2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 370
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 371
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnPrimaryContainerColor:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 372
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 374
    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

    invoke-direct {v1, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 380
    return-object v0
.end method

.method private buildCircleIconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 3

    .line 400
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 401
    if-eqz p1, :cond_1

    .line 402
    new-instance p2, Landroid/widget/ImageButton;

    invoke-direct {p2, p0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 403
    invoke-virtual {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 404
    if-eqz p1, :cond_0

    .line 405
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 406
    invoke-virtual {p1, p4}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 407
    invoke-virtual {p2, p1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 409
    :cond_0
    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p2, p1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 410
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

    .line 411
    iget p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceHighColor:I

    div-int/lit8 p4, p5, 0x2

    invoke-direct {p0, p1, p4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 412
    invoke-virtual {p2, p3}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 413
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, p5, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 414
    invoke-virtual {p2, p6}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 415
    return-object p2

    .line 417
    :cond_1
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 418
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 419
    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 420
    const/high16 p2, 0x41800000    # 16.0f

    const/4 p4, 0x2

    invoke-virtual {p1, p4, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 421
    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 422
    iget p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceHighColor:I

    div-int/lit8 p4, p5, 0x2

    invoke-direct {p0, p2, p4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 423
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 424
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 425
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 426
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, p5, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 427
    invoke-virtual {p1, p6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 428
    return-object p1
.end method

.method private static buildEntrySummary(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)Ljava/lang/String;
    .locals 5

    .line 928
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 929
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 930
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

    .line 931
    :cond_0
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1

    const-string v1, "Warm glow"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 932
    :cond_1
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    const-string v1, "Soft fade"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 933
    :cond_2
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_3

    const-string v1, "Edge shading"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 934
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

    .line 935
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

    .line 936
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

    .line 937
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

    .line 938
    :goto_1
    if-eqz p0, :cond_6

    const-string p0, "Saved tweaks"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 939
    :cond_6
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_7

    const-string p0, "Tap to adjust look \u00b7 Ready in Camera"

    return-object p0

    .line 940
    :cond_7
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 941
    nop

    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v3, v1, :cond_9

    .line 942
    if-lez v3, :cond_8

    const-string v1, " \u00b7 "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 943
    :cond_8
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 941
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 945
    :cond_9
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static buildQuickPanelRow(Landroid/content/Context;)Landroid/view/View;
    .locals 10

    .line 91
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 92
    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 93
    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 94
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 95
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 96
    const/16 v6, 0x10

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 97
    invoke-virtual {v4, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 98
    const/high16 v2, 0x42500000    # 52.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 99
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 100
    const-string v3, "system_surface_container_dark"

    const v6, -0xe0ddd7

    invoke-static {p0, v3, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 101
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 102
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 103
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 105
    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 106
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 109
    const-string v2, "Custom looks"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    const-string v2, "system_on_surface_dark"

    const v6, -0x1c1d1a

    invoke-static {p0, v2, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 111
    const/4 v2, 0x2

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v1, v2, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 112
    const-string v7, "google_sans_text_medium"

    sget-object v8, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p0, v7, v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppFont(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object v7

    .line 113
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 114
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v8, v5, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getIdsSnapshot()[I

    move-result-object v1

    array-length v1, v1

    .line 117
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 118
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

    .line 119
    const-string v1, "system_on_primary_container_dark"

    const v5, -0xf9d191

    invoke-static {p0, v1, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 120
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v3, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 121
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 122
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

    .line 123
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 124
    const-string v2, "system_primary_container_dark"

    const v5, -0x573806

    invoke-static {p0, v2, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 125
    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 126
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 127
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 129
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$1;

    invoke-direct {v0, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 135
    return-object v4
.end method

.method private buildSettingsRow(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;ZZZ)Landroid/view/View;
    .locals 13

    .line 535
    move/from16 v1, p3

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 536
    iget v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 537
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 538
    const/16 v2, 0x10

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 539
    if-eqz p4, :cond_0

    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    goto :goto_0

    :cond_0
    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    :goto_0
    const/16 v4, 0xe

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v10

    invoke-virtual {v7, v3, v5, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 540
    invoke-direct {p0, v7, p2, v1, v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyRowCardStyle(Landroid/view/View;ZZZ)V

    .line 542
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v9, -0x2

    invoke-direct {v3, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 544
    const/4 v10, 0x2

    if-nez v1, :cond_1

    invoke-direct {p0, v10}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 545
    :cond_1
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 547
    const/16 v1, 0x2c

    if-eqz p4, :cond_2

    .line 548
    new-instance v3, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;

    invoke-direct {v3, p0, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/content/Context;)V

    .line 549
    iget-object v5, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Drag to reorder "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 550
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x22

    invoke-direct {p0, v11}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v11

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v12

    invoke-direct {v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 551
    const/4 v11, 0x4

    invoke-direct {p0, v11}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v11

    iput v11, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 552
    invoke-virtual {v7, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 553
    invoke-direct {p0, v3, v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->attachDragHandle(Lcom/google/android/patch/cameralooks/TomteLutActivity$DragHandleView;Landroid/view/View;)V

    .line 556
    :cond_2
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 557
    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 558
    iget v5, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I

    invoke-direct {p0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v5, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 559
    const/4 v11, 0x1

    invoke-virtual {v3, v11}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 560
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-direct {v4, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 561
    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 562
    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 563
    invoke-direct {p0, v3, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->loadThumbnailAsync(Landroid/widget/ImageView;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 565
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 566
    invoke-virtual {v12, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 567
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 568
    iget-object v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 569
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    const-string v2, "TextAppearance.SettingsLib.PreferenceTitle"

    const/high16 v3, 0x41800000    # 16.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 570
    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 572
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 573
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildEntrySummary(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 574
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontBody:Landroid/graphics/Typeface;

    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    const-string v2, "TextAppearance.SettingsLib.PreferenceSummary"

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 575
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 577
    invoke-direct {p0, v10}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 578
    invoke-virtual {v12, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 579
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v8, v9, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 581
    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 582
    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 583
    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;

    invoke-direct {v1, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 590
    iget-object v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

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

    .line 592
    const/16 v8, 0x28

    invoke-direct {p0, v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;

    invoke-direct {v1, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 590
    move-object v6, v1

    const-string v1, "gs_delete_vd_theme_24"

    const-string v2, "\u2715"

    invoke-direct/range {v0 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildCircleIconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 599
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 600
    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 601
    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 603
    return-object v7
.end method

.method private buildSubheaderPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 4

    .line 384
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 385
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 386
    const/4 p1, 0x2

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 387
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 388
    iget p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 389
    const/16 p1, 0xe

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x7

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 390
    iget p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSecondaryContainerColor:I

    const/16 v1, 0x12

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p1, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 391
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 392
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 393
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 394
    return-object v0
.end method

.method private confirmDelete(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 4

    .line 1477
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

    .line 1478
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1479
    const-string v1, "This look will be removed from Camera Looks."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$18;

    invoke-direct {v1, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$18;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 1480
    const-string p1, "Remove"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1488
    const-string v0, "Cancel"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1489
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1490
    return-void
.end method

.method private dialogTheme()I
    .locals 4

    .line 1494
    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "Theme.DeviceDefault.AlertDialog.SettingsLib.Expressive"

    const-string v2, "style"

    .line 1495
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 1494
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1496
    if-eqz v0, :cond_0

    return v0

    .line 1497
    :catchall_0
    move-exception v0

    :cond_0
    nop

    .line 1498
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

    .line 1500
    :goto_0
    if-eqz v0, :cond_2

    const v0, 0x10302d1

    goto :goto_1

    .line 1501
    :cond_2
    const v0, 0x10302d2

    .line 1500
    :goto_1
    return v0
.end method

.method private dp(I)I
    .locals 1

    .line 1512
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

    .line 166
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

    .line 168
    :goto_0
    nop

    .line 171
    if-eqz v0, :cond_1

    const-string v1, "system_surface_container_dark"

    goto :goto_1

    :cond_1
    const-string v1, "system_surface_container_light"

    .line 172
    :goto_1
    if-eqz v0, :cond_2

    const v2, -0xdee0da

    goto :goto_2

    :cond_2
    const v2, -0xc1209

    .line 168
    :goto_2
    const-string v3, "settingslib_materialColorSurfaceContainer"

    invoke-static {p0, v3, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceColor:I

    .line 173
    nop

    .line 176
    if-eqz v0, :cond_3

    const-string v1, "system_surface_bright_dark"

    goto :goto_3

    :cond_3
    const-string v1, "system_surface_bright_light"

    .line 177
    :goto_3
    const/4 v2, -0x1

    if-eqz v0, :cond_4

    const v3, -0xc4c7c2

    goto :goto_4

    :cond_4
    move v3, v2

    .line 173
    :goto_4
    const-string v4, "settingslib_materialColorSurfaceBright"

    invoke-static {p0, v4, v1, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mCardColor:I

    .line 178
    nop

    .line 181
    if-eqz v0, :cond_5

    const-string v1, "system_surface_container_highest_dark"

    goto :goto_5

    :cond_5
    const-string v1, "system_surface_container_highest_light"

    .line 182
    :goto_5
    const v3, -0x191f17

    if-eqz v0, :cond_6

    const v4, -0xc9cbc5

    goto :goto_6

    :cond_6
    move v4, v3

    .line 178
    :goto_6
    const-string v5, "settingslib_materialColorSurfaceContainerHighest"

    invoke-static {p0, v5, v1, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceHighColor:I

    .line 183
    nop

    .line 186
    if-eqz v0, :cond_7

    const-string v1, "system_primary_dark"

    goto :goto_7

    :cond_7
    const-string v1, "system_primary_light"

    .line 187
    :goto_7
    if-eqz v0, :cond_8

    const v4, -0x2f4301

    goto :goto_8

    :cond_8
    const v4, -0x98af5c

    .line 183
    :goto_8
    const-string v5, "settingslib_materialColorPrimary"

    invoke-static {p0, v5, v1, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryColor:I

    .line 188
    nop

    .line 191
    if-eqz v0, :cond_9

    const-string v1, "system_primary_container_dark"

    goto :goto_9

    :cond_9
    const-string v1, "system_primary_container_light"

    .line 192
    :goto_9
    const v4, -0x152201

    if-eqz v0, :cond_a

    const v5, -0xb0c875

    goto :goto_a

    :cond_a
    move v5, v4

    .line 188
    :goto_a
    const-string v6, "settingslib_materialColorPrimaryContainer"

    invoke-static {p0, v6, v1, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryContainerColor:I

    .line 193
    nop

    .line 196
    if-eqz v0, :cond_b

    const-string v1, "system_on_primary_container_dark"

    goto :goto_b

    :cond_b
    const-string v1, "system_on_primary_container_light"

    .line 197
    :goto_b
    if-eqz v0, :cond_c

    goto :goto_c

    :cond_c
    const v4, -0xdeffa3

    .line 193
    :goto_c
    const-string v5, "settingslib_materialColorOnPrimaryContainer"

    invoke-static {p0, v5, v1, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnPrimaryContainerColor:I

    .line 198
    nop

    .line 201
    if-eqz v0, :cond_d

    const-string v1, "system_on_surface_dark"

    goto :goto_d

    :cond_d
    const-string v1, "system_on_surface_light"

    .line 202
    :goto_d
    if-eqz v0, :cond_e

    move v4, v3

    goto :goto_e

    :cond_e
    const v4, -0xe2e4e0

    .line 198
    :goto_e
    const-string v5, "settingslib_materialColorOnSurface"

    invoke-static {p0, v5, v1, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    .line 203
    nop

    .line 206
    if-eqz v0, :cond_f

    const-string v1, "system_on_surface_variant_dark"

    goto :goto_f

    :cond_f
    const-string v1, "system_on_surface_variant_light"

    .line 207
    :goto_f
    if-eqz v0, :cond_10

    const v4, -0x353b30

    goto :goto_10

    :cond_10
    const v4, -0xb6bab1

    .line 203
    :goto_10
    const-string v5, "settingslib_materialColorOnSurfaceVariant"

    invoke-static {p0, v5, v1, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    .line 208
    nop

    .line 211
    if-eqz v0, :cond_11

    const-string v1, "system_on_primary_dark"

    goto :goto_11

    :cond_11
    const-string v1, "system_on_primary_light"

    .line 212
    :goto_11
    if-eqz v0, :cond_12

    const v2, -0xc7e18e

    .line 208
    :cond_12
    const-string v4, "settingslib_materialColorOnPrimary"

    invoke-static {p0, v4, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnPrimaryColor:I

    .line 213
    nop

    .line 216
    if-eqz v0, :cond_13

    const-string v1, "system_secondary_container_dark"

    goto :goto_12

    :cond_13
    const-string v1, "system_secondary_container_light"

    .line 217
    :goto_12
    if-eqz v0, :cond_14

    const v2, -0xb5bba8

    goto :goto_13

    :cond_14
    const v2, -0x172108

    .line 213
    :goto_13
    const-string v4, "settingslib_materialColorSecondaryContainer"

    invoke-static {p0, v4, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSecondaryContainerColor:I

    .line 218
    nop

    .line 221
    if-eqz v0, :cond_15

    const-string v1, "system_inverse_surface_dark"

    goto :goto_14

    :cond_15
    const-string v1, "system_inverse_surface_light"

    .line 222
    :goto_14
    const v2, -0xcdd0cb

    if-eqz v0, :cond_16

    goto :goto_15

    :cond_16
    move v3, v2

    .line 218
    :goto_15
    const-string v4, "settingslib_materialColorInverseSurface"

    invoke-static {p0, v4, v1, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mInverseSurfaceColor:I

    .line 223
    nop

    .line 226
    if-eqz v0, :cond_17

    const-string v1, "system_inverse_on_surface_dark"

    goto :goto_16

    :cond_17
    const-string v1, "system_inverse_on_surface_light"

    .line 227
    :goto_16
    if-eqz v0, :cond_18

    goto :goto_17

    :cond_18
    const v2, -0xa1009

    .line 223
    :goto_17
    const-string v0, "settingslib_materialColorInverseOnSurface"

    invoke-static {p0, v0, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mInverseOnSurfaceColor:I

    .line 229
    const-string v0, "google_sans"

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppFont(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontHeadline:Landroid/graphics/Typeface;

    .line 230
    const-string v0, "google_sans_text_medium"

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppFont(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    .line 231
    const-string v0, "google_sans_text"

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveAppFont(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontBody:Landroid/graphics/Typeface;

    .line 232
    return-void
.end method

.method private synthetic lambda$loadThumbnailAsync$0(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 898
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/widget/ImageView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 899
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 901
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 903
    :goto_0
    return-void
.end method

.method private synthetic lambda$loadThumbnailAsync$1(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 896
    if-nez p2, :cond_0

    return-void

    .line 897
    :cond_0
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda3;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 904
    return-void
.end method

.method private synthetic lambda$runLookEdit$2(Ljava/lang/Runnable;)V
    .locals 0

    .line 916
    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 917
    :cond_0
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->refreshUi()V

    .line 918
    :cond_1
    return-void
.end method

.method private synthetic lambda$runLookEdit$3(Ljava/lang/String;Ljava/io/IOException;)V
    .locals 1

    .line 921
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->showErrorDialog(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 922
    :cond_0
    return-void
.end method

.method private synthetic lambda$runLookEdit$4(Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 0

    .line 914
    :try_start_0
    invoke-interface {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;->save()V

    .line 915
    new-instance p1, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda1;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 923
    goto :goto_0

    .line 919
    :catch_0
    move-exception p1

    .line 920
    new-instance p2, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0, p3, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda2;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/lang/String;Ljava/io/IOException;)V

    invoke-virtual {p0, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 924
    :goto_0
    return-void
.end method

.method public static launch(Landroid/content/Context;)V
    .locals 2

    .line 82
    if-nez p0, :cond_0

    return-void

    .line 83
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 84
    instance-of v1, p0, Landroid/app/Activity;

    if-nez v1, :cond_1

    .line 85
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 87
    :cond_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 88
    return-void
.end method

.method private loadThumbnailAsync(Landroid/widget/ImageView;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 1

    .line 895
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/ImageView;)V

    invoke-static {p0, p2, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->requestSampleThumbnail(Landroid/content/Context;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Ljava/util/function/Consumer;)V

    .line 905
    return-void
.end method

.method private makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 1505
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1506
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1507
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1508
    return-object v0
.end method

.method private openLookPicker()V
    .locals 2

    .line 438
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 439
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 440
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 441
    const/16 v1, 0x100b

    invoke-virtual {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 442
    return-void
.end method

.method private promptRename(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Ljava/lang/Runnable;)V
    .locals 5

    .line 1436
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1437
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1438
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

    .line 1440
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1441
    const/16 v2, 0x2001

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 1442
    iget-object v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1443
    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1444
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontBody:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1445
    const/4 v2, 0x2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 1446
    iget-object v2, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/widget/EditText;->setSelection(II)V

    .line 1447
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1449
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dialogTheme()I

    move-result v3

    invoke-direct {v2, p0, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 1450
    const-string v3, "Rename look"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 1451
    const-string v3, "This name is shown in Camera Looks."

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 1452
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$17;

    invoke-direct {v2, p0, v1, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$17;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/EditText;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Ljava/lang/Runnable;)V

    .line 1453
    const-string p1, "Save"

    invoke-virtual {v0, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1472
    const-string p2, "Cancel"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1473
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1474
    return-void
.end method

.method private refreshCardGroupRadii(Landroid/view/View;)V
    .locals 7

    .line 618
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    .line 619
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_5

    .line 620
    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 621
    const/4 v4, 0x1

    if-nez v2, :cond_0

    move v5, v4

    goto :goto_1

    :cond_0
    move v5, v1

    .line 622
    :goto_1
    add-int/lit8 v6, v0, -0x1

    if-ne v2, v6, :cond_1

    move v6, v4

    goto :goto_2

    :cond_1
    move v6, v1

    .line 623
    :goto_2
    if-ne v3, p1, :cond_2

    goto :goto_3

    :cond_2
    move v4, v1

    :goto_3
    invoke-direct {p0, v3, v5, v6, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyRowCardStyle(Landroid/view/View;ZZZ)V

    .line 624
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 625
    if-eqz v6, :cond_3

    move v5, v1

    goto :goto_4

    :cond_3
    const/4 v5, 0x2

    invoke-direct {p0, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    .line 626
    :goto_4
    if-eqz v4, :cond_4

    iget v6, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    if-eq v6, v5, :cond_4

    .line 627
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 628
    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 619
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 631
    :cond_5
    return-void
.end method

.method private refreshUi()V
    .locals 11

    .line 494
    iget-boolean v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mDraggingRow:Z

    if-eqz v1, :cond_0

    return-void

    .line 495
    :cond_0
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 496
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getEntriesSnapshot()Ljava/util/List;

    move-result-object v1

    .line 498
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 499
    const-string v3, "Saved looks"

    goto :goto_0

    .line 500
    :cond_1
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

    .line 498
    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 501
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSortPill:Landroid/widget/TextView;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v6, 0x2

    const/4 v4, 0x0

    if-lt v3, v6, :cond_2

    move v3, v4

    goto :goto_1

    :cond_2
    const/16 v3, 0x8

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 503
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    .line 504
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 505
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 506
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mCardColor:I

    const/16 v2, 0x18

    invoke-direct {p0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 507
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

    invoke-virtual {v7, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 509
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 510
    const-string v2, "No custom looks added yet"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 511
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    const-string v2, "TextAppearance.SettingsLib.PreferenceTitle"

    const/high16 v3, 0x41800000    # 16.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 512
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 514
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 515
    const-string v2, "Tap Add look above to add a color preset. Added looks appear when you scroll Camera Looks without changing your active look."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 516
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontBody:Landroid/graphics/Typeface;

    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    const-string v2, "TextAppearance.SettingsLib.PreferenceSummary"

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 517
    invoke-direct {p0, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 518
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 520
    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 521
    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 523
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 524
    return-void

    .line 527
    :cond_3
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    .line 528
    if-lt v2, v6, :cond_4

    move v5, v3

    goto :goto_2

    :cond_4
    move v5, v4

    .line 529
    :goto_2
    move v6, v4

    :goto_3
    if-ge v6, v2, :cond_7

    .line 530
    iget-object v7, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    if-nez v6, :cond_5

    move v9, v3

    goto :goto_4

    :cond_5
    move v9, v4

    :goto_4
    add-int/lit8 v10, v2, -0x1

    if-ne v6, v10, :cond_6

    move v10, v3

    goto :goto_5

    :cond_6
    move v10, v4

    :goto_5
    invoke-direct {p0, v8, v9, v10, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildSettingsRow(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;ZZZ)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 529
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 532
    :cond_7
    return-void
.end method

.method private static resolveAppColor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I
    .locals 3

    .line 151
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "color"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 152
    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 153
    :catchall_0
    move-exception p1

    :cond_0
    nop

    .line 154
    invoke-static {p0, p2, p3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private static resolveAppFont(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
    .locals 3

    .line 140
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "font"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 141
    if-eqz p1, :cond_0

    .line 142
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getFont(I)Landroid/graphics/Typeface;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 143
    if-eqz p0, :cond_0

    return-object p0

    .line 145
    :catchall_0
    move-exception p0

    :cond_0
    nop

    .line 146
    return-object p2
.end method

.method private static resolveSysColor(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 3

    .line 159
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "color"

    const-string v2, "android"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 160
    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 161
    :catchall_0
    move-exception p0

    :cond_0
    nop

    .line 162
    return p2
.end method

.method private runLookEdit(Ljava/lang/String;Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;)V
    .locals 2

    .line 912
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p2, p3, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$$ExternalSyntheticLambda4;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutActivity$LookEdit;Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 925
    return-void
.end method

.method private showErrorDialog(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    .line 486
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dialogTheme()I

    move-result v1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 487
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 488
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

    .line 489
    const-string p2, "OK"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 490
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 491
    return-void
.end method

.method private showPresetPolishDialog(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 25

    .line 949
    move-object/from16 v0, p0

    move-object/from16 v5, p1

    new-instance v7, Landroid/widget/ScrollView;

    invoke-direct {v7, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 950
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/ScrollView;->setClipChildren(Z)V

    .line 951
    invoke-virtual {v7, v8}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 952
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 953
    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 954
    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 955
    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 956
    const/16 v11, 0x14

    invoke-direct {v0, v11}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    const/16 v12, 0xc

    invoke-direct {v0, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v11}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    const/16 v13, 0x8

    invoke-direct {v0, v13}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-virtual {v9, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 957
    invoke-virtual {v7, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 959
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 960
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 961
    iget v1, v5, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I

    const/16 v14, 0x12

    invoke-direct {v0, v14}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 962
    invoke-virtual {v6, v10}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 963
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 964
    const/16 v2, 0xdc

    invoke-direct {v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    const/4 v15, -0x1

    invoke-direct {v1, v15, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 965
    const/16 v2, 0x10

    invoke-direct {v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 966
    invoke-virtual {v9, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 968
    iget v1, v5, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    iget v3, v5, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->halation:F

    iget v4, v5, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->fade:F

    iget v2, v5, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vignette:F

    const/4 v12, 0x4

    move/from16 v17, v3

    new-array v3, v12, [F

    aput v1, v3, v8

    aput v17, v3, v10

    const/4 v1, 0x2

    aput v4, v3, v1

    const/4 v4, 0x3

    aput v2, v3, v4

    .line 971
    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v2, v8}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 972
    new-array v4, v10, [Z

    aput-boolean v8, v4, v8

    .line 974
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$9;

    const/16 v14, 0x10

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity$9;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Ljava/util/concurrent/atomic/AtomicInteger;[F[ZLcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Landroid/widget/ImageView;)V

    .line 996
    move-object/from16 v16, v0

    move-object v0, v1

    move-object v6, v3

    new-array v1, v12, [Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;

    .line 997
    new-array v2, v12, [Landroid/widget/TextView;

    .line 998
    const-string v3, "Soft fade"

    const-string v5, "Edge shading"

    const-string v10, "Strength"

    const-string v13, "Warm glow"

    filled-new-array {v10, v13, v3, v5}, [Ljava/lang/String;

    move-result-object v10

    .line 1001
    const-string v3, "Gently softens dark shadows like film"

    const-string v5, "Lightly darkens corners to frame your shot"

    const-string v13, "How strong this color style looks"

    const-string v15, "Soft golden glow around bright lights"

    filled-new-array {v13, v15, v3, v5}, [Ljava/lang/String;

    move-result-object v13

    .line 1007
    const/16 v3, 0xa

    filled-new-array {v3, v11, v11, v11}, [I

    move-result-object v11

    .line 1008
    new-array v15, v12, [Z

    fill-array-data v15, :array_0

    .line 1010
    move v3, v8

    :goto_0
    const-string v14, "%"

    const/high16 v19, 0x42c80000    # 100.0f

    if-ge v3, v12, :cond_1

    .line 1011
    nop

    .line 1012
    aget v12, v11, v3

    .line 1013
    move/from16 v20, v3

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1014
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1015
    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1016
    move-object v5, v1

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1017
    aget-object v8, v10, v20

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1018
    move-object v8, v4

    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    move-object/from16 v22, v5

    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    move-object/from16 v23, v2

    const-string v2, "TextAppearance.SettingsLib.PreferenceTitle"

    move-object/from16 v24, v3

    const/high16 v3, 0x41700000    # 15.0f

    move-object/from16 v21, v6

    move-object/from16 v6, v24

    move-object/from16 v24, v10

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 1019
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, 0x0

    invoke-direct {v2, v4, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1021
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1022
    aget v2, v21, v20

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

    .line 1023
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryColor:I

    const-string v2, "TextAppearance.SettingsLib.PreferenceSummary"

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 1024
    move-object v10, v1

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1025
    aput-object v10, v23, v20

    .line 1027
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1029
    if-nez v20, :cond_0

    const/4 v3, 0x0

    goto :goto_1

    :cond_0
    const/16 v2, 0x8

    invoke-direct {v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    :goto_1
    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1030
    invoke-virtual {v9, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1032
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1033
    aget-object v2, v13, v20

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1034
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontBody:Landroid/graphics/Typeface;

    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    const-string v2, "TextAppearance.SettingsLib.PreferenceSummary"

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 1035
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1037
    const/4 v14, 0x1

    invoke-direct {v0, v14}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1038
    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1040
    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;

    aget-boolean v2, v15, v20

    invoke-direct {v1, v0, v0, v12, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/content/Context;IZ)V

    .line 1041
    aget v2, v21, v20

    int-to-float v3, v12

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v12, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v4, 0x0

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->setStepProgress(I)V

    .line 1042
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;

    move-object v5, v10

    move v4, v12

    move-object/from16 v6, v16

    move/from16 v3, v20

    move-object/from16 v2, v21

    move-object/from16 v12, p1

    move-object v10, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;[FIILandroid/widget/TextView;Ljava/lang/Runnable;)V

    move-object/from16 v16, v1

    move-object v1, v0

    move-object/from16 v0, v16

    move-object/from16 v16, v6

    move-object v6, v2

    invoke-virtual {v10, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->setOnValueChangeListener(Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$OnValueChangeListener;)V

    .line 1055
    aput-object v10, v22, v20

    .line 1056
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1058
    invoke-virtual {v9, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1010
    add-int/lit8 v3, v20, 0x1

    move-object v4, v8

    move-object/from16 v1, v22

    move-object/from16 v2, v23

    move-object/from16 v10, v24

    const/4 v8, 0x0

    const/4 v12, 0x4

    const/16 v14, 0x10

    goto/16 :goto_0

    .line 1061
    :cond_1
    move-object/from16 v12, p1

    move-object/from16 v22, v1

    move-object/from16 v23, v2

    move-object v8, v4

    const/high16 v10, 0x3f800000    # 1.0f

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1062
    iget v2, v12, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3c23d70a    # 0.01f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_2

    iget v2, v12, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->contrast:F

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

    .line 1063
    :cond_2
    iget v2, v12, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v3

    if-lez v2, :cond_3

    iget v2, v12, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->shadows:F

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

    .line 1064
    :cond_3
    iget v2, v12, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v3

    if-lez v2, :cond_4

    iget v2, v12, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->highlights:F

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

    .line 1065
    :cond_4
    iget v2, v12, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v3

    if-lez v2, :cond_5

    iget v2, v12, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->vibrance:F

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

    .line 1066
    :cond_5
    iget v2, v12, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v3

    if-lez v2, :cond_6

    iget v2, v12, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->warmth:F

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

    .line 1067
    :cond_6
    iget v2, v12, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v3

    if-lez v2, :cond_7

    iget v2, v12, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->tint:F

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

    .line 1068
    :cond_7
    iget v2, v12, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_8

    iget v2, v12, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->grain:F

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

    .line 1069
    :cond_8
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b

    .line 1070
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1071
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Saved Camera tweaks: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1072
    const/4 v4, 0x0

    :goto_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_a

    .line 1073
    if-lez v4, :cond_9

    const-string v5, ", "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1074
    :cond_9
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1072
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 1076
    :cond_a
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1077
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontBody:Landroid/graphics/Typeface;

    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    move-object v1, v2

    const-string v2, "TextAppearance.SettingsLib.PreferenceSummary"

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 1078
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1080
    const/16 v3, 0x8

    invoke-direct {v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1081
    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1084
    :cond_b
    invoke-interface/range {v16 .. v16}, Ljava/lang/Runnable;->run()V

    .line 1086
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1087
    const/4 v4, 0x0

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1088
    const/16 v14, 0x10

    invoke-virtual {v9, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1089
    const/16 v1, 0x18

    invoke-direct {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    const/16 v2, 0x12

    invoke-direct {v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v14}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x4

    invoke-direct {v0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-virtual {v9, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1091
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1092
    iget-object v2, v12, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1093
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1094
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1095
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontHeadline:Landroid/graphics/Typeface;

    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    const-string v2, "TextAppearance.SettingsLib.HeadlineSmall"

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 1096
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, 0x0

    invoke-direct {v2, v4, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1099
    iget-object v2, v12, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Rename "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceVariantColor:I

    .line 1101
    const/16 v10, 0x28

    invoke-direct {v0, v10}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    move-object v2, v6

    new-instance v6, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;

    invoke-direct {v6, v0, v12, v8, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[ZLandroid/widget/TextView;)V

    .line 1099
    const-string v1, "gs_edit_fill1rond100_vd_theme_24"

    move-object/from16 v21, v2

    const-string v2, "\u270e"

    move-object/from16 v13, v21

    invoke-direct/range {v0 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildCircleIconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 1115
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v10}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v10}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1116
    const/16 v3, 0xc

    invoke-direct {v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1117
    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1119
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dialogTheme()I

    move-result v2

    invoke-direct {v1, v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 1120
    invoke-virtual {v1, v9}, Landroid/app/AlertDialog$Builder;->setCustomTitle(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1121
    invoke-virtual {v1, v7}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$13;

    invoke-direct {v2, v0, v8, v12, v13}, Lcom/google/android/patch/cameralooks/TomteLutActivity$13;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;[ZLcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;[F)V

    .line 1122
    const-string v3, "Save"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1133
    const-string v2, "Reset"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$12;

    invoke-direct {v2, v0, v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity$12;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;[Z)V

    .line 1134
    const-string v3, "Cancel"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1140
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 1141
    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$14;

    invoke-direct {v2, v0, v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity$14;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;[Z)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1147
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 1148
    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    .line 1149
    if-eqz v2, :cond_c

    .line 1150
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

    .line 1151
    const/4 v4, -0x2

    invoke-virtual {v2, v3, v4}, Landroid/view/Window;->setLayout(II)V

    .line 1153
    :cond_c
    const/4 v2, -0x3

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v7

    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;

    move-object/from16 v1, p0

    move-object v4, v11

    move-object v2, v13

    move-object/from16 v6, v16

    move-object/from16 v3, v22

    move-object/from16 v5, v23

    invoke-direct/range {v0 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity$15;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;[F[Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;[I[Landroid/widget/TextView;Ljava/lang/Runnable;)V

    invoke-virtual {v7, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1164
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

.method private showSortDialog()V
    .locals 6

    .line 1405
    const-string v0, "Oldest added"

    const-string v1, "Edited looks first"

    const-string v2, "Name (A to Z)"

    const-string v3, "Name (Z to A)"

    const-string v4, "Newest added"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 1412
    const/4 v1, 0x3

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x2

    filled-new-array {v3, v4, v5, v1, v2}, [I

    move-result-object v1

    .line 1419
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dialogTheme()I

    move-result v3

    invoke-direct {v2, p0, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 1420
    const-string v3, "Sort custom looks"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/google/android/patch/cameralooks/TomteLutActivity$16;

    invoke-direct {v3, p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$16;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;[I)V

    .line 1421
    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1431
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1432
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1433
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 446
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 447
    const/16 v0, 0x100b

    if-ne p1, v0, :cond_2

    const/4 p1, -0x1

    if-ne p2, p1, :cond_2

    if-nez p3, :cond_0

    goto :goto_0

    .line 448
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 449
    if-nez p1, :cond_1

    return-void

    .line 451
    :cond_1
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mAddButton:Landroid/view/View;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/view/View;->setEnabled(Z)V

    .line 452
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    const-string p3, "Adding look..."

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 453
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Lcom/google/android/patch/cameralooks/TomteLutActivity$5;

    invoke-direct {p3, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$5;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/net/Uri;)V

    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 483
    return-void

    .line 447
    :cond_2
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 16

    .line 246
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 247
    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->requestWindowFeature(I)Z

    .line 248
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V

    .line 249
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 250
    invoke-direct {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->initThemeTokens()V

    .line 252
    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 253
    const/4 v8, 0x0

    if-eqz v1, :cond_1

    .line 254
    iget v2, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceColor:I

    invoke-virtual {v1, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 255
    iget v2, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceColor:I

    invoke-virtual {v1, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 256
    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getResources()Landroid/content/res/Resources;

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

    .line 258
    :goto_0
    if-nez v2, :cond_1

    .line 259
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x2010

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 264
    :cond_1
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 265
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 266
    iget v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSurfaceColor:I

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 267
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->setFitsSystemWindows(Z)V

    .line 270
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 271
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 272
    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 273
    const/16 v1, 0x40

    invoke-direct {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 274
    const/16 v1, 0x14

    invoke-direct {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    const/16 v12, 0xc

    invoke-direct {v0, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-direct {v0, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-virtual {v10, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 276
    iget v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    .line 278
    const/16 v1, 0x28

    invoke-direct {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    new-instance v6, Lcom/google/android/patch/cameralooks/TomteLutActivity$2;

    invoke-direct {v6, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$2;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    .line 276
    const-string v1, "gs_arrow_back_vd_theme_24"

    const-string v2, "\u2190"

    const-string v3, "Back"

    invoke-direct/range {v0 .. v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildCircleIconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 286
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 287
    const-string v2, "Custom looks"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 288
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontHeadline:Landroid/graphics/Typeface;

    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mOnSurfaceColor:I

    const-string v2, "TextAppearance.SettingsLib.TitleLarge.Emphasized"

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 289
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v2, v8, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 291
    invoke-direct {v0, v11}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 292
    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 294
    invoke-direct {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildAddLookButton()Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mAddButton:Landroid/view/View;

    .line 295
    iget-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mAddButton:Landroid/view/View;

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 296
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 298
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mScrollView:Landroid/widget/ScrollView;

    .line 299
    iget-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v1, v7}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 300
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 301
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 302
    invoke-direct {v0, v11}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    const/16 v14, 0x8

    invoke-direct {v0, v14}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v11}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x1c

    invoke-direct {v0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-virtual {v10, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 303
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 304
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 306
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 307
    invoke-virtual {v15, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 308
    invoke-virtual {v15, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 309
    invoke-direct {v0, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x4

    invoke-direct {v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-virtual {v15, v1, v3, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 311
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    .line 312
    iget-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mFontTitleMedium:Landroid/graphics/Typeface;

    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mPrimaryColor:I

    const-string v2, "TextAppearance.SettingsLib.BodyMedium"

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->applyTextStyle(Landroid/widget/TextView;Ljava/lang/String;FLandroid/graphics/Typeface;I)V

    .line 313
    iget-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 316
    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;

    invoke-direct {v1, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    const-string v2, "Sort"

    invoke-direct {v0, v2, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildSubheaderPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSortPill:Landroid/widget/TextView;

    .line 322
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 324
    invoke-direct {v0, v14}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 325
    iget-object v2, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mSortPill:Landroid/widget/TextView;

    invoke-virtual {v15, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 327
    invoke-virtual {v10, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 329
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    .line 330
    iget-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 331
    iget-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 332
    iget-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 333
    iget-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 335
    iget-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v1, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 336
    iget-object v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mScrollView:Landroid/widget/ScrollView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 339
    invoke-virtual {v0, v9}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->setContentView(Landroid/view/View;)V

    .line 340
    invoke-direct {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->refreshUi()V

    .line 341
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 433
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 434
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 435
    return-void
.end method
