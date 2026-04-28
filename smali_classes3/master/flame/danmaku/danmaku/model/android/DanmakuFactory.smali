.class public Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;
.super Ljava/lang/Object;
.source "DanmakuFactory.java"


# static fields
.field public static final BILI_PLAYER_HEIGHT:F = 438.0f

.field public static final BILI_PLAYER_WIDTH:F = 682.0f

.field public static final COMMON_DANMAKU_DURATION:J = 0x4e20L

.field public static final DANMAKU_MEDIUM_TEXTSIZE:I = 0x19

.field public static final MAX_DANMAKU_DURATION_HIGH_DENSITY:J = 0x2710L

.field public static final MIN_DANMAKU_DURATION:J = 0xfa0L

.field public static final OLD_BILI_PLAYER_HEIGHT:F = 385.0f

.field public static final OLD_BILI_PLAYER_WIDTH:F = 539.0f


# instance fields
.field public CURRENT_DISP_HEIGHT:I

.field private CURRENT_DISP_SIZE_FACTOR:F

.field public CURRENT_DISP_WIDTH:I

.field public MAX_DANMAKU_DURATION:J

.field public MAX_Duration_Fix_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

.field public MAX_Duration_Scroll_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

.field public MAX_Duration_Special_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

.field public REAL_DANMAKU_DURATION:J

.field private mScaleFactor:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;

.field private sLastConfig:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

.field public sLastDisp:Lmaster/flame/danmaku/danmaku/model/IDisplayer;


# direct methods
.method protected constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->CURRENT_DISP_WIDTH:I

    iput v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->CURRENT_DISP_HEIGHT:I

    const/4 v0, 0x0

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->mScaleFactor:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->CURRENT_DISP_SIZE_FACTOR:F

    const-wide/16 v0, 0x4e20

    iput-wide v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->REAL_DANMAKU_DURATION:J

    const-wide/16 v0, 0xfa0

    iput-wide v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_DANMAKU_DURATION:J

    return-void
.end method

.method public static create()Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;
    .locals 1

    new-instance v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;

    invoke-direct {v0}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;-><init>()V

    return-object v0
.end method

