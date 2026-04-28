.class public Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrackMeta;
.super Ljava/lang/Object;
.source "MP4DemuxerTrackMeta.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromTrack(Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;)Lorg/jcodec/common/DemuxerTrackMeta;
    .locals 15

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;->getBox()Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v0

    const-class v1, Lorg/jcodec/containers/mp4/boxes/SyncSamplesBox;

    const-string v2, "mdia.minf.stbl.stss"

    invoke-static {v2}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/SyncSamplesBox;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/SyncSamplesBox;->getSyncSamples()[I

    move-result-object v1

    :goto_0
    const/4 v3, 0x0

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;->getFrameCount()J

    move-result-wide v4

    long-to-int v1, v4

    new-array v4, v1, [I

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v1, :cond_2

    aput v5, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    array-length v4, v1

    invoke-static {v1, v4}, Lorg/jcodec/platform/Platform;->copyOfInt([II)[I

    move-result-object v4

    const/4 v1, 0x0

    :goto_2
    array-length v5, v4

    if-ge v1, v5, :cond_2

    aget v5, v4, v1

    add-int/lit8 v5, v5, -0x1

    aput v5, v4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2
    move-object v10, v4

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;->getType()Lorg/jcodec/containers/mp4/MP4TrackType;

    move-result-object v1

    sget-object v4, Lorg/jcodec/containers/mp4/MP4TrackType;->VIDEO:Lorg/jcodec/containers/mp4/MP4TrackType;

    if-ne v1, v4, :cond_3

    sget-object v4, Lorg/jcodec/common/TrackType;->VIDEO:Lorg/jcodec/common/TrackType;

    :goto_3
    move-object v6, v4

    goto :goto_4

    :cond_3
    sget-object v4, Lorg/jcodec/containers/mp4/MP4TrackType;->SOUND:Lorg/jcodec/containers/mp4/MP4TrackType;

    if-ne v1, v4, :cond_4

    sget-object v4, Lorg/jcodec/common/TrackType;->AUDIO:Lorg/jcodec/common/TrackType;

    goto :goto_3

    :cond_4
    sget-object v4, Lorg/jcodec/common/TrackType;->OTHER:Lorg/jcodec/common/TrackType;

    goto :goto_3

    :goto_4
    sget-object v4, Lorg/jcodec/containers/mp4/MP4TrackType;->VIDEO:Lorg/jcodec/containers/mp4/MP4TrackType;

    if-ne v1, v4, :cond_6

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getCodedSize()Lorg/jcodec/common/model/Size;

    move-result-object v4

    invoke-static {p0}, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrackMeta;->getColorInfo(Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;)Lorg/jcodec/common/model/ColorSpace;

    move-result-object v5

    invoke-static {v4, v5}, Lorg/jcodec/common/VideoCodecMeta;->createSimpleVideoCodecMeta(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/VideoCodecMeta;

    move-result-object v4

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;->getSampleEntries()[Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    move-result-object v5

    aget-object v3, v5, v3

    const-class v5, Lorg/jcodec/containers/mp4/boxes/PixelAspectExt;

    const-string v7, "pasp"

    invoke-static {v3, v5, v7}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mp4/boxes/PixelAspectExt;

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/PixelAspectExt;->getRational()Lorg/jcodec/common/model/Rational;

    move-result-object v3

    invoke-virtual {v4, v3}, Lorg/jcodec/common/VideoCodecMeta;->setPixelAspectRatio(Lorg/jcodec/common/model/Rational;)V

    :cond_5
    move-object v14, v2

    move-object v13, v4

    goto :goto_5

    :cond_6
    sget-object v4, Lorg/jcodec/containers/mp4/MP4TrackType;->SOUND:Lorg/jcodec/containers/mp4/MP4TrackType;

    if-ne v1, v4, :cond_7

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;->getSampleEntries()[Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    move-result-object v4

    aget-object v3, v4, v3

    check-cast v3, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/common/AudioCodecMeta;->fromAudioFormat(Lorg/jcodec/common/AudioFormat;)Lorg/jcodec/common/AudioCodecMeta;

    move-result-object v3

    move-object v13, v2

    move-object v14, v3

    goto :goto_5

    :cond_7
    move-object v13, v2

    move-object v14, v13

    :goto_5
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;->getDuration()Lorg/jcodec/common/model/RationalLarge;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/common/model/RationalLarge;->getNum()J

    move-result-wide v3

    long-to-double v3, v3

    invoke-virtual {v2}, Lorg/jcodec/common/model/RationalLarge;->getDen()J

    move-result-wide v7

    long-to-double v7, v7

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    div-double v8, v3, v7

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;->getFrameCount()J

    move-result-wide v2

    invoke-static {v2, v3}, Lorg/jcodec/common/Ints;->checkedCast(J)I

    move-result v11

    new-instance v2, Lorg/jcodec/common/DemuxerTrackMeta;

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;->getFourcc()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/common/Codec;->codecByFourcc(Ljava/lang/String;)Lorg/jcodec/common/Codec;

    move-result-object v7

    invoke-static {p0}, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrackMeta;->getCodecPrivate(Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;)Ljava/nio/ByteBuffer;

    move-result-object v12

    move-object v5, v2

    invoke-direct/range {v5 .. v14}, Lorg/jcodec/common/DemuxerTrackMeta;-><init>(Lorg/jcodec/common/TrackType;Lorg/jcodec/common/Codec;D[IILjava/nio/ByteBuffer;Lorg/jcodec/common/VideoCodecMeta;Lorg/jcodec/common/AudioCodecMeta;)V

    sget-object p0, Lorg/jcodec/containers/mp4/MP4TrackType;->VIDEO:Lorg/jcodec/containers/mp4/MP4TrackType;

    if-ne v1, p0, :cond_b

    const-class p0, Lorg/jcodec/containers/mp4/boxes/TrackHeaderBox;

    const-string/jumbo v1, "tkhd"

    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p0

    check-cast p0, Lorg/jcodec/containers/mp4/boxes/TrackHeaderBox;

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrackHeaderBox;->isOrientation90()Z

    move-result v0

    if-eqz v0, :cond_8

    sget-object p0, Lorg/jcodec/common/DemuxerTrackMeta$Orientation;->D_90:Lorg/jcodec/common/DemuxerTrackMeta$Orientation;

    goto :goto_6

    :cond_8
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrackHeaderBox;->isOrientation180()Z

    move-result v0

    if-eqz v0, :cond_9

    sget-object p0, Lorg/jcodec/common/DemuxerTrackMeta$Orientation;->D_180:Lorg/jcodec/common/DemuxerTrackMeta$Orientation;

    goto :goto_6

    :cond_9
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrackHeaderBox;->isOrientation270()Z

    move-result p0

    if-eqz p0, :cond_a

    sget-object p0, Lorg/jcodec/common/DemuxerTrackMeta$Orientation;->D_270:Lorg/jcodec/common/DemuxerTrackMeta$Orientation;

    goto :goto_6

    :cond_a
    sget-object p0, Lorg/jcodec/common/DemuxerTrackMeta$Orientation;->D_0:Lorg/jcodec/common/DemuxerTrackMeta$Orientation;

    :goto_6
    invoke-virtual {v2, p0}, Lorg/jcodec/common/DemuxerTrackMeta;->setOrientation(Lorg/jcodec/common/DemuxerTrackMeta$Orientation;)V

    :cond_b
    return-object v2
.end method

.method public static getCodecPrivate(Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;)Ljava/nio/ByteBuffer;
    .locals 3

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;->getFourcc()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/Codec;->codecByFourcc(Ljava/lang/String;)Lorg/jcodec/common/Codec;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;->getSampleEntries()[Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    move-result-object p0

    aget-object p0, p0, v2

    check-cast p0, Lorg/jcodec/containers/mp4/boxes/VideoSampleEntry;

    invoke-static {p0}, Lorg/jcodec/codecs/h264/H264Utils;->parseAVCC(Lorg/jcodec/containers/mp4/boxes/VideoSampleEntry;)Lorg/jcodec/codecs/h264/mp4/AvcCBox;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/codecs/h264/H264Utils;->avcCToAnnexB(Lorg/jcodec/codecs/h264/mp4/AvcCBox;)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object v1, Lorg/jcodec/common/Codec;->AAC:Lorg/jcodec/common/Codec;

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;->getSampleEntries()[Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    move-result-object p0

    aget-object p0, p0, v2

    invoke-static {p0}, Lorg/jcodec/codecs/aac/AACUtils;->getCodecPrivate(Lorg/jcodec/containers/mp4/boxes/SampleEntry;)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method protected static getColorInfo(Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;)Lorg/jcodec/common/model/ColorSpace;
    .locals 2

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;->getFourcc()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/Codec;->codecByFourcc(Ljava/lang/String;)Lorg/jcodec/common/Codec;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;->getSampleEntries()[Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    check-cast p0, Lorg/jcodec/containers/mp4/boxes/VideoSampleEntry;

    invoke-static {p0}, Lorg/jcodec/codecs/h264/H264Utils;->parseAVCC(Lorg/jcodec/containers/mp4/boxes/VideoSampleEntry;)Lorg/jcodec/codecs/h264/mp4/AvcCBox;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/mp4/AvcCBox;->getSpsList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->getChromaFormatIdc()Lorg/jcodec/common/model/ColorSpace;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method
