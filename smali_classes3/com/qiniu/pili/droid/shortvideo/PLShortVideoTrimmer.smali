.class public Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer;
.super Ljava/lang/Object;
.source "PLShortVideoTrimmer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer$TRIM_MODE;
    }
.end annotation


# instance fields
.field private mMediaFile:Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

.field private mShortVideoTrimmerCore:Lcom/qiniu/pili/droid/shortvideo/core/r;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    invoke-direct {v0, p2}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer;->mMediaFile:Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-direct {v0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/r;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer;->mShortVideoTrimmerCore:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->trim_init:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method


# virtual methods
.method public cancelTrim()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer;->mShortVideoTrimmerCore:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/r;->b()V

    return-void
.end method

.method public destroy()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer;->mMediaFile:Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->release()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer;->mShortVideoTrimmerCore:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/r;->c()V

    return-void
.end method

.method public getSrcDurationMs()J
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer;->mMediaFile:Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->getDurationMs()J

    move-result-wide v0

    return-wide v0
.end method

.method public getVideoFrameByIndex(IZ)Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer;->mMediaFile:Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->getVideoFrameByIndex(IZ)Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;

    move-result-object p1

    return-object p1
.end method

.method public getVideoFrameByIndex(IZII)Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer;->mMediaFile:Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->getVideoFrameByIndex(IZII)Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;

    move-result-object p1

    return-object p1
.end method

.method public getVideoFrameByTime(JZ)Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer;->mMediaFile:Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    invoke-virtual {v0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->getVideoFrameByTime(JZ)Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;

    move-result-object p1

    return-object p1
.end method

.method public getVideoFrameByTime(JZII)Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;
    .locals 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer;->mMediaFile:Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    move-wide v1, p1

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->getVideoFrameByTime(JZII)Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;

    move-result-object p1

    return-object p1
.end method

.method public getVideoFrameCount(Z)I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer;->mMediaFile:Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->getVideoFrameCount(Z)I

    move-result p1

    return p1
.end method

.method public setSpeed(D)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer;->mShortVideoTrimmerCore:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/r;->a(D)V

    return-void
.end method

.method public trim(JJLcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer$TRIM_MODE;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 7

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer;->mShortVideoTrimmerCore:Lcom/qiniu/pili/droid/shortvideo/core/r;

    move-wide v1, p1

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/qiniu/pili/droid/shortvideo/core/r;->a(JJLcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer$TRIM_MODE;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer;->mShortVideoTrimmerCore:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/core/r;->a()Lorg/json/JSONObject;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->trim_video:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public trim(JJLcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 7

    sget-object v5, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer$TRIM_MODE;->ACCURATE:Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer$TRIM_MODE;

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move-object v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer;->trim(JJLcom/qiniu/pili/droid/shortvideo/PLShortVideoTrimmer$TRIM_MODE;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    return-void
.end method
