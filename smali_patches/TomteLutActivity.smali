.class public final Lcom/google/android/patch/cameralooks/TomteLutActivity;
.super Landroid/app/Activity;
.source "TomteLutActivity.java"


# static fields
.field private static final ACCENT_COLOR:I = -0x573806

.field private static final ACCENT_TEXT:I = -0xf9d191

.field private static final BG_COLOR:I = -0xeeece8

.field private static final CARD_COLOR:I = -0xe2dfda

.field private static final DANGER_COLOR:I = -0x4b55

.field private static final REQ_PICK_CUBE:I = 0x100b

.field private static final TEXT_PRIMARY:I = -0x1c1d1a

.field private static final TEXT_SECONDARY:I = -0x3b3930


# instance fields
.field private final mExecutor:Ljava/util/concurrent/ExecutorService;

.field private mImportButton:Landroid/widget/Button;

.field private mListContainer:Landroid/widget/LinearLayout;

.field private mStatusLabel:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetmExecutor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    iget-object p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmImportButton(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/widget/Button;
    .locals 0

    iget-object p0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mconfirmDelete(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->confirmDelete(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mloadThumbnailAsync(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/ImageView;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->loadThumbnailAsync(Landroid/widget/ImageView;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenCubePicker(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->openCubePicker()V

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

.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 47
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private buildEntryCard(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Z)Landroid/view/View;
    .locals 16

    .line 264
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 265
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 266
    if-eqz p2, :cond_0

    const v4, -0xdad2c3

    goto :goto_0

    :cond_0
    const v4, -0xe2dfda

    :goto_0
    const/16 v5, 0x10

    invoke-direct {v0, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v4, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 267
    const/16 v4, 0xe

    invoke-direct {v0, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    .line 268
    invoke-virtual {v2, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 269
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 271
    const/16 v8, 0xc

    invoke-direct {v0, v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v9

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 272
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 275
    const/4 v9, 0x0

    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 276
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 278
    new-instance v10, Landroid/widget/ImageView;

    invoke-direct {v10, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 279
    sget-object v11, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 280
    iget v11, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->accentRgb:I

    const/16 v12, 0xa

    invoke-direct {v0, v12}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v11, v13}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 281
    invoke-virtual {v10, v3}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 282
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x36

    invoke-direct {v0, v13}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v13

    const/16 v14, 0x48

    invoke-direct {v0, v14}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v14

    invoke-direct {v11, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 283
    invoke-direct {v0, v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v8

    iput v8, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 284
    invoke-virtual {v4, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 285
    invoke-direct {v0, v10, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->loadThumbnailAsync(Landroid/widget/ImageView;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 287
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 288
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 289
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v3, v9, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 291
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 292
    iget-object v14, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    if-eqz p2, :cond_1

    const-string v15, "  (Active)"

    goto :goto_1

    :cond_1
    const-string v15, ""

    :goto_1
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 293
    if-eqz p2, :cond_2

    const v15, -0x573806

    goto :goto_2

    :cond_2
    const v15, -0x1c1d1a

    :goto_2
    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 294
    const/high16 v15, 0x41800000    # 16.0f

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTextSize(F)V

    .line 295
    sget-object v15, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 296
    new-instance v15, Lcom/google/android/patch/cameralooks/TomteLutActivity$5;

    invoke-direct {v15, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$5;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 302
    invoke-virtual {v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 304
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 305
    iget v15, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    iget v11, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    iget v14, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->size:I

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v15, "\u00d7"

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " 3D LUT \u00b7 Tap name to rename"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 307
    const v11, -0x3b3930

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 308
    const/high16 v12, 0x41400000    # 12.0f

    invoke-virtual {v13, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 309
    invoke-virtual {v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 310
    invoke-virtual {v4, v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 311
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 314
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 315
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 316
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 317
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 319
    const/16 v5, 0xa

    invoke-direct {v0, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v8

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 321
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 322
    iget v8, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    const/high16 v13, 0x42c80000    # 100.0f

    mul-float/2addr v8, v13

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Strength "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v14, "%"

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 323
    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 324
    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 325
    const/16 v8, 0x56

    invoke-direct {v0, v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 326
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 328
    new-instance v8, Landroid/widget/SeekBar;

    invoke-direct {v8, v0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 329
    const/16 v11, 0x64

    invoke-virtual {v8, v11}, Landroid/widget/SeekBar;->setMax(I)V

    .line 330
    iget v11, v1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->intensity:F

    mul-float/2addr v11, v13

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-virtual {v8, v11}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 331
    new-instance v11, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;

    invoke-direct {v11, v0, v5, v1, v10}, Lcom/google/android/patch/cameralooks/TomteLutActivity$6;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/widget/TextView;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Landroid/widget/ImageView;)V

    invoke-virtual {v8, v11}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 355
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v5, v9, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 356
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 359
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 360
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 361
    const v4, 0x800005

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 362
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 364
    const/16 v5, 0xa

    invoke-direct {v0, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 366
    const-string v5, "Rename"

    const v6, -0xd4d1ca

    const v8, -0x1c1d1a

    invoke-direct {v0, v5, v6, v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makePillButton(Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v5

    .line 367
    new-instance v6, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;

    invoke-direct {v6, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$7;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 373
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 375
    const v5, -0xc5dbda

    const/16 v6, -0x4b55

    const-string v8, "Delete"

    invoke-direct {v0, v8, v5, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makePillButton(Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v5

    .line 376
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 378
    const/16 v8, 0x8

    invoke-direct {v0, v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 379
    new-instance v9, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;

    invoke-direct {v9, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$8;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    invoke-virtual {v5, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 385
    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 387
    if-eqz p2, :cond_3

    const-string v5, "Active"

    goto :goto_3

    :cond_3
    const-string v5, "Use LUT"

    :goto_3
    const v6, -0xf9d191

    const v9, -0x573806

    invoke-direct {v0, v5, v9, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makePillButton(Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v5

    .line 388
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 390
    invoke-direct {v0, v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 391
    new-instance v7, Lcom/google/android/patch/cameralooks/TomteLutActivity$9;

    invoke-direct {v7, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$9;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 400
    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 402
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 403
    return-object v2
.end method

.method public static buildQuickPanelRow(Landroid/content/Context;)Landroid/view/View;
    .locals 8

    .line 62
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 63
    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 64
    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 65
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 66
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 67
    const/16 v6, 0x10

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 68
    invoke-virtual {v4, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 69
    const/high16 v2, 0x42500000    # 52.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 70
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 71
    const v3, -0xe0ddd7

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 72
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 73
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 74
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 76
    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 77
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 80
    const-string v2, "3D LUTs (.cube)"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 81
    const v2, -0x1c1d1a

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 82
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 83
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 84
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v5, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getIdsSnapshot()[I

    move-result-object v1

    array-length v1, v1

    .line 87
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 88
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

    .line 89
    const v1, -0xf9d191

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 90
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 91
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 92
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

    .line 93
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 94
    const v2, -0x573806

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 95
    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 96
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 97
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$1;

    invoke-direct {v0, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    return-object v4
.end method

.method private confirmDelete(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 4

    .line 443
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Delete \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\"?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 444
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$12;

    invoke-direct {v1, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$12;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V

    .line 445
    const-string p1, "Delete"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 453
    const-string v0, "Cancel"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 454
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 455
    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 479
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

.method public static launch(Landroid/content/Context;)V
    .locals 2

    .line 53
    if-nez p0, :cond_0

    return-void

    .line 54
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 55
    instance-of v1, p0, Landroid/app/Activity;

    if-nez v1, :cond_1

    .line 56
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 58
    :cond_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 59
    return-void
.end method

.method private loadThumbnailAsync(Landroid/widget/ImageView;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 2

    .line 407
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;

    invoke-direct {v1, p0, p2, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$10;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Landroid/widget/ImageView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 421
    return-void
.end method

.method private makePillButton(Ljava/lang/String;II)Landroid/widget/Button;
    .locals 2

    .line 458
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 459
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 460
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 461
    invoke-virtual {v0, p3}, Landroid/widget/Button;->setTextColor(I)V

    .line 462
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    .line 463
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 464
    const/16 p1, 0x14

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, p2, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 465
    const/16 p1, 0xe

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result p2

    const/4 p3, 0x6

    invoke-direct {p0, p3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, p3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result p3

    invoke-virtual {v0, p2, v1, p1, p3}, Landroid/widget/Button;->setPadding(IIII)V

    .line 466
    const/16 p1, 0x22

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setMinHeight(I)V

    .line 467
    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 468
    return-object v0
.end method

.method private makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 472
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 473
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 474
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 475
    return-object v0
.end method

.method private openCubePicker()V
    .locals 2

    .line 187
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 188
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 189
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 190
    const/16 v1, 0x100b

    invoke-virtual {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 191
    return-void
.end method

.method private promptRename(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;)V
    .locals 3

    .line 424
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 425
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 426
    iget-object v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 427
    iget-object v1, p1, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 428
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 429
    const-string v2, "Rename LUT"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 430
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;

    invoke-direct {v2, p0, p1, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$11;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Landroid/widget/EditText;)V

    .line 431
    const-string p1, "Save"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 438
    const-string v0, "Cancel"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 439
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 440
    return-void
.end method

.method private refreshUi()V
    .locals 5

    .line 236
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 237
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getEntriesSnapshot()Ljava/util/List;

    move-result-object v0

    .line 238
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getSelectedLookId()I

    move-result v1

    .line 240
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 241
    const-string v3, "No custom LUTs imported yet."

    goto :goto_0

    .line 243
    :cond_0
    nop

    .line 242
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " of 20 slots used \u00b7 Active in viewfinder, Looks previews & captured photos."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 240
    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 245
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 246
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 247
    const-string v1, "Tap + Import to select a .cube 3D LUT file (up to 65\u00d765\u00d765).\n\nImported LUTs appear in the Camera Looks carousel, Looks Previews gallery, live viewfinder preview, and captured photos."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 250
    const v1, -0x3b3930

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 251
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 252
    const/16 v1, 0x12

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x14

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 253
    const/16 v1, 0x10

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    const v2, -0xe2dfda

    invoke-direct {p0, v2, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makeRoundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 254
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 255
    return-void

    .line 258
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;

    .line 259
    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    iget v4, v2, Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;->id:I

    if-ne v4, v1, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_2
    invoke-direct {p0, v2, v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->buildEntryCard(Lcom/google/android/patch/cameralooks/TomteLutManager$LutEntry;Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 260
    goto :goto_1

    .line 261
    :cond_3
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 195
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 196
    const/16 v0, 0x100b

    if-ne p1, v0, :cond_2

    const/4 p1, -0x1

    if-ne p2, p1, :cond_2

    if-nez p3, :cond_0

    goto :goto_0

    .line 197
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 198
    if-nez p1, :cond_1

    return-void

    .line 200
    :cond_1
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 201
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    const-string p3, "Importing 3D LUT & rendering Looks previews..."

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 202
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;

    invoke-direct {p3, p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$4;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/net/Uri;)V

    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 233
    return-void

    .line 196
    :cond_2
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 9

    .line 110
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 111
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->requestWindowFeature(I)Z

    .line 112
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V

    .line 113
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    .line 115
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 116
    const v1, -0xeeece8

    if-eqz v0, :cond_0

    .line 117
    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 118
    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 121
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 122
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 123
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 124
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setFitsSystemWindows(Z)V

    .line 125
    const/16 v1, 0x10

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v2

    .line 128
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 129
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 130
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 131
    const/16 v1, 0xe

    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    const/16 v6, 0xa

    invoke-direct {p0, v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v6

    invoke-virtual {v3, v2, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 133
    const-string v5, "Back"

    const v6, -0xd7d4cd

    const v7, -0x1c1d1a

    invoke-direct {p0, v5, v6, v7}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makePillButton(Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v5

    .line 134
    new-instance v6, Lcom/google/android/patch/cameralooks/TomteLutActivity$2;

    invoke-direct {v6, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$2;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 142
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 143
    const-string v6, "3D LUTs (.cube)"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 144
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 145
    const/high16 v6, 0x41a00000    # 20.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 146
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 147
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v4, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 148
    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v1

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 149
    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    const v1, -0x573806

    const v5, -0xf9d191

    const-string v6, "+ Import"

    invoke-direct {p0, v6, v1, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->makePillButton(Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    .line 152
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    new-instance v5, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;

    invoke-direct {v5, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$3;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;)V

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mImportButton:Landroid/widget/Button;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 159
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 161
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    .line 162
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    const v3, -0x3b3930

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 163
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 164
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    invoke-virtual {v1, v2, v4, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 165
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mStatusLabel:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 167
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 168
    invoke-virtual {v1, p1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 169
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    .line 170
    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 171
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v3

    const/16 v5, 0x18

    invoke-direct {p0, v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->dp(I)I

    move-result v5

    invoke-virtual {p1, v2, v3, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 172
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 173
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {p1, v2, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    invoke-virtual {p0, v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->setContentView(Landroid/view/View;)V

    .line 177
    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->refreshUi()V

    .line 178
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 182
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 183
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity;->mExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 184
    return-void
.end method
