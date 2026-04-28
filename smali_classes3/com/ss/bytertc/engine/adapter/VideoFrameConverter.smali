.class public Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;
.super Ljava/lang/Object;
.source "VideoFrameConverter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;,
        Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$I420BufferWrapper;
    }
.end annotation


# static fields
.field private static MAX_BYTE_BUFFER_POOL_SIZE:I = 0x2

.field private static final TAG:Ljava/lang/String; = "VideoFrameConverter"


# instance fields
.field private abandonFrameCount:I

.field private byteBufferPool:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;",
            ">;"
        }
    .end annotation
.end field

.field private byteBuffers:[Ljava/nio/ByteBuffer;

.field private isBufferDirect:Z

.field final steps:[I

.field final strides:[I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/nio/ByteBuffer;

    iput-object v1, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->byteBuffers:[Ljava/nio/ByteBuffer;

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->strides:[I

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->steps:[I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->byteBufferPool:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->abandonFrameCount:I

    :goto_0
    sget v1, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->MAX_BYTE_BUFFER_POOL_SIZE:I

    if-ge v0, v1, :cond_0

    new-instance v1, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;

    invoke-direct {v1}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;-><init>()V

    iget-object v2, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->byteBufferPool:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iput-boolean p1, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->isBufferDirect:Z

    return-void
.end method

.method private convertRawYUV2ByteArray([BLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIII)Z
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->strides:[I

    const/4 v1, 0x0

    aput p5, v0, v1

    const/4 p5, 0x1

    aput p6, v0, p5

    const/4 p6, 0x2

    aput p7, v0, p6

    iget-object p7, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->steps:[I

    aput p8, p7, v1

    add-int/lit8 v0, p8, 0x1

    div-int/2addr v0, p6

    aput v0, p7, p5

    mul-int p8, p8, p9

    mul-int/lit8 v0, v0, 0x2

    mul-int v0, v0, p9

    add-int/2addr p8, v0

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {p4}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    if-eqz p1, :cond_5

    array-length p7, p1

    if-le p8, p7, :cond_0

    goto :goto_4

    :cond_0
    iget-object p7, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->byteBuffers:[Ljava/nio/ByteBuffer;

    aput-object p2, p7, v1

    aput-object p3, p7, p5

    aput-object p4, p7, p6

    const/4 p2, 0x0

    const/4 p3, 0x0

    :goto_0
    iget-object p4, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->byteBuffers:[Ljava/nio/ByteBuffer;

    array-length p7, p4

    if-ge p2, p7, :cond_4

    aget-object p4, p4, p2

    iget-object p7, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->strides:[I

    aget p7, p7, p2

    iget-object p8, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->steps:[I

    if-nez p2, :cond_1

    aget p8, p8, v1

    goto :goto_1

    :cond_1
    aget p8, p8, p5

    :goto_1
    sub-int p9, p7, p8

    if-ne p7, p8, :cond_2

    invoke-virtual {p4}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p7

    invoke-virtual {p4, p1, p3, p7}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    add-int/2addr p3, p7

    goto :goto_3

    :cond_2
    :goto_2
    invoke-virtual {p4}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result p7

    if-eqz p7, :cond_3

    invoke-virtual {p4}, Ljava/nio/ByteBuffer;->position()I

    move-result p7

    add-int/2addr p7, p8

    invoke-virtual {p4}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    if-gt p7, v0, :cond_3

    invoke-virtual {p4, p1, p3, p8}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    add-int/2addr p3, p8

    invoke-virtual {p4}, Ljava/nio/ByteBuffer;->position()I

    move-result p7

    add-int/2addr p7, p9

    invoke-virtual {p4}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p4}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    if-gt p7, v0, :cond_3

    invoke-virtual {p4, p7}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_2

    :cond_3
    :goto_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    aput-object p1, p4, v1

    aput-object p1, p4, p5

    aput-object p1, p4, p6

    return p5

    :cond_5
    :goto_4
    return v1
.end method

.method private convertRawYUV2ByteBuffer(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIII)Z
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->strides:[I

    const/4 v1, 0x0

    aput p5, v0, v1

    const/4 p5, 0x1

    aput p6, v0, p5

    const/4 p6, 0x2

    aput p7, v0, p6

    iget-object p7, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->steps:[I

    aput p8, p7, v1

    add-int/lit8 v0, p8, 0x1

    div-int/2addr v0, p6

    aput v0, p7, p5

    mul-int p8, p8, p9

    mul-int/lit8 v0, v0, 0x2

    mul-int v0, v0, p9

    add-int/2addr p8, v0

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {p4}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result p7

    if-le p8, p7, :cond_0

    goto :goto_4

    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object p7, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->byteBuffers:[Ljava/nio/ByteBuffer;

    aput-object p2, p7, v1

    aput-object p3, p7, p5

    aput-object p4, p7, p6

    const/4 p2, 0x0

    :goto_0
    iget-object p3, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->byteBuffers:[Ljava/nio/ByteBuffer;

    array-length p4, p3

    if-ge p2, p4, :cond_4

    aget-object p3, p3, p2

    iget-object p4, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->strides:[I

    aget p4, p4, p2

    iget-object p7, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->steps:[I

    if-nez p2, :cond_1

    aget p7, p7, v1

    goto :goto_1

    :cond_1
    aget p7, p7, p5

    :goto_1
    sub-int p8, p4, p7

    if-ne p4, p7, :cond_2

    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    goto :goto_3

    :cond_2
    :goto_2
    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result p4

    if-eqz p4, :cond_3

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->position()I

    move-result p4

    add-int/2addr p4, p7

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->capacity()I

    move-result p9

    if-gt p4, p9, :cond_3

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->position()I

    move-result p4

    add-int/2addr p4, p7

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->position()I

    move-result p4

    add-int/2addr p4, p8

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->capacity()I

    move-result p9

    if-gt p4, p9, :cond_3

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->capacity()I

    move-result p9

    invoke-virtual {p3, p9}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_2

    :cond_3
    :goto_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    aput-object p1, p3, v1

    aput-object p1, p3, p5

    aput-object p1, p3, p6

    return p5

    :cond_5
    :goto_4
    return v1
.end method

.method private getPendingBuffer()Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->byteBufferPool:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;

    invoke-static {v1}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->access$200(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->setPending(Z)V

    return-object v1

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method static synthetic lambda$convertToJavaI420Buffer$0(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->setPending(Z)V

    return-void
.end method

.method static synthetic lambda$convertToJavaI420Buffer$1(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->setPending(Z)V

    return-void
.end method

.method static synthetic lambda$convertToJavaI420Buffer$2(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->setPending(Z)V

    return-void
.end method

.method static synthetic lambda$convertToJavaI420Buffer$3(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->setPending(Z)V

    return-void
.end method


# virtual methods
.method public checkReuseByteBuffer(ILcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)V
    .locals 1

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->getByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->getByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    if-ge v0, p1, :cond_2

    :cond_0
    iget-boolean v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->isBufferDirect:Z

    if-eqz v0, :cond_1

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    goto :goto_0

    :cond_1
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    :goto_0
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-static {p2, p1}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->access$100(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;Ljava/nio/ByteBuffer;)V

    :cond_2
    return-void
.end method

.method public convert2YUV(Lorg/webrtc/VideoFrame;)Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;
    .locals 13

    invoke-direct {p0}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->getPendingBuffer()Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;

    move-result-object v10

    const/4 v11, 0x0

    if-nez v10, :cond_0

    return-object v11

    :cond_0
    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object v0

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$Buffer;->getWidth()I

    move-result v8

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object v0

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$Buffer;->getHeight()I

    move-result v9

    new-instance v12, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$I420BufferWrapper;

    invoke-direct {v12, p1}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$I420BufferWrapper;-><init>(Lorg/webrtc/VideoFrame;)V

    invoke-virtual {v12}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$I420BufferWrapper;->getBuffer()Lorg/webrtc/VideoFrame$I420Buffer;

    move-result-object p1

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$I420Buffer;->getDataY()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$I420Buffer;->getDataU()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$I420Buffer;->getDataV()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$I420Buffer;->getStrideY()I

    move-result v5

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$I420Buffer;->getStrideU()I

    move-result v6

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$I420Buffer;->getStrideV()I

    move-result v7

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v9}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->convertRawYUV2ByteHolder(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIII)Z

    move-result p1

    invoke-virtual {v12}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$I420BufferWrapper;->release()V

    if-nez p1, :cond_1

    return-object v11

    :cond_1
    return-object v10
.end method

.method public convertRawYUV2ByteArray([B[B[BIIIII)Ljava/nio/ByteBuffer;
    .locals 11

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    array-length v3, v0

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    array-length v4, v1

    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {v4, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    invoke-virtual {v4, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    array-length v1, v2

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {v5, p3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    invoke-virtual {v5, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    add-int/lit8 v0, p7, 0x1

    div-int/lit8 v0, v0, 0x2

    mul-int v1, p7, p8

    mul-int/lit8 v0, v0, 0x2

    mul-int v0, v0, p7

    add-int/2addr v1, v0

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    move-object v0, p0

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->convertRawYUV2ByteArray([BLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIII)Z

    return-object v10
.end method

.method public convertRawYUV2ByteHolder(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIII)Z
    .locals 11

    add-int/lit8 v0, p8, 0x1

    div-int/lit8 v0, v0, 0x2

    mul-int v1, p8, p9

    mul-int/lit8 v0, v0, 0x2

    mul-int v0, v0, p9

    add-int/2addr v1, v0

    move-object v10, p0

    move-object v0, p1

    invoke-virtual {p0, v1, p1}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->checkReuseByteBuffer(ILcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)V

    invoke-static {p1}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->access$000(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    move-object v0, p0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    invoke-direct/range {v0 .. v9}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->convertRawYUV2ByteBuffer(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIII)Z

    move-result v0

    return v0
.end method

.method public convertToJavaI420Buffer(Ljava/nio/ByteBuffer;IIZ)Lorg/webrtc/VideoFrame$I420Buffer;
    .locals 9

    const/4 v1, 0x0

    if-nez p1, :cond_0

    return-object v1

    :cond_0
    invoke-direct {p0}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->getPendingBuffer()Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_2

    iget v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->abandonFrameCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->abandonFrameCount:I

    const/16 v2, 0x3c

    if-lt v0, v2, :cond_1

    const-string v0, "VideoFrameConverter"

    const-string v2, "drop frame > 60 !!! please check Buffer for release"

    invoke-static {v0, v2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    iput v3, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->abandonFrameCount:I

    :cond_1
    return-object v1

    :cond_2
    iput v3, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->abandonFrameCount:I

    add-int/lit8 v1, p3, 0x1

    div-int/lit8 v1, v1, 0x2

    add-int/lit8 v4, p2, 0x1

    div-int/lit8 v7, v4, 0x2

    mul-int v4, p2, p3

    mul-int/lit8 v5, v7, 0x2

    mul-int v5, v5, v1

    add-int/2addr v5, v4

    invoke-virtual {p0, v5, v2}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->checkReuseByteBuffer(ILcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)V

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->getByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v6, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v8

    if-le v8, v5, :cond_3

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    :cond_3
    invoke-virtual {v6, v5}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {v6, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    add-int/2addr v4, v3

    mul-int v1, v1, v7

    add-int v0, v4, v1

    invoke-virtual {v6, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v6, v4}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v6, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v6, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v6, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    add-int/2addr v0, v1

    invoke-virtual {v6, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v6

    if-eqz p4, :cond_4

    new-instance v8, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$$ExternalSyntheticLambda0;

    invoke-direct {v8, v2}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$$ExternalSyntheticLambda0;-><init>(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)V

    move v0, p2

    move v1, p3

    move-object v2, v3

    move v3, p2

    move v5, v7

    invoke-static/range {v0 .. v8}, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->wrap(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/lang/Runnable;)Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;

    move-result-object v0

    return-object v0

    :cond_4
    new-instance v8, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$$ExternalSyntheticLambda1;

    invoke-direct {v8, v2}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$$ExternalSyntheticLambda1;-><init>(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)V

    move v0, p2

    move v1, p3

    move-object v2, v3

    move v3, p2

    move v5, v7

    invoke-static/range {v0 .. v8}, Lorg/webrtc/JavaI420Buffer;->wrap(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/lang/Runnable;)Lorg/webrtc/JavaI420Buffer;

    move-result-object v0

    return-object v0
.end method

.method public convertToJavaI420Buffer([BIIZ)Lorg/webrtc/VideoFrame$I420Buffer;
    .locals 9

    const/4 v1, 0x0

    if-nez p1, :cond_0

    return-object v1

    :cond_0
    invoke-direct {p0}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->getPendingBuffer()Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_2

    iget v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->abandonFrameCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->abandonFrameCount:I

    const/16 v2, 0x3c

    if-lt v0, v2, :cond_1

    const-string v0, "VideoFrameConverter"

    const-string v2, "drop frame > 60 !!! please check Buffer for release "

    invoke-static {v0, v2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    iput v3, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->abandonFrameCount:I

    :cond_1
    return-object v1

    :cond_2
    iput v3, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->abandonFrameCount:I

    add-int/lit8 v1, p3, 0x1

    div-int/lit8 v1, v1, 0x2

    add-int/lit8 v4, p2, 0x1

    div-int/lit8 v7, v4, 0x2

    mul-int v4, p2, p3

    mul-int/lit8 v5, v7, 0x2

    mul-int v5, v5, v1

    add-int/2addr v5, v4

    invoke-virtual {p0, v5, v2}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->checkReuseByteBuffer(ILcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)V

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->getByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v6, v5}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    array-length v8, p1

    invoke-static {v8, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-virtual {v6, p1, v3, v5}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    add-int/2addr v4, v3

    mul-int v1, v1, v7

    add-int v0, v4, v1

    invoke-virtual {v6, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v6, v4}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v6, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v6, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v6, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    add-int/2addr v0, v1

    invoke-virtual {v6, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v6

    if-eqz p4, :cond_3

    new-instance v8, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$$ExternalSyntheticLambda2;

    invoke-direct {v8, v2}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$$ExternalSyntheticLambda2;-><init>(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)V

    move v0, p2

    move v1, p3

    move-object v2, v3

    move v3, p2

    move v5, v7

    invoke-static/range {v0 .. v8}, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->wrap(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/lang/Runnable;)Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;

    move-result-object v0

    return-object v0

    :cond_3
    new-instance v8, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$$ExternalSyntheticLambda3;

    invoke-direct {v8, v2}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$$ExternalSyntheticLambda3;-><init>(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)V

    move v0, p2

    move v1, p3

    move-object v2, v3

    move v3, p2

    move v5, v7

    invoke-static/range {v0 .. v8}, Lorg/webrtc/JavaI420Buffer;->wrap(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/lang/Runnable;)Lorg/webrtc/JavaI420Buffer;

    move-result-object v0

    return-object v0
.end method
