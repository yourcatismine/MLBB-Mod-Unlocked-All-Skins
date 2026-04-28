.class public Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;
.super Ljava/lang/Object;
.source "VideoFrameConverter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "ByteBufferHolder"
.end annotation


# instance fields
.field private byteBuffer:Ljava/nio/ByteBuffer;

.field private volatile isPending:Z


# direct methods
.method protected constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->isPending:Z

    return-void
.end method

.method static synthetic access$000(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)Ljava/nio/ByteBuffer;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->byteBuffer:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method static synthetic access$100(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;Ljava/nio/ByteBuffer;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->setByteBuffer(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method static synthetic access$200(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->isPending:Z

    return p0
.end method

.method private setByteBuffer(Ljava/nio/ByteBuffer;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->byteBuffer:Ljava/nio/ByteBuffer;

    return-void
.end method


# virtual methods
.method public getArray()[B
    .locals 4

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->byteBuffer:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v1, v0, [B

    iget-object v2, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->byteBuffer:Ljava/nio/ByteBuffer;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    return-object v1

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getByteBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->byteBuffer:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->byteBuffer:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public isPending()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->isPending:Z

    return v0
.end method

.method public setPending(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;->isPending:Z

    return-void
.end method
