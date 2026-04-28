.class public Lorg/jcodec/api/FrameGrab;
.super Ljava/lang/Object;
.source "FrameGrab.java"


# instance fields
.field private buffers:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "[[B>;"
        }
    .end annotation
.end field

.field private decoder:Lorg/jcodec/api/specific/ContainerAdaptor;

.field private videoTrack:Lorg/jcodec/common/SeekableDemuxerTrack;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/api/FrameGrab;->videoTrack:Lorg/jcodec/common/SeekableDemuxerTrack;

    iput-object p2, p0, Lorg/jcodec/api/FrameGrab;->decoder:Lorg/jcodec/api/specific/ContainerAdaptor;

    new-instance p1, Ljava/lang/ThreadLocal;

    invoke-direct {p1}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object p1, p0, Lorg/jcodec/api/FrameGrab;->buffers:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public static createFrameGrab(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/api/FrameGrab;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    const/high16 v0, 0x10000

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-interface {p0, v0}, Lorg/jcodec/common/io/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-static {v0}, Lorg/jcodec/common/JCodecUtil;->detectFormatBuffer(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/Format;

    move-result-object v0

    if-eqz v0, :cond_3

    sget-object v1, Lorg/jcodec/api/FrameGrab$1;->$SwitchMap$org$jcodec$common$Format:[I

    invoke-virtual {v0}, Lorg/jcodec/common/Format;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 p0, 0x2

    if-eq v0, p0, :cond_1

    const/4 p0, 0x3

    if-eq v0, p0, :cond_0

    new-instance p0, Lorg/jcodec/api/UnsupportedFormatException;

    const-string v0, "Container format is not supported by JCodec"

    invoke-direct {p0, v0}, Lorg/jcodec/api/UnsupportedFormatException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    new-instance p0, Lorg/jcodec/api/UnsupportedFormatException;

    const-string v0, "MPEG TS is temporarily unsupported."

    invoke-direct {p0, v0}, Lorg/jcodec/api/UnsupportedFormatException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Lorg/jcodec/api/UnsupportedFormatException;

    const-string v0, "MPEG PS is temporarily unsupported."

    invoke-direct {p0, v0}, Lorg/jcodec/api/UnsupportedFormatException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p0}, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->createMP4Demuxer(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->getVideoTrack()Lorg/jcodec/common/DemuxerTrack;

    move-result-object p0

    check-cast p0, Lorg/jcodec/common/SeekableDemuxerTrack;

    new-instance v0, Lorg/jcodec/api/FrameGrab;

    invoke-static {p0}, Lorg/jcodec/api/FrameGrab;->detectDecoder(Lorg/jcodec/common/SeekableDemuxerTrack;)Lorg/jcodec/api/specific/ContainerAdaptor;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lorg/jcodec/api/FrameGrab;-><init>(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;)V

    invoke-direct {v0}, Lorg/jcodec/api/FrameGrab;->decodeLeadingFrames()V

    return-object v0

    :cond_3
    new-instance p0, Lorg/jcodec/api/UnsupportedFormatException;

    const-string v0, "Could not detect the format of the input video."

    invoke-direct {p0, v0}, Lorg/jcodec/api/UnsupportedFormatException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private decodeLeadingFrames()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    invoke-direct {p0}, Lorg/jcodec/api/FrameGrab;->sdt()Lorg/jcodec/common/SeekableDemuxerTrack;

    move-result-object v0

    invoke-interface {v0}, Lorg/jcodec/common/SeekableDemuxerTrack;->getCurFrame()J

    move-result-wide v1

    long-to-int v2, v1

    invoke-direct {p0, v2}, Lorg/jcodec/api/FrameGrab;->detectKeyFrame(I)I

    move-result v1

    int-to-long v3, v1

    invoke-interface {v0, v3, v4}, Lorg/jcodec/common/SeekableDemuxerTrack;->gotoFrame(J)Z

    invoke-interface {v0}, Lorg/jcodec/common/SeekableDemuxerTrack;->nextFrame()Lorg/jcodec/common/model/Packet;

    move-result-object v1

    iget-object v3, p0, Lorg/jcodec/api/FrameGrab;->decoder:Lorg/jcodec/api/specific/ContainerAdaptor;

    if-nez v3, :cond_0

    invoke-static {v0}, Lorg/jcodec/api/FrameGrab;->detectDecoder(Lorg/jcodec/common/SeekableDemuxerTrack;)Lorg/jcodec/api/specific/ContainerAdaptor;

    move-result-object v3

    iput-object v3, p0, Lorg/jcodec/api/FrameGrab;->decoder:Lorg/jcodec/api/specific/ContainerAdaptor;

    :cond_0
    :goto_0
    invoke-virtual {v1}, Lorg/jcodec/common/model/Packet;->getFrameNo()J

    move-result-wide v3

    int-to-long v5, v2

    cmp-long v7, v3, v5

    if-gez v7, :cond_1

    iget-object v3, p0, Lorg/jcodec/api/FrameGrab;->decoder:Lorg/jcodec/api/specific/ContainerAdaptor;

    invoke-direct {p0}, Lorg/jcodec/api/FrameGrab;->getBuffer()[[B

    move-result-object v4

    invoke-interface {v3, v1, v4}, Lorg/jcodec/api/specific/ContainerAdaptor;->decodeFrame(Lorg/jcodec/common/model/Packet;[[B)Lorg/jcodec/common/model/Picture;

    invoke-interface {v0}, Lorg/jcodec/common/SeekableDemuxerTrack;->nextFrame()Lorg/jcodec/common/model/Packet;

    move-result-object v1

    goto :goto_0

    :cond_1
    invoke-interface {v0, v5, v6}, Lorg/jcodec/common/SeekableDemuxerTrack;->gotoFrame(J)Z

    return-void
.end method

.method private static detectDecoder(Lorg/jcodec/common/SeekableDemuxerTrack;)Lorg/jcodec/api/specific/ContainerAdaptor;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    invoke-interface {p0}, Lorg/jcodec/common/SeekableDemuxerTrack;->getMeta()Lorg/jcodec/common/DemuxerTrackMeta;

    move-result-object p0

    sget-object v0, Lorg/jcodec/api/FrameGrab$1;->$SwitchMap$org$jcodec$common$Codec:[I

    invoke-virtual {p0}, Lorg/jcodec/common/DemuxerTrackMeta;->getCodec()Lorg/jcodec/common/Codec;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    new-instance v0, Lorg/jcodec/api/specific/AVCMP4Adaptor;

    invoke-direct {v0, p0}, Lorg/jcodec/api/specific/AVCMP4Adaptor;-><init>(Lorg/jcodec/common/DemuxerTrackMeta;)V

    return-object v0

    :cond_0
    new-instance p0, Lorg/jcodec/api/UnsupportedFormatException;

    const-string v0, "Codec is not supported"

    invoke-direct {p0, v0}, Lorg/jcodec/api/UnsupportedFormatException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private detectKeyFrame(I)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/FrameGrab;->videoTrack:Lorg/jcodec/common/SeekableDemuxerTrack;

    invoke-interface {v0}, Lorg/jcodec/common/SeekableDemuxerTrack;->getMeta()Lorg/jcodec/common/DemuxerTrackMeta;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/DemuxerTrackMeta;->getSeekFrames()[I

    move-result-object v0

    if-nez v0, :cond_0

    return p1

    :cond_0
    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_2

    aget v3, v0, v2

    if-le v3, p1, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    move v1, v3

    goto :goto_0

    :cond_2
    :goto_1
    return v1
.end method

.method private getBuffer()[[B
    .locals 2

    iget-object v0, p0, Lorg/jcodec/api/FrameGrab;->buffers:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[B

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/api/FrameGrab;->decoder:Lorg/jcodec/api/specific/ContainerAdaptor;

    invoke-interface {v0}, Lorg/jcodec/api/specific/ContainerAdaptor;->allocatePicture()[[B

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/api/FrameGrab;->buffers:Ljava/lang/ThreadLocal;

    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_0
    return-object v0
.end method

.method public static getFrameAtSec(Ljava/io/File;D)Lorg/jcodec/common/model/Picture;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    :try_start_0
    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->readableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {p0}, Lorg/jcodec/api/FrameGrab;->createFrameGrab(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/api/FrameGrab;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/api/FrameGrab;->seekToSecondPrecise(D)Lorg/jcodec/api/FrameGrab;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/api/FrameGrab;->getNativeFrame()Lorg/jcodec/common/model/Picture;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catchall_1
    move-exception p1

    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    throw p1
.end method

.method public static getFrameFromChannel(Lorg/jcodec/common/io/SeekableByteChannel;I)Lorg/jcodec/common/model/Picture;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jcodec/api/JCodecException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lorg/jcodec/api/FrameGrab;->createFrameGrab(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/api/FrameGrab;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/jcodec/api/FrameGrab;->seekToFramePrecise(I)Lorg/jcodec/api/FrameGrab;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/api/FrameGrab;->getNativeFrame()Lorg/jcodec/common/model/Picture;

    move-result-object p0

    return-object p0
.end method

.method public static getFrameFromChannelAtSec(Lorg/jcodec/common/io/SeekableByteChannel;D)Lorg/jcodec/common/model/Picture;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jcodec/api/JCodecException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lorg/jcodec/api/FrameGrab;->createFrameGrab(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/api/FrameGrab;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lorg/jcodec/api/FrameGrab;->seekToSecondPrecise(D)Lorg/jcodec/api/FrameGrab;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/api/FrameGrab;->getNativeFrame()Lorg/jcodec/common/model/Picture;

    move-result-object p0

    return-object p0
.end method

.method public static getFrameFromFile(Ljava/io/File;I)Lorg/jcodec/common/model/Picture;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    :try_start_0
    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->readableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {p0}, Lorg/jcodec/api/FrameGrab;->createFrameGrab(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/api/FrameGrab;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/jcodec/api/FrameGrab;->seekToFramePrecise(I)Lorg/jcodec/api/FrameGrab;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/api/FrameGrab;->getNativeFrame()Lorg/jcodec/common/model/Picture;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catchall_1
    move-exception p1

    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    throw p1
.end method

.method public static getNativeFrameAtFrame(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;I)Lorg/jcodec/common/model/Picture;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/api/FrameGrab;

    invoke-direct {v0, p0, p1}, Lorg/jcodec/api/FrameGrab;-><init>(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;)V

    invoke-virtual {v0, p2}, Lorg/jcodec/api/FrameGrab;->seekToFramePrecise(I)Lorg/jcodec/api/FrameGrab;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/api/FrameGrab;->getNativeFrame()Lorg/jcodec/common/model/Picture;

    move-result-object p0

    return-object p0
.end method

.method public static getNativeFrameAtSec(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;D)Lorg/jcodec/common/model/Picture;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/api/FrameGrab;

    invoke-direct {v0, p0, p1}, Lorg/jcodec/api/FrameGrab;-><init>(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;)V

    invoke-virtual {v0, p2, p3}, Lorg/jcodec/api/FrameGrab;->seekToSecondPrecise(D)Lorg/jcodec/api/FrameGrab;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/api/FrameGrab;->getNativeFrame()Lorg/jcodec/common/model/Picture;

    move-result-object p0

    return-object p0
.end method

.method public static getNativeFrameAtSecSloppy(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;D)Lorg/jcodec/common/model/Picture;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/api/FrameGrab;

    invoke-direct {v0, p0, p1}, Lorg/jcodec/api/FrameGrab;-><init>(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;)V

    invoke-virtual {v0, p2, p3}, Lorg/jcodec/api/FrameGrab;->seekToSecondSloppy(D)Lorg/jcodec/api/FrameGrab;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/api/FrameGrab;->getNativeFrame()Lorg/jcodec/common/model/Picture;

    move-result-object p0

    return-object p0
.end method

.method public static getNativeFrameSloppy(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;I)Lorg/jcodec/common/model/Picture;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/api/FrameGrab;

    invoke-direct {v0, p0, p1}, Lorg/jcodec/api/FrameGrab;-><init>(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;)V

    invoke-virtual {v0, p2}, Lorg/jcodec/api/FrameGrab;->seekToFrameSloppy(I)Lorg/jcodec/api/FrameGrab;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/api/FrameGrab;->getNativeFrame()Lorg/jcodec/common/model/Picture;

    move-result-object p0

    return-object p0
.end method

.method private goToPrevKeyframe()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    invoke-direct {p0}, Lorg/jcodec/api/FrameGrab;->sdt()Lorg/jcodec/common/SeekableDemuxerTrack;

    move-result-object v0

    invoke-direct {p0}, Lorg/jcodec/api/FrameGrab;->sdt()Lorg/jcodec/common/SeekableDemuxerTrack;

    move-result-object v1

    invoke-interface {v1}, Lorg/jcodec/common/SeekableDemuxerTrack;->getCurFrame()J

    move-result-wide v1

    long-to-int v2, v1

    invoke-direct {p0, v2}, Lorg/jcodec/api/FrameGrab;->detectKeyFrame(I)I

    move-result v1

    int-to-long v1, v1

    invoke-interface {v0, v1, v2}, Lorg/jcodec/common/SeekableDemuxerTrack;->gotoFrame(J)Z

    return-void
.end method

.method private sdt()Lorg/jcodec/common/SeekableDemuxerTrack;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/FrameGrab;->videoTrack:Lorg/jcodec/common/SeekableDemuxerTrack;

    instance-of v1, v0, Lorg/jcodec/common/SeekableDemuxerTrack;

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Lorg/jcodec/api/JCodecException;

    const-string v1, "Not a seekable track"

    invoke-direct {v0, v1}, Lorg/jcodec/api/JCodecException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getDecoder()Lorg/jcodec/api/specific/ContainerAdaptor;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/FrameGrab;->decoder:Lorg/jcodec/api/specific/ContainerAdaptor;

    return-object v0
.end method

.method public getMediaInfo()Lorg/jcodec/api/MediaInfo;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/FrameGrab;->decoder:Lorg/jcodec/api/specific/ContainerAdaptor;

    invoke-interface {v0}, Lorg/jcodec/api/specific/ContainerAdaptor;->getMediaInfo()Lorg/jcodec/api/MediaInfo;

    move-result-object v0

    return-object v0
.end method

.method public getNativeFrame()Lorg/jcodec/common/model/Picture;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/FrameGrab;->videoTrack:Lorg/jcodec/common/SeekableDemuxerTrack;

    invoke-interface {v0}, Lorg/jcodec/common/SeekableDemuxerTrack;->nextFrame()Lorg/jcodec/common/model/Packet;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    iget-object v1, p0, Lorg/jcodec/api/FrameGrab;->decoder:Lorg/jcodec/api/specific/ContainerAdaptor;

    invoke-direct {p0}, Lorg/jcodec/api/FrameGrab;->getBuffer()[[B

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lorg/jcodec/api/specific/ContainerAdaptor;->decodeFrame(Lorg/jcodec/common/model/Packet;[[B)Lorg/jcodec/common/model/Picture;

    move-result-object v0

    return-object v0
.end method

.method public getNativeFrameWithMetadata()Lorg/jcodec/api/PictureWithMetadata;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/FrameGrab;->videoTrack:Lorg/jcodec/common/SeekableDemuxerTrack;

    invoke-interface {v0}, Lorg/jcodec/common/SeekableDemuxerTrack;->nextFrame()Lorg/jcodec/common/model/Packet;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    iget-object v1, p0, Lorg/jcodec/api/FrameGrab;->decoder:Lorg/jcodec/api/specific/ContainerAdaptor;

    invoke-direct {p0}, Lorg/jcodec/api/FrameGrab;->getBuffer()[[B

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lorg/jcodec/api/specific/ContainerAdaptor;->decodeFrame(Lorg/jcodec/common/model/Packet;[[B)Lorg/jcodec/common/model/Picture;

    move-result-object v4

    new-instance v1, Lorg/jcodec/api/PictureWithMetadata;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Packet;->getPtsD()D

    move-result-wide v5

    invoke-virtual {v0}, Lorg/jcodec/common/model/Packet;->getDurationD()D

    move-result-wide v7

    iget-object v0, p0, Lorg/jcodec/api/FrameGrab;->videoTrack:Lorg/jcodec/common/SeekableDemuxerTrack;

    invoke-interface {v0}, Lorg/jcodec/common/SeekableDemuxerTrack;->getMeta()Lorg/jcodec/common/DemuxerTrackMeta;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/DemuxerTrackMeta;->getOrientation()Lorg/jcodec/common/DemuxerTrackMeta$Orientation;

    move-result-object v9

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/jcodec/api/PictureWithMetadata;-><init>(Lorg/jcodec/common/model/Picture;DDLorg/jcodec/common/DemuxerTrackMeta$Orientation;)V

    return-object v1
.end method

.method public getVideoTrack()Lorg/jcodec/common/SeekableDemuxerTrack;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/FrameGrab;->videoTrack:Lorg/jcodec/common/SeekableDemuxerTrack;

    return-object v0
.end method

.method public seekToFramePrecise(I)Lorg/jcodec/api/FrameGrab;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    invoke-direct {p0}, Lorg/jcodec/api/FrameGrab;->sdt()Lorg/jcodec/common/SeekableDemuxerTrack;

    move-result-object v0

    int-to-long v1, p1

    invoke-interface {v0, v1, v2}, Lorg/jcodec/common/SeekableDemuxerTrack;->gotoFrame(J)Z

    invoke-direct {p0}, Lorg/jcodec/api/FrameGrab;->decodeLeadingFrames()V

    return-object p0
.end method

.method public seekToFrameSloppy(I)Lorg/jcodec/api/FrameGrab;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    invoke-direct {p0}, Lorg/jcodec/api/FrameGrab;->sdt()Lorg/jcodec/common/SeekableDemuxerTrack;

    move-result-object v0

    int-to-long v1, p1

    invoke-interface {v0, v1, v2}, Lorg/jcodec/common/SeekableDemuxerTrack;->gotoFrame(J)Z

    invoke-direct {p0}, Lorg/jcodec/api/FrameGrab;->goToPrevKeyframe()V

    return-object p0
.end method

.method public seekToSecondPrecise(D)Lorg/jcodec/api/FrameGrab;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    invoke-direct {p0}, Lorg/jcodec/api/FrameGrab;->sdt()Lorg/jcodec/common/SeekableDemuxerTrack;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lorg/jcodec/common/SeekableDemuxerTrack;->seek(D)V

    invoke-direct {p0}, Lorg/jcodec/api/FrameGrab;->decodeLeadingFrames()V

    return-object p0
.end method

.method public seekToSecondSloppy(D)Lorg/jcodec/api/FrameGrab;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    invoke-direct {p0}, Lorg/jcodec/api/FrameGrab;->sdt()Lorg/jcodec/common/SeekableDemuxerTrack;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lorg/jcodec/common/SeekableDemuxerTrack;->seek(D)V

    invoke-direct {p0}, Lorg/jcodec/api/FrameGrab;->goToPrevKeyframe()V

    return-object p0
.end method
