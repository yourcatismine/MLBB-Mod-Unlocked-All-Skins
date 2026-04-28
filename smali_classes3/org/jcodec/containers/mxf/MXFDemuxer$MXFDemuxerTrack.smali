.class public Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;
.super Ljava/lang/Object;
.source "MXFDemuxer.java"

# interfaces
.implements Lorg/jcodec/common/SeekableDemuxerTrack;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mxf/MXFDemuxer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MXFDemuxerTrack"
.end annotation


# instance fields
.field private audio:Z

.field private audioFrameDuration:I

.field private audioTimescale:I

.field private codec:Lorg/jcodec/containers/mxf/MXFCodec;

.field private dataLen:I

.field private demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

.field private descriptor:Lorg/jcodec/containers/mxf/model/GenericDescriptor;

.field private essenceUL:Lorg/jcodec/containers/mxf/model/UL;

.field private frameNo:I

.field private indexSegmentIdx:I

.field private indexSegmentSubIdx:I

.field private partEssenceOffset:J

.field private partIdx:I

.field private pts:J

.field private track:Lorg/jcodec/containers/mxf/model/TimelineTrack;

.field private video:Z


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mxf/MXFDemuxer;Lorg/jcodec/containers/mxf/model/UL;Lorg/jcodec/containers/mxf/model/TimelineTrack;Lorg/jcodec/containers/mxf/model/GenericDescriptor;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iput-object p2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->essenceUL:Lorg/jcodec/containers/mxf/model/UL;

    iput-object p3, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->track:Lorg/jcodec/containers/mxf/model/TimelineTrack;

    iput-object p4, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->descriptor:Lorg/jcodec/containers/mxf/model/GenericDescriptor;

    instance-of p2, p4, Lorg/jcodec/containers/mxf/model/GenericPictureEssenceDescriptor;

    const/4 p3, 0x1

    if-eqz p2, :cond_0

    iput-boolean p3, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->video:Z

    goto :goto_0

    :cond_0
    instance-of p2, p4, Lorg/jcodec/containers/mxf/model/GenericSoundEssenceDescriptor;

    if-eqz p2, :cond_1

    iput-boolean p3, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->audio:Z

    :cond_1
    :goto_0
    invoke-direct {p0}, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->resolveCodec()Lorg/jcodec/containers/mxf/MXFCodec;

    move-result-object p2

    iput-object p2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->codec:Lorg/jcodec/containers/mxf/MXFCodec;

    if-nez p2, :cond_2

    instance-of p2, p4, Lorg/jcodec/containers/mxf/model/WaveAudioDescriptor;

    if-eqz p2, :cond_3

    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Track type: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->video:Z

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p3, ", "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p3, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->audio:Z

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    iget-boolean p2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->audio:Z

    if-eqz p2, :cond_3

    instance-of p2, p4, Lorg/jcodec/containers/mxf/model/WaveAudioDescriptor;

    if-eqz p2, :cond_3

    check-cast p4, Lorg/jcodec/containers/mxf/model/WaveAudioDescriptor;

    iget-object p1, p1, Lorg/jcodec/containers/mxf/MXFDemuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->cacheAudioFrameSizes(Lorg/jcodec/common/io/SeekableByteChannel;)V

    iget p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->dataLen:I

    invoke-virtual {p4}, Lorg/jcodec/containers/mxf/model/WaveAudioDescriptor;->getQuantizationBits()I

    move-result p2

    shr-int/lit8 p2, p2, 0x3

    invoke-virtual {p4}, Lorg/jcodec/containers/mxf/model/WaveAudioDescriptor;->getChannelCount()I

    move-result p3

    mul-int p2, p2, p3

    div-int/2addr p1, p2

    iput p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->audioFrameDuration:I

    invoke-virtual {p4}, Lorg/jcodec/containers/mxf/model/WaveAudioDescriptor;->getAudioSamplingRate()Lorg/jcodec/common/model/Rational;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Rational;->scalar()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->audioTimescale:I

    :cond_3
    return-void
