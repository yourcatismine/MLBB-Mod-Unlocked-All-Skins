.class public Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;
.super Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;
.source "TimecodeMP4MuxerTrack.java"


# instance fields
.field private firstTimecode:Lorg/jcodec/common/model/TapeTimecode;

.field private fpsEstimate:I

.field private gop:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/common/model/Packet;",
            ">;"
        }
    .end annotation
.end field

.field private lower:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/Edit;",
            ">;"
        }
    .end annotation
.end field

.field private prevTimecode:Lorg/jcodec/common/model/TapeTimecode;

.field private sampleDuration:J

.field private samplePts:J

.field private tcFrames:I


# direct methods
.method public constructor <init>(I)V
    .locals 2

    sget-object v0, Lorg/jcodec/containers/mp4/MP4TrackType;->TIMECODE:Lorg/jcodec/containers/mp4/MP4TrackType;

    sget-object v1, Lorg/jcodec/common/Codec;->TIMECODE:Lorg/jcodec/common/Codec;

    invoke-direct {p0, p1, v0, v1}, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;-><init>(ILorg/jcodec/containers/mp4/MP4TrackType;Lorg/jcodec/common/Codec;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->lower:Ljava/util/List;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->gop:Ljava/util/List;

    return-void
.end method

.method private addTimecodeInt(Lorg/jcodec/common/model/Packet;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getTapeTimecode()Lorg/jcodec/common/model/TapeTimecode;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->prevTimecode:Lorg/jcodec/common/model/TapeTimecode;

    invoke-direct {p0, v1, v0}, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->isGap(Lorg/jcodec/common/model/TapeTimecode;Lorg/jcodec/common/model/TapeTimecode;)Z

    move-result v1

    iput-object v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->prevTimecode:Lorg/jcodec/common/model/TapeTimecode;

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->outTimecodeSample()V

    iput-object v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->firstTimecode:Lorg/jcodec/common/model/TapeTimecode;

    invoke-virtual {v0}, Lorg/jcodec/common/model/TapeTimecode;->isDropFrame()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1e

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->fpsEstimate:I

    iget-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->samplePts:J

    iget-wide v2, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->sampleDuration:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->samplePts:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->sampleDuration:J

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->tcFrames:I

    :cond_1
    iget-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->sampleDuration:J

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getDuration()J

    move-result-wide v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->sampleDuration:J

    iget p1, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->tcFrames:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->tcFrames:I

    return-void
.end method

.method private isGap(Lorg/jcodec/common/model/TapeTimecode;Lorg/jcodec/common/model/TapeTimecode;)Z
    .locals 3

    const/4 v0, 0x1

    if-nez p1, :cond_0

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_3

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lorg/jcodec/common/model/TapeTimecode;->isDropFrame()Z

    move-result v1

    invoke-virtual {p2}, Lorg/jcodec/common/model/TapeTimecode;->isDropFrame()Z

    move-result v2

    if-eq v1, v2, :cond_2

    goto :goto_0

    :cond_2
    invoke-direct {p0, p1, p2}, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->isTimeGap(Lorg/jcodec/common/model/TapeTimecode;Lorg/jcodec/common/model/TapeTimecode;)Z

    move-result v0

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isTimeGap(Lorg/jcodec/common/model/TapeTimecode;Lorg/jcodec/common/model/TapeTimecode;)Z
    .locals 5

    invoke-static {p2}, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->toSec(Lorg/jcodec/common/model/TapeTimecode;)I

    move-result v0

    invoke-static {p1}, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->toSec(Lorg/jcodec/common/model/TapeTimecode;)I

    move-result v1

    sub-int v1, v0, v1

    const/4 v2, -0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v1, :cond_1

    invoke-virtual {p2}, Lorg/jcodec/common/model/TapeTimecode;->getFrame()B

    move-result p2

    invoke-virtual {p1}, Lorg/jcodec/common/model/TapeTimecode;->getFrame()B

    move-result p1

    sub-int/2addr p2, p1

    iget p1, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->fpsEstimate:I

    if-eq p1, v2, :cond_0

    add-int/2addr p2, p1

    rem-int/2addr p2, p1

    :cond_0
    if-eq p2, v3, :cond_2

    goto :goto_1

    :cond_1
    if-ne v1, v3, :cond_5

    iget v1, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->fpsEstimate:I

    if-ne v1, v2, :cond_3

    invoke-virtual {p2}, Lorg/jcodec/common/model/TapeTimecode;->getFrame()B

    move-result p2

    if-nez p2, :cond_5

    invoke-virtual {p1}, Lorg/jcodec/common/model/TapeTimecode;->getFrame()B

    move-result p1

    add-int/2addr p1, v3

    iput p1, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->fpsEstimate:I

    :cond_2
    const/4 v3, 0x0

    goto :goto_1

    :cond_3
    invoke-virtual {p2}, Lorg/jcodec/common/model/TapeTimecode;->isDropFrame()Z

    move-result v1

    if-eqz v1, :cond_4

    rem-int/lit8 v1, v0, 0x3c

    if-nez v1, :cond_4

    rem-int/lit16 v0, v0, 0x258

    if-eqz v0, :cond_4

    const/4 v0, 0x2

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p2}, Lorg/jcodec/common/model/TapeTimecode;->getFrame()B

    move-result p2

    if-ne p2, v0, :cond_5

    invoke-virtual {p1}, Lorg/jcodec/common/model/TapeTimecode;->getFrame()B

    move-result p1

    iget p2, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->fpsEstimate:I

    sub-int/2addr p2, v3

    if-eq p1, p2, :cond_2

    :cond_5
    :goto_1
    return v3
.end method

.method private outTimecodeSample()V
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-wide v1, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->sampleDuration:J

    const-wide/16 v3, 0x0

    cmp-long v0, v1, v3

    if-lez v0, :cond_2

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->firstTimecode:Lorg/jcodec/common/model/TapeTimecode;

    if-eqz v0, :cond_1

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->fpsEstimate:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->prevTimecode:Lorg/jcodec/common/model/TapeTimecode;

    invoke-virtual {v0}, Lorg/jcodec/common/model/TapeTimecode;->getFrame()B

    move-result v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->fpsEstimate:I

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->firstTimecode:Lorg/jcodec/common/model/TapeTimecode;

    invoke-virtual {v0}, Lorg/jcodec/common/model/TapeTimecode;->isDropFrame()Z

    move-result v0

    iget v1, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->_timescale:I

    iget-wide v2, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->sampleDuration:J

    iget v4, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->tcFrames:I

    int-to-long v4, v4

    div-long/2addr v2, v4

    long-to-int v3, v2

    iget v2, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->fpsEstimate:I

    invoke-static {v0, v1, v3, v2}, Lorg/jcodec/containers/mp4/boxes/TimecodeSampleEntry;->createTimecodeSampleEntry(IIII)Lorg/jcodec/containers/mp4/boxes/TimecodeSampleEntry;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->sampleEntries:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->firstTimecode:Lorg/jcodec/common/model/TapeTimecode;

    iget v2, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->fpsEstimate:I

    invoke-direct {p0, v0, v2}, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->toCounter(Lorg/jcodec/common/model/TapeTimecode;I)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-wide v2, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->samplePts:J

    iget v4, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->_timescale:I

    iget-wide v5, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->sampleDuration:J

    const-wide/16 v7, 0x0

    sget-object v9, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    const/4 v10, 0x0

    const/4 v11, 0x0

    iget-wide v12, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->samplePts:J

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->sampleEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v14, v0, -0x1

    invoke-static/range {v1 .. v14}, Lorg/jcodec/containers/mp4/MP4Packet;->createMP4Packet(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;IJI)Lorg/jcodec/containers/mp4/MP4Packet;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->addFrame(Lorg/jcodec/common/model/Packet;)V

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->lower:Ljava/util/List;

    new-instance v7, Lorg/jcodec/containers/mp4/boxes/Edit;

    iget-wide v2, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->sampleDuration:J

    iget-wide v4, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->samplePts:J

    const/high16 v6, 0x3f800000    # 1.0f

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lorg/jcodec/containers/mp4/boxes/Edit;-><init>(JJF)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    iget-object v6, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->lower:Ljava/util/List;

    new-instance v7, Lorg/jcodec/containers/mp4/boxes/Edit;

    const-wide/16 v3, -0x1

    const/high16 v5, 0x3f800000    # 1.0f

    move-object v0, v7

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/containers/mp4/boxes/Edit;-><init>(JJF)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method private processGop()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->gop:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->gop:Ljava/util/List;

    invoke-direct {p0, v0}, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->sortByDisplay(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/common/model/Packet;

    invoke-direct {p0, v1}, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->addTimecodeInt(Lorg/jcodec/common/model/Packet;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->gop:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    :cond_1
    return-void
.end method

.method private sortByDisplay(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jcodec/common/model/Packet;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/jcodec/common/model/Packet;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance p1, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack$1;

    invoke-direct {p1, p0}, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack$1;-><init>(Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;)V

    invoke-static {v0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method private toCounter(Lorg/jcodec/common/model/TapeTimecode;I)I
    .locals 9

    invoke-static {p1}, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->toSec(Lorg/jcodec/common/model/TapeTimecode;)I

    move-result v0

    mul-int v0, v0, p2

    invoke-virtual {p1}, Lorg/jcodec/common/model/TapeTimecode;->getFrame()B

    move-result p2

    add-int/2addr v0, p2

    invoke-virtual {p1}, Lorg/jcodec/common/model/TapeTimecode;->isDropFrame()Z

    move-result p1

    if-eqz p1, :cond_0

    div-int/lit16 p1, v0, 0x4650

    int-to-long p1, p1

    rem-int/lit16 v1, v0, 0x4650

    int-to-long v1, v1

    int-to-long v3, v0

    const-wide/16 v5, 0x12

    mul-long p1, p1, v5

    const-wide/16 v5, 0x2

    sub-long/2addr v1, v5

    const-wide/16 v7, 0x708

    div-long/2addr v1, v7

    mul-long v1, v1, v5

    add-long/2addr p1, v1

    sub-long/2addr v3, p1

    long-to-int v0, v3

    :cond_0
    return v0
.end method

.method private static toSec(Lorg/jcodec/common/model/TapeTimecode;)I
    .locals 2

    invoke-virtual {p0}, Lorg/jcodec/common/model/TapeTimecode;->getHour()S

    move-result v0

    mul-int/lit16 v0, v0, 0xe10

    invoke-virtual {p0}, Lorg/jcodec/common/model/TapeTimecode;->getMinute()B

    move-result v1

    mul-int/lit8 v1, v1, 0x3c

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lorg/jcodec/common/model/TapeTimecode;->getSecond()B

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method


# virtual methods
.method public addTimecode(Lorg/jcodec/common/model/Packet;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->_timescale:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getTimescale()I

    move-result v0

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->_timescale:I

    :cond_0
    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->_timescale:I

    if-eq v0, v1, :cond_2

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->_timescale:I

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getTimescale()I

    move-result v1

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "MP4 timecode track doesn\'t support timescale switching."

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->isKeyFrame()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->processGop()V

    :cond_3
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->gop:Ljava/util/List;

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, Ljava/nio/ByteBuffer;

    invoke-static {p1, v1}, Lorg/jcodec/common/model/Packet;->createPacketWithData(Lorg/jcodec/common/model/Packet;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/Packet;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected finish(Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;)Lorg/jcodec/containers/mp4/boxes/Box;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->processGop()V

    invoke-direct {p0}, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->outTimecodeSample()V

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->sampleEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->edits:Ljava/util/List;

    if-eqz v0, :cond_1

    new-instance v0, Lorg/jcodec/common/model/Rational;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->lower:Ljava/util/List;

    iget-object v2, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->edits:Ljava/util/List;

    invoke-static {v0, v1, v2}, Lorg/jcodec/movtool/Util;->editsOnEdits(Lorg/jcodec/common/model/Rational;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->edits:Ljava/util/List;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->lower:Ljava/util/List;

    iput-object v0, p0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->edits:Ljava/util/List;

    :goto_0
    invoke-super {p0, p1}, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->finish(Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p1

    return-object p1
.end method
