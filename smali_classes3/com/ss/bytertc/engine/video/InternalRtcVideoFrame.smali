.class public Lcom/ss/bytertc/engine/video/InternalRtcVideoFrame;
.super Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;
.source "InternalRtcVideoFrame.java"


# instance fields
.field public final buffer:Lorg/webrtc/VideoFrame$Buffer;

.field public colorSpace:I

.field public final extendedData:Ljava/nio/ByteBuffer;

.field public isFlip:Z

.field public final rotation:I

.field public final timestampNs:J


# direct methods
.method public constructor <init>(Lorg/webrtc/VideoFrame$Buffer;Ljava/nio/ByteBuffer;IIJZ)V
    .locals 13

    move-object v10, p0

    move-object v11, p1

    move/from16 v12, p3

    const/4 v1, 0x0

    const/4 v3, 0x0

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$Buffer;->getWidth()I

    move-result v4

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$Buffer;->getHeight()I

    move-result v5

    const/4 v9, 0x0

    move-object v0, p0

    move-object v2, p2

    move/from16 v6, p3

    move-wide/from16 v7, p5

    invoke-direct/range {v0 .. v9}, Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;-><init>(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIJLjava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-boolean v0, v10, Lcom/ss/bytertc/engine/video/InternalRtcVideoFrame;->isFlip:Z

    iput v0, v10, Lcom/ss/bytertc/engine/video/InternalRtcVideoFrame;->colorSpace:I

    if-eqz v11, :cond_1

    rem-int/lit8 v0, v12, 0x5a

    if-nez v0, :cond_0

    const/4 v0, 0x2

    iput v0, v10, Lcom/ss/bytertc/engine/video/InternalRtcVideoFrame;->buffer_type:I

    iput-object v11, v10, Lcom/ss/bytertc/engine/video/InternalRtcVideoFrame;->buffer:Lorg/webrtc/VideoFrame$Buffer;

    iput v12, v10, Lcom/ss/bytertc/engine/video/InternalRtcVideoFrame;->rotation:I

    move/from16 v0, p4

    iput v0, v10, Lcom/ss/bytertc/engine/video/InternalRtcVideoFrame;->colorSpace:I

    move-wide/from16 v0, p5

    iput-wide v0, v10, Lcom/ss/bytertc/engine/video/InternalRtcVideoFrame;->timestampNs:J

    move-object v0, p2

    iput-object v0, v10, Lcom/ss/bytertc/engine/video/InternalRtcVideoFrame;->extendedData:Ljava/nio/ByteBuffer;

    move/from16 v0, p7

    iput-boolean v0, v10, Lcom/ss/bytertc/engine/video/InternalRtcVideoFrame;->isFlip:Z

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "rotation must be a multiple of 90"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "buffer not allowed to be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
