.class public abstract Lorg/jcodec/containers/mkv/boxes/EbmlBase;
.super Ljava/lang/Object;
.source "EbmlBase.java"


# instance fields
.field public dataLen:I

.field public dataOffset:J

.field public id:[B

.field public offset:J

.field protected parent:Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

.field public type:Lorg/jcodec/containers/mkv/MKVType;

.field public typeSizeLength:I


# direct methods
.method public constructor <init>([B)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->dataLen:I

    iput-object p1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->id:[B

    return-void
.end method


# virtual methods
.method public equalId([B)Z
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->id:[B

    invoke-static {v0, p1}, Lorg/jcodec/platform/Platform;->arrayEqualsByte([B[B)Z

    move-result p1

    return p1
.end method

.method public abstract getData()Ljava/nio/ByteBuffer;
.end method

.method public mux(Lorg/jcodec/common/io/SeekableByteChannel;)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->getData()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-interface {p1, v0}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    move-result p1

    int-to-long v0, p1

    return-wide v0
.end method

.method public size()J
    .locals 3

    iget v0, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->dataLen:I

    int-to-long v1, v0

    invoke-static {v1, v2}, Lorg/jcodec/containers/mkv/util/EbmlUtil;->ebmlLength(J)I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->id:[B

    array-length v1, v1

    add-int/2addr v0, v1

    int-to-long v0, v0

    return-wide v0
.end method
