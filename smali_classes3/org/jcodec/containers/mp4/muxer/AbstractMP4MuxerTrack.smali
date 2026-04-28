.class public abstract Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;
.super Ljava/lang/Object;
.source "AbstractMP4MuxerTrack.java"

# interfaces
.implements Lorg/jcodec/common/MuxerTrack;


# static fields
.field protected static final NO_TIMESCALE_SET:I = -0x1


# instance fields
.field protected _timescale:I

.field protected chunkDuration:J

.field protected chunkNo:I

.field protected curChunk:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field protected edits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/Edit;",
            ">;"
        }
    .end annotation
.end field

.field protected finished:Z

.field private name:Ljava/lang/String;

.field protected out:Lorg/jcodec/common/io/SeekableByteChannel;

.field protected sampleEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/SampleEntry;",
            ">;"
        }
    .end annotation
.end field

.field protected samplesInChunks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;",
            ">;"
        }
    .end annotation
.end field

.field protected samplesInLastChunk:I

.field protected tgtChunkDuration:Lorg/jcodec/common/model/Rational;

.field protected tgtChunkDurationUnit:Lorg/jcodec/common/model/Unit;

.field protected trackId:I

.field protected type:Lorg/jcodec/containers/mp4/MP4TrackType;


# direct methods
.method public constructor <init>(ILorg/jcodec/containers/mp4/MP4TrackType;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->_timescale:I

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->samplesInLastChunk:I

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->chunkNo:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->curChunk:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->samplesInChunks:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->sampleEntries:Ljava/util/List;

    iput p1, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->trackId:I

    iput-object p2, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->type:Lorg/jcodec/containers/mp4/MP4TrackType;

    return-void
.end method


# virtual methods
.method protected addDref(Lorg/jcodec/containers/mp4/boxes/NodeBox;)V
    .locals 3

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/DataInfoBox;->createDataInfoBox()Lorg/jcodec/containers/mp4/boxes/DataInfoBox;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/DataRefBox;->createDataRefBox()Lorg/jcodec/containers/mp4/boxes/DataRefBox;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/jcodec/containers/mp4/boxes/DataInfoBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    const-string v0, "alis"

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;->createHeader(Ljava/lang/String;J)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v0

    const/4 v1, 0x4

    new-array v1, v1, [B

    fill-array-data v1, :array_0

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/jcodec/containers/mp4/boxes/Box$LeafBox;->createLeafBox(Lorg/jcodec/containers/mp4/boxes/Header;Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mp4/boxes/Box$LeafBox;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/jcodec/containers/mp4/boxes/DataRefBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    return-void

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x1t
    .end array-data
.end method

.method public addSampleEntry(Lorg/jcodec/containers/mp4/boxes/SampleEntry;)Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;
    .locals 2

    iget-boolean v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->finished:Z

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "The muxer track has finished muxing"

    invoke-static {v0, v1}, Lorg/jcodec/common/Preconditions;->checkState(ZLjava/lang/Object;)V

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->sampleEntries:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method protected abstract finish(Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;)Lorg/jcodec/containers/mp4/boxes/Box;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public getDisplayDimensions()Lorg/jcodec/common/model/Size;
    .locals 4

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->sampleEntries:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->sampleEntries:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lorg/jcodec/containers/mp4/boxes/VideoSampleEntry;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->sampleEntries:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/VideoSampleEntry;

    const-class v1, Lorg/jcodec/containers/mp4/boxes/PixelAspectExt;

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/PixelAspectExt;->fourcc()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/PixelAspectExt;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/PixelAspectExt;->getRational()Lorg/jcodec/common/model/Rational;

    move-result-object v1

    goto :goto_0

    :cond_0
    new-instance v1, Lorg/jcodec/common/model/Rational;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v2}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    :goto_0
    invoke-virtual {v1}, Lorg/jcodec/common/model/Rational;->getNum()I

    move-result v2

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/VideoSampleEntry;->getWidth()I

    move-result v3

    mul-int v2, v2, v3

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rational;->getDen()I

    move-result v1

    div-int v1, v2, v1

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/VideoSampleEntry;->getHeight()I

    move-result v0

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    new-instance v2, Lorg/jcodec/common/model/Size;

    invoke-direct {v2, v1, v0}, Lorg/jcodec/common/model/Size;-><init>(II)V

    return-object v2
.end method

.method public getEntries()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/SampleEntry;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->sampleEntries:Ljava/util/List;

    return-object v0
.end method

.method protected getTimescale()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->_timescale:I

    return v0
.end method

.method public getTrackId()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->trackId:I

    return v0
.end method

.method public abstract getTrackTotalDuration()J
.end method

.method public getType()Lorg/jcodec/containers/mp4/MP4TrackType;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->type:Lorg/jcodec/containers/mp4/MP4TrackType;

    return-object v0
.end method

.method public isAudio()Z
    .locals 2

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->type:Lorg/jcodec/containers/mp4/MP4TrackType;

    sget-object v1, Lorg/jcodec/containers/mp4/MP4TrackType;->SOUND:Lorg/jcodec/containers/mp4/MP4TrackType;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isTimecode()Z
    .locals 2

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->type:Lorg/jcodec/containers/mp4/MP4TrackType;

    sget-object v1, Lorg/jcodec/containers/mp4/MP4TrackType;->TIMECODE:Lorg/jcodec/containers/mp4/MP4TrackType;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isVideo()Z
    .locals 2

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->type:Lorg/jcodec/containers/mp4/MP4TrackType;

    sget-object v1, Lorg/jcodec/containers/mp4/MP4TrackType;->VIDEO:Lorg/jcodec/containers/mp4/MP4TrackType;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected mediaHeader(Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;Lorg/jcodec/containers/mp4/MP4TrackType;)V
    .locals 9

    sget-object v0, Lorg/jcodec/containers/mp4/MP4TrackType;->VIDEO:Lorg/jcodec/containers/mp4/MP4TrackType;

    const/4 v1, 0x1

    if-ne v0, p2, :cond_0

    const/4 p2, 0x0

    invoke-static {p2, p2, p2, p2}, Lorg/jcodec/containers/mp4/boxes/VideoMediaHeaderBox;->createVideoMediaHeaderBox(IIII)Lorg/jcodec/containers/mp4/boxes/VideoMediaHeaderBox;

    move-result-object p2

    invoke-virtual {p2, v1}, Lorg/jcodec/containers/mp4/boxes/VideoMediaHeaderBox;->setFlags(I)V

    invoke-virtual {p1, p2}, Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/jcodec/containers/mp4/MP4TrackType;->SOUND:Lorg/jcodec/containers/mp4/MP4TrackType;

    if-ne v0, p2, :cond_1

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/SoundMediaHeaderBox;->createSoundMediaHeaderBox()Lorg/jcodec/containers/mp4/boxes/SoundMediaHeaderBox;

    move-result-object p2

    invoke-virtual {p2, v1}, Lorg/jcodec/containers/mp4/boxes/SoundMediaHeaderBox;->setFlags(I)V

    invoke-virtual {p1, p2}, Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    goto :goto_0

    :cond_1
    sget-object v0, Lorg/jcodec/containers/mp4/MP4TrackType;->TIMECODE:Lorg/jcodec/containers/mp4/MP4TrackType;

    if-ne v0, p2, :cond_2

    new-instance p2, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    new-instance v0, Lorg/jcodec/containers/mp4/boxes/Header;

    const-string v1, "gmhd"

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {p2, v0}, Lorg/jcodec/containers/mp4/boxes/NodeBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/GenericMediaInfoBox;->createGenericMediaInfoBox()Lorg/jcodec/containers/mp4/boxes/GenericMediaInfoBox;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    new-instance v0, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/Header;

    const-string/jumbo v2, "tmcd"

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    invoke-virtual {p2, v0}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xc

    const/4 v1, 0x3

    new-array v6, v1, [S

    fill-array-data v6, :array_0

    new-array v7, v1, [S

    fill-array-data v7, :array_1

    const-string v8, "Lucida Grande"

    invoke-static/range {v3 .. v8}, Lorg/jcodec/containers/mp4/boxes/TimecodeMediaInfoBox;->createTimecodeMediaInfoBox(SSS[S[SLjava/lang/String;)Lorg/jcodec/containers/mp4/boxes/TimecodeMediaInfoBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    invoke-virtual {p1, p2}, Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    goto :goto_0

    :cond_2
    sget-object p1, Lorg/jcodec/containers/mp4/MP4TrackType;->DATA:Lorg/jcodec/containers/mp4/MP4TrackType;

    if-ne p1, p2, :cond_3

    :goto_0
    return-void

    :cond_3
    new-instance p1, Lorg/jcodec/api/UnhandledStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Handler "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/MP4TrackType;->getHandler()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " not supported"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/jcodec/api/UnhandledStateException;-><init>(Ljava/lang/String;)V

    throw p1

    nop

    :array_0
    .array-data 2
        0x0s
        0x0s
        0x0s
    .end array-data

    nop

    :array_1
    .array-data 2
        0xffs
        0xffs
        0xffs
    .end array-data
.end method

.method protected putEdits(Lorg/jcodec/containers/mp4/boxes/TrakBox;)V
    .locals 3

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->edits:Ljava/util/List;

    if-eqz v0, :cond_0

    new-instance v0, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/Header;

    const-string v2, "edts"

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->edits:Ljava/util/List;

    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/EditListBox;->createEditListBox(Ljava/util/List;)Lorg/jcodec/containers/mp4/boxes/EditListBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    invoke-virtual {p1, v0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    :cond_0
    return-void
.end method

.method protected putName(Lorg/jcodec/containers/mp4/boxes/TrakBox;)V
    .locals 3

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->name:Ljava/lang/String;

    if-eqz v0, :cond_0

    new-instance v0, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/Header;

    const-string/jumbo v2, "udta"

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->name:Ljava/lang/String;

    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/NameBox;->createNameBox(Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/NameBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    invoke-virtual {p1, v0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    :cond_0
    return-void
.end method

.method public setEdits(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/Edit;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->edits:Ljava/util/List;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->name:Ljava/lang/String;

    return-void
.end method

.method setOut(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;
    .locals 0

    iput-object p1, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    return-object p0
.end method

.method public setTgtChunkDuration(Lorg/jcodec/common/model/Rational;Lorg/jcodec/common/model/Unit;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->tgtChunkDuration:Lorg/jcodec/common/model/Rational;

    iput-object p2, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->tgtChunkDurationUnit:Lorg/jcodec/common/model/Unit;

    return-void
.end method

.method public tapt(Lorg/jcodec/containers/mp4/boxes/TrakBox;)V
    .locals 4

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->getDisplayDimensions()Lorg/jcodec/common/model/Size;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->type:Lorg/jcodec/containers/mp4/MP4TrackType;

    sget-object v2, Lorg/jcodec/containers/mp4/MP4TrackType;->VIDEO:Lorg/jcodec/containers/mp4/MP4TrackType;

    if-ne v1, v2, :cond_0

    new-instance v1, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    new-instance v2, Lorg/jcodec/containers/mp4/boxes/Header;

    const-string/jumbo v3, "tapt"

    invoke-direct {v2, v3}, Lorg/jcodec/containers/mp4/boxes/Header;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Lorg/jcodec/containers/mp4/boxes/NodeBox;-><init>(Lorg/jcodec/containers/mp4/boxes/Header;)V

    invoke-virtual {v0}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Lorg/jcodec/containers/mp4/boxes/ClearApertureBox;->createClearApertureBox(II)Lorg/jcodec/containers/mp4/boxes/ClearApertureBox;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    invoke-virtual {v0}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Lorg/jcodec/containers/mp4/boxes/ProductionApertureBox;->createProductionApertureBox(II)Lorg/jcodec/containers/mp4/boxes/ProductionApertureBox;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    invoke-virtual {v0}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result v0

    invoke-static {v2, v0}, Lorg/jcodec/containers/mp4/boxes/EncodedPixelBox;->createEncodedPixelBox(II)Lorg/jcodec/containers/mp4/boxes/EncodedPixelBox;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    invoke-virtual {p1, v1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    :cond_0
    return-void
.end method
