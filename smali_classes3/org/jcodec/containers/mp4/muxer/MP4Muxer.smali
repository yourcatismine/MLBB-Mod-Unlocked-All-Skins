.class public Lorg/jcodec/containers/mp4/muxer/MP4Muxer;
.super Ljava/lang/Object;
.source "MP4Muxer.java"

# interfaces
.implements Lorg/jcodec/common/Muxer;


# instance fields
.field protected mdatOffset:J

.field private nextTrackId:I

.field protected out:Lorg/jcodec/common/io/SeekableByteChannel;

.field private tracks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/containers/mp4/boxes/FileTypeBox;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->nextTrackId:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->tracks:Ljava/util/List;

    iput-object p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    const/16 v0, 0x400

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/jcodec/containers/mp4/boxes/FileTypeBox;->write(Ljava/nio/ByteBuffer;)V

    const-string/jumbo p2, "wide"

    const-wide/16 v1, 0x8

    invoke-static {p2, v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;->createHeader(Ljava/lang/String;J)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object p2

    invoke-virtual {p2, v0}, Lorg/jcodec/containers/mp4/boxes/Header;->write(Ljava/nio/ByteBuffer;)V

    const-string p2, "mdat"

    const-wide/16 v1, 0x1

    invoke-static {p2, v1, v2}, Lorg/jcodec/containers/mp4/boxes/Header;->createHeader(Ljava/lang/String;J)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object p2

    invoke-virtual {p2, v0}, Lorg/jcodec/containers/mp4/boxes/Header;->write(Ljava/nio/ByteBuffer;)V

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result p2

    int-to-long v1, p2

    iput-wide v1, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->mdatOffset:J

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-interface {p1, v0}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    return-void
.end method

.method private addTrack(Lorg/jcodec/containers/mp4/MP4TrackType;Lorg/jcodec/common/Codec;)Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;
    .locals 3

    new-instance v0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;

    iget v1, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->nextTrackId:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->nextTrackId:I

    invoke-direct {v0, v1, p1, p2}, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;-><init>(ILorg/jcodec/containers/mp4/MP4TrackType;Lorg/jcodec/common/Codec;)V

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->addTrack(Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;)Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;

    move-result-object p1

    check-cast p1, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;

    return-object p1
.end method

.method public static createMP4Muxer(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/containers/mp4/Brand;)Lorg/jcodec/containers/mp4/muxer/MP4Muxer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/Brand;->getFileTypeBox()Lorg/jcodec/containers/mp4/boxes/FileTypeBox;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/containers/mp4/boxes/FileTypeBox;)V

    return-object v0
.end method

.method public static createMP4MuxerToChannel(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mp4/muxer/MP4Muxer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;

    sget-object v1, Lorg/jcodec/containers/mp4/Brand;->MP4:Lorg/jcodec/containers/mp4/Brand;

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/Brand;->getFileTypeBox()Lorg/jcodec/containers/mp4/boxes/FileTypeBox;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/containers/mp4/boxes/FileTypeBox;)V

    return-object v0
.end method

.method private movieHeader()Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;
    .locals 14

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->tracks:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->getTimescale()I

    move-result v0

    iget-object v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->tracks:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->getTrackTotalDuration()J

    move-result-wide v1

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->getVideoTrack()Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->getTimescale()I

    move-result v0

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->getTrackTotalDuration()J

    move-result-wide v1

    :cond_0
    move v3, v0

    move-wide v4, v1

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v8

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v10

    const/16 v0, 0x9

    new-array v12, v0, [I

    fill-array-data v12, :array_0

    iget v13, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->nextTrackId:I

    invoke-static/range {v3 .. v13}, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;->createMovieHeaderBox(IJFFJJ[II)Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;

    move-result-object v0

    return-object v0

    nop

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


# virtual methods
.method public addAudioTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/AudioCodecMeta;)Lorg/jcodec/common/MuxerTrack;
    .locals 1

    invoke-virtual {p2}, Lorg/jcodec/common/AudioCodecMeta;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object p2

    sget-object v0, Lorg/jcodec/common/Codec;->PCM:Lorg/jcodec/common/Codec;

    if-ne p1, v0, :cond_0

    invoke-virtual {p0, p2}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->addPCMAudioTrack(Lorg/jcodec/common/AudioFormat;)Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;

    move-result-object p1

    return-object p1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->addCompressedAudioTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/AudioFormat;)Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;

    move-result-object p1

    return-object p1
.end method

.method public addCompressedAudioTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/AudioFormat;)Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;
    .locals 1

    sget-object v0, Lorg/jcodec/containers/mp4/MP4TrackType;->SOUND:Lorg/jcodec/containers/mp4/MP4TrackType;

    invoke-direct {p0, v0, p1}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->addTrack(Lorg/jcodec/containers/mp4/MP4TrackType;Lorg/jcodec/common/Codec;)Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->addAudioSampleEntry(Lorg/jcodec/common/AudioFormat;)V

    return-object p1
.end method

