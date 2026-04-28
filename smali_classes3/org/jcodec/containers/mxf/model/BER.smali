.class public Lorg/jcodec/containers/mxf/model/BER;
.super Ljava/lang/Object;
.source "BER.java"


# static fields
.field public static final ASN_LONG_LEN:B = -0x80t


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final decodeLength(Lorg/jcodec/common/io/SeekableByteChannel;)J
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->readByte(Ljava/nio/channels/ReadableByteChannel;)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    and-int/lit8 v1, v0, -0x80

    if-lez v1, :cond_4

    and-int/lit8 v0, v0, 0x7f

    if-eqz v0, :cond_3

    const/16 v1, 0x8

    if-gt v0, v1, :cond_2

    invoke-static {p0, v0}, Lorg/jcodec/common/io/NIOUtils;->readNByte(Ljava/nio/channels/ReadableByteChannel;I)[B

    move-result-object p0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    move-wide v5, v2

    :goto_0
    if-ge v4, v0, :cond_0

    shl-long/2addr v5, v1

    aget-byte v7, p0, v4

    and-int/lit16 v7, v7, 0xff

    int-to-long v7, v7

    or-long/2addr v5, v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    cmp-long p0, v5, v2

    if-ltz p0, :cond_1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "mxflib does not support data lengths > 2^63"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Data length > 4 bytes are not supported!"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Indefinite lengths are not supported"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    and-int/lit16 p0, v0, 0xff

    int-to-long v5, p0

    :goto_1
    return-wide v5
.end method

.method public static decodeLengthBuf(Ljava/nio/ByteBuffer;)J
    .locals 9

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    and-int/lit8 v1, v0, -0x80

    if-lez v1, :cond_4

    and-int/lit8 v0, v0, 0x7f

    if-eqz v0, :cond_3

    const/16 v1, 0x8

    if-gt v0, v1, :cond_2

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    move-wide v5, v2

    :goto_0
    if-ge v4, v0, :cond_0

    shl-long/2addr v5, v1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v7

    and-int/lit16 v7, v7, 0xff

    int-to-long v7, v7

    or-long/2addr v5, v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    cmp-long p0, v5, v2

    if-ltz p0, :cond_1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "mxflib does not support data lengths > 2^63"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Data length > 8 bytes are not supported!"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Indefinite lengths are not supported"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    and-int/lit16 p0, v0, 0xff

    int-to-long v5, p0

    :goto_1
    return-wide v5
.end method
