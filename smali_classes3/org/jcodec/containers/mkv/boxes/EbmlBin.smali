.class public Lorg/jcodec/containers/mkv/boxes/EbmlBin;
.super Lorg/jcodec/containers/mkv/boxes/EbmlBase;
.source "EbmlBin.java"


# instance fields
.field public data:Ljava/nio/ByteBuffer;

.field protected dataRead:Z


# direct methods
.method public constructor <init>([B)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mkv/boxes/EbmlBase;-><init>([B)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->dataRead:Z

    return-void
.end method


# virtual methods
.method public getData()Ljava/nio/ByteBuffer;
    .locals 3

    iget-object v0, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lorg/jcodec/containers/mkv/util/EbmlUtil;->ebmlLength(J)I

    move-result v0

    iget-object v1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2, v0}, Lorg/jcodec/containers/mkv/util/EbmlUtil;->ebmlEncodeLen(JI)[B

    move-result-object v1

    iget-object v2, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->id:[B

    array-length v2, v2

    add-int/2addr v2, v0

    iget-object v0, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    add-int/2addr v2, v0

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v2, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->id:[B

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object v1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-object v0
.end method

.method public read(Ljava/nio/ByteBuffer;)V
    .locals 1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->data:Ljava/nio/ByteBuffer;

    iget v0, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->dataLen:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->dataRead:Z

    return-void
.end method

.method public readChannel(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->dataLen:I

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-interface {p1, v0}, Lorg/jcodec/common/io/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->read(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method public setBuf(Ljava/nio/ByteBuffer;)V
    .locals 0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->dataLen:I

    return-void
.end method

.method public size()J
    .locals 4

    iget-object v0, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->data:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    int-to-long v0, v0

    iget-object v2, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    int-to-long v2, v2

    invoke-static {v2, v3}, Lorg/jcodec/containers/mkv/util/EbmlUtil;->ebmlLength(J)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iget-object v2, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->id:[B

    array-length v2, v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0

    :cond_1
    :goto_0
    invoke-super {p0}, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->size()J

    move-result-wide v0

    return-wide v0
.end method

.method public skip(Ljava/nio/ByteBuffer;)V
    .locals 4

    iget-boolean v0, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->dataRead:Z

    if-nez v0, :cond_0

    iget-wide v0, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->dataOffset:J

    iget v2, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->dataLen:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    long-to-int v1, v0

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->dataRead:Z

    :cond_0
    return-void
.end method
