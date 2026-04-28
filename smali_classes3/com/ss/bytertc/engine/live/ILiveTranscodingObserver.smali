.class public interface abstract Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;
.super Ljava/lang/Object;
.source "ILiveTranscodingObserver.java"


# virtual methods
.method public abstract isSupportClientPushStream()Z
.end method

.method public abstract onDataFrame(Ljava/lang/String;[BJ)V
.end method

.method public abstract onMixingAudioFrame(Ljava/lang/String;[BI)V
.end method

.method public abstract onMixingVideoFrame(Ljava/lang/String;Lorg/webrtc/VideoFrame;)V
.end method

.method public abstract onStreamMixingEvent(Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;Ljava/lang/String;ILcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;)V
.end method
