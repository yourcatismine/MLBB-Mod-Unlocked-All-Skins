.class public Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;
.super Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;
.source "PCMMP4MuxerTrack.java"


# instance fields
.field private chunkOffsets:Lorg/jcodec/common/LongArrayList;

.field private frameDuration:I

.field private frameSize:I

.field private framesInCurChunk:I

.field private totalFrames:I


# direct methods
.method public constructor <init>(ILorg/jcodec/common/AudioFormat;)V
    .locals 2

    sget-object v0, Lorg/jcodec/containers/mp4/MP4TrackType;->SOUND:Lorg/jcodec/containers/mp4/MP4TrackType;

    invoke-direct {p0, p1, v0}, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;-><init>(ILorg/jcodec/containers/mp4/MP4TrackType;)V

    invoke-static {}, Lorg/jcodec/common/LongArrayList;->createLongArrayList()Lorg/jcodec/common/LongArrayList;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->chunkOffsets:Lorg/jcodec/common/LongArrayList;

    const/4 p1, 0x1

    iput p1, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->frameDuration:I

    invoke-virtual {p2}, Lorg/jcodec/common/AudioFormat;->getSampleSizeInBits()I

    move-result v0

    shr-int/lit8 v0, v0, 0x3

    invoke-virtual {p2}, Lorg/jcodec/common/AudioFormat;->getChannels()I

    move-result v1

    mul-int v0, v0, v1

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->frameSize:I

    invoke-static {p2}, Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;->audioSampleEntryPCM(Lorg/jcodec/common/AudioFormat;)Lorg/jcodec/containers/mp4/boxes/AudioSampleEntry;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->addSampleEntry(Lorg/jcodec/containers/mp4/boxes/SampleEntry;)Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;

    invoke-virtual {p2}, Lorg/jcodec/common/AudioFormat;->getSampleRate()I

    move-result p2

    iput p2, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->_timescale:I

    new-instance p2, Lorg/jcodec/common/model/Rational;

    const/4 v0, 0x2

    invoke-direct {p2, p1, v0}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    sget-object p1, Lorg/jcodec/common/model/Unit;->SEC:Lorg/jcodec/common/model/Unit;

    invoke-virtual {p0, p2, p1}, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->setTgtChunkDuration(Lorg/jcodec/common/model/Rational;Lorg/jcodec/common/model/Unit;)V

    return-void
.end method

.method private outChunk()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->framesInCurChunk:I

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->chunkOffsets:Lorg/jcodec/common/LongArrayList;

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v1}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/jcodec/common/LongArrayList;->add(J)V

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->curChunk:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    iget-object v2, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v2, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->curChunk:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->samplesInLastChunk:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-eq v0, v1, :cond_2

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->framesInCurChunk:I

    iget v1, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->samplesInLastChunk:I

    if-eq v0, v1, :cond_3

    :cond_2
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->samplesInChunks:Ljava/util/List;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    iget v3, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->chunkNo:I

    add-int/2addr v3, v2

    int-to-long v3, v3

    iget v5, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->framesInCurChunk:I

    invoke-direct {v1, v3, v4, v5, v2}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;-><init>(JII)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->framesInCurChunk:I

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->samplesInLastChunk:I

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->chunkNo:I

    add-int/2addr v0, v2

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->chunkNo:I

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->framesInCurChunk:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->chunkDuration:J

    return-void
.end method

