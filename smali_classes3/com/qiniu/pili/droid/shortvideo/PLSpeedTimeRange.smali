.class public Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;
.super Ljava/lang/Object;
.source "PLSpeedTimeRange.java"


# instance fields
.field private mEndTimeMs:J

.field private mSpeed:D

.field private mStartTimeMs:J


# direct methods
.method public constructor <init>(DJJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p3, p0, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->mStartTimeMs:J

    iput-wide p5, p0, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->mEndTimeMs:J

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->mSpeed:D

    return-void
.end method


# virtual methods
.method public getEndTimeMs()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->mEndTimeMs:J

    return-wide v0
.end method

.method public getRangeTimeMs()J
    .locals 4

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->mEndTimeMs:J

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->mStartTimeMs:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public getSpeed()D
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->mSpeed:D

    return-wide v0
.end method

.method public getStartTimeMs()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->mStartTimeMs:J

    return-wide v0
.end method

.method public isIncludeTimeUs(J)Z
    .locals 5

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->mStartTimeMs:J

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    cmp-long v4, p1, v0

    if-lez v4, :cond_0

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->mEndTimeMs:J

    mul-long v0, v0, v2

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "speed : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->mSpeed:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, " time : ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->mStartTimeMs:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->mEndTimeMs:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
