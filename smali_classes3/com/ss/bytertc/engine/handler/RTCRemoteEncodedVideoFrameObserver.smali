.class public Lcom/ss/bytertc/engine/handler/RTCRemoteEncodedVideoFrameObserver;
.super Ljava/lang/Object;
.source "RTCRemoteEncodedVideoFrameObserver.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RTCRemoteEncodedVideoFrameObserver"


# instance fields
.field private mRtcEngineImpl:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCRemoteEncodedVideoFrameObserver;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method onRemoteEncodedVideoFrame(Ljava/lang/String;Ljava/lang/String;ILorg/webrtc/VideoStream;JJIII)V
    .locals 15

    move-object v0, p0

    iget-object v1, v0, Lcom/ss/bytertc/engine/handler/RTCRemoteEncodedVideoFrameObserver;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v1}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getRemoteEncodedVideoFrameObserver()Lcom/ss/bytertc/engine/mediaio/IRemoteEncodedVideoFrameObserver;

    move-result-object v1

    if-eqz v1, :cond_1

    new-instance v2, Lcom/ss/bytertc/engine/data/RemoteStreamKey;

    invoke-static/range {p3 .. p3}, Lcom/ss/bytertc/engine/data/StreamIndex;->fromId(I)Lcom/ss/bytertc/engine/data/StreamIndex;

    move-result-object v3

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    invoke-direct {v2, v4, v5, v3}, Lcom/ss/bytertc/engine/data/RemoteStreamKey;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/data/StreamIndex;)V

    new-instance v3, Lcom/ss/bytertc/engine/mediaio/RTCEncodedVideoFrame;

    invoke-virtual/range {p4 .. p4}, Lorg/webrtc/VideoStream;->getBuffer()Lorg/webrtc/VideoStream$Buffer;

    move-result-object v4

    invoke-interface {v4}, Lorg/webrtc/VideoStream$Buffer;->getData()Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual/range {p4 .. p4}, Lorg/webrtc/VideoStream;->getWidth()I

    move-result v10

    invoke-virtual/range {p4 .. p4}, Lorg/webrtc/VideoStream;->getHeight()I

    move-result v11

    invoke-static/range {p9 .. p9}, Lcom/ss/bytertc/engine/data/VideoCodecType;->fromId(I)Lcom/ss/bytertc/engine/data/VideoCodecType;

    move-result-object v12

    invoke-static/range {p10 .. p10}, Lcom/ss/bytertc/engine/data/VideoPictureType;->fromId(I)Lcom/ss/bytertc/engine/data/VideoPictureType;

    move-result-object v13

    invoke-static/range {p11 .. p11}, Lcom/ss/bytertc/engine/data/VideoRotation;->fromId(I)Lcom/ss/bytertc/engine/data/VideoRotation;

    move-result-object v14

    move-object v4, v3

    move-wide/from16 v6, p5

    move-wide/from16 v8, p7

    invoke-direct/range {v4 .. v14}, Lcom/ss/bytertc/engine/mediaio/RTCEncodedVideoFrame;-><init>(Ljava/nio/ByteBuffer;JJIILcom/ss/bytertc/engine/data/VideoCodecType;Lcom/ss/bytertc/engine/data/VideoPictureType;Lcom/ss/bytertc/engine/data/VideoRotation;)V

    invoke-virtual {v1, v2, v3}, Lcom/ss/bytertc/engine/mediaio/IRemoteEncodedVideoFrameObserver;->OnRemoteEncodedVideoFrame(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/mediaio/RTCEncodedVideoFrame;)V

    :cond_1
    return-void
.end method