.method private outChunkIfNeeded()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->tgtChunkDurationUnit:Lorg/jcodec/common/model/Unit;

    sget-object v1, Lorg/jcodec/common/model/Unit;->FRAME:Lorg/jcodec/common/model/Unit;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->tgtChunkDurationUnit:Lorg/jcodec/common/model/Unit;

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
    invoke-static {v0}, Lorg/jcodec/common/Assert;->assertTrue(Z)V

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->tgtChunkDurationUnit:Lorg/jcodec/common/model/Unit;

    sget-object v1, Lorg/jcodec/common/model/Unit;->FRAME:Lorg/jcodec/common/model/Unit;

    if-ne v0, v1, :cond_2

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->framesInCurChunk:I

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->tgtChunkDuration:Lorg/jcodec/common/model/Rational;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rational;->getDen()I

    move-result v1

    mul-int v0, v0, v1

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->tgtChunkDuration:Lorg/jcodec/common/model/Rational;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rational;->getNum()I

    move-result v1

    if-ne v0, v1, :cond_2

    invoke-direct {p0}, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->outChunk()V

    goto :goto_2

    :cond_2
    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->tgtChunkDurationUnit:Lorg/jcodec/common/model/Unit;

    sget-object v1, Lorg/jcodec/common/model/Unit;->SEC:Lorg/jcodec/common/model/Unit;

    if-ne v0, v1, :cond_3

    iget-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->chunkDuration:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_3

    iget-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->chunkDuration:J

    iget-object v2, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->tgtChunkDuration:Lorg/jcodec/common/model/Rational;

    invoke-virtual {v2}, Lorg/jcodec/common/model/Rational;->getDen()I

    move-result v2

    int-to-long v2, v2

    mul-long v0, v0, v2

    iget-object v2, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->tgtChunkDuration:Lorg/jcodec/common/model/Rational;

    invoke-virtual {v2}, Lorg/jcodec/common/model/Rational;->getNum()I

    move-result v2

    iget v3, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->_timescale:I

    mul-int v2, v2, v3

    int-to-long v2, v2

    cmp-long v4, v0, v2

    if-ltz v4, :cond_3

    invoke-direct {p0}, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->outChunk()V

    :cond_3
    :goto_2
    return-void
.end method


