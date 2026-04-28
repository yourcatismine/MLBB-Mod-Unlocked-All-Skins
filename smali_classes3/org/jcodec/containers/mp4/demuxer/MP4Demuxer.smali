.class public Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;
.super Ljava/lang/Object;
.source "MP4Demuxer.java"

# interfaces
.implements Lorg/jcodec/common/Demuxer;


# instance fields
.field protected input:Lorg/jcodec/common/io/SeekableByteChannel;

.field movie:Lorg/jcodec/containers/mp4/boxes/MovieBox;

.field private timecodeTrack:Lorg/jcodec/containers/mp4/demuxer/TimecodeMP4DemuxerTrack;

.field private tracks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->input:Lorg/jcodec/common/io/SeekableByteChannel;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->tracks:Ljava/util/List;

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->findMovieBox(Lorg/jcodec/common/io/SeekableByteChannel;)V

    return-void
.end method

.method public static createMP4Demuxer(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;

    invoke-direct {v0, p0}, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    return-object v0
.end method

.method public static createRawMP4Demuxer(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer$1;

    invoke-direct {v0, p0}, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer$1;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    return-object v0
.end method

.method private findMovieBox(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lorg/jcodec/containers/mp4/MP4Util;->parseFullMovieChannel(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mp4/MP4Util$Movie;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/MP4Util$Movie;->getMoov()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->movie:Lorg/jcodec/containers/mp4/boxes/MovieBox;

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->processHeader(Lorg/jcodec/containers/mp4/boxes/NodeBox;)V

    return-void

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Could not find movie meta information box"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private fromTrakBox(Lorg/jcodec/containers/mp4/boxes/TrakBox;)Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;
    .locals 3

    const-class v0, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    const-string v1, "mdia.minf.stbl.stsz"

    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->getDefaultSize()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->newTrack(Lorg/jcodec/containers/mp4/boxes/TrakBox;)Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;

    move-result-object p1

    return-object p1

    :cond_0
    new-instance v0, Lorg/jcodec/containers/mp4/demuxer/PCMMP4DemuxerTrack;

    iget-object v1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->movie:Lorg/jcodec/containers/mp4/boxes/MovieBox;

    iget-object v2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->input:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {v0, v1, p1, v2}, Lorg/jcodec/containers/mp4/demuxer/PCMMP4DemuxerTrack;-><init>(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/common/io/SeekableByteChannel;)V

    return-object v0
.end method

.method public static getTrackType(Lorg/jcodec/containers/mp4/boxes/TrakBox;)Lorg/jcodec/containers/mp4/MP4TrackType;
    .locals 2

    const-class v0, Lorg/jcodec/containers/mp4/boxes/HandlerBox;

    const-string v1, "mdia.hdlr"

    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p0

    check-cast p0, Lorg/jcodec/containers/mp4/boxes/HandlerBox;

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/HandlerBox;->getComponentSubType()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/containers/mp4/MP4TrackType;->fromHandler(Ljava/lang/String;)Lorg/jcodec/containers/mp4/MP4TrackType;

    move-result-object p0

    return-object p0
.end method

.method public static probe(Ljava/nio/ByteBuffer;)I
    .locals 10

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    const/16 v4, 0x8

    if-lt v3, v4, :cond_7

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    int-to-long v5, v3

    const-wide v7, 0xffffffffL

    and-long/2addr v5, v7

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    const-wide/16 v7, 0x1

    cmp-long v9, v5, v7

    if-nez v9, :cond_0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v5

    const/16 v4, 0x10

    goto :goto_1

    :cond_0
    const-wide/16 v7, 0x8

    cmp-long v9, v5, v7

    if-gez v9, :cond_1

    goto :goto_2

    :cond_1
    :goto_1
    sget v7, Lorg/jcodec/common/Fourcc;->ftyp:I

    if-ne v3, v7, :cond_2

    const-wide/16 v7, 0x40

    cmp-long v9, v5, v7

    if-ltz v9, :cond_4

    :cond_2
    sget v7, Lorg/jcodec/common/Fourcc;->moov:I

    if-ne v3, v7, :cond_3

    const-wide/32 v7, 0x6400000

    cmp-long v9, v5, v7

    if-ltz v9, :cond_4

    :cond_3
    sget v7, Lorg/jcodec/common/Fourcc;->free:I

    if-eq v3, v7, :cond_4

    sget v7, Lorg/jcodec/common/Fourcc;->mdat:I

    if-eq v3, v7, :cond_4

    sget v7, Lorg/jcodec/common/Fourcc;->wide:I

    if-ne v3, v7, :cond_5

    :cond_4
    add-int/lit8 v1, v1, 0x1

    :cond_5
    add-int/lit8 v2, v2, 0x1

    const-wide/32 v7, 0x7fffffff

    cmp-long v3, v5, v7

    if-ltz v3, :cond_6

    goto :goto_2

    :cond_6
    int-to-long v3, v4

    sub-long/2addr v5, v3

    long-to-int v3, v5

    invoke-static {p0, v3}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    goto :goto_0

    :cond_7
    :goto_2
    if-nez v2, :cond_8

    goto :goto_3

    :cond_8
    mul-int/lit8 v1, v1, 0x64

    div-int v0, v1, v2

    :goto_3
    return v0
.end method

.method private processHeader(Lorg/jcodec/containers/mp4/boxes/NodeBox;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lorg/jcodec/containers/mp4/boxes/TrakBox;

    const-string/jumbo v1, "trak"

    invoke-static {p1, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findAll(Lorg/jcodec/containers/mp4/boxes/Box;Ljava/lang/Class;Ljava/lang/String;)[Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p1

    check-cast p1, [Lorg/jcodec/containers/mp4/boxes/TrakBox;

    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v2, v0

    :goto_0
    array-length v3, p1

    if-ge v1, v3, :cond_1

    aget-object v3, p1, v1

    const-class v4, Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    const-string/jumbo v5, "stbl"

    const-string/jumbo v6, "stsd"

    const-string v7, "mdia"

    const-string v8, "minf"

    filled-new-array {v7, v8, v5, v6, v0}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v4

    check-cast v4, Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    if-eqz v4, :cond_0

    const-string/jumbo v5, "tmcd"

    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/SampleEntry;->getFourcc()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move-object v2, v3

    goto :goto_1

    :cond_0
    iget-object v4, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->tracks:Ljava/util/List;

    invoke-direct {p0, v3}, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->fromTrakBox(Lorg/jcodec/containers/mp4/boxes/TrakBox;)Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-eqz v2, :cond_2

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->getVideoTrack()Lorg/jcodec/common/DemuxerTrack;

    move-result-object p1

    if-eqz p1, :cond_2

    new-instance p1, Lorg/jcodec/containers/mp4/demuxer/TimecodeMP4DemuxerTrack;

    iget-object v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->movie:Lorg/jcodec/containers/mp4/boxes/MovieBox;

    iget-object v1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->input:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {p1, v0, v2, v1}, Lorg/jcodec/containers/mp4/demuxer/TimecodeMP4DemuxerTrack;-><init>(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/common/io/SeekableByteChannel;)V

    iput-object p1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->timecodeTrack:Lorg/jcodec/containers/mp4/demuxer/TimecodeMP4DemuxerTrack;

    :cond_2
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

    iget-object v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->input:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->close()V

    return-void
.end method

.method public getAudioTracks()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->tracks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;

    iget-object v3, v2, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;->box:Lorg/jcodec/containers/mp4/boxes/TrakBox;

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->isAudio()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getMovie()Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->movie:Lorg/jcodec/containers/mp4/boxes/MovieBox;

    return-object v0
.end method

.method public getTimecodeTrack()Lorg/jcodec/containers/mp4/demuxer/TimecodeMP4DemuxerTrack;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->timecodeTrack:Lorg/jcodec/containers/mp4/demuxer/TimecodeMP4DemuxerTrack;

    return-object v0
.end method

.method public getTrack(I)Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;
    .locals 3

    iget-object v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->tracks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;->getNo()I

    move-result v2

    if-ne v2, p1, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getTracks()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->tracks:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getVideoTrack()Lorg/jcodec/common/DemuxerTrack;
    .locals 3

    iget-object v0, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->tracks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;

    iget-object v2, v1, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;->box:Lorg/jcodec/containers/mp4/boxes/TrakBox;

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->isVideo()Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getVideoTracks()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->tracks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;

    iget-object v3, v2, Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;->box:Lorg/jcodec/containers/mp4/boxes/TrakBox;

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->isVideo()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method protected newTrack(Lorg/jcodec/containers/mp4/boxes/TrakBox;)Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;
    .locals 3

    new-instance v0, Lorg/jcodec/containers/mp4/demuxer/CodecMP4DemuxerTrack;

    iget-object v1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->movie:Lorg/jcodec/containers/mp4/boxes/MovieBox;

    iget-object v2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->input:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {v0, v1, p1, v2}, Lorg/jcodec/containers/mp4/demuxer/CodecMP4DemuxerTrack;-><init>(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/common/io/SeekableByteChannel;)V

    return-object v0
.end method