.method public static fillLinePathData(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;[[FFF)V
    .locals 5

    invoke-virtual {p0}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->getType()I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :cond_2

    array-length v0, p1

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    aget-object v1, p1, v0

    array-length v1, v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_0
    array-length v2, p1

    if-lt v1, v2, :cond_1

    check-cast p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;

    invoke-virtual {p0, p1}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->setLinePathData([[F)V

    return-void

    :cond_1
    aget-object v2, p1, v1

    aget v3, v2, v0

    mul-float v3, v3, p2

    aput v3, v2, v0

    const/4 v3, 0x1

    aget v4, v2, v3

    mul-float v4, v4, p3

    aput v4, v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method private updateScaleFactor(IIFF)V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->mScaleFactor:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;

    if-nez v0, :cond_0

    new-instance v0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;

    invoke-direct {v0, p1, p2, p3, p4}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;-><init>(IIFF)V

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->mScaleFactor:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;

    :cond_0
    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->mScaleFactor:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;

    invoke-virtual {v0, p1, p2, p3, p4}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->update(IIFF)V

    return-void
.end method

.method private declared-synchronized updateSpecialDanmakusDate(IIFF)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->mScaleFactor:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2, p3, p4}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->update(IIFF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private updateSpecicalDanmakuDuration(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V
    .locals 5

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Special_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->duration:Lmaster/flame/danmaku/danmaku/model/Duration;

    if-eqz v0, :cond_1

    iget-object v0, p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->duration:Lmaster/flame/danmaku/danmaku/model/Duration;

    iget-wide v0, v0, Lmaster/flame/danmaku/danmaku/model/Duration;->value:J

    iget-object v2, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Special_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    iget-wide v2, v2, Lmaster/flame/danmaku/danmaku/model/Duration;->value:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    :cond_0
    iget-object p1, p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->duration:Lmaster/flame/danmaku/danmaku/model/Duration;

    iput-object p1, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Special_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    invoke-virtual {p0}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->updateMaxDanmakuDuration()V

    :cond_1
    return-void
.end method


# virtual methods
.method public createDanmaku(I)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->sLastConfig:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    invoke-virtual {p0, p1, v0}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->createDanmaku(ILmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    move-result-object p1

    return-object p1
.end method

.method public createDanmaku(IFFFF)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;
    .locals 5

    iget v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->CURRENT_DISP_WIDTH:I

    iget v1, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->CURRENT_DISP_HEIGHT:I

    invoke-virtual {p0, p2, p3, p4}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->updateViewportState(FFF)Z

    move-result p4

    iget-object v2, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Scroll_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    if-nez v2, :cond_0

    new-instance v2, Lmaster/flame/danmaku/danmaku/model/Duration;

    iget-wide v3, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->REAL_DANMAKU_DURATION:J

    invoke-direct {v2, v3, v4}, Lmaster/flame/danmaku/danmaku/model/Duration;-><init>(J)V

    iput-object v2, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Scroll_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    invoke-virtual {v2, p5}, Lmaster/flame/danmaku/danmaku/model/Duration;->setFactor(F)V

    goto :goto_0

    :cond_0
    if-eqz p4, :cond_1

    iget-wide v3, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->REAL_DANMAKU_DURATION:J

    invoke-virtual {v2, v3, v4}, Lmaster/flame/danmaku/danmaku/model/Duration;->setValue(J)V

    :cond_1
    :goto_0
    iget-object p5, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Fix_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    if-nez p5, :cond_2

    new-instance p5, Lmaster/flame/danmaku/danmaku/model/Duration;

    const-wide/16 v2, 0x4e20

    invoke-direct {p5, v2, v3}, Lmaster/flame/danmaku/danmaku/model/Duration;-><init>(J)V

    iput-object p5, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Fix_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    :cond_2
    const/high16 p5, 0x3f800000    # 1.0f

    if-eqz p4, :cond_4

    const/4 p4, 0x0

    cmpl-float v2, p2, p4

    if-lez v2, :cond_4

    invoke-virtual {p0}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->updateMaxDanmakuDuration()V

    if-lez v0, :cond_3

    if-lez v1, :cond_3

    int-to-float p5, v0

    div-float p5, p2, p5

    int-to-float v0, v1

    div-float v0, p3, v0

    goto :goto_1

    :cond_3
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1
    float-to-int v1, p2

    float-to-int v2, p3

    invoke-direct {p0, v1, v2, p5, v0}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->updateScaleFactor(IIFF)V

    cmpl-float p4, p3, p4

    if-lez p4, :cond_5

    invoke-direct {p0, v1, v2, p5, v0}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->updateSpecialDanmakusDate(IIFF)V

    goto :goto_2

    :cond_4
    const/high16 v0, 0x3f800000    # 1.0f

    :cond_5
    :goto_2
    const/4 p4, 0x1

    if-eq p1, p4, :cond_a

    const/4 p4, 0x4

    if-eq p1, p4, :cond_9

    const/4 p4, 0x5

    if-eq p1, p4, :cond_8

    const/4 p4, 0x6

    if-eq p1, p4, :cond_7

    const/4 p4, 0x7

    if-eq p1, p4, :cond_6

    const/4 p1, 0x0

    goto :goto_3

    :cond_6
    new-instance p1, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;

    invoke-direct {p1}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;-><init>()V

    float-to-int p2, p2

    float-to-int p3, p3

    invoke-direct {p0, p2, p3, p5, v0}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->updateScaleFactor(IIFF)V

    move-object p2, p1

    check-cast p2, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;

    iget-object p2, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->mScaleFactor:Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;

    invoke-virtual {p1, p2}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->setScaleFactor(Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;)V

    goto :goto_3

    :cond_7
    new-instance p1, Lmaster/flame/danmaku/danmaku/model/L2RDanmaku;

    iget-object p2, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Scroll_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    invoke-direct {p1, p2}, Lmaster/flame/danmaku/danmaku/model/L2RDanmaku;-><init>(Lmaster/flame/danmaku/danmaku/model/Duration;)V

    goto :goto_3

    :cond_8
    new-instance p1, Lmaster/flame/danmaku/danmaku/model/FTDanmaku;

    iget-object p2, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Fix_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    invoke-direct {p1, p2}, Lmaster/flame/danmaku/danmaku/model/FTDanmaku;-><init>(Lmaster/flame/danmaku/danmaku/model/Duration;)V

    goto :goto_3

    :cond_9
    new-instance p1, Lmaster/flame/danmaku/danmaku/model/FBDanmaku;

    iget-object p2, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Fix_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    invoke-direct {p1, p2}, Lmaster/flame/danmaku/danmaku/model/FBDanmaku;-><init>(Lmaster/flame/danmaku/danmaku/model/Duration;)V

    goto :goto_3

    :cond_a
    new-instance p1, Lmaster/flame/danmaku/danmaku/model/R2LDanmaku;

    iget-object p2, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Scroll_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    invoke-direct {p1, p2}, Lmaster/flame/danmaku/danmaku/model/R2LDanmaku;-><init>(Lmaster/flame/danmaku/danmaku/model/Duration;)V

    :goto_3
    return-object p1
.end method

.method public createDanmaku(IIIFF)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;
    .locals 6

    int-to-float v2, p2

    int-to-float v3, p3

    move-object v0, p0

    move v1, p1

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->createDanmaku(IFFFF)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    move-result-object p1

    return-object p1
.end method

.method public createDanmaku(ILmaster/flame/danmaku/danmaku/model/IDisplayer;FF)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;
    .locals 6

    if-nez p2, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iput-object p2, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->sLastDisp:Lmaster/flame/danmaku/danmaku/model/IDisplayer;

    invoke-interface {p2}, Lmaster/flame/danmaku/danmaku/model/IDisplayer;->getWidth()I

    move-result v2

    invoke-interface {p2}, Lmaster/flame/danmaku/danmaku/model/IDisplayer;->getHeight()I

    move-result v3

    move-object v0, p0

    move v1, p1

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->createDanmaku(IIIFF)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    move-result-object p1

    return-object p1
.end method

.method public createDanmaku(ILmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;
    .locals 7

    if-nez p2, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iput-object p2, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->sLastConfig:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    invoke-virtual {p2}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->getDisplayer()Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    move-result-object v0

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->sLastDisp:Lmaster/flame/danmaku/danmaku/model/IDisplayer;

    invoke-interface {v0}, Lmaster/flame/danmaku/danmaku/model/IDisplayer;->getWidth()I

    move-result v3

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->sLastDisp:Lmaster/flame/danmaku/danmaku/model/IDisplayer;

    invoke-interface {v0}, Lmaster/flame/danmaku/danmaku/model/IDisplayer;->getHeight()I

    move-result v4

    iget v5, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->CURRENT_DISP_SIZE_FACTOR:F

    iget v6, p2, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->scrollSpeedFactor:F

    move-object v1, p0

    move v2, p1

    invoke-virtual/range {v1 .. v6}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->createDanmaku(IIIFF)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    move-result-object p1

    return-object p1
.end method

.method public fillAlphaData(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;IIJ)V
    .locals 2

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->getType()I

    move-result v0

    const/4 v1, 0x7

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    move-object v0, p1

    check-cast v0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;

    invoke-virtual {v0, p2, p3, p4, p5}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->setAlphaData(IIJ)V

    invoke-direct {p0, p1}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->updateSpecicalDanmakuDuration(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V

    return-void
.end method

.method public fillTranslationData(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;FFFFJJFF)V
    .locals 9

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->getType()I

    move-result v0

    const/4 v1, 0x7

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    move-object v0, p1

    check-cast v0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;

    mul-float v1, p2, p10

    mul-float v2, p3, p11

    mul-float v3, p4, p10

    mul-float v4, p5, p11

    move-wide v5, p6

    move-wide/from16 v7, p8

    invoke-virtual/range {v0 .. v8}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->setTranslationData(FFFFJJ)V

    invoke-direct {p0, p1}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->updateSpecicalDanmakuDuration(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V

    return-void
.end method

.method public notifyDispSizeChanged(Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)V
    .locals 1

    iput-object p1, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->sLastConfig:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->getDisplayer()Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    move-result-object v0

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->sLastDisp:Lmaster/flame/danmaku/danmaku/model/IDisplayer;

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->createDanmaku(ILmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    return-void
.end method

.method public resetDurationsData()V
    .locals 2

    const/4 v0, 0x0

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->sLastDisp:Lmaster/flame/danmaku/danmaku/model/IDisplayer;

    const/4 v1, 0x0

    iput v1, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->CURRENT_DISP_HEIGHT:I

    iput v1, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->CURRENT_DISP_WIDTH:I

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Scroll_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Fix_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Special_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    const-wide/16 v0, 0xfa0

    iput-wide v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_DANMAKU_DURATION:J

    return-void
.end method

.method public updateDurationFactor(F)V
    .locals 2

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Scroll_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Fix_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lmaster/flame/danmaku/danmaku/model/Duration;->setFactor(F)V

    invoke-virtual {p0}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->updateMaxDanmakuDuration()V

    :cond_1
    :goto_0
    return-void
.end method

.method public updateMaxDanmakuDuration()V
    .locals 7

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Scroll_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    move-wide v3, v1

    goto :goto_0

    :cond_0
    iget-wide v3, v0, Lmaster/flame/danmaku/danmaku/model/Duration;->value:J

    :goto_0
    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Fix_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    if-nez v0, :cond_1

    move-wide v5, v1

    goto :goto_1

    :cond_1
    iget-wide v5, v0, Lmaster/flame/danmaku/danmaku/model/Duration;->value:J

    :goto_1
    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_Duration_Special_Danmaku:Lmaster/flame/danmaku/danmaku/model/Duration;

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    iget-wide v1, v0, Lmaster/flame/danmaku/danmaku/model/Duration;->value:J

    :goto_2
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    iput-wide v3, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_DANMAKU_DURATION:J

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_DANMAKU_DURATION:J

    const-wide/16 v2, 0x4e20

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_DANMAKU_DURATION:J

    iget-wide v2, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->REAL_DANMAKU_DURATION:J

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_DANMAKU_DURATION:J

    return-void
.end method

.method public updateViewportState(FFF)Z
    .locals 6

    iget v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->CURRENT_DISP_WIDTH:I

    float-to-int v1, p1

    if-ne v0, v1, :cond_1

    iget v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->CURRENT_DISP_HEIGHT:I

    float-to-int v2, p2

    if-ne v0, v2, :cond_1

    iget v0, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->CURRENT_DISP_SIZE_FACTOR:F

    cmpl-float v0, v0, p3

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    mul-float p1, p1, p3

    const v0, 0x442a8000    # 682.0f

    div-float/2addr p1, v0

    const v0, 0x469c4000    # 20000.0f

    mul-float p1, p1, v0

    float-to-long v2, p1

    iput-wide v2, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->REAL_DANMAKU_DURATION:J

    const-wide/16 v4, 0x2710

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    iput-wide v2, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->REAL_DANMAKU_DURATION:J

    const-wide/16 v4, 0xfa0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->REAL_DANMAKU_DURATION:J

    iput v1, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->CURRENT_DISP_WIDTH:I

    float-to-int p1, p2

    iput p1, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->CURRENT_DISP_HEIGHT:I

    iput p3, p0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->CURRENT_DISP_SIZE_FACTOR:F

    const/4 p1, 0x1

    :goto_1
    return p1
.end method
