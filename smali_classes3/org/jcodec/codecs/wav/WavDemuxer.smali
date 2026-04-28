.class public Lorg/jcodec/codecs/wav/WavDemuxer;
.super Ljava/lang/Object;
.source "WavDemuxer.java"

# interfaces
.implements Lorg/jcodec/common/Demuxer;
.implements Lorg/jcodec/common/DemuxerTrack;


# static fields
.field private static final FRAMES_PER_PKT:I = 0x400


# instance fields
.field private ch:Lorg/jcodec/common/io/SeekableByteChannel;

.field private dataSize:J

.field private frameNo:I

.field private frameSize:S

.field private header:Lorg/jcodec/codecs/wav/WavHeader;

.field private pts:J


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {p1}, Lorg/jcodec/codecs/wav/WavHeader;->readChannel(Ljava/nio/channels/ReadableByteChannel;)Lorg/jcodec/codecs/wav/WavHeader;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->header:Lorg/jcodec/codecs/wav/WavHeader;

    invoke-interface {p1}, Lorg/jcodec/common/io/SeekableByteChannel;->size()J

    move-result-wide v0

    invoke-interface {p1}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v2

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->dataSize:J

    iget-object p1, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->header:Lorg/jcodec/codecs/wav/WavHeader;

    invoke-virtual {p1}, Lorg/jcodec/codecs/wav/WavHeader;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/common/AudioFormat;->getFrameSize()S

    move-result p1

    iput-short p1, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->frameSize:S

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

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->close()V

    return-void
.end method

.method public getAudioTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/codecs/wav/WavDemuxer;->getTracks()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getMeta()Lorg/jcodec/common/DemuxerTrackMeta;
    .locals 12

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->header:Lorg/jcodec/codecs/wav/WavHeader;

    invoke-virtual {v0}, Lorg/jcodec/codecs/wav/WavHeader;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/AudioCodecMeta;->fromAudioFormat(Lorg/jcodec/common/AudioFormat;)Lorg/jcodec/common/AudioCodecMeta;

    move-result-object v10

    iget-wide v1, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->dataSize:J

    invoke-virtual {v0}, Lorg/jcodec/common/AudioFormat;->getFrameSize()S

    move-result v3

    int-to-long v3, v3

    div-long/2addr v1, v3

    new-instance v11, Lorg/jcodec/common/DemuxerTrackMeta;

    sget-object v3, Lorg/jcodec/common/TrackType;->AUDIO:Lorg/jcodec/common/TrackType;

    sget-object v4, Lorg/jcodec/common/Codec;->PCM:Lorg/jcodec/common/Codec;

    long-to-double v5, v1

    invoke-virtual {v0}, Lorg/jcodec/common/AudioFormat;->getFrameRate()I

    move-result v0

    int-to-double v7, v0

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v5, v7

    const/4 v0, 0x0

    long-to-int v7, v1

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v1, v11

    move-object v2, v3

    move-object v3, v4

    move-wide v4, v5

    move-object v6, v0

    invoke-direct/range {v1 .. v10}, Lorg/jcodec/common/DemuxerTrackMeta;-><init>(Lorg/jcodec/common/TrackType;Lorg/jcodec/common/Codec;D[IILjava/nio/ByteBuffer;Lorg/jcodec/common/VideoCodecMeta;Lorg/jcodec/common/AudioCodecMeta;)V

    return-object v11
.end method

.method public getTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public getVideoTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public nextFrame()Lorg/jcodec/common/model/Packet;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    iget-short v1, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->frameSize:S

    mul-int/lit16 v1, v1, 0x400

    invoke-static {v0, v1}, Lorg/jcodec/common/io/NIOUtils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    iget-wide v3, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->pts:J

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    iget-short v1, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->frameSize:S

    div-int/2addr v0, v1

    iget-wide v5, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->pts:J

    int-to-long v0, v0

    add-long/2addr v5, v0

    iput-wide v5, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->pts:J

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->header:Lorg/jcodec/codecs/wav/WavHeader;

    invoke-virtual {v0}, Lorg/jcodec/codecs/wav/WavHeader;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/AudioFormat;->getFrameRate()I

    move-result v5

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    iget-short v1, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->frameSize:S

    div-int/2addr v0, v1

    int-to-long v6, v0

    iget v0, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->frameNo:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/jcodec/codecs/wav/WavDemuxer;->frameNo:I

    int-to-long v8, v0

    sget-object v10, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lorg/jcodec/common/model/Packet;->createPacket(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;)Lorg/jcodec/common/model/Packet;

    move-result-object v0

    return-object v0
.end method
