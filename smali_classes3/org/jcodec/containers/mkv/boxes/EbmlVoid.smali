.class public Lorg/jcodec/containers/mkv/boxes/EbmlVoid;
.super Lorg/jcodec/containers/mkv/boxes/EbmlBase;
.source "EbmlVoid.java"


# direct methods
.method public constructor <init>([B)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mkv/boxes/EbmlBase;-><init>([B)V

    return-void
.end method


# virtual methods
.method public getData()Ljava/nio/ByteBuffer;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public skip(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-wide v0, p0, Lorg/jcodec/containers/mkv/boxes/EbmlVoid;->dataOffset:J

    iget v2, p0, Lorg/jcodec/containers/mkv/boxes/EbmlVoid;->dataLen:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    invoke-interface {p1, v0, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    return-void
.end method
