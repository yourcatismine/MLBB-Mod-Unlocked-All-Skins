.class public Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;
.super Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;
.source "MP4DemuxerTrack.java"


# instance fields
.field private compOffsets:[Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;

.field private cttsInd:I

.field private cttsSubInd:I

.field private input:Lorg/jcodec/common/io/SeekableByteChannel;

.field private movie:Lorg/jcodec/containers/mp4/boxes/MovieBox;

.field private noInChunk:I

.field private offInChunk:J

.field private partialSync:[I

.field private psOff:I

.field private sizes:[I

.field private ssOff:I

.field private syncSamples:[I


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 3

    invoke-direct {p0, p2}, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;-><init>(Lorg/jcodec/containers/mp4/boxes/TrakBox;)V

    iput-object p3, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->input:Lorg/jcodec/common/io/SeekableByteChannel;

    iput-object p1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->movie:Lorg/jcodec/containers/mp4/boxes/MovieBox;

    const-class p1, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    const-string p3, "mdia.minf.stbl.stsz"

    invoke-static {p3}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p1, p3}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p1

    check-cast p1, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    const-class p3, Lorg/jcodec/containers/mp4/boxes/SyncSamplesBox;

    const-string v0, "mdia.minf.stbl.stss"

    invoke-static {v0}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, p3, v0}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p3

    check-cast p3, Lorg/jcodec/containers/mp4/boxes/SyncSamplesBox;

    const-class v0, Lorg/jcodec/containers/mp4/boxes/SyncSamplesBox;

    const-string v1, "mdia.minf.stbl.stps"

    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/SyncSamplesBox;

    const-class v1, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox;

    const-string v2, "mdia.minf.stbl.ctts"

    invoke-static {v2}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, v1, v2}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p2

    check-cast p2, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox;

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox;->getEntries()[Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;

    move-result-object p2

    :goto_0
    iput-object p2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->compOffsets:[Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Lorg/jcodec/containers/mp4/boxes/SyncSamplesBox;->getSyncSamples()[I

    move-result-object p2

    iput-object p2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->syncSamples:[I

    :cond_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SyncSamplesBox;->getSyncSamples()[I

    move-result-object p2

    iput-object p2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->partialSync:[I

    :cond_2
    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->getSizes()[I

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->sizes:[I

    return-void
.end method


# virtual methods
.method public getFrameCount()J
    .locals 2

    iget-object v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->sizes:[I

    array-length v0, v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public declared-synchronized getNextFrame(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/MP4Packet;
    .locals 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v7, p0

    monitor-enter p0

    :try_start_0
    iget-wide v0, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->curFrame:J

    iget-object v2, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->sizes:[I

    array-length v3, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-long v3, v3

    const/4 v8, 0x0

    cmp-long v5, v0, v3

    if-ltz v5, :cond_0

    monitor-exit p0

    return-object v8

    :cond_0
    :try_start_1
    iget-wide v0, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->curFrame:J

    long-to-int v1, v0

    aget v0, v2, v1

    if-eqz p1, :cond_2

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    if-lt v1, v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Buffer size is not enough to fit a packet"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_0
    iget-object v1, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->chunkOffsets:[J

    iget-object v2, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->chunkOffsets:[J

    array-length v2, v2

    const/16 v28, 0x1

    add-int/lit8 v2, v2, -0x1

    iget v3, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->stcoInd:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    aget-wide v2, v1, v2

    iget-wide v4, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->offInChunk:J

    add-long v24, v2, v4

    iget-object v2, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->input:Lorg/jcodec/common/io/SeekableByteChannel;

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    move-wide/from16 v4, v24

    move v6, v0

    invoke-virtual/range {v1 .. v6}, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->readPacketData(Lorg/jcodec/common/io/SeekableByteChannel;Ljava/nio/ByteBuffer;JI)Ljava/nio/ByteBuffer;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ge v2, v0, :cond_3

    monitor-exit p0

    return-object v8

    :cond_3
    :try_start_2
    iget-object v2, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->timeToSamples:[Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    iget v3, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->sttsInd:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;->getSampleDuration()I

    move-result v2

    iget-object v3, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->syncSamples:[I

    const/4 v4, 0x0

    if-nez v3, :cond_4

    const/4 v5, 0x1

    goto :goto_1

    :cond_4
    const/4 v5, 0x0

    :goto_1
    const-wide/16 v14, 0x1

    if-eqz v3, :cond_5

    iget v6, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->ssOff:I

    array-length v3, v3

    if-ge v6, v3, :cond_5

    iget-wide v9, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->curFrame:J

    add-long/2addr v9, v14

    iget-object v3, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->syncSamples:[I

    iget v6, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->ssOff:I

    aget v3, v3, v6

    int-to-long v11, v3

    cmp-long v3, v9, v11

    if-nez v3, :cond_5

    add-int/lit8 v6, v6, 0x1

    iput v6, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->ssOff:I

    const/4 v5, 0x1

    :cond_5
    iget-object v3, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->partialSync:[I

    if-eqz v3, :cond_6

    iget v6, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->psOff:I

    array-length v3, v3

    if-ge v6, v3, :cond_6

    iget-wide v9, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->curFrame:J

    add-long/2addr v9, v14

    iget-object v3, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->partialSync:[I

    iget v6, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->psOff:I

    aget v3, v3, v6

    int-to-long v11, v3

    cmp-long v3, v9, v11

    if-nez v3, :cond_6

    add-int/lit8 v6, v6, 0x1

    iput v6, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->psOff:I

    const/16 v27, 0x1

    goto :goto_2

    :cond_6
    const/16 v27, 0x0

    :goto_2
    iget-wide v9, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->pts:J

    iget-object v3, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->compOffsets:[Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;

    if-eqz v3, :cond_7

    iget-wide v9, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->pts:J

    iget-object v3, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->compOffsets:[Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;

    iget v6, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->cttsInd:I

    aget-object v3, v3, v6

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;->getOffset()I

    move-result v3

    int-to-long v11, v3

    add-long/2addr v9, v11

    iget v3, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->cttsSubInd:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->cttsSubInd:I

    iget v6, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->cttsInd:I

    iget-object v11, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->compOffsets:[Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;

    array-length v12, v11

    add-int/lit8 v12, v12, -0x1

    if-ge v6, v12, :cond_7

    aget-object v6, v11, v6

    invoke-virtual {v6}, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;->getCount()I

    move-result v6

    if-ne v3, v6, :cond_7

    iget v3, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->cttsInd:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->cttsInd:I

    iput v4, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->cttsSubInd:I

    :cond_7
    move-wide v11, v9

    if-nez v1, :cond_8

    goto :goto_3

    :cond_8
    invoke-virtual {v7, v1}, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->convertPacket(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v8

    :goto_3
    move-object v10, v8

    iget-object v1, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->box:Lorg/jcodec/containers/mp4/boxes/TrakBox;

    iget-object v3, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->movie:Lorg/jcodec/containers/mp4/boxes/MovieBox;

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTimescale()I

    move-result v3

    invoke-static {v1, v11, v12, v3}, Lorg/jcodec/containers/mp4/QTTimeUtil;->mediaToEdited(Lorg/jcodec/containers/mp4/boxes/TrakBox;JI)J

    move-result-wide v16

    if-eqz v5, :cond_9

    sget-object v1, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    goto :goto_4

    :cond_9
    sget-object v1, Lorg/jcodec/common/model/Packet$FrameType;->INTER:Lorg/jcodec/common/model/Packet$FrameType;

    :goto_4
    move-object/from16 v18, v1

    iget-object v1, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->sampleToChunks:[Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    iget v3, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->stscInd:I

    aget-object v1, v1, v3

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;->getEntry()I

    move-result v1

    add-int/lit8 v23, v1, -0x1

    new-instance v1, Lorg/jcodec/containers/mp4/MP4Packet;

    iget v13, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->timescale:I

    int-to-long v2, v2

    iget-wide v5, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->curFrame:J

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object v9, v1

    move-wide/from16 v21, v11

    move-wide/from16 v11, v16

    move-wide v14, v2

    move-wide/from16 v16, v5

    move/from16 v26, v0

    invoke-direct/range {v9 .. v27}, Lorg/jcodec/containers/mp4/MP4Packet;-><init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;IJIJIZ)V

    iget-wide v2, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->offInChunk:J

    int-to-long v5, v0

    add-long/2addr v2, v5

    iput-wide v2, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->offInChunk:J

    iget-wide v2, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->curFrame:J

    const-wide/16 v5, 0x1

    add-long/2addr v2, v5

    iput-wide v2, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->curFrame:J

    iget v0, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->noInChunk:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->noInChunk:I

    iget-object v2, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->sampleToChunks:[Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    iget v3, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->stscInd:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;->getCount()I

    move-result v2

    if-lt v0, v2, :cond_a

    iput v4, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->noInChunk:I

    const-wide/16 v2, 0x0

    iput-wide v2, v7, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->offInChunk:J

    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->nextChunk()V

    :cond_a
    invoke-virtual {v7, v5, v6}, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->shiftPts(J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public gotoSyncFrame(J)Z
    .locals 6

    iget-object v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->syncSamples:[I

    if-nez v0, :cond_0

    invoke-virtual {p0, p1, p2}, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->gotoFrame(J)Z

    move-result p1

    return p1

    :cond_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_5

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->getFrameCount()J

    move-result-wide v0

    const/4 v2, 0x0

    cmp-long v3, p1, v0

    if-ltz v3, :cond_1

    return v2

    :cond_1
    iget-wide v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->curFrame:J

    const/4 v3, 0x1

    cmp-long v4, p1, v0

    if-nez v4, :cond_2

    return v3

    :cond_2
    :goto_0
    iget-object v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->syncSamples:[I

    array-length v1, v0

    if-ge v2, v1, :cond_4

    aget v1, v0, v2

    sub-int/2addr v1, v3

    int-to-long v4, v1

    cmp-long v1, v4, p1

    if-lez v1, :cond_3

    sub-int/2addr v2, v3

    aget p1, v0, v2

    sub-int/2addr p1, v3

    int-to-long p1, p1

    invoke-virtual {p0, p1, p2}, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->gotoFrame(J)Z

    move-result p1

    return p1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    array-length p1, v0

    sub-int/2addr p1, v3

    aget p1, v0, p1

    sub-int/2addr p1, v3

    int-to-long p1, p1

    invoke-virtual {p0, p1, p2}, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->gotoFrame(J)Z

    move-result p1

    return p1

    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "negative frame number"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public bridge synthetic nextFrame()Lorg/jcodec/common/model/Packet;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->nextFrame()Lorg/jcodec/containers/mp4/MP4Packet;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized nextFrame()Lorg/jcodec/containers/mp4/MP4Packet;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->curFrame:J

    iget-object v2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->sizes:[I

    array-length v3, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-long v3, v3

    cmp-long v5, v0, v3

    if-ltz v5, :cond_0

    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    :try_start_1
    iget-wide v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->curFrame:J

    long-to-int v1, v0

    aget v0, v2, v1

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->getNextFrame(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/MP4Packet;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected seekPointer(J)V
    .locals 6

    iget-object v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->compOffsets:[Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    long-to-int v0, p1

    iput v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->cttsSubInd:I

    iput v1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->cttsInd:I

    :goto_0
    iget v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->cttsSubInd:I

    iget-object v2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->compOffsets:[Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;

    iget v3, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->cttsInd:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;->getCount()I

    move-result v2

    if-lt v0, v2, :cond_0

    iget v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->cttsSubInd:I

    iget-object v2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->compOffsets:[Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;

    iget v3, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->cttsInd:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/CompositionOffsetsBox$Entry;->getCount()I

    move-result v2

    sub-int/2addr v0, v2

    iput v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->cttsSubInd:I

    iget v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->cttsInd:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->cttsInd:I

    goto :goto_0

    :cond_0
    long-to-int p2, p1

    int-to-long v2, p2

    iput-wide v2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->curFrame:J

    iput v1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->stcoInd:I

    iput v1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->stscInd:I

    iput p2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->noInChunk:I

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->offInChunk:J

    :goto_1
    iget p1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->noInChunk:I

    iget-object v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->sampleToChunks:[Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    iget v2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->stscInd:I

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;->getCount()I

    move-result v0

    if-lt p1, v0, :cond_1

    iget p1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->noInChunk:I

    iget-object v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->sampleToChunks:[Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    iget v2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->stscInd:I

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;->getCount()I

    move-result v0

    sub-int/2addr p1, v0

    iput p1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->noInChunk:I

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->nextChunk()V

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_2
    iget v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->noInChunk:I

    if-ge p1, v0, :cond_2

    iget-wide v2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->offInChunk:J

    iget-object v4, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->sizes:[I

    sub-int v0, p2, v0

    add-int/2addr v0, p1

    aget v0, v4, v0

    int-to-long v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->offInChunk:J

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_2
    iget-object p1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->syncSamples:[I

    const-wide/16 v2, 0x1

    if-eqz p1, :cond_3

    iput v1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->ssOff:I

    :goto_3
    iget p1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->ssOff:I

    iget-object p2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->syncSamples:[I

    array-length v0, p2

    if-ge p1, v0, :cond_3

    aget p1, p2, p1

    int-to-long p1, p1

    iget-wide v4, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->curFrame:J

    add-long/2addr v4, v2

    cmp-long v0, p1, v4

    if-gez v0, :cond_3

    iget p1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->ssOff:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->ssOff:I

    goto :goto_3

    :cond_3
    iget-object p1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->partialSync:[I

    if-eqz p1, :cond_4

    iput v1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->psOff:I

    :goto_4
    iget p1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->psOff:I

    iget-object p2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->partialSync:[I

    array-length v0, p2

    if-ge p1, v0, :cond_4

    aget p1, p2, p1

    int-to-long p1, p1

    iget-wide v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->curFrame:J

    add-long/2addr v0, v2

    cmp-long v4, p1, v0

    if-gez v4, :cond_4

    iget p1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->psOff:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;->psOff:I

    goto :goto_4

    :cond_4
    return-void
.end method