.end method

.method private cacheAudioFrameSizes(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget-object v0, v0, Lorg/jcodec/containers/mxf/MXFDemuxer;->partitions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mxf/model/MXFPartition;

    invoke-virtual {v1}, Lorg/jcodec/containers/mxf/model/MXFPartition;->getEssenceLength()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    invoke-virtual {v1}, Lorg/jcodec/containers/mxf/model/MXFPartition;->getEssenceFilePos()J

    move-result-wide v1

    invoke-interface {p1, v1, v2}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    :cond_1
    invoke-static {p1}, Lorg/jcodec/containers/mxf/model/KLV;->readKL(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mxf/model/KLV;

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    invoke-interface {p1}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v2

    iget-wide v4, v1, Lorg/jcodec/containers/mxf/model/KLV;->len:J

    add-long/2addr v2, v4

    invoke-interface {p1, v2, v3}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->essenceUL:Lorg/jcodec/containers/mxf/model/UL;

    iget-object v3, v1, Lorg/jcodec/containers/mxf/model/KLV;->key:Lorg/jcodec/containers/mxf/model/UL;

    invoke-virtual {v2, v3}, Lorg/jcodec/containers/mxf/model/UL;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    :goto_0
    if-eqz v1, :cond_0

    iget-object v2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->essenceUL:Lorg/jcodec/containers/mxf/model/UL;

    iget-object v3, v1, Lorg/jcodec/containers/mxf/model/KLV;->key:Lorg/jcodec/containers/mxf/model/UL;

    invoke-virtual {v2, v3}, Lorg/jcodec/containers/mxf/model/UL;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-wide v0, v1, Lorg/jcodec/containers/mxf/model/KLV;->len:J

    long-to-int p1, v0

    iput p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->dataLen:I

    :cond_3
    return-void
.end method

.method private resolveCodec()Lorg/jcodec/containers/mxf/MXFCodec;
    .locals 6

    iget-boolean v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->video:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->descriptor:Lorg/jcodec/containers/mxf/model/GenericDescriptor;

    check-cast v0, Lorg/jcodec/containers/mxf/model/GenericPictureEssenceDescriptor;

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/GenericPictureEssenceDescriptor;->getPictureEssenceCoding()Lorg/jcodec/containers/mxf/model/UL;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->audio:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->descriptor:Lorg/jcodec/containers/mxf/model/GenericDescriptor;

    check-cast v0, Lorg/jcodec/containers/mxf/model/GenericSoundEssenceDescriptor;

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/GenericSoundEssenceDescriptor;->getSoundEssenceCompression()Lorg/jcodec/containers/mxf/model/UL;

    move-result-object v0

    :goto_0
    invoke-static {}, Lorg/jcodec/containers/mxf/MXFCodec;->values()[Lorg/jcodec/containers/mxf/MXFCodec;

    move-result-object v2

    const/4 v3, 0x0

    :goto_1
    array-length v4, v2

    if-ge v3, v4, :cond_2

    aget-object v4, v2, v3

    invoke-virtual {v4}, Lorg/jcodec/containers/mxf/MXFCodec;->getUl()Lorg/jcodec/containers/mxf/model/UL;

    move-result-object v5

    invoke-virtual {v5, v0}, Lorg/jcodec/containers/mxf/model/UL;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    return-object v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unknown codec: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    :cond_3
    return-object v1
.end method


# virtual methods
.method public getCodec()Lorg/jcodec/containers/mxf/MXFCodec;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->codec:Lorg/jcodec/containers/mxf/MXFCodec;

    return-object v0
.end method

.method public getCurFrame()J
    .locals 2

    iget v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->frameNo:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public getDescriptor()Lorg/jcodec/containers/mxf/model/GenericDescriptor;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->descriptor:Lorg/jcodec/containers/mxf/model/GenericDescriptor;

    return-object v0
.end method

.method public getDuration()D
    .locals 2

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget-wide v0, v0, Lorg/jcodec/containers/mxf/MXFDemuxer;->duration:D

    return-wide v0
.end method

.method public getEditRate()Lorg/jcodec/common/model/Rational;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->track:Lorg/jcodec/containers/mxf/model/TimelineTrack;

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/TimelineTrack;->getEditRate()Lorg/jcodec/common/model/Rational;

    move-result-object v0

    return-object v0
.end method

.method public getEssenceUL()Lorg/jcodec/containers/mxf/model/UL;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->essenceUL:Lorg/jcodec/containers/mxf/model/UL;

    return-object v0
.end method

.method public getMeta()Lorg/jcodec/common/DemuxerTrackMeta;
    .locals 12

    iget-boolean v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->video:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->descriptor:Lorg/jcodec/containers/mxf/model/GenericDescriptor;

    check-cast v0, Lorg/jcodec/containers/mxf/model/GenericPictureEssenceDescriptor;

    new-instance v1, Lorg/jcodec/common/model/Size;

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/GenericPictureEssenceDescriptor;->getStoredWidth()I

    move-result v2

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/GenericPictureEssenceDescriptor;->getStoredHeight()I

    move-result v0

    invoke-direct {v1, v2, v0}, Lorg/jcodec/common/model/Size;-><init>(II)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iget-boolean v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->video:Z

    if-eqz v0, :cond_1

    sget-object v0, Lorg/jcodec/common/TrackType;->VIDEO:Lorg/jcodec/common/TrackType;

    :goto_1
    move-object v3, v0

    goto :goto_2

    :cond_1
    iget-boolean v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->audio:Z

    if-eqz v0, :cond_2

    sget-object v0, Lorg/jcodec/common/TrackType;->AUDIO:Lorg/jcodec/common/TrackType;

    goto :goto_1

    :cond_2
    sget-object v0, Lorg/jcodec/common/TrackType;->OTHER:Lorg/jcodec/common/TrackType;

    goto :goto_1

    :goto_2
    new-instance v0, Lorg/jcodec/common/DemuxerTrackMeta;

    invoke-virtual {p0}, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->getCodec()Lorg/jcodec/containers/mxf/MXFCodec;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/containers/mxf/MXFCodec;->getCodec()Lorg/jcodec/common/Codec;

    move-result-object v4

    iget-object v2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget-wide v5, v2, Lorg/jcodec/containers/mxf/MXFDemuxer;->duration:D

    const/4 v7, 0x0

    iget-object v2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget v8, v2, Lorg/jcodec/containers/mxf/MXFDemuxer;->totalFrames:I

    const/4 v9, 0x0

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v1, v2}, Lorg/jcodec/common/VideoCodecMeta;->createSimpleVideoCodecMeta(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/VideoCodecMeta;

    move-result-object v10

    const/4 v11, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v11}, Lorg/jcodec/common/DemuxerTrackMeta;-><init>(Lorg/jcodec/common/TrackType;Lorg/jcodec/common/Codec;D[IILjava/nio/ByteBuffer;Lorg/jcodec/common/VideoCodecMeta;Lorg/jcodec/common/AudioCodecMeta;)V

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->track:Lorg/jcodec/containers/mxf/model/TimelineTrack;

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/TimelineTrack;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNumFrames()I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget v0, v0, Lorg/jcodec/containers/mxf/MXFDemuxer;->totalFrames:I

    return v0
.end method

.method public getTrackId()I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->track:Lorg/jcodec/containers/mxf/model/TimelineTrack;

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/TimelineTrack;->getTrackId()I

    move-result v0

    return v0
.end method

.method public gotoFrame(J)Z
    .locals 4

    iget v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->frameNo:I

    int-to-long v0, v0

    const/4 v2, 0x1

    cmp-long v3, p1, v0

    if-nez v3, :cond_0

    return v2

    :cond_0
    long-to-int p2, p1

    iput p2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentSubIdx:I

    const/4 p1, 0x0

    iput p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentIdx:I

    :goto_0
    iget p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentIdx:I

    iget-object p2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget-object p2, p2, Lorg/jcodec/containers/mxf/MXFDemuxer;->indexSegments:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_1

    iget p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentSubIdx:I

    int-to-long p1, p1

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget-object v0, v0, Lorg/jcodec/containers/mxf/MXFDemuxer;->indexSegments:Ljava/util/List;

    iget v1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentIdx:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mxf/model/IndexSegment;

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/IndexSegment;->getIndexDuration()J

    move-result-wide v0

    cmp-long v3, p1, v0

    if-ltz v3, :cond_1

    iget p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentSubIdx:I

    int-to-long p1, p1

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget-object v0, v0, Lorg/jcodec/containers/mxf/MXFDemuxer;->indexSegments:Ljava/util/List;

    iget v1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentIdx:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mxf/model/IndexSegment;

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/IndexSegment;->getIndexDuration()J

    move-result-wide v0

    sub-long/2addr p1, v0

    long-to-int p2, p1

    iput p2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentSubIdx:I

    iget p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentIdx:I

    add-int/2addr p1, v2

    iput p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentIdx:I

    goto :goto_0

    :cond_1
    iget p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentSubIdx:I

    iget-object p2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget-object p2, p2, Lorg/jcodec/containers/mxf/MXFDemuxer;->indexSegments:Ljava/util/List;

    iget v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentIdx:I

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/jcodec/containers/mxf/model/IndexSegment;

    invoke-virtual {p2}, Lorg/jcodec/containers/mxf/model/IndexSegment;->getIndexDuration()J

    move-result-wide v0

    long-to-int p2, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentSubIdx:I

    return v2
.end method

.method public gotoSyncFrame(J)Z
    .locals 2

    invoke-virtual {p0, p1, p2}, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->gotoFrame(J)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget-object v0, v0, Lorg/jcodec/containers/mxf/MXFDemuxer;->indexSegments:Ljava/util/List;

    iget v1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentIdx:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mxf/model/IndexSegment;

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/IndexSegment;->getIe()Lorg/jcodec/containers/mxf/model/IndexEntries;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/IndexEntries;->getKeyFrameOff()[B

    move-result-object v0

    iget v1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentSubIdx:I

    aget-byte v0, v0, v1

    int-to-long v0, v0

    add-long/2addr p1, v0

    invoke-virtual {p0, p1, p2}, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->gotoFrame(J)Z

    move-result p1

    return p1
.end method

.method public isAudio()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->audio:Z

    return v0
.end method

.method public isVideo()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->video:Z

    return v0
.end method

.method public nextFrame()Lorg/jcodec/common/model/Packet;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v10, p0

    iget v0, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentIdx:I

    iget-object v1, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget-object v1, v1, Lorg/jcodec/containers/mxf/MXFDemuxer;->indexSegments:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    iget-object v0, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget-object v0, v0, Lorg/jcodec/containers/mxf/MXFDemuxer;->indexSegments:Ljava/util/List;

    iget v1, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentIdx:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mxf/model/IndexSegment;

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/IndexSegment;->getIe()Lorg/jcodec/containers/mxf/model/IndexEntries;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/containers/mxf/model/IndexEntries;->getFileOff()[J

    move-result-object v11

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/IndexSegment;->getIndexEditRateNum()I

    move-result v12

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/IndexSegment;->getIndexEditRateDen()I

    move-result v13

    iget v1, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentSubIdx:I

    aget-wide v1, v11, v1

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/IndexSegment;->getIe()Lorg/jcodec/containers/mxf/model/IndexEntries;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jcodec/containers/mxf/model/IndexEntries;->getDisplayOff()[B

    move-result-object v3

    iget v4, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentSubIdx:I

    aget-byte v3, v3, v4

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/IndexSegment;->getIe()Lorg/jcodec/containers/mxf/model/IndexEntries;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/IndexEntries;->getKeyFrameOff()[B

    move-result-object v0

    iget v4, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentSubIdx:I

    aget-byte v0, v0, v4

    const/4 v14, 0x0

    const/4 v15, 0x1

    if-nez v0, :cond_1

    const/4 v9, 0x1

    goto :goto_0

    :cond_1
    const/4 v9, 0x0

    :goto_0
    iget-wide v4, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->partEssenceOffset:J

    iget-object v0, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget-object v0, v0, Lorg/jcodec/containers/mxf/MXFDemuxer;->partitions:Ljava/util/List;

    iget v6, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->partIdx:I

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mxf/model/MXFPartition;

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/MXFPartition;->getEssenceLength()J

    move-result-wide v6

    add-long/2addr v4, v6

    cmp-long v0, v1, v4

    if-ltz v0, :cond_2

    iget v0, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->partIdx:I

    iget-object v4, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget-object v4, v4, Lorg/jcodec/containers/mxf/MXFDemuxer;->partitions:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v15

    if-ge v0, v4, :cond_2

    iget-wide v4, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->partEssenceOffset:J

    iget-object v0, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget-object v0, v0, Lorg/jcodec/containers/mxf/MXFDemuxer;->partitions:Ljava/util/List;

    iget v6, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->partIdx:I

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mxf/model/MXFPartition;

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/MXFPartition;->getEssenceLength()J

    move-result-wide v6

    add-long/2addr v4, v6

    iput-wide v4, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->partEssenceOffset:J

    iget v0, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->partIdx:I

    add-int/2addr v0, v15

    iput v0, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->partIdx:I

    goto :goto_0

    :cond_2
    iget-wide v4, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->partEssenceOffset:J

    sub-long/2addr v1, v4

    iget-object v0, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget-object v0, v0, Lorg/jcodec/containers/mxf/MXFDemuxer;->partitions:Ljava/util/List;

    iget v4, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->partIdx:I

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mxf/model/MXFPartition;

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/MXFPartition;->getEssenceFilePos()J

    move-result-wide v4

    add-long/2addr v1, v4

    iget-boolean v0, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->audio:Z

    if-nez v0, :cond_3

    iget v4, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->dataLen:I

    iget-wide v5, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->pts:J

    mul-int v3, v3, v13

    int-to-long v7, v3

    add-long/2addr v5, v7

    iget v8, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->frameNo:I

    add-int/lit8 v0, v8, 0x1

    iput v0, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->frameNo:I

    move-object/from16 v0, p0

    move v3, v4

    move-wide v4, v5

    move v6, v12

    move v7, v13

    invoke-virtual/range {v0 .. v9}, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->readPacket(JIJIIIZ)Lorg/jcodec/containers/mxf/MXFDemuxer$MXFPacket;

    move-result-object v0

    iget-wide v1, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->pts:J

    int-to-long v3, v13

    add-long/2addr v1, v3

    iput-wide v1, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->pts:J

    goto :goto_1

    :cond_3
    iget v3, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->dataLen:I

    iget-wide v4, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->pts:J

    iget v6, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->audioTimescale:I

    iget v7, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->audioFrameDuration:I

    iget v8, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->frameNo:I

    add-int/lit8 v0, v8, 0x1

    iput v0, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->frameNo:I

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v9}, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->readPacket(JIJIIIZ)Lorg/jcodec/containers/mxf/MXFDemuxer$MXFPacket;

    move-result-object v0

    iget-wide v1, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->pts:J

    iget v3, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->audioFrameDuration:I

    int-to-long v3, v3

    add-long/2addr v1, v3

    iput-wide v1, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->pts:J

    :goto_1
    iget v1, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentSubIdx:I

    add-int/2addr v1, v15

    iput v1, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentSubIdx:I

    array-length v2, v11

    if-lt v1, v2, :cond_4

    iget v1, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentIdx:I

    add-int/2addr v1, v15

    iput v1, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentIdx:I

    iput v14, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentSubIdx:I

    iget v2, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->dataLen:I

    if-nez v2, :cond_4

    iget-object v2, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget-object v2, v2, Lorg/jcodec/containers/mxf/MXFDemuxer;->indexSegments:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    iget-object v1, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget-object v1, v1, Lorg/jcodec/containers/mxf/MXFDemuxer;->indexSegments:Ljava/util/List;

    iget v2, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->indexSegmentIdx:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mxf/model/IndexSegment;

    iget-wide v2, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->pts:J

    invoke-virtual {v1}, Lorg/jcodec/containers/mxf/model/IndexSegment;->getIndexEditRateNum()I

    move-result v1

    int-to-long v4, v1

    mul-long v2, v2, v4

    int-to-long v4, v12

    div-long/2addr v2, v4

    iput-wide v2, v10, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->pts:J

    :cond_4
    return-object v0
.end method

.method public readPacket(JIJIIIZ)Lorg/jcodec/containers/mxf/MXFDemuxer$MXFPacket;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    iget-object v0, v1, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->demuxer:Lorg/jcodec/containers/mxf/MXFDemuxer;

    iget-object v2, v0, Lorg/jcodec/containers/mxf/MXFDemuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    monitor-enter v2

    move-wide/from16 v14, p1

    :try_start_0
    invoke-interface {v2, v14, v15}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {v2}, Lorg/jcodec/containers/mxf/model/KLV;->readKL(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mxf/model/KLV;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_0

    iget-object v3, v1, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->essenceUL:Lorg/jcodec/containers/mxf/model/UL;

    iget-object v4, v0, Lorg/jcodec/containers/mxf/model/KLV;->key:Lorg/jcodec/containers/mxf/model/UL;

    invoke-virtual {v3, v4}, Lorg/jcodec/containers/mxf/model/UL;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-interface {v2}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v3

    iget-wide v5, v0, Lorg/jcodec/containers/mxf/model/KLV;->len:J

    add-long/2addr v3, v5

    invoke-interface {v2, v3, v4}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {v2}, Lorg/jcodec/containers/mxf/model/KLV;->readKL(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mxf/model/KLV;

    move-result-object v0

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_2

    iget-object v3, v1, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->essenceUL:Lorg/jcodec/containers/mxf/model/UL;

    iget-object v4, v0, Lorg/jcodec/containers/mxf/model/KLV;->key:Lorg/jcodec/containers/mxf/model/UL;

    invoke-virtual {v3, v4}, Lorg/jcodec/containers/mxf/model/UL;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    new-instance v17, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFPacket;

    iget-wide v3, v0, Lorg/jcodec/containers/mxf/model/KLV;->len:J

    long-to-int v0, v3

    invoke-static {v2, v0}, Lorg/jcodec/common/io/NIOUtils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v4

    move/from16 v0, p7

    int-to-long v8, v0

    move/from16 v0, p8

    int-to-long v10, v0

    if-eqz p9, :cond_1

    sget-object v0, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    goto :goto_1

    :cond_1
    sget-object v0, Lorg/jcodec/common/model/Packet$FrameType;->INTER:Lorg/jcodec/common/model/Packet$FrameType;

    :goto_1
    move-object v12, v0

    const/4 v13, 0x0

    move-object/from16 v3, v17

    move-wide/from16 v5, p4

    move/from16 v7, p6

    move-wide/from16 v14, p1

    move/from16 v16, p3

    invoke-direct/range {v3 .. v16}, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFPacket;-><init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;JI)V

    goto :goto_2

    :cond_2
    const/16 v17, 0x0

    :goto_2
    monitor-exit v2

    return-object v17

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method

.method public seek(D)V
    .locals 0

    new-instance p1, Lorg/jcodec/api/NotSupportedException;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/String;

    invoke-direct {p1, p2}, Lorg/jcodec/api/NotSupportedException;-><init>([Ljava/lang/String;)V

    throw p1
.end method
