.class public Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;
.super Ljava/lang/Object;
.source "LiveTranscodingObserver.java"


# instance fields
.field private mLiveTransObserver:Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isSupportClientPushStream()Z
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;->mLiveTransObserver:Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;->isSupportClientPushStream()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onDataFrame(Ljava/lang/String;[BJ)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;->mLiveTransObserver:Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;->onDataFrame(Ljava/lang/String;[BJ)V

    :cond_0
    return-void
.end method

.method public onMixingAudioFrame(Ljava/lang/String;[BI)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;->mLiveTransObserver:Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2, p3}, Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;->onMixingAudioFrame(Ljava/lang/String;[BI)V

    :cond_0
    return-void
.end method

.method public onMixingVideoFrame(Ljava/lang/String;Lorg/webrtc/VideoFrame;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;->mLiveTransObserver:Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;->onMixingVideoFrame(Ljava/lang/String;Lorg/webrtc/VideoFrame;)V

    :cond_0
    return-void
.end method

.method public onStreamMixingEvent(Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;Ljava/lang/String;ILcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;->mLiveTransObserver:Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;->onStreamMixingEvent(Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;Ljava/lang/String;ILcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;)V

    :cond_0
    return-void
.end method

.method public setUserObserver(Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;->mLiveTransObserver:Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;

    return-void
.end method
