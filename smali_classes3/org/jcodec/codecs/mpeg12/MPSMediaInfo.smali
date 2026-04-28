.class public Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;
.super Lorg/jcodec/containers/mps/MPSUtils$PESReader;
.source "MPSMediaInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$PSM;,
        Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MediaInfoDone;,
        Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;,
        Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTimecodeMetadata;
    }
.end annotation


# instance fields
.field private infos:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;",
            ">;"
        }
    .end annotation
.end field

.field private pesTried:I

.field private psm:Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$PSM;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/jcodec/containers/mps/MPSUtils$PESReader;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;->infos:Ljava/util/Map;

    return-void
.end method

.method private deriveMediaInfo()V
    .locals 5

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;->infos:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;

    iget v2, v1, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;->streamId:I

    or-int/lit16 v2, v2, 0x100

    const/16 v3, 0x1c0

    if-lt v2, v3, :cond_1

    const/16 v3, 0x1df

    if-gt v2, v3, :cond_1

    sget-object v2, Lorg/jcodec/common/Codec;->MP2:Lorg/jcodec/common/Codec;

    iput-object v2, v1, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;->codec:Lorg/jcodec/common/Codec;

    goto :goto_0

    :cond_1
    const/16 v3, 0x1bd

    if-ne v2, v3, :cond_8

    iget-object v2, v1, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;->probeData:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v2

    const-wide/16 v3, 0x0

    invoke-static {v2, v3, v4}, Lorg/jcodec/containers/mps/MPSUtils;->readPESHeader(Ljava/nio/ByteBuffer;J)Lorg/jcodec/containers/mps/PESPacket;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0x80

    if-lt v2, v3, :cond_2

    const/16 v3, 0x87

    if-gt v2, v3, :cond_2

    sget-object v2, Lorg/jcodec/common/Codec;->AC3:Lorg/jcodec/common/Codec;

    iput-object v2, v1, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;->codec:Lorg/jcodec/common/Codec;

    goto :goto_0

    :cond_2
    const/16 v3, 0x88

    if-lt v2, v3, :cond_3

    const/16 v3, 0x8f

    if-le v2, v3, :cond_4

    :cond_3
    const/16 v3, 0x98

    if-lt v2, v3, :cond_5

    const/16 v3, 0x9f

    if-gt v2, v3, :cond_5

    :cond_4
    sget-object v2, Lorg/jcodec/common/Codec;->DTS:Lorg/jcodec/common/Codec;

    iput-object v2, v1, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;->codec:Lorg/jcodec/common/Codec;

    goto :goto_0

    :cond_5
    const/16 v3, 0xa0

    if-lt v2, v3, :cond_6

    const/16 v3, 0xaf

    if-gt v2, v3, :cond_6

    sget-object v2, Lorg/jcodec/common/Codec;->PCM_DVD:Lorg/jcodec/common/Codec;

    iput-object v2, v1, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;->codec:Lorg/jcodec/common/Codec;

    goto :goto_0

    :cond_6
    const/16 v3, 0xb0

    if-lt v2, v3, :cond_7

    const/16 v3, 0xbf

    if-gt v2, v3, :cond_7

    sget-object v2, Lorg/jcodec/common/Codec;->TRUEHD:Lorg/jcodec/common/Codec;

    iput-object v2, v1, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;->codec:Lorg/jcodec/common/Codec;

    goto :goto_0

    :cond_7
    const/16 v3, 0xc0

    if-lt v2, v3, :cond_0

    const/16 v3, 0xcf

    if-gt v2, v3, :cond_0

    sget-object v2, Lorg/jcodec/common/Codec;->AC3:Lorg/jcodec/common/Codec;

    iput-object v2, v1, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;->codec:Lorg/jcodec/common/Codec;

    goto :goto_0

    :cond_8
    const/16 v3, 0x1e0

    if-lt v2, v3, :cond_0

    const/16 v3, 0x1ef

    if-gt v2, v3, :cond_0

    sget-object v2, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    iput-object v2, v1, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;->codec:Lorg/jcodec/common/Codec;

    goto/16 :goto_0

    :cond_9
    return-void
.end method

.method public static extract(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static main1([Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;-><init>()V

    new-instance v1, Ljava/io/File;

    const/4 v2, 0x0

    aget-object p0, p0, v2

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;->getMediaInfo(Ljava/io/File;)Ljava/util/List;

    return-void
.end method

.method private parseElStreams(Ljava/nio/ByteBuffer;)V
    .locals 2

    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    invoke-static {p1, v0}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    goto :goto_0

    :cond_0
    return-void
.end method

.method private parsePSM(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$PSM;
    .locals 3

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    const/16 v1, 0x3fa

    const-string v2, "Invalid PSM"

    if-gt v0, v1, :cond_1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    invoke-static {p1, v0}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    and-int/2addr v0, v1

    invoke-static {p1, v0}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;->parseElStreams(Ljava/nio/ByteBuffer;)V

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    new-instance p1, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$PSM;

    invoke-direct {p1}, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$PSM;-><init>()V

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private parseSystem(Ljava/nio/ByteBuffer;)[I
    .locals 3

    const/16 v0, 0xc

    invoke-static {p1, v0}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    invoke-static {}, Lorg/jcodec/common/IntArrayList;->createIntArrayList()Lorg/jcodec/common/IntArrayList;

    move-result-object v0

    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    const/16 v2, 0x80

    and-int/2addr v1, v2

    if-ne v1, v2, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Lorg/jcodec/common/IntArrayList;->add(I)V

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public getAudioTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getInfos()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;->infos:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getMediaInfo(Ljava/io/File;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    new-instance v0, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$1;

    invoke-direct {v0, p0}, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$1;-><init>(Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;)V

    const/high16 v1, 0x10000

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$1;->readFile(Ljava/io/File;ILorg/jcodec/common/io/NIOUtils$FileReaderListener;)V
    :try_end_0
    .catch Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MediaInfoDone; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "Media info done"

    invoke-static {p1}, Lorg/jcodec/common/logging/Logger;->info(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p0}, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;->getInfos()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getVideoTrack()Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method protected pes(Ljava/nio/ByteBuffer;JII)V
    .locals 0

    invoke-static {p5}, Lorg/jcodec/containers/mps/MPSUtils;->mediaStream(I)Z

    move-result p2

    if-nez p2, :cond_0

    return-void

    :cond_0
    iget-object p2, p0, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;->infos:Ljava/util/Map;

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;

    if-nez p2, :cond_1

    new-instance p2, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;

    invoke-direct {p2, p5}, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;-><init>(I)V

    iget-object p3, p0, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;->infos:Ljava/util/Map;

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-interface {p3, p4, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    iget-object p3, p2, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;->probeData:Ljava/nio/ByteBuffer;

    if-nez p3, :cond_2

    invoke-static {p1}, Lorg/jcodec/common/io/NIOUtils;->cloneBuffer(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p2, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;->probeData:Ljava/nio/ByteBuffer;

    :cond_2
    iget p1, p0, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;->pesTried:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;->pesTried:I

    const/16 p2, 0x64

    if-ge p1, p2, :cond_3

    return-void

    :cond_3
    invoke-direct {p0}, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;->deriveMediaInfo()V

    new-instance p1, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MediaInfoDone;

    invoke-direct {p1}, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MediaInfoDone;-><init>()V

    throw p1
.end method
