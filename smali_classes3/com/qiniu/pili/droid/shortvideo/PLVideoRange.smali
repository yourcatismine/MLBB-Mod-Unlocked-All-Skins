.class public Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;
.super Ljava/lang/Object;
.source "PLVideoRange.java"


# instance fields
.field private mEndTimeMs:J

.field private mStartTimeMs:J

.field private mVideoPath:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->mVideoPath:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getEndTime()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->mEndTimeMs:J

    return-wide v0
.end method

.method public getRangeTime()J
    .locals 4

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->mEndTimeMs:J

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->mStartTimeMs:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public getStartTime()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->mStartTimeMs:J

    return-wide v0
.end method

.method public getVideoPath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->mVideoPath:Ljava/lang/String;

    return-object v0
.end method

.method public isValidRange()Z
    .locals 7

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->mStartTimeMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    iget-wide v4, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->mEndTimeMs:J

    cmp-long v6, v4, v2

    if-lez v6, :cond_0

    cmp-long v2, v4, v0

    if-lez v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setEndTime(J)Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->mEndTimeMs:J

    return-object p0
.end method

.method public setStartTime(J)Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->mStartTimeMs:J

    return-object p0
.end method
