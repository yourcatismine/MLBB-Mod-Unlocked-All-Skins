.class public Lorg/jcodec/containers/mp4/demuxer/CodecMP4DemuxerTrack;
.super Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;
.source "CodecMP4DemuxerTrack.java"


# instance fields
.field private avcC:Lorg/jcodec/codecs/h264/mp4/AvcCBox;

.field private codecPrivate:Ljava/nio/ByteBuffer;


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;-><init>(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/common/io/SeekableByteChannel;)V

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/CodecMP4DemuxerTrack;->getFourcc()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/common/Codec;->codecByFourcc(Ljava/lang/String;)Lorg/jcodec/common/Codec;

    move-result-object p1

    sget-object p2, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    if-ne p1, p2, :cond_0

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/CodecMP4DemuxerTrack;->getSampleEntries()[Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    move-result-object p1

    const/4 p2, 0x0

    aget-object p1, p1, p2

    check-cast p1, Lorg/jcodec/containers/mp4/boxes/VideoSampleEntry;

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils;->parseAVCC(Lorg/jcodec/containers/mp4/boxes/VideoSampleEntry;)Lorg/jcodec/codecs/h264/mp4/AvcCBox;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mp4/demuxer/CodecMP4DemuxerTrack;->avcC:Lorg/jcodec/codecs/h264/mp4/AvcCBox;

    :cond_0
    invoke-static {p0}, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrackMeta;->getCodecPrivate(Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mp4/demuxer/CodecMP4DemuxerTrack;->codecPrivate:Ljava/nio/ByteBuffer;

    return-void
.end method


# virtual methods
.method public convertPacket(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 5

    iget-object v0, p0, Lorg/jcodec/containers/mp4/demuxer/CodecMP4DemuxerTrack;->codecPrivate:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/CodecMP4DemuxerTrack;->getFourcc()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/Codec;->codecByFourcc(Ljava/lang/String;)Lorg/jcodec/common/Codec;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lorg/jcodec/containers/mp4/demuxer/CodecMP4DemuxerTrack;->avcC:Lorg/jcodec/codecs/h264/mp4/AvcCBox;

    invoke-static {p1, v0}, Lorg/jcodec/codecs/h264/H264Utils;->decodeMOVPacket(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/h264/mp4/AvcCBox;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils;->isByteBufferIDRSlice(Ljava/nio/ByteBuffer;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-array v0, v3, [Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lorg/jcodec/containers/mp4/demuxer/CodecMP4DemuxerTrack;->codecPrivate:Ljava/nio/ByteBuffer;

    aput-object v1, v0, v2

    aput-object p1, v0, v4

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->combine([Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p1

    :cond_0
    return-object p1

    :cond_1
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/CodecMP4DemuxerTrack;->getFourcc()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/Codec;->codecByFourcc(Ljava/lang/String;)Lorg/jcodec/common/Codec;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/Codec;->AAC:Lorg/jcodec/common/Codec;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lorg/jcodec/containers/mp4/demuxer/CodecMP4DemuxerTrack;->codecPrivate:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    invoke-static {v0, v4, v4, v1}, Lorg/jcodec/codecs/aac/AACUtils;->streamInfoToADTS(Ljava/nio/ByteBuffer;ZII)Lorg/jcodec/codecs/aac/ADTSParser$Header;

    move-result-object v0

    const/4 v1, 0x7

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/jcodec/codecs/aac/ADTSParser;->write(Lorg/jcodec/codecs/aac/ADTSParser$Header;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    new-array v0, v3, [Ljava/nio/ByteBuffer;

    aput-object v1, v0, v2

    aput-object p1, v0, v4

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->combine([Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p1

    :cond_2
    return-object p1
.end method
