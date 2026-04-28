.class public Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;
.super Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;
.source "SpecialDanmaku.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;,
        Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$Point;,
        Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;
    }
.end annotation


# instance fields
.field public alphaDuration:J

.field public beginAlpha:I

.field public beginX:F

.field public beginY:F

.field private currStateValues:[F

.field public deltaAlpha:I

.field public deltaX:F

.field public deltaY:F

.field public endAlpha:I

.field public endX:F

.field public endY:F

.field public isQuadraticEaseOut:Z

.field public linePaths:[Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;

.field private mCurrentHeight:I

.field private mCurrentWidth:I

.field private mScaleFactor:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;

.field private mScaleFactorChangedFlag:I

.field public pivotX:F

.field public pivotY:F

.field public rotateX:F

.field public rotateZ:F

.field public translationDuration:J

.field public translationStartDelay:J


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mCurrentWidth:I

    iput v0, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mCurrentHeight:I

    iput-boolean v0, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->isQuadraticEaseOut:Z

    const/4 v0, 0x4

    new-array v0, v0, [F

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->currStateValues:[F

    return-void
.end method

.method private static final getQuadEaseOutProgress(JJ)F
    .locals 0

    long-to-float p0, p0

    long-to-float p1, p2

    div-float/2addr p0, p1

    const/high16 p1, -0x40800000    # -1.0f

    mul-float p1, p1, p0

    const/high16 p2, 0x40000000    # 2.0f

    sub-float/2addr p0, p2

    mul-float p1, p1, p0

    return p1
.end method


# virtual methods
.method public getBottom()F
    .locals 2

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->currStateValues:[F

    const/4 v1, 0x3

    aget v0, v0, v1

    return v0
.end method

.method public getLeft()F
    .locals 2

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->currStateValues:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public getRectAtTime(Lmaster/flame/danmaku/danmaku/model/IDisplayer;J)[F
    .locals 17

    move-object/from16 v9, p0

    invoke-virtual/range {p0 .. p0}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->isMeasured()Z

    move-result v0

    const/4 v10, 0x0

    if-nez v0, :cond_0

    return-object v10

    :cond_0
    iget-object v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mScaleFactor:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;

    iget v1, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mScaleFactorChangedFlag:I

    iget v2, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mCurrentWidth:I

    iget v3, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mCurrentHeight:I

    invoke-virtual {v0, v1, v2, v3}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->isUpdated(III)Z

    move-result v0

    const/4 v11, 0x2

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-eqz v0, :cond_4

    iget-object v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mScaleFactor:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;

    iget v14, v0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->scaleX:F

    iget-object v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mScaleFactor:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;

    iget v15, v0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->scaleY:F

    iget v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->beginX:F

    mul-float v1, v0, v14

    iget v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->beginY:F

    mul-float v2, v0, v15

    iget v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->endX:F

    mul-float v3, v0, v14

    iget v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->endY:F

    mul-float v4, v0, v15

    iget-wide v5, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->translationDuration:J

    iget-wide v7, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->translationStartDelay:J

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v8}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->setTranslationData(FFFFJJ)V

    iget-object v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->linePaths:[Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;

    if-eqz v0, :cond_3

    array-length v1, v0

    if-lez v1, :cond_3

    array-length v0, v0

    add-int/lit8 v1, v0, 0x1

    new-array v2, v11, [I

    aput v11, v2, v13

    aput v1, v2, v12

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[F

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v0, :cond_2

    const/4 v0, 0x0

    :goto_1
    array-length v2, v1

    if-lt v0, v2, :cond_1

    invoke-virtual {v9, v1}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->setLinePathData([[F)V

    goto :goto_2

    :cond_1
    aget-object v2, v1, v0

    aget v3, v2, v12

    mul-float v3, v3, v14

    aput v3, v2, v12

    aget v3, v2, v13

    mul-float v3, v3, v15

    aput v3, v2, v13

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    iget-object v3, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->linePaths:[Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->getBeginPoint()[F

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v3, v2, 0x1

    iget-object v4, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->linePaths:[Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;

    aget-object v2, v4, v2

    invoke-virtual {v2}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->getEndPoint()[F

    move-result-object v2

    aput-object v2, v1, v3

    move v2, v3

    goto :goto_0

    :cond_3
    :goto_2
    iget-object v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mScaleFactor:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;

    iget v0, v0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->flag:I

    iput v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mScaleFactorChangedFlag:I

    iget-object v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mScaleFactor:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;

    iget v0, v0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->width:I

    iput v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mCurrentWidth:I

    iget-object v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mScaleFactor:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;

    iget v0, v0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->height:I

    iput v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mCurrentHeight:I

    :cond_4
    invoke-virtual/range {p0 .. p0}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->getActualTime()J

    move-result-wide v0

    sub-long v0, p2, v0

    iget-wide v2, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->alphaDuration:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_6

    iget v6, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->deltaAlpha:I

    if-eqz v6, :cond_6

    cmp-long v7, v0, v2

    if-ltz v7, :cond_5

    iget v2, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->endAlpha:I

    iput v2, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->alpha:I

    goto :goto_3

    :cond_5
    long-to-float v7, v0

    long-to-float v2, v2

    div-float/2addr v7, v2

    int-to-float v2, v6

    mul-float v2, v2, v7

    float-to-int v2, v2

    iget v3, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->beginAlpha:I

    add-int/2addr v3, v2

    iput v3, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->alpha:I

    :cond_6
    :goto_3
    iget v2, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->beginX:F

    iget v3, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->beginY:F

    iget-wide v6, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->translationStartDelay:J

    sub-long v6, v0, v6

    iget-wide v14, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->translationDuration:J

    cmp-long v8, v14, v4

    if-lez v8, :cond_d

    cmp-long v8, v6, v4

    if-ltz v8, :cond_d

    cmp-long v4, v6, v14

    if-gtz v4, :cond_d

    iget-object v4, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->linePaths:[Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;

    const/4 v5, 0x0

    if-eqz v4, :cond_a

    array-length v8, v4

    const/4 v14, 0x0

    :goto_4
    if-lt v14, v8, :cond_7

    goto :goto_5

    :cond_7
    aget-object v15, v4, v14

    iget-wide v10, v15, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->beginTime:J

    cmp-long v16, v6, v10

    if-ltz v16, :cond_9

    iget-wide v10, v15, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->endTime:J

    cmp-long v16, v6, v10

    if-gez v16, :cond_9

    move-object v10, v15

    :goto_5
    if-eqz v10, :cond_e

    iget v4, v10, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->delatX:F

    iget v6, v10, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->deltaY:F

    iget-wide v7, v10, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->beginTime:J

    sub-long/2addr v0, v7

    long-to-float v0, v0

    iget-wide v7, v10, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->duration:J

    long-to-float v1, v7

    div-float/2addr v0, v1

    iget-object v1, v10, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->pBegin:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$Point;

    iget v1, v1, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$Point;->x:F

    iget-object v7, v10, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->pBegin:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$Point;

    iget v7, v7, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$Point;->y:F

    cmpl-float v8, v4, v5

    if-eqz v8, :cond_8

    mul-float v4, v4, v0

    add-float/2addr v1, v4

    move v2, v1

    :cond_8
    cmpl-float v1, v6, v5

    if-eqz v1, :cond_e

    mul-float v6, v6, v0

    add-float v3, v7, v6

    goto :goto_7

    :cond_9
    iget-object v2, v15, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->pEnd:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$Point;

    iget v2, v2, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$Point;->x:F

    iget-object v3, v15, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->pEnd:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$Point;

    iget v3, v3, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$Point;->y:F

    add-int/lit8 v14, v14, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x2

    goto :goto_4

    :cond_a
    iget-boolean v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->isQuadraticEaseOut:Z

    if-eqz v0, :cond_b

    invoke-static {v6, v7, v14, v15}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->getQuadEaseOutProgress(JJ)F

    move-result v0

    goto :goto_6

    :cond_b
    long-to-float v0, v6

    long-to-float v1, v14

    div-float/2addr v0, v1

    :goto_6
    iget v1, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->deltaX:F

    cmpl-float v4, v1, v5

    if-eqz v4, :cond_c

    mul-float v1, v1, v0

    iget v2, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->beginX:F

    add-float/2addr v2, v1

    :cond_c
    iget v1, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->deltaY:F

    cmpl-float v4, v1, v5

    if-eqz v4, :cond_e

    mul-float v1, v1, v0

    iget v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->beginY:F

    add-float v3, v0, v1

    goto :goto_7

    :cond_d
    cmp-long v0, v6, v14

    if-lez v0, :cond_e

    iget v2, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->endX:F

    iget v3, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->endY:F

    :cond_e
    :goto_7
    iget-object v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->currStateValues:[F

    aput v2, v0, v12

    aput v3, v0, v13

    iget v1, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->paintWidth:F

    add-float/2addr v2, v1

    const/4 v1, 0x2

    aput v2, v0, v1

    iget-object v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->currStateValues:[F

    iget v1, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->paintHeight:F

    add-float/2addr v3, v1

    const/4 v1, 0x3

    aput v3, v0, v1

    invoke-virtual/range {p0 .. p0}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->isOutside()Z

    move-result v0

    xor-int/2addr v0, v13

    invoke-virtual {v9, v0}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->setVisibility(Z)V

    iget-object v0, v9, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->currStateValues:[F

    return-object v0
.end method

.method public getRight()F
    .locals 2

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->currStateValues:[F

    const/4 v1, 0x2

    aget v0, v0, v1

    return v0
.end method

.method public getTop()F
    .locals 2

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->currStateValues:[F

    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public getType()I
    .locals 1

    const/4 v0, 0x7

    return v0
.end method

.method public layout(Lmaster/flame/danmaku/danmaku/model/IDisplayer;FF)V
    .locals 0

    iget-object p2, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-wide p2, p2, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    invoke-virtual {p0, p1, p2, p3}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->getRectAtTime(Lmaster/flame/danmaku/danmaku/model/IDisplayer;J)[F

    return-void
.end method

.method public measure(Lmaster/flame/danmaku/danmaku/model/IDisplayer;Z)V
    .locals 0

    invoke-super {p0, p1, p2}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->measure(Lmaster/flame/danmaku/danmaku/model/IDisplayer;Z)V

    iget p2, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mCurrentWidth:I

    if-eqz p2, :cond_0

    iget p2, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mCurrentHeight:I

    if-nez p2, :cond_1

    :cond_0
    invoke-interface {p1}, Lmaster/flame/danmaku/danmaku/model/IDisplayer;->getWidth()I

    move-result p2

    iput p2, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mCurrentWidth:I

    invoke-interface {p1}, Lmaster/flame/danmaku/danmaku/model/IDisplayer;->getHeight()I

    move-result p1

    iput p1, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mCurrentHeight:I

    :cond_1
    return-void
.end method

.method public setAlphaData(IIJ)V
    .locals 0

    iput p1, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->beginAlpha:I

    iput p2, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->endAlpha:I

    sub-int/2addr p2, p1

    iput p2, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->deltaAlpha:I

    iput-wide p3, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->alphaDuration:J

    sget p2, Lmaster/flame/danmaku/danmaku/model/AlphaValue;->MAX:I

    if-eq p1, p2, :cond_0

    iput p1, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->alpha:I

    :cond_0
    return-void
.end method

.method public setLinePathData([[F)V
    .locals 10

    if-eqz p1, :cond_4

    array-length v0, p1

    const/4 v1, 0x0

    aget-object v2, p1, v1

    aget v3, v2, v1

    iput v3, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->beginX:F

    const/4 v3, 0x1

    aget v2, v2, v3

    iput v2, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->beginY:F

    sub-int/2addr v0, v3

    aget-object v0, p1, v0

    aget v2, v0, v1

    iput v2, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->endX:F

    aget v0, v0, v3

    iput v0, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->endY:F

    array-length v0, p1

    if-le v0, v3, :cond_4

    array-length v0, p1

    sub-int/2addr v0, v3

    new-array v0, v0, [Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->linePaths:[Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;

    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->linePaths:[Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;

    array-length v4, v2

    if-lt v0, v4, :cond_3

    array-length v4, v2

    const/4 p1, 0x0

    const/4 v0, 0x0

    :goto_1
    if-lt v0, v4, :cond_2

    iget-object v3, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->linePaths:[Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;

    array-length v5, v3

    const/4 v0, 0x0

    :goto_2
    if-lt v1, v5, :cond_0

    goto :goto_4

    :cond_0
    aget-object v2, v3, v1

    invoke-virtual {v2}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->getDistance()F

    move-result v4

    div-float/2addr v4, p1

    iget-wide v6, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->translationDuration:J

    long-to-float v6, v6

    mul-float v4, v4, v6

    float-to-long v6, v4

    iput-wide v6, v2, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->duration:J

    if-nez v0, :cond_1

    const-wide/16 v6, 0x0

    goto :goto_3

    :cond_1
    iget-wide v6, v0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->endTime:J

    :goto_3
    iput-wide v6, v2, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->beginTime:J

    iget-wide v6, v2, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->beginTime:J

    iget-wide v8, v2, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->duration:J

    add-long/2addr v6, v8

    iput-wide v6, v2, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->endTime:J

    add-int/lit8 v1, v1, 0x1

    move-object v0, v2

    goto :goto_2

    :cond_2
    aget-object v3, v2, v0

    invoke-virtual {v3}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->getDistance()F

    move-result v3

    add-float/2addr p1, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    new-instance v4, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;

    invoke-direct {v4, p0}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;-><init>(Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;)V

    aput-object v4, v2, v0

    iget-object v2, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->linePaths:[Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;

    aget-object v2, v2, v0

    new-instance v4, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$Point;

    aget-object v5, p1, v0

    aget v6, v5, v1

    aget v5, v5, v3

    invoke-direct {v4, p0, v6, v5}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$Point;-><init>(Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;FF)V

    new-instance v5, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$Point;

    add-int/lit8 v0, v0, 0x1

    aget-object v6, p1, v0

    aget v7, v6, v1

    aget v6, v6, v3

    invoke-direct {v5, p0, v7, v6}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$Point;-><init>(Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;FF)V

    invoke-virtual {v2, v4, v5}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$LinePath;->setPoints(Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$Point;Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$Point;)V

    goto :goto_0

    :cond_4
    :goto_4
    return-void
.end method

.method public setScaleFactor(Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;)V
    .locals 0

    iput-object p1, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mScaleFactor:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;

    iget p1, p1, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->flag:I

    iput p1, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->mScaleFactorChangedFlag:I

    return-void
.end method

.method public setTranslationData(FFFFJJ)V
    .locals 0

    iput p1, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->beginX:F

    iput p2, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->beginY:F

    iput p3, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->endX:F

    iput p4, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->endY:F

    sub-float/2addr p3, p1

    iput p3, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->deltaX:F

    sub-float/2addr p4, p2

    iput p4, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->deltaY:F

    iput-wide p5, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->translationDuration:J

    iput-wide p7, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->translationStartDelay:J

    return-void
.end method
