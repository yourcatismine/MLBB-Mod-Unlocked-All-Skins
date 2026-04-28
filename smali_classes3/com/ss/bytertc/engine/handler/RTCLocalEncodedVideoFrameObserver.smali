.class public Lcom/ss/bytertc/engine/handler/RTCLocalEncodedVideoFrameObserver;
.super Ljava/lang/Object;
.source "RTCLocalEncodedVideoFrameObserver.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RTCLocalEncodedVideoFrameObserver"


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

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCLocalEncodedVideoFrameObserver;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method onLocalEncodedVideoFrame(ILorg/webrtc/VideoStream;JJIII)V
    .locals 15

    move-object v0, p0

    iget-object v1, v0, Lcom/ss/bytertc/engine/handler/RTCLocalEncodedVideoFrameObserver;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v1}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getEncodedVideoFrameObserver()Lcom/ss/bytertc/engine/mediaio/ILocalEncodedVideoFrameObserver;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static/range {p1 .. p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->fromId(I)Lcom/ss/bytertc/engine/data/StreamIndex;

    move-result-object v2

    new-instance v14, Lcom/ss/bytertc/engine/mediaio/RTCEncodedVideoFrame;

    invoke-virtual/range {p2 .. p2}, Lorg/webrtc/VideoStream;->getBuffer()Lorg/webrtc/VideoStream$Buffer;

    move-result-object v3

    invoke-interface {v3}, Lorg/webrtc/VideoStream$Buffer;->getData()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual/range {p2 .. p2}, Lorg/webrtc/VideoStream;->getWidth()I

    move-result v9

    invoke-virtual/range {p2 .. p2}, Lorg/webrtc/VideoStream;->getHeight()I

    move-result v10

    invoke-static/range {p7 .. p7}, Lcom/ss/bytertc/engine/data/VideoCodecType;->fromId(I)Lcom/ss/bytertc/engine/data/VideoCodecType;

    move-result-object v11

    invoke-static/range {p8 .. p8}, Lcom/ss/bytertc/engine/data/VideoPictureType;->fromId(I)Lcom/ss/bytertc/engine/data/VideoPictureType;

    move-result-object v12

    invoke-static/range {p9 .. p9}, Lcom/ss/bytertc/engine/data/VideoRotation;->fromId(I)Lcom/ss/bytertc/engine/data/VideoRotation;

    move-result-object v13

    move-object v3, v14

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    invoke-direct/range {v3 .. v13}, Lcom/ss/bytertc/engine/mediaio/RTCEncodedVideoFrame;-><init>(Ljava/nio/ByteBuffer;JJIILcom/ss/bytertc/engine/data/VideoCodecType;Lcom/ss/bytertc/engine/data/VideoPictureType;Lcom/ss/bytertc/engine/data/VideoRotation;)V

    invoke-interface {v1, v2, v14}, Lcom/ss/bytertc/engine/mediaio/ILocalEncodedVideoFrameObserver;->onLocalEncodedVideoFrame(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/mediaio/RTCEncodedVideoFrame;)V

    :cond_1
    return-void
.end method
