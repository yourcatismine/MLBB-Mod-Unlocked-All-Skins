.class public Lorg/jcodec/containers/flv/FLVReader;
.super Ljava/lang/Object;
.source "FLVReader.java"


# static fields
.field private static final READ_BUFFER_SIZE:I = 0x400

.field private static final REPOSITION_BUFFER_READS:I = 0xa

.field private static final TAG_HEADER_SIZE:I = 0xf

.field public static audioCodecMapping:[Lorg/jcodec/common/Codec;

.field private static platformBigEndian:Z

.field public static sampleRates:[I

.field public static videoCodecMapping:[Lorg/jcodec/common/Codec;


# instance fields
.field private ch:Lorg/jcodec/common/io/SeekableByteChannel;

.field private eof:Z

.field private frameNo:I

.field private readBuf:Ljava/nio/ByteBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    sput-boolean v1, Lorg/jcodec/containers/flv/FLVReader;->platformBigEndian:Z

    const/16 v1, 0xe

    new-array v1, v1, [Lorg/jcodec/common/Codec;

    sget-object v2, Lorg/jcodec/common/Codec;->PCM:Lorg/jcodec/common/Codec;

    aput-object v2, v1, v0

    sget-object v2, Lorg/jcodec/common/Codec;->ADPCM:Lorg/jcodec/common/Codec;

    aput-object v2, v1, v3

    sget-object v2, Lorg/jcodec/common/Codec;->MP3:Lorg/jcodec/common/Codec;

    const/4 v4, 0x2

    aput-object v2, v1, v4

    sget-object v2, Lorg/jcodec/common/Codec;->PCM:Lorg/jcodec/common/Codec;

    const/4 v5, 0x3

    aput-object v2, v1, v5

    sget-object v2, Lorg/jcodec/common/Codec;->NELLYMOSER:Lorg/jcodec/common/Codec;

    const/4 v6, 0x4

    aput-object v2, v1, v6

    sget-object v2, Lorg/jcodec/common/Codec;->NELLYMOSER:Lorg/jcodec/common/Codec;

    const/4 v7, 0x5

    aput-object v2, v1, v7

    sget-object v2, Lorg/jcodec/common/Codec;->NELLYMOSER:Lorg/jcodec/common/Codec;

    const/4 v8, 0x6

    aput-object v2, v1, v8

    sget-object v2, Lorg/jcodec/common/Codec;->G711:Lorg/jcodec/common/Codec;

    const/4 v9, 0x7

    aput-object v2, v1, v9

    sget-object v2, Lorg/jcodec/common/Codec;->G711:Lorg/jcodec/common/Codec;

    const/16 v10, 0x8

    aput-object v2, v1, v10

    const/16 v2, 0x9

    const/4 v11, 0x0

    aput-object v11, v1, v2

    const/16 v2, 0xa

    sget-object v12, Lorg/jcodec/common/Codec;->AAC:Lorg/jcodec/common/Codec;

    aput-object v12, v1, v2

    const/16 v2, 0xb

    sget-object v12, Lorg/jcodec/common/Codec;->SPEEX:Lorg/jcodec/common/Codec;

    aput-object v12, v1, v2

    const/16 v2, 0xc

    sget-object v12, Lorg/jcodec/common/Codec;->MP3:Lorg/jcodec/common/Codec;

    aput-object v12, v1, v2

    const/16 v2, 0xd

    aput-object v11, v1, v2

    sput-object v1, Lorg/jcodec/containers/flv/FLVReader;->audioCodecMapping:[Lorg/jcodec/common/Codec;

    new-array v1, v10, [Lorg/jcodec/common/Codec;

    aput-object v11, v1, v0

    aput-object v11, v1, v3

    sget-object v0, Lorg/jcodec/common/Codec;->SORENSON:Lorg/jcodec/common/Codec;

    aput-object v0, v1, v4

    sget-object v0, Lorg/jcodec/common/Codec;->FLASH_SCREEN_VIDEO:Lorg/jcodec/common/Codec;

    aput-object v0, v1, v5

    sget-object v0, Lorg/jcodec/common/Codec;->VP6:Lorg/jcodec/common/Codec;

    aput-object v0, v1, v6

    sget-object v0, Lorg/jcodec/common/Codec;->VP6:Lorg/jcodec/common/Codec;

    aput-object v0, v1, v7

    sget-object v0, Lorg/jcodec/common/Codec;->FLASH_SCREEN_V2:Lorg/jcodec/common/Codec;

    aput-object v0, v1, v8

    sget-object v0, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    aput-object v0, v1, v9

    sput-object v1, Lorg/jcodec/containers/flv/FLVReader;->videoCodecMapping:[Lorg/jcodec/common/Codec;

    new-array v0, v6, [I

    fill-array-data v0, :array_0

    sput-object v0, Lorg/jcodec/containers/flv/FLVReader;->sampleRates:[I

    return-void

    :array_0
    .array-data 4
        0x157c
        0x2af8
        0x55f0
        0xac44
    .end array-data
.end method

.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/flv/FLVReader;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    const/16 v0, 0x400

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-direct {p0, p1}, Lorg/jcodec/containers/flv/FLVReader;->initialRead(Ljava/nio/channels/ReadableByteChannel;)V

    iget-object p1, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-static {p1}, Lorg/jcodec/containers/flv/FLVReader;->readHeader(Ljava/nio/ByteBuffer;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p0}, Lorg/jcodec/containers/flv/FLVReader;->repositionFile()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    iget-object v1, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p1, v0

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Did you forget the FLV 9-byte header?"

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    const/4 v1, 0x1

    aput-object v0, p1, v1

    const-string v0, "Parsing a corrupt FLV file, first tag found at %d. %s"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Invalid FLV file"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_1
    return-void
.end method

.method private initialRead(Ljava/nio/channels/ReadableByteChannel;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-interface {p1, v0}, Ljava/nio/channels/ReadableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/jcodec/containers/flv/FLVReader;->eof:Z

    :cond_0
    iget-object p1, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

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

.method public static parseAudioTagHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/flv/FLVTag$TagHeader;
    .locals 12

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v1, v0, 0xff

    const/4 v2, 0x4

    shr-int/2addr v1, v2

    sget-object v3, Lorg/jcodec/containers/flv/FLVReader;->sampleRates:[I

    shr-int/lit8 v4, v0, 0x2

    const/4 v5, 0x3

    and-int/2addr v4, v5

    aget v3, v3, v4

    const/16 v4, 0xb

    if-eq v1, v2, :cond_0

    if-ne v1, v4, :cond_1

    :cond_0
    const/16 v3, 0x3e80

    :cond_1
    const/4 v2, 0x5

    if-eq v1, v2, :cond_3

    const/16 v2, 0xe

    if-ne v1, v2, :cond_2

    goto :goto_0

    :cond_2
    move v7, v3

    goto :goto_1

    :cond_3
    :goto_0
    const/16 v3, 0x1f40

    const/16 v7, 0x1f40

    :goto_1
    and-int/lit8 v2, v0, 0x2

    const/16 v3, 0x10

    if-nez v2, :cond_4

    const/16 v2, 0x8

    const/16 v8, 0x8

    goto :goto_2

    :cond_4
    const/16 v8, 0x10

    :goto_2
    const/4 v2, 0x0

    const/4 v6, 0x1

    if-eq v1, v5, :cond_5

    if-nez v1, :cond_6

    :cond_5
    if-ne v8, v3, :cond_7

    :cond_6
    const/4 v10, 0x1

    goto :goto_3

    :cond_7
    const/4 v10, 0x0

    :goto_3
    and-int/2addr v0, v6

    add-int/2addr v0, v6

    if-ne v1, v4, :cond_8

    const/4 v9, 0x1

    goto :goto_4

    :cond_8
    move v9, v0

    :goto_4
    new-instance v0, Lorg/jcodec/common/AudioFormat;

    if-ne v1, v5, :cond_9

    const/4 v11, 0x0

    goto :goto_5

    :cond_9
    sget-boolean v2, Lorg/jcodec/containers/flv/FLVReader;->platformBigEndian:Z

    move v11, v2

    :goto_5
    move-object v6, v0

    invoke-direct/range {v6 .. v11}, Lorg/jcodec/common/AudioFormat;-><init>(IIIZZ)V

    sget-object v2, Lorg/jcodec/containers/flv/FLVReader;->audioCodecMapping:[Lorg/jcodec/common/Codec;

    aget-object v2, v2, v1

    const/16 v3, 0xa

    if-ne v1, v3, :cond_a

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    new-instance v1, Lorg/jcodec/containers/flv/FLVTag$AacAudioTagHeader;

    invoke-direct {v1, v2, v0, p0}, Lorg/jcodec/containers/flv/FLVTag$AacAudioTagHeader;-><init>(Lorg/jcodec/common/Codec;Lorg/jcodec/common/AudioFormat;I)V

    return-object v1

    :cond_a
    new-instance p0, Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;

    invoke-direct {p0, v2, v0}, Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;-><init>(Lorg/jcodec/common/Codec;Lorg/jcodec/common/AudioFormat;)V

    return-object p0
.end method

.method public static parseMetadata(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/flv/FLVMetadata;
    .locals 3

    const/4 v0, -0x1

    invoke-static {p0, v0}, Lorg/jcodec/containers/flv/FLVReader;->readAMFData(Ljava/nio/ByteBuffer;I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "onMetaData"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Lorg/jcodec/containers/flv/FLVMetadata;

    invoke-static {p0, v0}, Lorg/jcodec/containers/flv/FLVReader;->readAMFData(Ljava/nio/ByteBuffer;I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    invoke-direct {v1, p0}, Lorg/jcodec/containers/flv/FLVMetadata;-><init>(Ljava/util/Map;)V

    return-object v1

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseVideoTagHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;
    .locals 4

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v1, v0, 0xff

    shr-int/lit8 v1, v1, 0x4

    and-int/lit8 v0, v0, 0xf

    sget-object v2, Lorg/jcodec/containers/flv/FLVReader;->videoCodecMapping:[Lorg/jcodec/common/Codec;

    aget-object v2, v2, v0

    const/4 v3, 0x7

    if-ne v0, v3, :cond_0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    shl-int/lit8 v3, v3, 0x8

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v3

    new-instance v3, Lorg/jcodec/containers/flv/FLVTag$AvcVideoTagHeader;

    invoke-direct {v3, v2, v1, v0, p0}, Lorg/jcodec/containers/flv/FLVTag$AvcVideoTagHeader;-><init>(Lorg/jcodec/common/Codec;IBI)V

    return-object v3

    :cond_0
    new-instance p0, Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;

    invoke-direct {p0, v2, v1}, Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;-><init>(Lorg/jcodec/common/Codec;I)V

    return-object p0
.end method

.method public static positionAtPacket(Ljava/nio/ByteBuffer;)Z
    .locals 6

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x5

    invoke-static {v0, v1}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v3

    if-eqz v3, :cond_1

    const v3, 0xffff

    and-int/2addr v2, v3

    const/16 v3, 0x8

    shl-int/2addr v2, v3

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v2, v4

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    add-int/lit8 v4, v4, 0x7

    add-int/2addr v4, v2

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    if-lt v5, v3, :cond_0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v5

    add-int/lit8 v5, v5, -0x4

    if-ge v4, v5, :cond_0

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    sub-int/2addr v4, v2

    const/16 v5, 0xb

    if-ne v4, v5, :cond_0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    sub-int/2addr v0, v3

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method public static probe(Ljava/nio/ByteBuffer;)I
    .locals 0

    :try_start_0
    invoke-static {p0}, Lorg/jcodec/containers/flv/FLVReader;->readHeader(Ljava/nio/ByteBuffer;)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 p0, 0x64

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method private static readAMFData(Ljava/nio/ByteBuffer;I)Ljava/lang/Object;
    .locals 2

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    :cond_0
    if-eqz p1, :cond_9

    const/4 v0, 0x1

    if-eq p1, v0, :cond_7

    const/4 v0, 0x2

    if-eq p1, v0, :cond_6

    const/4 v0, 0x3

    if-eq p1, v0, :cond_5

    const/16 v0, 0x8

    if-eq p1, v0, :cond_4

    const/16 v0, 0xd

    if-eq p1, v0, :cond_3

    const/16 v0, 0xa

    if-eq p1, v0, :cond_2

    const/16 v0, 0xb

    if-eq p1, v0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    new-instance p1, Ljava/util/Date;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getDouble()D

    move-result-wide v0

    double-to-long v0, v0

    invoke-direct {p1, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    return-object p1

    :cond_2
    invoke-static {p0}, Lorg/jcodec/containers/flv/FLVReader;->readAMFStrictArray(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_3
    const-string p0, "UNDEFINED"

    return-object p0

    :cond_4
    invoke-static {p0}, Lorg/jcodec/containers/flv/FLVReader;->readAMFEcmaArray(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_5
    invoke-static {p0}, Lorg/jcodec/containers/flv/FLVReader;->readAMFObject(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_6
    invoke-static {p0}, Lorg/jcodec/containers/flv/FLVReader;->readAMFString(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    if-ne p0, v0, :cond_8

    goto :goto_0

    :cond_8
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_9
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getDouble()D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method private static readAMFEcmaArray(Ljava/nio/ByteBuffer;)Ljava/lang/Object;
    .locals 7

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    int-to-long v0, v0

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const/4 v3, 0x0

    :goto_0
    int-to-long v4, v3

    cmp-long v6, v4, v0

    if-gez v6, :cond_0

    invoke-static {p0}, Lorg/jcodec/containers/flv/FLVReader;->readAMFString(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    invoke-static {p0, v5}, Lorg/jcodec/containers/flv/FLVReader;->readAMFData(Ljava/nio/ByteBuffer;I)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method private static readAMFObject(Ljava/nio/ByteBuffer;)Ljava/lang/Object;
    .locals 4

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    :goto_0
    invoke-static {p0}, Lorg/jcodec/containers/flv/FLVReader;->readAMFString(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0x9

    if-ne v2, v3, :cond_0

    return-object v0

    :cond_0
    invoke-static {p0, v2}, Lorg/jcodec/containers/flv/FLVReader;->readAMFData(Ljava/nio/ByteBuffer;I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method private static readAMFStrictArray(Ljava/nio/ByteBuffer;)Ljava/lang/Object;
    .locals 4

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    const/4 v3, -0x1

    invoke-static {p0, v3}, Lorg/jcodec/containers/flv/FLVReader;->readAMFData(Ljava/nio/ByteBuffer;I)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private static readAMFString(Ljava/nio/ByteBuffer;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    invoke-static {p0, v0}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->toArray(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/jcodec/platform/Platform;->stringFromCharset([BLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static readHeader(Ljava/nio/ByteBuffer;)Z
    .locals 3

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0x9

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/16 v2, 0x46

    if-ne v0, v2, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/16 v2, 0x4c

    if-ne v0, v2, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/16 v2, 0x56

    if-ne v0, v2, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit8 v0, v0, 0x5

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    if-eq p0, v1, :cond_0

    goto :goto_0

    :cond_0
    return v2

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public parsePacket(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/flv/FLVTag;
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    :goto_0
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    const/16 v3, 0xf

    const/4 v4, 0x0

    if-ge v2, v3, :cond_0

    return-object v4

    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    iget-object v5, v0, Lorg/jcodec/containers/flv/FLVReader;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v5}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v5

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v7

    int-to-long v7, v7

    sub-long v11, v5, v7

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v20

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v6

    const v7, 0xffff

    and-int/2addr v6, v7

    const/16 v8, 0x8

    shl-int/2addr v6, v8

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v9

    and-int/lit16 v9, v9, 0xff

    or-int/2addr v6, v9

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v9

    and-int/2addr v9, v7

    shl-int/2addr v9, v8

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v10

    and-int/lit16 v10, v10, 0xff

    or-int/2addr v9, v10

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v10

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x18

    or-int v14, v9, v10

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v9

    and-int/2addr v7, v9

    shl-int/2addr v7, v8

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v9

    and-int/lit16 v9, v9, 0xff

    or-int v19, v7, v9

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v7

    add-int/lit8 v9, v6, 0x4

    const/4 v10, 0x0

    const/4 v13, 0x1

    if-lt v7, v9, :cond_2

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v7

    add-int/2addr v7, v6

    invoke-virtual {v1, v7}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v7

    add-int/lit8 v9, v6, 0xb

    if-eq v7, v9, :cond_2

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    sub-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/containers/flv/FLVReader;->repositionFile()Z

    move-result v2

    if-nez v2, :cond_1

    new-array v1, v13, [Ljava/lang/Object;

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v1, v10

    const-string v2, "Corrupt FLV stream at %d, failed to reposition!"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    iget-object v1, v0, Lorg/jcodec/containers/flv/FLVReader;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v1}, Lorg/jcodec/common/io/SeekableByteChannel;->size()J

    move-result-wide v2

    invoke-interface {v1, v2, v3}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iput-boolean v13, v0, Lorg/jcodec/containers/flv/FLVReader;->eof:Z

    return-object v4

    :cond_1
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v10

    iget-object v3, v0, Lorg/jcodec/containers/flv/FLVReader;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v3}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v3

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    int-to-long v5, v5

    sub-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v13

    const-string v3, "Corrupt FLV stream at %d, repositioned to %d."

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_2
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    if-ge v3, v6, :cond_3

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-object v4

    :cond_3
    const/16 v2, 0x12

    const/16 v3, 0x9

    if-eq v5, v8, :cond_4

    if-eq v5, v3, :cond_4

    if-eq v5, v2, :cond_4

    invoke-static {v1, v6}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    goto/16 :goto_0

    :cond_4
    invoke-static {v1, v6}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-static {v6}, Lorg/jcodec/common/io/NIOUtils;->clone(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v15

    if-ne v5, v8, :cond_5

    sget-object v1, Lorg/jcodec/containers/flv/FLVTag$Type;->AUDIO:Lorg/jcodec/containers/flv/FLVTag$Type;

    invoke-virtual {v15}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {v2}, Lorg/jcodec/containers/flv/FLVReader;->parseAudioTagHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/flv/FLVTag$TagHeader;

    move-result-object v4

    goto :goto_1

    :cond_5
    if-ne v5, v3, :cond_6

    sget-object v1, Lorg/jcodec/containers/flv/FLVTag$Type;->VIDEO:Lorg/jcodec/containers/flv/FLVTag$Type;

    invoke-virtual {v15}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {v2}, Lorg/jcodec/containers/flv/FLVReader;->parseVideoTagHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;

    move-result-object v4

    goto :goto_1

    :cond_6
    if-ne v5, v2, :cond_b

    sget-object v1, Lorg/jcodec/containers/flv/FLVTag$Type;->SCRIPT:Lorg/jcodec/containers/flv/FLVTag$Type;

    :goto_1
    if-eqz v4, :cond_8

    instance-of v2, v4, Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;

    if-eqz v2, :cond_8

    move-object v2, v4

    check-cast v2, Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;

    invoke-virtual {v2}, Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;->getFrameType()I

    move-result v2

    if-ne v2, v13, :cond_7

    const/4 v2, 0x1

    goto :goto_2

    :cond_7
    const/4 v2, 0x0

    :goto_2
    and-int/2addr v2, v10

    goto :goto_3

    :cond_8
    const/4 v2, 0x0

    :goto_3
    if-eq v5, v8, :cond_9

    if-ne v5, v3, :cond_a

    :cond_9
    const/4 v10, 0x1

    :cond_a
    and-int v16, v2, v10

    new-instance v2, Lorg/jcodec/containers/flv/FLVTag;

    iget v3, v0, Lorg/jcodec/containers/flv/FLVReader;->frameNo:I

    add-int/lit8 v5, v3, 0x1

    iput v5, v0, Lorg/jcodec/containers/flv/FLVReader;->frameNo:I

    int-to-long v5, v3

    move-object v9, v2

    move-object v10, v1

    move-object v13, v4

    move-wide/from16 v17, v5

    invoke-direct/range {v9 .. v20}, Lorg/jcodec/containers/flv/FLVTag;-><init>(Lorg/jcodec/containers/flv/FLVTag$Type;JLorg/jcodec/containers/flv/FLVTag$TagHeader;ILjava/nio/ByteBuffer;ZJII)V

    return-object v2

    :cond_b
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "NON AV packet"

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_0
.end method

.method public readNextPacket()Lorg/jcodec/containers/flv/FLVTag;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lorg/jcodec/containers/flv/FLVReader;->eof:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/flv/FLVReader;->parsePacket(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/flv/FLVTag;

    move-result-object v0

    if-nez v0, :cond_3

    iget-boolean v2, p0, Lorg/jcodec/containers/flv/FLVReader;->eof:Z

    if-nez v2, :cond_3

    iget-object v2, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lorg/jcodec/containers/flv/FLVReader;->moveRemainderToTheStart(Ljava/nio/ByteBuffer;)V

    iget-object v2, p0, Lorg/jcodec/containers/flv/FLVReader;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v3, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-interface {v2, v3}, Lorg/jcodec/common/io/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, -0x1

    if-ne v2, v4, :cond_1

    iput-boolean v3, p0, Lorg/jcodec/containers/flv/FLVReader;->eof:Z

    return-object v1

    :cond_1
    iget-object v2, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    invoke-static {v2}, Lorg/jcodec/common/tools/MathUtil;->log2(I)I

    move-result v2

    const/16 v5, 0x16

    if-gt v2, v5, :cond_3

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/flv/FLVReader;->parsePacket(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/flv/FLVTag;

    move-result-object v0

    if-nez v0, :cond_3

    iget-object v2, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    if-lez v2, :cond_2

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    shl-int/lit8 v2, v2, 0x2

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v5, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    iput-object v2, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    iget-object v5, p0, Lorg/jcodec/containers/flv/FLVReader;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v5, v2}, Lorg/jcodec/common/io/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v2

    if-ne v2, v4, :cond_1

    iput-boolean v3, p0, Lorg/jcodec/containers/flv/FLVReader;->eof:Z

    return-object v1

    :cond_3
    :goto_0
    return-object v0
.end method

.method public readPrevPacket()Lorg/jcodec/containers/flv/FLVTag;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iget-object v1, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    if-le v1, v0, :cond_0

    iget-object v1, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/flv/FLVReader;->parsePacket(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/flv/FLVTag;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVReader;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v0

    iget-object v2, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    int-to-long v2, v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x9

    cmp-long v4, v0, v2

    if-gtz v4, :cond_1

    const/4 v0, 0x0

    return-object v0

    :cond_1
    iget-object v2, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-long v2, v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iget-object v4, p0, Lorg/jcodec/containers/flv/FLVReader;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v4, v2, v3}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v4, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v4, p0, Lorg/jcodec/containers/flv/FLVReader;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v5, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-interface {v4, v5}, Lorg/jcodec/common/io/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    iget-object v4, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object v4, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    sub-long/2addr v0, v2

    long-to-int v1, v0

    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p0}, Lorg/jcodec/containers/flv/FLVReader;->readPrevPacket()Lorg/jcodec/containers/flv/FLVTag;

    move-result-object v0

    return-object v0
.end method

.method public reposition()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/containers/flv/FLVReader;->reset()V

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lorg/jcodec/containers/flv/FLVReader;->positionAtPacket(Ljava/nio/ByteBuffer;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Could not find at FLV tag start"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public repositionFile()Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0xa

    if-ge v1, v3, :cond_3

    :cond_0
    iget-object v3, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v3

    if-eqz v3, :cond_1

    const v3, 0xffff

    and-int/2addr v2, v3

    const/16 v3, 0x8

    shl-int/2addr v2, v3

    iget-object v4, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v2, v4

    iget-object v4, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    add-int/lit8 v4, v4, 0x7

    add-int/2addr v4, v2

    iget-object v5, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    if-lt v5, v3, :cond_0

    iget-object v5, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->limit()I

    move-result v5

    add-int/lit8 v5, v5, -0x4

    if-ge v4, v5, :cond_0

    iget-object v5, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    sub-int/2addr v4, v2

    const/16 v5, 0xb

    if-ne v4, v5, :cond_0

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v0, 0x1

    return v0

    :cond_1
    iget-object v3, p0, Lorg/jcodec/containers/flv/FLVReader;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {p0, v3}, Lorg/jcodec/containers/flv/FLVReader;->initialRead(Ljava/nio/channels/ReadableByteChannel;)V

    iget-object v3, p0, Lorg/jcodec/containers/flv/FLVReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return v0
.end method

.method public reset()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVReader;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {p0, v0}, Lorg/jcodec/containers/flv/FLVReader;->initialRead(Ljava/nio/channels/ReadableByteChannel;)V

    return-void
.end method
