.class public Lcom/ss/bytertc/engine/handler/RTCVideoFrameObserver;
.super Ljava/lang/Object;
.source "RTCVideoFrameObserver.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RtcVideoFrameObserver"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method onLocalScreenFrame(Lorg/webrtc/VideoFrame;)V
    .locals 0

    :try_start_0
    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    throw p1
.end method

.method onLocalVideoFrame(Lorg/webrtc/VideoFrame;)V
    .locals 0

    :try_start_0
    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    throw p1
.end method

.method onMergeFrame(Ljava/lang/String;Ljava/lang/String;Lorg/webrtc/VideoFrame;)V
    .locals 0

    :try_start_0
    invoke-virtual {p3}, Lorg/webrtc/VideoFrame;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    throw p1
.end method

.method onRemoteScreenFrame(Ljava/lang/String;Ljava/lang/String;Lorg/webrtc/VideoFrame;)V
    .locals 0

    :try_start_0
    invoke-virtual {p3}, Lorg/webrtc/VideoFrame;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    throw p1
.end method

.method onRemoteVideoFrame(Ljava/lang/String;Ljava/lang/String;Lorg/webrtc/VideoFrame;)V
    .locals 0

    :try_start_0
    invoke-virtual {p3}, Lorg/webrtc/VideoFrame;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    throw p1
.end method
