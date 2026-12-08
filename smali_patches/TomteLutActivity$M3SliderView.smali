.class final Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;
.super Landroid/view/View;
.source "TomteLutActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/patch/cameralooks/TomteLutActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "M3SliderView"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$OnValueChangeListener;
    }
.end annotation


# instance fields
.field private mDragging:Z

.field private final mEndInset:F

.field private final mGap:F

.field private final mHandleDragW:F

.field private final mHandleH:F

.field private final mHandleIdleW:F

.field private final mInnerR:F

.field private mListener:Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$OnValueChangeListener;

.field private final mMaxStep:I

.field private final mOuterR:F

.field private final mPaint:Landroid/graphics/Paint;

.field private mPressAnim:F

.field private mPressAnimator:Landroid/animation/ValueAnimator;

.field private final mRect:Landroid/graphics/RectF;

.field private final mShowAllStops:Z

.field private mStep:I

.field private final mStopR:F

.field private final mTextPaint:Landroid/graphics/Paint;

.field private final mTrackH:F

.field private final mTrackPath:Landroid/graphics/Path;

.field private mVisualFraction:F

.field final synthetic this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;


# direct methods
.method public static synthetic $r8$lambda$Nh4ibAE3f4YlYRaZLzhliJkbEro(Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->lambda$animatePress$0(Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method constructor <init>(Lcom/google/android/patch/cameralooks/TomteLutActivity;Landroid/content/Context;IZ)V
    .locals 2

    .line 1202
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    .line 1203
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1187
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPaint:Landroid/graphics/Paint;

    .line 1188
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mTextPaint:Landroid/graphics/Paint;

    .line 1189
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mTrackPath:Landroid/graphics/Path;

    .line 1190
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mRect:Landroid/graphics/RectF;

    .line 1204
    invoke-virtual {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->setHapticFeedbackEnabled(Z)V

    .line 1205
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 1206
    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    iput p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mMaxStep:I

    .line 1207
    iput-boolean p4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mShowAllStops:Z

    .line 1208
    const/high16 p3, 0x41800000    # 16.0f

    mul-float/2addr p3, v0

    iput p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mTrackH:F

    .line 1209
    const/high16 p3, 0x42300000    # 44.0f

    mul-float/2addr p3, v0

    iput p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mHandleH:F

    .line 1210
    const/high16 p3, 0x40800000    # 4.0f

    mul-float/2addr p3, v0

    iput p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mHandleIdleW:F

    .line 1211
    const/high16 p3, 0x40000000    # 2.0f

    mul-float/2addr p3, v0

    iput p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mHandleDragW:F

    .line 1212
    const/high16 p4, 0x40c00000    # 6.0f

    mul-float/2addr p4, v0

    iput p4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mGap:F

    .line 1213
    const/high16 p4, 0x41000000    # 8.0f

    mul-float/2addr v0, p4

    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mOuterR:F

    .line 1214
    iput p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mInnerR:F

    .line 1215
    iput p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mStopR:F

    .line 1216
    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mEndInset:F

    .line 1218
    iget-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mTextPaint:Landroid/graphics/Paint;

    .line 1219
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    .line 1218
    const/4 p4, 0x2

    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {p4, v0, p2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p2

    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1220
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mTextPaint:Landroid/graphics/Paint;

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmFontTitleMedium(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/graphics/Typeface;

    move-result-object p3

    if-eqz p3, :cond_0

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmFontTitleMedium(Lcom/google/android/patch/cameralooks/TomteLutActivity;)Landroid/graphics/Typeface;

    move-result-object p1

    goto :goto_0

    :cond_0
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1221
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mTextPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1222
    return-void
.end method

.method private animatePress(Z)V
    .locals 4

    .line 1243
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPressAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPressAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1244
    :cond_0
    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPressAnim:F

    if-eqz p1, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    const/4 v0, 0x1

    aput v1, v2, v0

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPressAnimator:Landroid/animation/ValueAnimator;

    .line 1245
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPressAnimator:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_2

    const-wide/16 v1, 0x6e

    goto :goto_1

    :cond_2
    const-wide/16 v1, 0xa0

    :goto_1
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1246
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPressAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1247
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPressAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1251
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPressAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 1252
    return-void
.end method

.method private drawTrackSegment(Landroid/graphics/Canvas;FFFFFFI)V
    .locals 2

    .line 1310
    sub-float v0, p4, p2

    const/high16 v1, 0x3fc00000    # 1.5f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    return-void

    .line 1311
    :cond_0
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mTrackPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 1312
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mRect:Landroid/graphics/RectF;

    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1313
    const/16 p2, 0x8

    new-array p2, p2, [F

    const/4 p3, 0x0

    aput p6, p2, p3

    const/4 p3, 0x1

    aput p6, p2, p3

    const/4 p3, 0x2

    aput p7, p2, p3

    const/4 p3, 0x3

    aput p7, p2, p3

    const/4 p3, 0x4

    aput p7, p2, p3

    const/4 p3, 0x5

    aput p7, p2, p3

    const/4 p3, 0x6

    aput p6, p2, p3

    const/4 p3, 0x7

    aput p6, p2, p3

    .line 1317
    iget-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mTrackPath:Landroid/graphics/Path;

    iget-object p4, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mRect:Landroid/graphics/RectF;

    sget-object p5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p3, p4, p2, p5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V

    .line 1318
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1319
    iget-object p2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mTrackPath:Landroid/graphics/Path;

    iget-object p3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1320
    return-void
.end method

.method private synthetic lambda$animatePress$0(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 1248
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPressAnim:F

    .line 1249
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->invalidate()V

    .line 1250
    return-void
.end method

.method private performStepHaptic(Z)V
    .locals 3

    .line 1255
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x4

    const/16 v2, 0x22

    if-lt v0, v2, :cond_1

    .line 1256
    if-eqz p1, :cond_0

    const/16 p1, 0x1a

    goto :goto_0

    :cond_0
    const/16 p1, 0x1b

    goto :goto_0

    .line 1257
    :cond_1
    move p1, v1

    .line 1258
    :goto_0
    invoke-virtual {p0, p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->performHapticFeedback(I)Z

    move-result p1

    if-nez p1, :cond_2

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v2, :cond_2

    .line 1259
    invoke-virtual {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->performHapticFeedback(I)Z

    .line 1261
    :cond_2
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    .line 1324
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 1325
    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->getWidth()I

    move-result v1

    int-to-float v9, v1

    .line 1326
    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float v11, v1, v10

    .line 1327
    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->getPaddingLeft()I

    move-result v1

    int-to-float v1, v1

    iget v2, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mEndInset:F

    add-float/2addr v2, v1

    .line 1328
    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->getPaddingRight()I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v9, v1

    iget v3, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mEndInset:F

    sub-float v12, v1, v3

    .line 1329
    const/high16 v1, 0x40800000    # 4.0f

    add-float/2addr v1, v2

    cmpg-float v1, v12, v1

    if-gtz v1, :cond_0

    return-void

    .line 1331
    :cond_0
    iget v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mTrackH:F

    mul-float/2addr v1, v10

    sub-float v3, v11, v1

    .line 1332
    iget v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mTrackH:F

    mul-float/2addr v1, v10

    add-float v5, v11, v1

    .line 1334
    iget v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mHandleIdleW:F

    iget v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mHandleDragW:F

    iget v6, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mHandleIdleW:F

    sub-float/2addr v4, v6

    iget v6, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPressAnim:F

    mul-float/2addr v4, v6

    add-float/2addr v1, v4

    .line 1335
    mul-float v13, v1, v10

    .line 1336
    sub-float v14, v12, v2

    iget v1, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mVisualFraction:F

    mul-float/2addr v1, v14

    add-float v15, v2, v1

    .line 1338
    sub-float v1, v15, v13

    iget v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mGap:F

    sub-float v4, v1, v4

    .line 1339
    add-float v6, v15, v13

    iget v7, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mGap:F

    add-float/2addr v7, v6

    .line 1341
    invoke-static {v4, v12}, Ljava/lang/Math;->min(FF)F

    move-result v4

    move v8, v6

    iget v6, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mOuterR:F

    move/from16 v16, v7

    iget v7, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mInnerR:F

    move/from16 v17, v10

    iget-object v10, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v10}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmPrimaryColor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)I

    move-result v10

    move/from16 v18, v12

    move/from16 v12, v16

    move/from16 v16, v9

    move v9, v8

    move v8, v10

    move v10, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->drawTrackSegment(Landroid/graphics/Canvas;FFFFFFI)V

    .line 1343
    move v1, v2

    invoke-static {v12, v1}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget v6, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mInnerR:F

    iget v7, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mOuterR:F

    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v4}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmSecondaryContainerColor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)I

    move-result v8

    move v12, v1

    move/from16 v4, v18

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->drawTrackSegment(Landroid/graphics/Canvas;FFFFFFI)V

    .line 1346
    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 1347
    const/high16 v3, 0x40c00000    # 6.0f

    mul-float/2addr v3, v2

    .line 1348
    nop

    .line 1349
    iget-boolean v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mShowAllStops:Z

    if-eqz v4, :cond_8

    .line 1350
    const/4 v6, 0x0

    :goto_0
    iget v7, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mMaxStep:I

    if-gt v6, v7, :cond_7

    .line 1351
    if-nez v6, :cond_1

    iget v7, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mOuterR:F

    add-float/2addr v7, v12

    goto :goto_1

    .line 1352
    :cond_1
    iget v7, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mMaxStep:I

    if-ne v6, v7, :cond_2

    iget v7, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mOuterR:F

    sub-float v7, v18, v7

    goto :goto_1

    .line 1353
    :cond_2
    int-to-float v7, v6

    iget v8, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mMaxStep:I

    int-to-float v8, v8

    div-float/2addr v7, v8

    mul-float/2addr v7, v14

    add-float/2addr v7, v12

    .line 1354
    :goto_1
    sub-float v8, v7, v15

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    iget v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mGap:F

    add-float/2addr v4, v13

    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mStopR:F

    add-float/2addr v4, v5

    cmpg-float v4, v8, v4

    if-gez v4, :cond_3

    goto :goto_5

    .line 1355
    :cond_3
    cmpg-float v4, v7, v15

    if-gez v4, :cond_4

    const/4 v4, 0x1

    goto :goto_2

    :cond_4
    const/4 v4, 0x0

    .line 1356
    :goto_2
    iget-object v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPaint:Landroid/graphics/Paint;

    iget-object v8, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    if-eqz v4, :cond_5

    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmOnPrimaryColor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)I

    move-result v8

    goto :goto_3

    :cond_5
    invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmOnSurfaceVariantColor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)I

    move-result v8

    :goto_3
    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1357
    iget-object v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPaint:Landroid/graphics/Paint;

    if-eqz v4, :cond_6

    const/16 v4, 0xd7

    goto :goto_4

    :cond_6
    const/16 v4, 0xaa

    :goto_4
    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1358
    iget v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mStopR:F

    iget-object v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v11, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1350
    :goto_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1360
    :cond_7
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPaint:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_6

    .line 1362
    :cond_8
    sub-float v12, v18, v3

    .line 1363
    iget v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mGap:F

    add-float v6, v9, v4

    iget v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mStopR:F

    add-float/2addr v6, v4

    cmpg-float v4, v6, v12

    if-gez v4, :cond_9

    .line 1364
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPaint:Landroid/graphics/Paint;

    iget-object v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v5}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmOnSurfaceVariantColor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1365
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPaint:Landroid/graphics/Paint;

    const/16 v5, 0xb4

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1366
    iget v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mStopR:F

    iget-object v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v11, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1367
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPaint:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1371
    :cond_9
    :goto_6
    iget v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mHandleH:F

    mul-float v4, v4, v17

    sub-float v4, v11, v4

    .line 1372
    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mHandleH:F

    mul-float v5, v5, v17

    add-float/2addr v11, v5

    .line 1373
    iget-object v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mRect:Landroid/graphics/RectF;

    invoke-virtual {v5, v10, v4, v9, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1374
    iget-object v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPaint:Landroid/graphics/Paint;

    iget-object v6, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmPrimaryColor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1375
    iget-object v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mRect:Landroid/graphics/RectF;

    iget-object v6, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v13, v13, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1377
    iget-boolean v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mDragging:Z

    if-nez v5, :cond_a

    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPressAnim:F

    const v6, 0x3ca3d70a    # 0.02f

    cmpl-float v5, v5, v6

    if-lez v5, :cond_c

    .line 1378
    :cond_a
    iget v5, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mVisualFraction:F

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "%"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1379
    const/high16 v6, 0x41400000    # 12.0f

    mul-float/2addr v6, v2

    .line 1380
    const/high16 v7, 0x41d00000    # 26.0f

    mul-float/2addr v7, v2

    .line 1381
    iget-object v8, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v8

    .line 1382
    const/high16 v9, 0x42200000    # 40.0f

    mul-float/2addr v2, v9

    const/high16 v9, 0x40000000    # 2.0f

    mul-float/2addr v6, v9

    add-float/2addr v8, v6

    invoke-static {v2, v8}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 1383
    sub-float/2addr v4, v3

    .line 1384
    sub-float v3, v4, v7

    .line 1385
    sub-float v9, v16, v2

    mul-float v10, v2, v17

    sub-float/2addr v15, v10

    invoke-static {v9, v15}, Ljava/lang/Math;->min(FF)F

    move-result v6

    const/4 v8, 0x0

    invoke-static {v8, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 1386
    iget-object v8, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mRect:Landroid/graphics/RectF;

    add-float/2addr v2, v6

    invoke-virtual {v8, v6, v3, v2, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1388
    iget-boolean v2, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mDragging:Z

    if-eqz v2, :cond_b

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_7

    :cond_b
    iget v2, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPressAnim:F

    :goto_7
    const/high16 v4, 0x437f0000    # 255.0f

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 1389
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPaint:Landroid/graphics/Paint;

    iget-object v6, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmInverseSurfaceColor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1390
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1391
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mRect:Landroid/graphics/RectF;

    mul-float v7, v7, v17

    iget-object v6, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v7, v7, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1392
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mPaint:Landroid/graphics/Paint;

    const/16 v6, 0xff

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1394
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mTextPaint:Landroid/graphics/Paint;

    iget-object v6, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$fgetmInverseOnSurfaceColor(Lcom/google/android/patch/cameralooks/TomteLutActivity;)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1395
    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1396
    iget-object v2, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    .line 1397
    add-float/2addr v3, v7

    iget v4, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v4, v2

    mul-float v4, v4, v17

    sub-float/2addr v3, v4

    .line 1398
    iget-object v2, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v4, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1399
    iget-object v0, v0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mTextPaint:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1401
    :cond_c
    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 1237
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 1238
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->this$0:Lcom/google/android/patch/cameralooks/TomteLutActivity;

    const/16 v1, 0x30

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->-$$Nest$mdp(Lcom/google/android/patch/cameralooks/TomteLutActivity;I)I

    move-result v0

    .line 1239
    invoke-static {v0, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->resolveSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->setMeasuredDimension(II)V

    .line 1240
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 1265
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->getPaddingLeft()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mEndInset:F

    add-float/2addr v0, v1

    .line 1266
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mEndInset:F

    sub-float/2addr v1, v2

    .line 1267
    sub-float/2addr v1, v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 1268
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    sub-float/2addr v3, v0

    div-float/2addr v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1269
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mMaxStep:I

    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mMaxStep:I

    int-to-float v2, v2

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1271
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v3, 0x1

    packed-switch v2, :pswitch_data_0

    .line 1305
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 1287
    :pswitch_0
    int-to-float p1, v0

    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mMaxStep:I

    int-to-float v2, v2

    div-float/2addr p1, v2

    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mVisualFraction:F

    .line 1288
    iget p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mStep:I

    if-eq v0, p1, :cond_2

    .line 1289
    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mStep:I

    .line 1290
    if-eqz v0, :cond_0

    iget p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mMaxStep:I

    if-ne v0, p1, :cond_1

    :cond_0
    move v1, v3

    :cond_1
    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->performStepHaptic(Z)V

    .line 1291
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mListener:Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$OnValueChangeListener;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mListener:Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$OnValueChangeListener;

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mStep:I

    invoke-interface {p1, v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$OnValueChangeListener;->onValueChanged(IZ)V

    .line 1293
    :cond_2
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->invalidate()V

    .line 1294
    return v3

    .line 1297
    :pswitch_1
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 1298
    :cond_3
    iput-boolean v1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mDragging:Z

    .line 1299
    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->animatePress(Z)V

    .line 1300
    iget p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mStep:I

    int-to-float p1, p1

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mMaxStep:I

    int-to-float v0, v0

    div-float/2addr p1, v0

    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mVisualFraction:F

    .line 1301
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mListener:Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$OnValueChangeListener;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mListener:Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$OnValueChangeListener;

    invoke-interface {p1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$OnValueChangeListener;->onStopTracking()V

    .line 1302
    :cond_4
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->invalidate()V

    .line 1303
    return v3

    .line 1273
    :pswitch_2
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 1274
    :cond_5
    iput-boolean v3, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mDragging:Z

    .line 1275
    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->animatePress(Z)V

    .line 1276
    int-to-float p1, v0

    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mMaxStep:I

    int-to-float v2, v2

    div-float/2addr p1, v2

    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mVisualFraction:F

    .line 1277
    iget p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mStep:I

    if-eq v0, p1, :cond_8

    .line 1278
    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mStep:I

    .line 1279
    if-eqz v0, :cond_6

    iget p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mMaxStep:I

    if-ne v0, p1, :cond_7

    :cond_6
    move v1, v3

    :cond_7
    invoke-direct {p0, v1}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->performStepHaptic(Z)V

    .line 1280
    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mListener:Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$OnValueChangeListener;

    if-eqz p1, :cond_9

    iget-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mListener:Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$OnValueChangeListener;

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mStep:I

    invoke-interface {p1, v0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$OnValueChangeListener;->onValueChanged(IZ)V

    goto :goto_0

    .line 1282
    :cond_8
    invoke-direct {p0, v3}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->performStepHaptic(Z)V

    .line 1284
    :cond_9
    :goto_0
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->invalidate()V

    .line 1285
    return v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method setOnValueChangeListener(Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$OnValueChangeListener;)V
    .locals 0

    .line 1225
    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mListener:Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView$OnValueChangeListener;

    .line 1226
    return-void
.end method

.method setStepProgress(I)V
    .locals 1

    .line 1229
    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mMaxStep:I

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1230
    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mStep:I

    .line 1231
    int-to-float p1, p1

    iget v0, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mMaxStep:I

    int-to-float v0, v0

    div-float/2addr p1, v0

    iput p1, p0, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->mVisualFraction:F

    .line 1232
    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity$M3SliderView;->invalidate()V

    .line 1233
    return-void
.end method
