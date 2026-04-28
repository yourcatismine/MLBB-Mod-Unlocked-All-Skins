.class public Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;
.super Ljava/lang/Object;
.source "CountDownLatchI420Buffer.java"

# interfaces
.implements Lorg/webrtc/VideoFrame$I420Buffer;


# instance fields
.field private final buffer:Lorg/webrtc/JavaI420Buffer;

.field private final mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

.field private mCustomReleaseCallback:Ljava/lang/Runnable;


# direct methods
.method private constructor <init>(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/lang/Runnable;)V
    .locals 13

    move-object v0, p0

    move-object/from16 v1, p9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v2, v0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    iput-object v1, v0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->mCustomReleaseCallback:Ljava/lang/Runnable;

    new-instance v12, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer$$ExternalSyntheticLambda0;

    invoke-direct {v12, p0, v1}, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer$$ExternalSyntheticLambda0;-><init>(Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;Ljava/lang/Runnable;)V

    move v4, p1

    move v5, p2

    move-object/from16 v6, p3

    move/from16 v7, p4

    move-object/from16 v8, p5

    move/from16 v9, p6

    move-object/from16 v10, p7

    move/from16 v11, p8

    invoke-static/range {v4 .. v12}, Lorg/webrtc/JavaI420Buffer;->wrap(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/lang/Runnable;)Lorg/webrtc/JavaI420Buffer;

    move-result-object v1

    iput-object v1, v0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->buffer:Lorg/webrtc/JavaI420Buffer;

    return-void
.end method

.method public static wrap(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/lang/Runnable;)Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;
    .locals 11

    new-instance v10, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;

    move-object v0, v10

    move v1, p0

    move v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;-><init>(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/lang/Runnable;)V

    return-object v10
.end method


# virtual methods
.method public cropAndScale(IIIIII)Lorg/webrtc/VideoFrame$Buffer;
    .locals 7

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->buffer:Lorg/webrtc/JavaI420Buffer;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lorg/webrtc/JavaI420Buffer;->cropAndScale(IIIIII)Lorg/webrtc/VideoFrame$Buffer;

    move-result-object p1

    return-object p1
.end method

.method public synthetic getBufferType()I
    .locals 1

    invoke-static {p0}, Lorg/webrtc/VideoFrame$I420Buffer$-CC;->$default$getBufferType(Lorg/webrtc/VideoFrame$I420Buffer;)I

    move-result v0

    return v0
.end method

.method public getDataU()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->buffer:Lorg/webrtc/JavaI420Buffer;

    invoke-virtual {v0}, Lorg/webrtc/JavaI420Buffer;->getDataU()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public getDataV()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->buffer:Lorg/webrtc/JavaI420Buffer;

    invoke-virtual {v0}, Lorg/webrtc/JavaI420Buffer;->getDataV()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public getDataY()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->buffer:Lorg/webrtc/JavaI420Buffer;

    invoke-virtual {v0}, Lorg/webrtc/JavaI420Buffer;->getDataY()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->buffer:Lorg/webrtc/JavaI420Buffer;

    invoke-virtual {v0}, Lorg/webrtc/JavaI420Buffer;->getHeight()I

    move-result v0

    return v0
.end method

.method public getLatch()Ljava/util/concurrent/CountDownLatch;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    return-object v0
.end method

.method public getStrideU()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->buffer:Lorg/webrtc/JavaI420Buffer;

    invoke-virtual {v0}, Lorg/webrtc/JavaI420Buffer;->getStrideU()I

    move-result v0

    return v0
.end method

.method public getStrideV()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->buffer:Lorg/webrtc/JavaI420Buffer;

    invoke-virtual {v0}, Lorg/webrtc/JavaI420Buffer;->getStrideV()I

    move-result v0

    return v0
.end method

.method public getStrideY()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->buffer:Lorg/webrtc/JavaI420Buffer;

    invoke-virtual {v0}, Lorg/webrtc/JavaI420Buffer;->getStrideY()I

    move-result v0

    return v0
.end method

.method public getWidth()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->buffer:Lorg/webrtc/JavaI420Buffer;

    invoke-virtual {v0}, Lorg/webrtc/JavaI420Buffer;->getWidth()I

    move-result v0

    return v0
.end method

.method synthetic lambda$new$0$com-ss-bytertc-engine-mediaio-CountDownLatchI420Buffer(Ljava/lang/Runnable;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->mCustomReleaseCallback:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method public release()V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->buffer:Lorg/webrtc/JavaI420Buffer;

    invoke-virtual {v0}, Lorg/webrtc/JavaI420Buffer;->release()V

    return-void
.end method

.method public retain()V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->buffer:Lorg/webrtc/JavaI420Buffer;

    invoke-virtual {v0}, Lorg/webrtc/JavaI420Buffer;->retain()V

    return-void
.end method

.method public scaleAndFill(IIII)Lorg/webrtc/VideoFrame$Buffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->buffer:Lorg/webrtc/JavaI420Buffer;

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/webrtc/JavaI420Buffer;->scaleAndFill(IIII)Lorg/webrtc/VideoFrame$Buffer;

    move-result-object p1

    return-object p1
.end method

.method public toI420()Lorg/webrtc/VideoFrame$I420Buffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->buffer:Lorg/webrtc/JavaI420Buffer;

    invoke-virtual {v0}, Lorg/webrtc/JavaI420Buffer;->toI420()Lorg/webrtc/VideoFrame$I420Buffer;

    move-result-object v0

    return-object v0
.end method

.method public synthetic toNV12()Lorg/webrtc/VideoFrame$NV12Buffer;
    .locals 1

    invoke-static {p0}, Lorg/webrtc/VideoFrame$Buffer$-CC;->$default$toNV12(Lorg/webrtc/VideoFrame$Buffer;)Lorg/webrtc/VideoFrame$NV12Buffer;

    move-result-object v0

    return-object v0
.end method
