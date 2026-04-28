.class public Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;
.super Ljava/lang/Object;
.source "PLShortVideoTranscoder.java"


# instance fields
.field private mMediaFile:Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

.field private mShortVideoTranscoderCore:Lcom/qiniu/pili/droid/shortvideo/core/q;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    invoke-direct {v0, p2}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mMediaFile:Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-direct {v0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mShortVideoTranscoderCore:Lcom/qiniu/pili/droid/shortvideo/core/q;

    return-void
.end method


# virtual methods
.method public cancelTranscode()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mShortVideoTranscoderCore:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b()V

    return-void
.end method

.method public getSrcBitrate()I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mMediaFile:Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->getVideoBitrate()I

    move-result v0

    return v0
.end method

.method public getSrcDurationMs()J
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mMediaFile:Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->getDurationMs()J

    move-result-wide v0

    return-wide v0
.end method

.method public getSrcHeight()I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mMediaFile:Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->getVideoHeight()I

    move-result v0

    return v0
.end method

.method public getSrcWidth()I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mMediaFile:Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->getVideoWidth()I

    move-result v0

    return v0
.end method

.method public setClipArea(IIII)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mShortVideoTranscoderCore:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(IIII)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->transcode_clip_video:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public setMaxFrameRate(I)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mShortVideoTranscoderCore:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(I)V

    return-void
.end method

.method public setMixAudioFile(Ljava/lang/String;JJZ)V
    .locals 7

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mShortVideoTranscoderCore:Lcom/qiniu/pili/droid/shortvideo/core/q;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Ljava/lang/String;JJZ)V

    return-void
.end method

.method public setProfileMode(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mShortVideoTranscoderCore:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;)V

    return-void
.end method

.method public setWatermark(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mShortVideoTranscoderCore:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V

    return-void
.end method

.method public transcode(IIIILcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 8

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->transcode_rotate:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mShortVideoTranscoderCore:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lorg/json/JSONObject;)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mShortVideoTranscoderCore:Lcom/qiniu/pili/droid/shortvideo/core/q;

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-object v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(IIIILcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result p1

    return p1
.end method

.method public transcode(IIIIZLcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 9

    if-eqz p5, :cond_0

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->reverse_video:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    :cond_0
    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mShortVideoTranscoderCore:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lorg/json/JSONObject;)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mShortVideoTranscoderCore:Lcom/qiniu/pili/droid/shortvideo/core/q;

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    move-object v8, p6

    invoke-virtual/range {v2 .. v8}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(IIIIZLcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result p1

    return p1
.end method

.method public transcode(IIILcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 2

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->transcode_video:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mShortVideoTranscoderCore:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lorg/json/JSONObject;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mShortVideoTranscoderCore:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(IIILcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result p1

    return p1
.end method

.method public transcode(IIIZLcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 8

    if-eqz p4, :cond_0

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->reverse_video:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    :cond_0
    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mShortVideoTranscoderCore:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lorg/json/JSONObject;)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoTranscoder;->mShortVideoTranscoderCore:Lcom/qiniu/pili/droid/shortvideo/core/q;

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-object v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(IIIZLcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result p1

    return p1
.end method