.method public addPCMAudioTrack(Lorg/jcodec/common/AudioFormat;)Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;
    .locals 3

    new-instance v0, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;

    iget v1, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->nextTrackId:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->nextTrackId:I

    invoke-direct {v0, v1, p1}, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;-><init>(ILorg/jcodec/common/AudioFormat;)V

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->addTrack(Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;)Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;

    move-result-object p1

    check-cast p1, Lorg/jcodec/containers/mp4/muxer/PCMMP4MuxerTrack;

    return-object p1
.end method

.method public addTimecodeTrack()Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;
    .locals 3

    new-instance v0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;

    iget v1, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->nextTrackId:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->nextTrackId:I

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;-><init>(I)V

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->addTrack(Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;)Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/muxer/TimecodeMP4MuxerTrack;

    return-object v0
.end method

.method public addTrack(Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;)Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;",
            ">(TT;)TT;"
        }
    .end annotation

    const-string/jumbo v0, "track can not be null"

    invoke-static {p1, v0}, Lorg/jcodec/common/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->getTrackId()I

    move-result v0

    iget v1, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->nextTrackId:I

    const/4 v2, 0x1

    if-gt v0, v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Lorg/jcodec/common/Preconditions;->checkArgument(Z)V

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->hasTrackId(I)Z

    move-result v1

    xor-int/2addr v1, v2

    const-string/jumbo v3, "track with id %s already exists"

    invoke-static {v1, v3, v0}, Lorg/jcodec/common/Preconditions;->checkArgument(ZLjava/lang/String;I)V

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->tracks:Ljava/util/List;

    iget-object v3, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {p1, v3}, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->setOut(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/2addr v0, v2

    iget v1, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->nextTrackId:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->nextTrackId:I

    return-object p1
.end method

.method public addTrackWithId(Lorg/jcodec/containers/mp4/MP4TrackType;Lorg/jcodec/common/Codec;I)Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;
    .locals 2

    invoke-virtual {p0, p3}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->hasTrackId(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string/jumbo v1, "track with id %s already exists"

    invoke-static {v0, v1, p3}, Lorg/jcodec/common/Preconditions;->checkArgument(ZLjava/lang/String;I)V

    new-instance v0, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;

    invoke-direct {v0, p3, p1, p2}, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;-><init>(ILorg/jcodec/containers/mp4/MP4TrackType;Lorg/jcodec/common/Codec;)V

    iget-object p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->tracks:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->nextTrackId:I

    add-int/lit8 p3, p3, 0x1

    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->nextTrackId:I

    return-object v0
.end method

.method public addVideoTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/VideoCodecMeta;)Lorg/jcodec/common/MuxerTrack;
    .locals 2

    sget-object v0, Lorg/jcodec/containers/mp4/MP4TrackType;->VIDEO:Lorg/jcodec/containers/mp4/MP4TrackType;

    invoke-direct {p0, v0, p1}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->addTrack(Lorg/jcodec/containers/mp4/MP4TrackType;Lorg/jcodec/common/Codec;)Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;

    move-result-object v0

    if-nez p2, :cond_1

    sget-object v1, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    const-string v1, "VideoCodecMeta is required upfront for all codecs but H.264"

    invoke-static {p1, v1}, Lorg/jcodec/common/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    invoke-virtual {v0, p2}, Lorg/jcodec/containers/mp4/muxer/CodecMP4MuxerTrack;->addVideoSampleEntry(Lorg/jcodec/common/VideoCodecMeta;)V

    return-object v0
.end method

.method public finalizeHeader()Lorg/jcodec/containers/mp4/boxes/MovieBox;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->createMovieBox()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v0

    invoke-direct {p0}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->movieHeader()Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->addFirst(Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;)V

    iget-object v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->tracks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;

    invoke-virtual {v3, v1}, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->finish(Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v0, v3}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public finish()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->tracks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "Can not save header with 0 tracks."

    invoke-static {v0, v1}, Lorg/jcodec/common/Preconditions;->checkState(ZLjava/lang/Object;)V

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->finalizeHeader()Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->storeHeader(Lorg/jcodec/containers/mp4/boxes/MovieBox;)V

    return-void
.end method

.method public getAudioTracks()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->tracks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;

    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->isAudio()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getNextTrackId()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->nextTrackId:I

    return v0
.end method

.method public getTimecodeTrack()Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;
    .locals 3

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->tracks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->isTimecode()Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->tracks:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getVideoTrack()Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;
    .locals 3

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->tracks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->isVideo()Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public hasTrackId(I)Z
    .locals 2

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->tracks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/muxer/AbstractMP4MuxerTrack;->getTrackId()I

    move-result v1

    if-ne v1, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public storeHeader(Lorg/jcodec/containers/mp4/boxes/MovieBox;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v0

    iget-wide v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->mdatOffset:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x8

    add-long/2addr v0, v2

    iget-object v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {v2, p1}, Lorg/jcodec/containers/mp4/MP4Util;->writeMovie(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;)V

    iget-object p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    iget-wide v2, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->mdatOffset:J

    invoke-interface {p1, v2, v3}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object p1, p0, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {p1, v0, v1}, Lorg/jcodec/common/io/NIOUtils;->writeLong(Ljava/nio/channels/WritableByteChannel;J)V

    return-void
.end method
