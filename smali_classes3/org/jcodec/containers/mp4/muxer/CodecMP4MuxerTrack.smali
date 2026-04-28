.class public Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;
.super Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;
.source "CodecMP4MuxerTrack.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack$ByteArrayWrapper;
    }
.end annotation


# static fields
.field private static codec2fourcc:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/jcodec/common/Codec;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private adtsHeader:Lorg/jcodec/codecs/aac/ADTSParser$Header;

.field private codec:Lorg/jcodec/common/Codec;

.field private ppsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private spsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec2fourcc:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->MP1:Lorg/jcodec/common/Codec;

    const-string v2, ".mp1"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec2fourcc:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->MP2:Lorg/jcodec/common/Codec;

    const-string v2, ".mp2"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec2fourcc:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->MP3:Lorg/jcodec/common/Codec;

    const-string v2, ".mp3"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec2fourcc:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    const-string v2, "avc1"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec2fourcc:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->AAC:Lorg/jcodec/common/Codec;

    const-string v2, "mp4a"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec2fourcc:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->PRORES:Lorg/jcodec/common/Codec;

    const-string v2, "apch"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec2fourcc:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->JPEG:Lorg/jcodec/common/Codec;

    const-string v2, "mjpg"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec2fourcc:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->PNG:Lorg/jcodec/common/Codec;

    const-string v2, "png "

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec2fourcc:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->V210:Lorg/jcodec/common/Codec;

    const-string/jumbo v2, "v210"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(ILorg/jcodec/containers/mp4/MP4TrackType;Lorg/jcodec/common/Codec;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;-><init>(ILorg/jcodec/containers/mp4/MP4TrackType;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->spsList:Ljava/util/List;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->ppsList:Ljava/util/List;

    iput-object p3, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec:Lorg/jcodec/common/Codec;

    return-void
.end method

.method private static selectUnique(Ljava/util/List;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    new-instance v2, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack$ByteArrayWrapper;

    invoke-direct {v2, v1}, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack$ByteArrayWrapper;-><init>(Ljava/nio/ByteBuffer;)V

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack$ByteArrayWrapper;

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack$ByteArrayWrapper;->get()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    return-object p0
.end method


# virtual methods
.method addAudioSampleEntry(Lorg/jcodec/common/AudioFormat;)V
    .locals 9

    sget-object v0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec2fourcc:Ljava/util/Map;

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x1

    const/16 v3, 0x10

    invoke-virtual {p1}, Lorg/jcodec/common/AudioFormat;->getChannels()I

    move-result v4

    invoke-virtual {p1}, Lorg/jcodec/common/AudioFormat;->getSampleRate()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v1 .. v8}, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;->compressedAudioSampleEntry(Ljava/lang/String;IIIIIII)Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->addSampleEntry(Lorg/jcodec/containers/mp4/boxes/SampleEntry;)Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;

    return-void
.end method

.method public addFrame(Lorg/jcodec/common/model/Packet;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec:Lorg/jcodec/common/Codec;

    sget-object v1, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    if-ne v0, v1, :cond_2

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v1, p1, Lorg/jcodec/common/model/Packet;->frameType:Lorg/jcodec/common/model/Packet$FrameType;

    sget-object v2, Lorg/jcodec/common/model/Packet$FrameType;->UNKNOWN:Lorg/jcodec/common/model/Packet$FrameType;

    if-ne v1, v2, :cond_1

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Utils;->isByteBufferIDRSlice(Ljava/nio/ByteBuffer;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    goto :goto_0

    :cond_0
    sget-object v1, Lorg/jcodec/common/model/Packet$FrameType;->INTER:Lorg/jcodec/common/model/Packet$FrameType;

    :goto_0
    invoke-virtual {p1, v1}, Lorg/jcodec/common/model/Packet;->setFrameType(Lorg/jcodec/common/model/Packet$FrameType;)V

    :cond_1
    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->spsList:Ljava/util/List;

    iget-object v2, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->ppsList:Ljava/util/List;

    invoke-static {v0, v1, v2}, Lorg/jcodec/codecs/h264/H264Utils;->wipePSinplace(Ljava/nio/ByteBuffer;Ljava/util/Collection;Ljava/util/Collection;)V

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Utils;->encodeMOVPacket(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/jcodec/common/model/Packet;->createPacketWithData(Lorg/jcodec/common/model/Packet;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/Packet;

    move-result-object p1

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec:Lorg/jcodec/common/Codec;

    sget-object v1, Lorg/jcodec/common/Codec;->AAC:Lorg/jcodec/common/Codec;

    if-ne v0, v1, :cond_3

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/codecs/aac/ADTSParser;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/aac/ADTSParser$Header;

    move-result-object v1

    iput-object v1, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->adtsHeader:Lorg/jcodec/codecs/aac/ADTSParser$Header;

    invoke-static {p1, v0}, Lorg/jcodec/common/model/Packet;->createPacketWithData(Lorg/jcodec/common/model/Packet;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/Packet;

    move-result-object p1

    :cond_3
    :goto_1
    invoke-super {p0, p1}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->addFrame(Lorg/jcodec/common/model/Packet;)V

    return-void
.end method

.method public addFrameInternal(Lorg/jcodec/common/model/Packet;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->finished:Z

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "The muxer track has finished muxing"

    invoke-static {v0, v1}, Lorg/jcodec/common/Preconditions;->checkState(ZLjava/lang/Object;)V

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->_timescale:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->adtsHeader:Lorg/jcodec/codecs/aac/ADTSParser$Header;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/jcodec/codecs/aac/ADTSParser$Header;->getSampleRate()I

    move-result v0

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->_timescale:I

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getTimescale()I

    move-result v0

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->_timescale:I

    :cond_1
    :goto_0
    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->_timescale:I

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getTimescale()I

    move-result v1

    if-eq v0, v1, :cond_2

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v0

    iget v2, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->_timescale:I

    int-to-long v2, v2

    mul-long v0, v0, v2

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getTimescale()I

    move-result v2

    int-to-long v2, v2

    div-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/common/model/Packet;->setPts(J)V

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v0

    iget v2, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->_timescale:I

    int-to-long v2, v2

    mul-long v0, v0, v2

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getDuration()J

    move-result-wide v2

    div-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/common/model/Packet;->setDuration(J)V

    :cond_2
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->adtsHeader:Lorg/jcodec/codecs/aac/ADTSParser$Header;

    if-eqz v0, :cond_3

    const-wide/16 v0, 0x400

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/common/model/Packet;->setDuration(J)V

    :cond_3
    invoke-super {p0, p1, p2}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->addFrameInternal(Lorg/jcodec/common/model/Packet;I)V

    return-void
.end method

.method addVideoSampleEntry(Lorg/jcodec/common/VideoCodecMeta;)V
    .locals 3

    sget-object v0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec2fourcc:Ljava/util/Map;

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1}, Lorg/jcodec/common/VideoCodecMeta;->getSize()Lorg/jcodec/common/model/Size;

    move-result-object v1

    const-string v2, "JCodec"

    invoke-static {v0, v1, v2}, Lorg/jcodec/containers/mp4/boxes/VideoSampleEntry;->videoSampleEntry(Ljava/lang/String;Lorg/jcodec/common/model/Size;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/VideoSampleEntry;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jcodec/common/VideoCodecMeta;->getPixelAspectRatio()Lorg/jcodec/common/model/Rational;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/common/VideoCodecMeta;->getPixelAspectRatio()Lorg/jcodec/common/model/Rational;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/containers/mp4/boxes/PixelAspectExt;->createPixelAspectExt(Lorg/jcodec/common/model/Rational;)Lorg/jcodec/containers/mp4/boxes/PixelAspectExt;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/jcodec/containers/mp4/boxes/SampleEntry;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    :cond_0
    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->addSampleEntry(Lorg/jcodec/containers/mp4/boxes/SampleEntry;)Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;

    return-void
.end method

.method protected finish(Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;)Lorg/jcodec/containers/mp4/boxes/Box;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->finished:Z

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "The muxer track has finished muxing"

    invoke-static {v0, v1}, Lorg/jcodec/common/Preconditions;->checkState(ZLjava/lang/Object;)V

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->getEntries()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec:Lorg/jcodec/common/Codec;

    sget-object v1, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->spsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->spsList:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Utils;->getPicSize(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;)Lorg/jcodec/common/model/Size;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v0, v1}, Lorg/jcodec/common/VideoCodecMeta;->createSimpleVideoCodecMeta(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/VideoCodecMeta;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->addVideoSampleEntry(Lorg/jcodec/common/VideoCodecMeta;)V

    goto :goto_0

    :cond_0
    const-string v0, "CodecMP4MuxerTrack: Creating a track without sample entry"

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->setCodecPrivateIfNeeded()V

    invoke-super {p0, p1}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->finish(Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p1

    return-object p1
.end method

.method public setCodecPrivateIfNeeded()V
    .locals 4

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec:Lorg/jcodec/common/Codec;

    sget-object v1, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->spsList:Ljava/util/List;

    invoke-static {v0}, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->selectUnique(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->ppsList:Ljava/util/List;

    invoke-static {v1}, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->selectUnique(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->getEntries()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    const/4 v3, 0x4

    invoke-static {v0, v1, v3}, Lorg/jcodec/codecs/h264/H264Utils;->createAvcCFromPS(Ljava/util/List;Ljava/util/List;I)Lorg/jcodec/codecs/h264/mp4/AvcCBox;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/jcodec/containers/mp4/boxes/SampleEntry;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    goto :goto_0

    :cond_0
    const-string v0, "CodecMP4MuxerTrack: Not adding a sample entry for h.264 track, missing any SPS/PPS NAL units"

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->codec:Lorg/jcodec/common/Codec;

    sget-object v1, Lorg/jcodec/common/Codec;->AAC:Lorg/jcodec/common/Codec;

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->adtsHeader:Lorg/jcodec/codecs/aac/ADTSParser$Header;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->getEntries()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->adtsHeader:Lorg/jcodec/codecs/aac/ADTSParser$Header;

    invoke-static {v1}, Lorg/jcodec/codecs/mpeg4/mp4/EsdsBox;->fromADTS(Lorg/jcodec/codecs/aac/ADTSParser$Header;)Lorg/jcodec/codecs/mpeg4/mp4/EsdsBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/boxes/SampleEntry;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    goto :goto_0

    :cond_2
    const-string v0, "CodecMP4MuxerTrack: Not adding a sample entry for AAC track, missing any ADTS headers."

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method
