.class public Lorg/jcodec/containers/mps/index/MTSRandomAccessDemuxerMain;
.super Ljava/lang/Object;
.source "MTSRandomAccessDemuxerMain.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getVideoStream(Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;)Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;
    .locals 5

    invoke-virtual {p0}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;->getStreams()[Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    invoke-virtual {v2}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->getStreamId()I

    move-result v3

    const/16 v4, 0xe0

    if-lt v3, v4, :cond_0

    invoke-virtual {v2}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->getStreamId()I

    move-result v3

    const/16 v4, 0xef

    if-gt v3, v4, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static main1([Ljava/lang/String;)V
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/containers/mps/index/MTSIndexer;

    invoke-direct {v0}, Lorg/jcodec/containers/mps/index/MTSIndexer;-><init>()V

    new-instance v1, Ljava/io/File;

    const/4 v2, 0x0

    aget-object v3, p0, v2

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".idx"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/containers/mps/index/MTSIndexer;->index(Ljava/io/File;Lorg/jcodec/common/io/NIOUtils$FileReaderListener;)V

    invoke-virtual {v0}, Lorg/jcodec/containers/mps/index/MTSIndexer;->serialize()Lorg/jcodec/containers/mps/index/MTSIndex;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mps/index/MTSIndex;->serialize()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-static {v4, v3}, Lorg/jcodec/common/io/NIOUtils;->writeTo(Ljava/nio/ByteBuffer;Ljava/io/File;)V

    goto :goto_0

    :cond_0
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Reading index from: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-static {v3}, Lorg/jcodec/common/io/NIOUtils;->fetchFromFile(Ljava/io/File;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/containers/mps/index/MTSIndex;->parse(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/index/MTSIndex;

    move-result-object v0

    :goto_0
    new-instance v3, Lorg/jcodec/containers/mps/index/MTSRandomAccessDemuxer;

    invoke-static {v1}, Lorg/jcodec/common/io/NIOUtils;->readableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v1

    invoke-direct {v3, v1, v0}, Lorg/jcodec/containers/mps/index/MTSRandomAccessDemuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/containers/mps/index/MTSIndex;)V

    invoke-virtual {v3}, Lorg/jcodec/containers/mps/index/MTSRandomAccessDemuxer;->getGuids()[I

    move-result-object v0

    aget v0, v0, v2

    invoke-virtual {v3, v0}, Lorg/jcodec/containers/mps/index/MTSRandomAccessDemuxer;->getProgramDemuxer(I)Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/containers/mps/index/MTSRandomAccessDemuxerMain;->getVideoStream(Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;)Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    const/4 v3, 0x1

    aget-object v3, p0, v3

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lorg/jcodec/common/io/NIOUtils;->writableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v1

    sget-object v3, Lorg/jcodec/containers/mp4/Brand;->MOV:Lorg/jcodec/containers/mp4/Brand;

    invoke-static {v1, v3}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->createMP4Muxer(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/containers/mp4/Brand;)Lorg/jcodec/containers/mp4/muxer/MP4Muxer;

    move-result-object v3

    const-wide/16 v4, 0xaf

    invoke-virtual {v0, v4, v5}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->gotoSyncFrame(J)Z

    invoke-virtual {v0}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->nextFrame()Lorg/jcodec/common/model/Packet;

    move-result-object v4

    new-instance v5, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;

    invoke-direct {v5}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;-><init>()V

    invoke-virtual {v4}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->getCodecMeta(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoCodecMeta;

    move-result-object v5

    sget-object v6, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    invoke-virtual {v3, v6, v5}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->addVideoTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/VideoCodecMeta;)Lorg/jcodec/common/MuxerTrack;

    move-result-object v5

    invoke-virtual {v4}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v6

    :goto_1
    if-eqz v4, :cond_1

    const/16 v8, 0x96

    if-ge v2, v8, :cond_1

    invoke-virtual {v4}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v9

    invoke-virtual {v4}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v10

    sub-long/2addr v10, v6

    invoke-virtual {v4}, Lorg/jcodec/common/model/Packet;->getTimescale()I

    move-result v12

    invoke-virtual {v4}, Lorg/jcodec/common/model/Packet;->getDuration()J

    move-result-wide v13

    invoke-virtual {v4}, Lorg/jcodec/common/model/Packet;->getFrameNo()J

    move-result-wide v15

    invoke-virtual {v4}, Lorg/jcodec/common/model/Packet;->getFrameType()Lorg/jcodec/common/model/Packet$FrameType;

    move-result-object v17

    invoke-virtual {v4}, Lorg/jcodec/common/model/Packet;->getTapeTimecode()Lorg/jcodec/common/model/TapeTimecode;

    move-result-object v18

    const/16 v19, 0x0

    invoke-virtual {v4}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v20

    sub-long v20, v20, v6

    const/16 v22, 0x0

    invoke-static/range {v9 .. v22}, Lorg/jcodec/containers/mp4/MP4Packet;->createMP4Packet(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;IJI)Lorg/jcodec/containers/mp4/MP4Packet;

    move-result-object v4

    invoke-interface {v5, v4}, Lorg/jcodec/common/MuxerTrack;->addFrame(Lorg/jcodec/common/model/Packet;)V

    invoke-virtual {v0}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->nextFrame()Lorg/jcodec/common/model/Packet;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->finish()V

    invoke-static {v1}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-void
.end method
