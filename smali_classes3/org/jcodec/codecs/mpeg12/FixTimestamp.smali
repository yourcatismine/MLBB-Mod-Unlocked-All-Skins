.class public abstract Lorg/jcodec/codecs/mpeg12/FixTimestamp;
.super Ljava/lang/Object;
.source "FixTimestamp.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lorg/jcodec/codecs/mpeg12/FixTimestamp;ZLjava/nio/ByteBuffer;ZLjava/nio/ByteBuffer;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/jcodec/codecs/mpeg12/FixTimestamp;->processPacket(ZLjava/nio/ByteBuffer;ZLjava/nio/ByteBuffer;)Z

    move-result p0

    return p0
.end method

.method private processPacket(ZLjava/nio/ByteBuffer;ZLjava/nio/ByteBuffer;)Z
    .locals 1

    const/4 p4, 0x1

    if-eqz p1, :cond_3

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    const/16 p3, 0x1bd

    if-eq p1, p3, :cond_1

    const/16 p3, 0x1c0

    if-lt p1, p3, :cond_3

    const/16 p3, 0x1ef

    if-ge p1, p3, :cond_3

    :cond_1
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result p3

    and-int/lit16 p3, p3, 0xff

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    sub-int/2addr v0, p4

    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    and-int/lit16 p3, p3, 0xc0

    const/16 v0, 0x80

    if-ne p3, v0, :cond_2

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1, p2}, Lorg/jcodec/codecs/mpeg12/FixTimestamp;->fixMpeg2(ILjava/nio/ByteBuffer;)V

    goto :goto_0

    :cond_2
    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1, p2}, Lorg/jcodec/codecs/mpeg12/FixTimestamp;->fixMpeg1(ILjava/nio/ByteBuffer;)V

    :cond_3
    :goto_0
    return p4
.end method


# virtual methods
.method protected abstract doWithTimestamp(IJZ)J
.end method

.method public fix(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string/jumbo v2, "rw"

    invoke-direct {v1, p1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    new-instance p1, Lorg/jcodec/common/io/FileChannelWrapper;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/jcodec/common/io/FileChannelWrapper;-><init>(Ljava/nio/channels/FileChannel;)V

    new-instance v0, Lorg/jcodec/codecs/mpeg12/FixTimestamp$1;

    const/4 v2, 0x1

    invoke-direct {v0, p0, v2, p0}, Lorg/jcodec/codecs/mpeg12/FixTimestamp$1;-><init>(Lorg/jcodec/codecs/mpeg12/FixTimestamp;ZLorg/jcodec/codecs/mpeg12/FixTimestamp;)V

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/mpeg12/FixTimestamp$1;->readTsFile(Lorg/jcodec/common/io/SeekableByteChannel;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    return-void

    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_0

    :catchall_1
    move-exception p1

    :goto_0
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    :cond_0
    throw p1
.end method

.method public fixMpeg1(ILjava/nio/ByteBuffer;)V
    .locals 4

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    const/16 v1, 0xff

    :goto_0
    and-int/2addr v0, v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    goto :goto_0

    :cond_0
    and-int/lit16 v2, v0, 0xc0

    const/16 v3, 0x40

    if-ne v2, v3, :cond_1

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/2addr v0, v1

    :cond_1
    and-int/lit16 v1, v0, 0xf0

    const/16 v2, 0x20

    const/4 v3, 0x1

    if-ne v1, v2, :cond_2

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    sub-int/2addr v0, v3

    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p0, p1, p2, v3}, Lorg/jcodec/codecs/mpeg12/FixTimestamp;->fixTs(ILjava/nio/ByteBuffer;Z)J

    goto :goto_1

    :cond_2
    const/16 v2, 0x30

    if-ne v1, v2, :cond_3

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    sub-int/2addr v0, v3

    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p0, p1, p2, v3}, Lorg/jcodec/codecs/mpeg12/FixTimestamp;->fixTs(ILjava/nio/ByteBuffer;Z)J

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lorg/jcodec/codecs/mpeg12/FixTimestamp;->fixTs(ILjava/nio/ByteBuffer;Z)J

    goto :goto_1

    :cond_3
    const/16 p1, 0xf

    if-ne v0, p1, :cond_4

    :goto_1
    return-void

    :cond_4
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Invalid data"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public fixMpeg2(ILjava/nio/ByteBuffer;)V
    .locals 4

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    const/16 v1, 0xc0

    and-int/2addr v0, v1

    const/16 v2, 0x80

    const/4 v3, 0x1

    if-ne v0, v2, :cond_0

    invoke-virtual {p0, p1, p2, v3}, Lorg/jcodec/codecs/mpeg12/FixTimestamp;->fixTs(ILjava/nio/ByteBuffer;Z)J

    goto :goto_0

    :cond_0
    if-ne v0, v1, :cond_1

    invoke-virtual {p0, p1, p2, v3}, Lorg/jcodec/codecs/mpeg12/FixTimestamp;->fixTs(ILjava/nio/ByteBuffer;Z)J

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lorg/jcodec/codecs/mpeg12/FixTimestamp;->fixTs(ILjava/nio/ByteBuffer;Z)J

    :cond_1
    :goto_0
    return-void
.end method

.method public fixTs(ILjava/nio/ByteBuffer;Z)J
    .locals 11

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    int-to-long v5, v0

    const-wide/16 v7, 0xe

    and-long/2addr v5, v7

    const/16 v7, 0x1d

    shl-long/2addr v5, v7

    and-int/lit16 v1, v1, 0xff

    const/16 v8, 0x16

    shl-int/2addr v1, v8

    int-to-long v9, v1

    or-long/2addr v5, v9

    and-int/lit16 v1, v2, 0xff

    const/4 v2, 0x1

    shr-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0xf

    int-to-long v9, v1

    or-long/2addr v5, v9

    and-int/lit16 v1, v3, 0xff

    const/4 v3, 0x7

    shl-int/2addr v1, v3

    int-to-long v9, v1

    or-long/2addr v5, v9

    and-int/lit16 v1, v4, 0xff

    shr-int/2addr v1, v2

    int-to-long v9, v1

    or-long/2addr v5, v9

    invoke-virtual {p0, p1, v5, v6, p3}, Lorg/jcodec/codecs/mpeg12/FixTimestamp;->doWithTimestamp(IJZ)J

    move-result-wide v4

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    add-int/lit8 p1, p1, -0x5

    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    and-int/lit16 p1, v0, 0xf0

    int-to-long v0, p1

    ushr-long v6, v4, v7

    or-long/2addr v0, v6

    const-wide/16 v6, 0x1

    or-long/2addr v0, v6

    long-to-int p1, v0

    int-to-byte p1, p1

    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    ushr-long v0, v4, v8

    long-to-int p1, v0

    int-to-byte p1, p1

    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 p1, 0xe

    ushr-long v0, v4, p1

    or-long/2addr v0, v6

    long-to-int p1, v0

    int-to-byte p1, p1

    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    ushr-long v0, v4, v3

    long-to-int p1, v0

    int-to-byte p1, p1

    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    shl-long v0, v4, v2

    or-long/2addr v0, v6

    long-to-int p1, v0

    int-to-byte p1, p1

    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-wide v4
.end method

.method public isAudio(I)Z
    .locals 1

    const/16 v0, 0xbf

    if-lt p1, v0, :cond_0

    const/16 v0, 0xdf

    if-gt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isVideo(I)Z
    .locals 1

    const/16 v0, 0xe0

    if-lt p1, v0, :cond_0

    const/16 v0, 0xef

    if-gt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
