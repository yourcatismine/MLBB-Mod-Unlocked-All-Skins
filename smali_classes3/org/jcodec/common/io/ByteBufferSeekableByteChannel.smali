.class public Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;
.super Ljava/lang/Object;
.source "ByteBufferSeekableByteChannel.java"

# interfaces
.implements Lorg/jcodec/common/io/SeekableByteChannel;


# instance fields
.field private backing:Ljava/nio/ByteBuffer;

.field private contentLength:I

.field private open:Z


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->backing:Ljava/nio/ByteBuffer;

    iput p2, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->contentLength:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->open:Z

    return-void
.end method

.method public static readFromByteBuffer(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;
    .locals 2

    new-instance v0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    invoke-direct {v0, p0, v1}, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;-><init>(Ljava/nio/ByteBuffer;I)V

    return-object v0
.end method

.method public static writeToByteBuffer(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;
    .locals 2

    new-instance v0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;-><init>(Ljava/nio/ByteBuffer;I)V

    return-object v0
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->open:Z

    return-void
.end method

.method public getContents()Ljava/nio/ByteBuffer;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->backing:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget v1, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->contentLength:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    return-object v0
.end method

.method public isOpen()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->open:Z

    return v0
.end method

.method public position()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->backing:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public read(Ljava/nio/ByteBuffer;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->backing:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->contentLength:I

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->backing:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget v1, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->contentLength:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->backing:Ljava/nio/ByteBuffer;

    invoke-static {v1, v0}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    iget p1, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->contentLength:I

    iget-object v1, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->backing:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->contentLength:I

    return v0

    :cond_1
    :goto_0
    const/4 p1, -0x1

    return p1
.end method

.method public setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->backing:Ljava/nio/ByteBuffer;

    long-to-int p2, p1

    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget p1, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->contentLength:I

    iget-object p2, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->backing:Ljava/nio/ByteBuffer;

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->position()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->contentLength:I

    return-object p0
.end method

.method public size()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->contentLength:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public truncate(J)Lorg/jcodec/common/io/SeekableByteChannel;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    long-to-int p2, p1

    iput p2, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->contentLength:I

    return-object p0
.end method

.method public write(Ljava/nio/ByteBuffer;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->backing:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->backing:Ljava/nio/ByteBuffer;

    invoke-static {p1, v0}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    iget p1, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->contentLength:I

    iget-object v1, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->backing:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/jcodec/common/io/ByteBufferSeekableByteChannel;->contentLength:I

    return v0
.end method