# virtual methods
.method public addFrame(Lorg/jcodec/common/model/Packet;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->addSamples(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method public addSamples(Ljava/nio/ByteBuffer;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->curChunk:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->frameSize:I

    div-int/2addr p1, v0

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->totalFrames:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->totalFrames:I

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->framesInCurChunk:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->framesInCurChunk:I

    iget-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->chunkDuration:J

    iget v2, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->frameDuration:I

    mul-int p1, p1, v2

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->chunkDuration:J

    invoke-direct {p0}, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->outChunkIfNeeded()V

    return-void
.end method

.method protected finish(Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;)Lorg/jcodec/containers/mp4/boxes/Box;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-boolean v1, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->finished:Z

    if-nez v1, :cond_0

    invoke-direct/range {p0 .. p0}, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->outChunk()V

    const/4 v1, 0x1

    iput-boolean v1, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->finished:Z

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->createTrakBox()Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->getDisplayDimensions()Lorg/jcodec/common/model/Size;

    move-result-object v3

    iget v4, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->trackId:I

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;->getTimescale()I

    move-result v5

    int-to-long v5, v5

    iget v7, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->totalFrames:I

    int-to-long v7, v7

    mul-long v5, v5, v7

    iget v7, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->frameDuration:I

    int-to-long v7, v7

    mul-long v5, v5, v7

    iget v7, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->_timescale:I

    int-to-long v7, v7

    div-long/2addr v5, v7

    invoke-virtual {v3}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v3}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result v3

    int-to-float v8, v3

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v9

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v11

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v3, 0x9

    new-array v3, v3, [I

    fill-array-data v3, :array_0

    move-object/from16 v17, v3

    invoke-static/range {v4 .. v17}, Lorg/jcodec/containers/mp4/boxes/TrackHeaderBox;->createTrackHeaderBox(IJFFJJFSJ[I)Lorg/jcodec/containers/mp4/boxes/TrackHeaderBox;

    move-result-object v3

    const/16 v4, 0xf

    invoke-virtual {v3, v4}, Lorg/jcodec/containers/mp4/boxes/TrackHeaderBox;->setFlags(I)V

    invoke-virtual {v2, v3}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    invoke-virtual {v0, v2}, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->tapt(Lorg/jcodec/containers/mp4/boxes/TrakBox;)V

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/MediaBox;->createMediaBox()Lorg/jcodec/containers/mp4/boxes/MediaBox;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    iget v4, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->_timescale:I

    iget v5, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->totalFrames:I

    iget v6, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->frameDuration:I

    mul-int v5, v5, v6

    int-to-long v5, v5

    const/4 v7, 0x0

    new-instance v8, Ljava/util/Date;

    invoke-direct {v8}, Ljava/util/Date;-><init>()V

    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    move-result-wide v8

    new-instance v10, Ljava/util/Date;

    invoke-direct {v10}, Ljava/util/Date;-><init>()V

    invoke-virtual {v10}, Ljava/util/Date;->getTime()J

    move-result-wide v10

    const/4 v12, 0x0

    invoke-static/range {v4 .. v12}, Lorg/jcodec/containers/mp4/boxes/MediaHeaderBox;->createMediaHeaderBox(IJIJJI)Lorg/jcodec/containers/mp4/boxes/MediaHeaderBox;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/jcodec/containers/mp4/boxes/MediaBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    iget-object v4, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->type:Lorg/jcodec/containers/mp4/MP4TrackType;

    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/MP4TrackType;->getHandler()Ljava/lang/String;

    move-result-object v4

    const-string v5, "mhlr"

    const-string v6, "appl"

    invoke-static {v5, v4, v6, v7, v7}, Lorg/jcodec/containers/mp4/boxes/HandlerBox;->createHandlerBox(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lorg/jcodec/containers/mp4/boxes/HandlerBox;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/jcodec/containers/mp4/boxes/MediaBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;->createMediaInfoBox()Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/jcodec/containers/mp4/boxes/MediaBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    iget-object v3, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->type:Lorg/jcodec/containers/mp4/MP4TrackType;

    invoke-virtual {v0, v4, v3}, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->mediaHeader(Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;Lorg/jcodec/containers/mp4/MP4TrackType;)V

    const-string v3, "dhlr"

    const-string/jumbo v5, "url "

    invoke-static {v3, v5, v6, v7, v7}, Lorg/jcodec/containers/mp4/boxes/HandlerBox;->createHandlerBox(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lorg/jcodec/containers/mp4/boxes/HandlerBox;

    move-result-object v3

    invoke-virtual {v4, v3}, Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    invoke-virtual {v0, v4}, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->addDref(Lorg/jcodec/containers/mp4/boxes/NodeBox;)V

    new-instance v3, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    new-instance v5, Lorg/jcodec/containers/mp4/boxes/Header;

    const-string/jumbo v6, "stbl"

    invoke-direct {v5, v6}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v5}, Lorg/jcodec/containers/mp4/boxes/NodeBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    invoke-virtual {v4, v3}, Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    invoke-virtual {v0, v2}, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->putEdits(Lorg/jcodec/containers/mp4/boxes/TrakBox;)V

    invoke-virtual {v0, v2}, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->putName(Lorg/jcodec/containers/mp4/boxes/TrakBox;)V

    iget-object v4, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->sampleEntries:Ljava/util/List;

    new-array v5, v7, [Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    invoke-interface {v4, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    invoke-static {v4}, Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;->createSampleDescriptionBox([Lorg/jcodec/containers/mp4/boxes/SampleEntry;)Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    iget-object v4, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->samplesInChunks:Ljava/util/List;

    new-array v5, v7, [Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    invoke-interface {v4, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    invoke-static {v4}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;->createSampleToChunkBox([Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;)Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    iget v4, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->frameSize:I

    iget v5, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->totalFrames:I

    invoke-static {v4, v5}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->createSampleSizesBox(II)Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    new-array v1, v1, [Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    new-instance v4, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    iget v5, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->totalFrames:I

    iget v6, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->frameDuration:I

    invoke-direct {v4, v5, v6}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;-><init>(II)V

    aput-object v4, v1, v7

    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox;->createTimeToSampleBox([Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;)Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox;

    move-result-object v1

    invoke-virtual {v3, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    iget-object v1, v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->chunkOffsets:Lorg/jcodec/common/LongArrayList;

    invoke-virtual {v1}, Lorg/jcodec/common/LongArrayList;->toArray()[J

    move-result-object v1

    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;->createChunkOffsets64Box([J)Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;

    move-result-object v1

    invoke-virtual {v3, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    return-object v2

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "The muxer track has finished muxing"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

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

.method public getTrackTotalDuration()J
    .locals 2

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->totalFrames:I

    iget v1, p0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;->frameDuration:I

    mul-int v0, v0, v1

    int-to-long v0, v0

    return-wide v0
.end method
