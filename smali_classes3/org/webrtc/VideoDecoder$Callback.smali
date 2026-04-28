.class public interface abstract Lorg/webrtc/VideoDecoder$Callback;
.super Ljava/lang/Object;
.source "VideoDecoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/webrtc/VideoDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Callback"
.end annotation


# virtual methods
.method public abstract onDecodedFrame(Lorg/webrtc/VideoFrame;)V
.end method

.method public abstract onDecoderInited(J)V
.end method

.method public abstract onMediaCodecStatus(Lorg/webrtc/VideoCodecStatus;Ljava/lang/String;)V
.end method
