.class public interface abstract Lorg/webrtc/VideoEncoder;
.super Ljava/lang/Object;
.source "VideoEncoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/webrtc/VideoEncoder$Callback;,
        Lorg/webrtc/VideoEncoder$ScalingSettings;,
        Lorg/webrtc/VideoEncoder$CodecSpecificInfo;,
        Lorg/webrtc/VideoEncoder$Settings;,
        Lorg/webrtc/VideoEncoder$BitrateMode;,
        Lorg/webrtc/VideoEncoder$ScaleMode;
    }
.end annotation


# virtual methods
.method public abstract encode(Lorg/webrtc/VideoFrame;Z)Lorg/webrtc/VideoCodecStatus;
.end method

.method public abstract initEncode(Lorg/webrtc/VideoEncoder$Settings;Lorg/webrtc/VideoEncoder$Callback;)Lorg/webrtc/VideoCodecStatus;
.end method

.method public abstract release()Lorg/webrtc/VideoCodecStatus;
.end method

.method public abstract requestKeyFrame()Lorg/webrtc/VideoCodecStatus;
.end method

.method public abstract setRateAllocation(II)Lorg/webrtc/VideoCodecStatus;
.end method
