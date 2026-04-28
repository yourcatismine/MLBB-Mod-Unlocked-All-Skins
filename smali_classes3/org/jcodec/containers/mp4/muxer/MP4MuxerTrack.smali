.class public Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;
.super Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;
.source "MP4MuxerTrack.java"


# instance fields
.field private allIframes:Z

.field private chunkOffsets:Lorg/jcodec/common/LongArrayList;

.field private compositionOffsets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;",
            ">;"
        }
    .end annotation
.end field

.field private curDuration:J

.field private curFrame:I

.field private iframes:Lorg/jcodec/common/IntArrayList;

.field private lastCompositionOffset:J

.field private lastCompositionSamples:J

.field private lastEntry:I

.field private ptsEstimate:J

.field private sameDurCount:J

.field private sampleDurations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;",
            ">;"
        }
    .end annotation
.end field

.field private sampleSizes:Lorg/jcodec/common/IntArrayList;

.field private timecodeTrack:Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;

.field private trackTotalDuration:J


# direct methods
.method public constructor <init>(ILorg/jcodec/containers/mp4/MP4TrackType;)V
    .locals 2

    invoke-direct {p0, p1, p2}, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;-><init>(ILorg/jcodec/containers/mp4/MP4TrackType;)V

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->sameDurCount:J

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->curDuration:J

    iput-wide p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->lastCompositionOffset:J

    iput-wide p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->lastCompositionSamples:J

    iput-wide p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->ptsEstimate:J

    const/4 p1, -0x1

    iput p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->lastEntry:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->allIframes:Z

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->sampleDurations:Ljava/util/List;

    invoke-static {}, Lorg/jcodec/common/LongArrayList;->createLongArrayList()Lorg/jcodec/common/LongArrayList;

    move-result-object p2

    iput-object p2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->chunkOffsets:Lorg/jcodec/common/LongArrayList;

    invoke-static {}, Lorg/jcodec/common/IntArrayList;->createIntArrayList()Lorg/jcodec/common/IntArrayList;

    move-result-object p2

    iput-object p2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->sampleSizes:Lorg/jcodec/common/IntArrayList;

    invoke-static {}, Lorg/jcodec/common/IntArrayList;->createIntArrayList()Lorg/jcodec/common/IntArrayList;

    move-result-object p2

    iput-object p2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->iframes:Lorg/jcodec/common/IntArrayList;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->compositionOffsets:Ljava/util/List;

    new-instance p2, Lorg/jcodec/common/model/Rational;

    invoke-direct {p2, p1, p1}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    sget-object p1, Lorg/jcodec/common/model/Unit;->FRAME:Lorg/jcodec/common/model/Unit;

    invoke-virtual {p0, p2, p1}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->setTgtChunkDuration(Lorg/jcodec/common/model/Rational;Lorg/jcodec/common/model/Unit;)V

    return-void
.end method

