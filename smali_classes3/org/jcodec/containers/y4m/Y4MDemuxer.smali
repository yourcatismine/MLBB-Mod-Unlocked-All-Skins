.class public Lorg/jcodec/containers/y4m/Y4MDemuxer;
.super Ljava/lang/Object;
.source "Y4MDemuxer.java"

# interfaces
.implements Lorg/jcodec/common/DemuxerTrack;
.implements Lorg/jcodec/common/Demuxer;


# instance fields
.field private bufSize:I

.field private fps:Lorg/jcodec/common/model/Rational;

.field private frameNum:I

.field private height:I

.field private invalidFormat:Ljava/lang/String;

.field private is:Lorg/jcodec/common/io/SeekableByteChannel;

.field private totalDuration:I

.field private totalFrames:I

.field private width:I


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->is:Lorg/jcodec/common/io/SeekableByteChannel;

    const/16 v0, 0x800

    invoke-static {p1, v0}, Lorg/jcodec/common/io/NIOUtils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/containers/y4m/Y4MDemuxer;->readLine(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x20

    invoke-static {v0, v1}, Lorg/jcodec/common/StringUtils;->splitC(Ljava/lang/String;C)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v2, v0, v1

    const-string v3, "YUV4MPEG2"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string p1, "Not yuv4mpeg stream"

    iput-object p1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->invalidFormat:Ljava/lang/String;

    return-void

    :cond_0
    const/16 v2, 0x43

    invoke-static {v0, v2}, Lorg/jcodec/containers/y4m/Y4MDemuxer;->find([Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    const-string v3, "420"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string p1, "Only yuv420p is supported"

    iput-object p1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->invalidFormat:Ljava/lang/String;

    return-void

    :cond_1
    const/16 v2, 0x57

    invoke-static {v0, v2}, Lorg/jcodec/containers/y4m/Y4MDemuxer;->find([Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->width:I

    const/16 v2, 0x48

    invoke-static {v0, v2}, Lorg/jcodec/containers/y4m/Y4MDemuxer;->find([Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->height:I

    const/16 v2, 0x46

    invoke-static {v0, v2}, Lorg/jcodec/containers/y4m/Y4MDemuxer;->find([Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    const/16 v2, 0x3a

    invoke-static {v0, v2}, Lorg/jcodec/common/StringUtils;->splitC(Ljava/lang/String;C)[Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lorg/jcodec/common/model/Rational;

    aget-object v1, v0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x1

    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {v2, v1, v0}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    iput-object v2, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->fps:Lorg/jcodec/common/model/Rational;

    :cond_2
    iget-object v0, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->is:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    int-to-long v1, p1

    invoke-interface {v0, v1, v2}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget p1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->width:I

    iget v0, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->height:I

    mul-int p1, p1, v0

    iput p1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->bufSize:I

    div-int/lit8 v0, p1, 0x2

    add-int/2addr p1, v0

    iput p1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->bufSize:I

    iget-object p1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->is:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {p1}, Lorg/jcodec/common/io/SeekableByteChannel;->size()J

    move-result-wide v0

    iget p1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->bufSize:I

    add-int/lit8 p1, p1, 0x7

    int-to-long v2, p1

    div-long/2addr v0, v2

    long-to-int p1, v0

    iput p1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->totalFrames:I

    iget-object v0, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->fps:Lorg/jcodec/common/model/Rational;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Rational;->getDen()I

    move-result v0

    mul-int p1, p1, v0

    iget-object v0, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->fps:Lorg/jcodec/common/model/Rational;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Rational;->getNum()I

    move-result v0

    div-int/2addr p1, v0

    iput p1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->totalDuration:I

    return-void
.end method

.method private static find([Ljava/lang/String;C)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    aget-object v2, p0, v1

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, p1, :cond_0

    const/4 p0, 0x1

    invoke-virtual {v2, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static readLine(Ljava/nio/ByteBuffer;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    const/16 v2, 0xa

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    :cond_1
    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->toArray(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/platform/Platform;->stringFromBytes([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->is:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->close()V

    return-void
.end method

.method public getAudioTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public getFps()Lorg/jcodec/common/model/Rational;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->fps:Lorg/jcodec/common/model/Rational;

    return-object v0
.end method

.method public getMeta()Lorg/jcodec/common/DemuxerTrackMeta;
    .locals 11

    new-instance v10, Lorg/jcodec/common/DemuxerTrackMeta;

    sget-object v1, Lorg/jcodec/common/TrackType;->VIDEO:Lorg/jcodec/common/TrackType;

    sget-object v2, Lorg/jcodec/common/Codec;->RAW:Lorg/jcodec/common/Codec;

    iget v0, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->totalDuration:I

    int-to-double v3, v0

    const/4 v5, 0x0

    iget v6, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->totalFrames:I

    const/4 v7, 0x0

    new-instance v0, Lorg/jcodec/common/model/Size;

    iget v8, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->width:I

    iget v9, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->height:I

    invoke-direct {v0, v8, v9}, Lorg/jcodec/common/model/Size;-><init>(II)V

    sget-object v8, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v0, v8}, Lorg/jcodec/common/VideoCodecMeta;->createSimpleVideoCodecMeta(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/VideoCodecMeta;

    move-result-object v8

    const/4 v9, 0x0

    move-object v0, v10

    invoke-direct/range {v0 .. v9}, Lorg/jcodec/common/DemuxerTrackMeta;-><init>(Lorg/jcodec/common/TrackType;Lorg/jcodec/common/Codec;D[IILjava/nio/ByteBuffer;Lorg/jcodec/common/VideoCodecMeta;Lorg/jcodec/common/AudioCodecMeta;)V

    return-object v10
.end method

.method public getTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public getVideoTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/containers/y4m/Y4MDemuxer;->getTracks()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public nextFrame()Lorg/jcodec/common/model/Packet;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->invalidFormat:Ljava/lang/String;

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->is:Lorg/jcodec/common/io/SeekableByteChannel;

    const/16 v1, 0x800

    invoke-static {v0, v1}, Lorg/jcodec/common/io/NIOUtils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/containers/y4m/Y4MDemuxer;->readLine(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v2, "FRAME"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->is:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v1}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v2

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    int-to-long v4, v0

    sub-long/2addr v2, v4

    invoke-interface {v1, v2, v3}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v0, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->is:Lorg/jcodec/common/io/SeekableByteChannel;

    iget v1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->bufSize:I

    invoke-static {v0, v1}, Lorg/jcodec/common/io/NIOUtils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v3

    new-instance v0, Lorg/jcodec/common/model/Packet;

    iget v1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->frameNum:I

    iget-object v2, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->fps:Lorg/jcodec/common/model/Rational;

    invoke-virtual {v2}, Lorg/jcodec/common/model/Rational;->getDen()I

    move-result v2

    mul-int v1, v1, v2

    int-to-long v4, v1

    iget-object v1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->fps:Lorg/jcodec/common/model/Rational;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rational;->getNum()I

    move-result v6

    iget-object v1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->fps:Lorg/jcodec/common/model/Rational;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rational;->getDen()I

    move-result v1

    int-to-long v7, v1

    iget v1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->frameNum:I

    int-to-long v9, v1

    sget-object v11, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    const/4 v12, 0x0

    iget v13, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->frameNum:I

    move-object v2, v0

    invoke-direct/range {v2 .. v13}, Lorg/jcodec/common/model/Packet;-><init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;I)V

    iget v1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->frameNum:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->frameNum:I

    return-object v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0

    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid input: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;->invalidFormat:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
