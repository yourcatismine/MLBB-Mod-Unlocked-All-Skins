.class public Lorg/jcodec/common/io/DataReader;
.super Ljava/lang/Object;
.source "DataReader.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field private static final DEFAULT_BUFFER_SIZE:I = 0x100000


# instance fields
.field private buffer:Ljava/nio/ByteBuffer;

.field private channel:Lorg/jcodec/common/io/SeekableByteChannel;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;Ljava/nio/ByteOrder;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/common/io/DataReader;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {p3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    iget-object p1, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public static createDataReader(Lorg/jcodec/common/io/SeekableByteChannel;Ljava/nio/ByteOrder;)Lorg/jcodec/common/io/DataReader;
    .locals 2

    new-instance v0, Lorg/jcodec/common/io/DataReader;

    const/high16 v1, 0x100000

    invoke-direct {v0, p0, p1, v1}, Lorg/jcodec/common/io/DataReader;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Ljava/nio/ByteOrder;I)V

    return-object v0
.end method

.method private fetchIfNeeded(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-ge v0, p1, :cond_0

    iget-object p1, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {p1}, Lorg/jcodec/common/io/DataReader;->moveRemainderToTheStart(Ljava/nio/ByteBuffer;)V

    iget-object p1, p0, Lorg/jcodec/common/io/DataReader;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v0, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-interface {p1, v0}, Lorg/jcodec/common/io/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    iget-object p1, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    :cond_0
    return-void
.end method

.method private static moveRemainderToTheStart(Ljava/nio/ByteBuffer;)V
    .locals 3

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    invoke-virtual {p0, v1, v2}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/io/DataReader;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->close()V

    return-void
.end method

.method public position()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/io/DataReader;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v0

    iget-object v2, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    int-to-long v2, v2

    sub-long/2addr v0, v2

    iget-object v2, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public readByte()B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/jcodec/common/io/DataReader;->fetchIfNeeded(I)V

    iget-object v0, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    return v0
.end method

.method public readChar()C
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lorg/jcodec/common/io/DataReader;->fetchIfNeeded(I)V

    iget-object v0, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getChar()C

    move-result v0

    return v0
.end method

.method public readDouble()D
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lorg/jcodec/common/io/DataReader;->fetchIfNeeded(I)V

    iget-object v0, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getDouble()D

    move-result-wide v0

    return-wide v0
.end method

.method public readFloat()F
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lorg/jcodec/common/io/DataReader;->fetchIfNeeded(I)V

    iget-object v0, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v0

    return v0
.end method

.method public readFully([B)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/jcodec/common/io/DataReader;->readFully3([BII)I

    move-result p1

    return p1
.end method

.method public readFully3([BII)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move v0, p2

    :goto_0
    if-lez p3, :cond_1

    invoke-direct {p0, p3}, Lorg/jcodec/common/io/DataReader;->fetchIfNeeded(I)V

    iget-object v1, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    invoke-static {v1, p3}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, p1, v0, v1}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    add-int/2addr v0, v1

    sub-int/2addr p3, v1

    goto :goto_0

    :cond_1
    :goto_1
    sub-int/2addr v0, p2

    return v0
.end method

.method public readInt()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lorg/jcodec/common/io/DataReader;->fetchIfNeeded(I)V

    iget-object v0, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    return v0
.end method

.method public readLong()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lorg/jcodec/common/io/DataReader;->fetchIfNeeded(I)V

    iget-object v0, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public readShort()S
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lorg/jcodec/common/io/DataReader;->fetchIfNeeded(I)V

    iget-object v0, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    return v0
.end method

.method public setPosition(J)J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/io/DataReader;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v0

    iget-object v2, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    int-to-long v2, v2

    sub-long/2addr v0, v2

    sub-long v0, p1, v0

    long-to-int v1, v0

    if-ltz v1, :cond_0

    iget-object v0, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object p1, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    iget-object v0, p0, Lorg/jcodec/common/io/DataReader;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0, p1, p2}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    :goto_0
    invoke-virtual {p0}, Lorg/jcodec/common/io/DataReader;->position()J

    move-result-wide p1

    return-wide p1
.end method

.method public size()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/io/DataReader;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->size()J

    move-result-wide v0

    return-wide v0
.end method

.method public skipBytes(I)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/common/io/DataReader;->position()J

    move-result-wide v0

    iget-object v2, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    if-ge p1, v2, :cond_0

    iget-object v2, p0, Lorg/jcodec/common/io/DataReader;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    add-int/2addr v3, p1

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_0

    :cond_0
    int-to-long v2, p1

    add-long/2addr v2, v0

    invoke-virtual {p0, v2, v3}, Lorg/jcodec/common/io/DataReader;->setPosition(J)J

    :goto_0
    invoke-virtual {p0}, Lorg/jcodec/common/io/DataReader;->position()J

    move-result-wide v2

    sub-long/2addr v2, v0

    long-to-int p1, v2

    return p1
.end method