.method public static minLongOffset(Ljava/util/List;)J
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;",
            ">;)J"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide v0, 0x7fffffffffffffffL

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;->getOffset()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method public static minOffset(Ljava/util/List;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;",
            ">;)I"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const v0, 0x7fffffff

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;->getOffset()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_0

    :cond_0
    return v0
.end method

.method private outChunkIfNeeded(I)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->tgtChunkDurationUnit:Lorg/jcodec/common/model/Unit;

    sget-object v1, Lorg/jcodec/common/model/Unit;->FRAME:Lorg/jcodec/common/model/Unit;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->tgtChunkDurationUnit:Lorg/jcodec/common/model/Unit;

    sget-object v1, Lorg/jcodec/common/model/Unit;->SEC:Lorg/jcodec/common/model/Unit;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    invoke-static {v0}, Lorg/jcodec/common/Preconditions;->checkState(Z)V

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->tgtChunkDurationUnit:Lorg/jcodec/common/model/Unit;

    sget-object v1, Lorg/jcodec/common/model/Unit;->FRAME:Lorg/jcodec/common/model/Unit;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->curChunk:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->tgtChunkDuration:Lorg/jcodec/common/model/Rational;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rational;->getDen()I

    move-result v1

    mul-int v0, v0, v1

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->tgtChunkDuration:Lorg/jcodec/common/model/Rational;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rational;->getNum()I

    move-result v1

    if-ne v0, v1, :cond_2

    invoke-virtual {p0, p1}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->outChunk(I)V

    goto :goto_2

    :cond_2
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->tgtChunkDurationUnit:Lorg/jcodec/common/model/Unit;

    sget-object v1, Lorg/jcodec/common/model/Unit;->SEC:Lorg/jcodec/common/model/Unit;

    if-ne v0, v1, :cond_3

    iget-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->chunkDuration:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_3

    iget-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->chunkDuration:J

    iget-object v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->tgtChunkDuration:Lorg/jcodec/common/model/Rational;

    invoke-virtual {v2}, Lorg/jcodec/common/model/Rational;->getDen()I

    move-result v2

    int-to-long v2, v2

    mul-long v0, v0, v2

    iget-object v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->tgtChunkDuration:Lorg/jcodec/common/model/Rational;

    invoke-virtual {v2}, Lorg/jcodec/common/model/Rational;->getNum()I

    move-result v2

    iget v3, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->_timescale:I

    mul-int v2, v2, v3

    int-to-long v2, v2

    cmp-long v4, v0, v2

    if-ltz v4, :cond_3

    invoke-virtual {p0, p1}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->outChunk(I)V

    :cond_3
    :goto_2
    return-void
.end method

.method private processTimecode(Lorg/jcodec/common/model/Packet;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->timecodeTrack:Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;->addTimecode(Lorg/jcodec/common/model/Packet;)V

    :cond_0
    return-void
.end method

.method private putCompositionOffsets(Lorg/jcodec/containers/mp4/boxes/NodeBox;)V
    .locals 10

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->compositionOffsets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_4

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->compositionOffsets:Ljava/util/List;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;

    iget-wide v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->lastCompositionSamples:J

    iget-wide v4, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->lastCompositionOffset:J

    invoke-direct {v1, v2, v3, v4, v5}, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;-><init>(JJ)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->compositionOffsets:Ljava/util/List;

    invoke-static {v0}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->minLongOffset(Ljava/util/List;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    iget-object v4, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->compositionOffsets:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;

    iget-wide v6, v5, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;->offset:J

    sub-long/2addr v6, v0

    iput-wide v6, v5, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;->offset:J

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->compositionOffsets:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;->getOffset()J

    move-result-wide v4

    cmp-long v6, v4, v2

    if-lez v6, :cond_2

    iget-object v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->edits:Ljava/util/List;

    if-nez v2, :cond_1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->edits:Ljava/util/List;

    iget-object v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->edits:Ljava/util/List;

    new-instance v9, Lorg/jcodec/containers/mp4/boxes/Edit;

    iget-wide v4, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->trackTotalDuration:J

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;->getOffset()J

    move-result-wide v6

    const/high16 v8, 0x3f800000    # 1.0f

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lorg/jcodec/containers/mp4/boxes/Edit;-><init>(JJF)V

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_1
    iget-object v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->edits:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mp4/boxes/Edit;

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/Edit;->getMediaTime()J

    move-result-wide v4

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;->getOffset()J

    move-result-wide v6

    add-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Lorg/jcodec/containers/mp4/boxes/Edit;->setMediaTime(J)V

    goto :goto_1

    :cond_2
    :goto_2
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->compositionOffsets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;

    :goto_3
    iget-object v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->compositionOffsets:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    iget-object v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->compositionOffsets:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;

    new-instance v3, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;

    iget-wide v4, v2, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;->count:J

    invoke-static {v4, v5}, Lorg/jcodec/common/Ints;->checkedCast(J)I

    move-result v4

    iget-wide v5, v2, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;->offset:J

    invoke-static {v5, v6}, Lorg/jcodec/common/Ints;->checkedCast(J)I

    move-result v2

    invoke-direct {v3, v4, v2}, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;-><init>(II)V

    aput-object v3, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_3
    invoke-static {v0}, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox;->createCompositionOffsetsBox([Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;)Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    :cond_4
    return-void
.end method


# virtual methods
.method public addFrame(Lorg/jcodec/common/model/Packet;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->addFrameInternal(Lorg/jcodec/common/model/Packet;I)V

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->processTimecode(Lorg/jcodec/common/model/Packet;)V

    return-void
.end method

.method public addFrameInternal(Lorg/jcodec/common/model/Packet;I)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->finished:Z

    if-nez v0, :cond_8

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->_timescale:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getTimescale()I

    move-result v0

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->_timescale:I

    :cond_0
    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->_timescale:I

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getTimescale()I

    move-result v2

    if-eq v0, v2, :cond_1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v2

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->_timescale:I

    int-to-long v4, v0

    mul-long v2, v2, v4

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getTimescale()I

    move-result v0

    int-to-long v4, v0

    div-long/2addr v2, v4

    invoke-virtual {p1, v2, v3}, Lorg/jcodec/common/model/Packet;->setPts(J)V

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v2

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->_timescale:I

    int-to-long v4, v0

    mul-long v2, v2, v4

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getDuration()J

    move-result-wide v4

    div-long/2addr v2, v4

    invoke-virtual {p1, v2, v3}, Lorg/jcodec/common/model/Packet;->setDuration(J)V

    :cond_1
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->type:Lorg/jcodec/containers/mp4/MP4TrackType;

    sget-object v2, Lorg/jcodec/containers/mp4/MP4TrackType;->VIDEO:Lorg/jcodec/containers/mp4/MP4TrackType;

    const-wide/16 v3, 0x1

    const-wide/16 v5, 0x0

    if-ne v0, v2, :cond_4

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v7

    iget-wide v9, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->ptsEstimate:J

    sub-long/2addr v7, v9

    iget-wide v9, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->lastCompositionOffset:J

    cmp-long v0, v7, v9

    if-eqz v0, :cond_3

    iget-wide v11, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->lastCompositionSamples:J

    cmp-long v0, v11, v5

    if-lez v0, :cond_2

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->compositionOffsets:Ljava/util/List;

    new-instance v2, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;

    invoke-direct {v2, v11, v12, v9, v10}, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$LongEntry;-><init>(JJ)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    iput-wide v7, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->lastCompositionOffset:J

    iput-wide v5, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->lastCompositionSamples:J

    :cond_3
    iget-wide v7, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->lastCompositionSamples:J

    add-long/2addr v7, v3

    iput-wide v7, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->lastCompositionSamples:J

    iget-wide v7, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->ptsEstimate:J

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getDuration()J

    move-result-wide v9

    add-long/2addr v7, v9

    iput-wide v7, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->ptsEstimate:J

    :cond_4
    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->lastEntry:I

    if-eq v0, v1, :cond_5

    if-eq v0, p2, :cond_5

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->outChunk(I)V

    iput v1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->samplesInLastChunk:I

    :cond_5
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->curChunk:Ljava/util/List;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->isKeyFrame()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->iframes:Lorg/jcodec/common/IntArrayList;

    iget v1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->curFrame:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lorg/jcodec/common/IntArrayList;->add(I)V

    goto :goto_0

    :cond_6
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->allIframes:Z

    :goto_0
    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->curFrame:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->curFrame:I

    iget-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->chunkDuration:J

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getDuration()J

    move-result-wide v7

    add-long/2addr v0, v7

    iput-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->chunkDuration:J

    iget-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->curDuration:J

    const-wide/16 v7, -0x1

    cmp-long v2, v0, v7

    if-eqz v2, :cond_7

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getDuration()J

    move-result-wide v0

    iget-wide v7, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->curDuration:J

    cmp-long v2, v0, v7

    if-eqz v2, :cond_7

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->sampleDurations:Ljava/util/List;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    iget-wide v9, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->sameDurCount:J

    long-to-int v2, v9

    long-to-int v8, v7

    invoke-direct {v1, v2, v8}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;-><init>(II)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput-wide v5, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->sameDurCount:J

    :cond_7
    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getDuration()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->curDuration:J

    iget-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->sameDurCount:J

    add-long/2addr v0, v3

    iput-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->sameDurCount:J

    iget-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->trackTotalDuration:J

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getDuration()J

    move-result-wide v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->trackTotalDuration:J

    invoke-direct {p0, p2}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->outChunkIfNeeded(I)V

    iput p2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->lastEntry:I

    return-void

    :cond_8
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "The muxer track has finished muxing"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected finish(Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;)Lorg/jcodec/containers/mp4/boxes/Box;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-boolean v1, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->finished:Z

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    const-string v3, "The muxer track has finished muxing"

    invoke-static {v1, v3}, Lorg/jcodec/common/Preconditions;->checkState(ZLjava/lang/Object;)V

    iget v1, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->lastEntry:I

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->outChunk(I)V

    iget-wide v3, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->sameDurCount:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_0

    iget-object v1, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->sampleDurations:Ljava/util/List;

    new-instance v5, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    long-to-int v4, v3

    iget-wide v6, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->curDuration:J

    long-to-int v3, v6

    invoke-direct {v5, v4, v3}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;-><init>(II)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    iput-boolean v2, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->finished:Z

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->createTrakBox()Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->getDisplayDimensions()Lorg/jcodec/common/model/Size;

    move-result-object v2

    iget v3, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->trackId:I

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;->getTimescale()I

    move-result v4

    int-to-long v4, v4

    iget-wide v6, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->trackTotalDuration:J

    mul-long v4, v4, v6

    iget v6, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->_timescale:I

    int-to-long v6, v6

    div-long/2addr v4, v6

    invoke-virtual {v2}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v2}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result v2

    int-to-float v7, v2

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v8

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v10

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v2, 0x9

    new-array v2, v2, [I

    fill-array-data v2, :array_0

    move-object/from16 v16, v2

    invoke-static/range {v3 .. v16}, Lorg/jcodec/containers/mp4/boxes/TrackHeaderBox;->createTrackHeaderBox(IJFFJJFSJ[I)Lorg/jcodec/containers/mp4/boxes/TrackHeaderBox;

    move-result-object v2

    const/16 v3, 0xf

    invoke-virtual {v2, v3}, Lorg/jcodec/containers/mp4/boxes/TrackHeaderBox;->setFlags(I)V

    invoke-virtual {v1, v2}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->tapt(Lorg/jcodec/containers/mp4/boxes/TrakBox;)V

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/MediaBox;->createMediaBox()Lorg/jcodec/containers/mp4/boxes/MediaBox;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    iget v3, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->_timescale:I

    iget-wide v4, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->trackTotalDuration:J

    const/4 v6, 0x0

    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    invoke-virtual {v7}, Ljava/util/Date;->getTime()J

    move-result-wide v7

    new-instance v9, Ljava/util/Date;

    invoke-direct {v9}, Ljava/util/Date;-><init>()V

    invoke-virtual {v9}, Ljava/util/Date;->getTime()J

    move-result-wide v9

    const/4 v11, 0x0

    invoke-static/range {v3 .. v11}, Lorg/jcodec/containers/mp4/boxes/MediaHeaderBox;->createMediaHeaderBox(IJIJJI)Lorg/jcodec/containers/mp4/boxes/MediaHeaderBox;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/jcodec/containers/mp4/boxes/MediaBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    iget-object v3, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->type:Lorg/jcodec/containers/mp4/MP4TrackType;

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/MP4TrackType;->getHandler()Ljava/lang/String;

    move-result-object v3

    const-string v4, "mhlr"

    const-string v5, "appl"

    invoke-static {v4, v3, v5, v6, v6}, Lorg/jcodec/containers/mp4/boxes/HandlerBox;->createHandlerBox(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lorg/jcodec/containers/mp4/boxes/HandlerBox;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/jcodec/containers/mp4/boxes/MediaBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;->createMediaInfoBox()Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/jcodec/containers/mp4/boxes/MediaBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    iget-object v2, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->type:Lorg/jcodec/containers/mp4/MP4TrackType;

    invoke-virtual {v0, v3, v2}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->mediaHeader(Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;Lorg/jcodec/containers/mp4/MP4TrackType;)V

    const-string v2, "dhlr"

    const-string/jumbo v4, "url "

    invoke-static {v2, v4, v5, v6, v6}, Lorg/jcodec/containers/mp4/boxes/HandlerBox;->createHandlerBox(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lorg/jcodec/containers/mp4/boxes/HandlerBox;

    move-result-object v2

    invoke-virtual {v3, v2}, Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    invoke-virtual {v0, v3}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->addDref(Lorg/jcodec/containers/mp4/boxes/NodeBox;)V

    new-instance v2, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    new-instance v4, Lorg/jcodec/containers/mp4/boxes/Header;

    const-string/jumbo v5, "stbl"

    invoke-direct {v4, v5}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v4}, Lorg/jcodec/containers/mp4/boxes/NodeBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    invoke-virtual {v3, v2}, Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    invoke-direct {v0, v2}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->putCompositionOffsets(Lorg/jcodec/containers/mp4/boxes/NodeBox;)V

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->putEdits(Lorg/jcodec/containers/mp4/boxes/TrakBox;)V

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->putName(Lorg/jcodec/containers/mp4/boxes/TrakBox;)V

    iget-object v3, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->sampleEntries:Ljava/util/List;

    new-array v4, v6, [Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    invoke-interface {v3, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    invoke-static {v3}, Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;->createSampleDescriptionBox([Lorg/jcodec/containers/mp4/boxes/SampleEntry;)Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    iget-object v3, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->samplesInChunks:Ljava/util/List;

    new-array v4, v6, [Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    invoke-interface {v3, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    invoke-static {v3}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;->createSampleToChunkBox([Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;)Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    iget-object v3, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->sampleSizes:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v3}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->createSampleSizesBox2([I)Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    iget-object v3, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->sampleDurations:Ljava/util/List;

    new-array v4, v6, [Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    invoke-interface {v3, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    invoke-static {v3}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox;->createTimeToSampleBox([Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;)Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    iget-object v3, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->chunkOffsets:Lorg/jcodec/common/LongArrayList;

    invoke-virtual {v3}, Lorg/jcodec/common/LongArrayList;->toArray()[J

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;->createChunkOffsets64Box([J)Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    iget-boolean v3, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->allIframes:Z

    if-nez v3, :cond_1

    iget-object v3, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->iframes:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v3}, Lorg/jcodec/common/IntArrayList;->size()I

    move-result v3

    if-lez v3, :cond_1

    iget-object v3, v0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->iframes:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v3}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/containers/mp4/boxes/SyncSamplesBox;->createSyncSamplesBox([I)Lorg/jcodec/containers/mp4/boxes/SyncSamplesBox;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    :cond_1
    return-object v1

    :array_0
    .array-data 4
        0x10000
        0x0
        0x0
        0x0
        0x10000
        0x0
        0x0
        0x0
        0x40000000    # 2.0f
    .end array-data
.end method

.method public getTimecodeTrack()Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->timecodeTrack:Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;

    return-object v0
.end method

.method public getTrackTotalDuration()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->trackTotalDuration:J

    return-wide v0
.end method

.method outChunk(I)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->curChunk:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->chunkOffsets:Lorg/jcodec/common/LongArrayList;

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v1}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/jcodec/common/LongArrayList;->add(J)V

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->curChunk:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    iget-object v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->sampleSizes:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    invoke-virtual {v2, v3}, Lorg/jcodec/common/IntArrayList;->add(I)V

    iget-object v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v2, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    goto :goto_0

    :cond_1
    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->samplesInLastChunk:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->samplesInLastChunk:I

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->curChunk:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_3

    :cond_2
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->samplesInChunks:Ljava/util/List;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    iget v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->chunkNo:I

    add-int/lit8 v2, v2, 0x1

    int-to-long v2, v2

    iget-object v4, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->curChunk:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {v1, v2, v3, v4, p1}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;-><init>(JII)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    iget-object p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->curChunk:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->samplesInLastChunk:I

    iget p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->chunkNo:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->chunkNo:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->chunkDuration:J

    iget-object p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->curChunk:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void
.end method

.method public setTimecode(Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4MuxerTrack;->timecodeTrack:Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;

    return-void
.end method
