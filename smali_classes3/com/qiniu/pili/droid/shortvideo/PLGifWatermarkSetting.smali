.class public Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;
.super Ljava/lang/Object;
.source "PLGifWatermarkSetting.java"


# instance fields
.field private mAlpha:I

.field private mDurationMs:J

.field private mFilePath:Ljava/lang/String;

.field private mHeight:F

.field private mRotation:I

.field private mStartTimeMs:J

.field private mWidth:F

.field private mX:F

.field private mY:F


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xff

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mAlpha:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 6

    instance-of v0, p1, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    check-cast p1, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mFilePath:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getFilePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mAlpha:I

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getAlpha()I

    move-result v2

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mX:F

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getX()F

    move-result v2

    cmpl-float v0, v0, v2

    if-nez v0, :cond_1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mY:F

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getY()F

    move-result v2

    cmpl-float v0, v0, v2

    if-nez v0, :cond_1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mWidth:F

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getWidth()F

    move-result v2

    cmpl-float v0, v0, v2

    if-nez v0, :cond_1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mHeight:F

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getHeight()F

    move-result v2

    cmpl-float v0, v0, v2

    if-nez v0, :cond_1

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mStartTimeMs:J

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getStartTimeMs()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mDurationMs:J

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getDurationMs()J

    move-result-wide v4

    cmp-long p1, v2, v4

    if-nez p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public getAlpha()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mAlpha:I

    return v0
.end method

.method public getDurationMs()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mDurationMs:J

    return-wide v0
.end method

.method public getFilePath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mFilePath:Ljava/lang/String;

    return-object v0
.end method

.method public getHeight()F
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mHeight:F

    return v0
.end method

.method public getRotation()I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mRotation:I

    return v0
.end method

.method public getStartTimeMs()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mStartTimeMs:J

    return-wide v0
.end method

.method public getWidth()F
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mWidth:F

    return v0
.end method

.method public getX()F
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mX:F

    return v0
.end method

.method public getY()F
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mY:F

    return v0
.end method

.method public hashCode()I
    .locals 1

    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public setAlpha(I)V
    .locals 3

    if-ltz p1, :cond_0

    const/16 v0, 0xff

    if-gt p1, v0, :cond_0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mAlpha:I

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "alpha value should be [0...255]:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setDisplayPeriod(JJ)V
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mStartTimeMs:J

    iput-wide p3, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mDurationMs:J

    return-void
.end method

.method public setFilePath(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mFilePath:Ljava/lang/String;

    return-void
.end method

.method public setPosition(FF)V
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mX:F

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mY:F

    return-void
.end method

.method public setRotation(I)V
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mRotation:I

    return-void
.end method

.method public setSize(FF)V
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mWidth:F

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->mHeight:F

    return-void
.end method
