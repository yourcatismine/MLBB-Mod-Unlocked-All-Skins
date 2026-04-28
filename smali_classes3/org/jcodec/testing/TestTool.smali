.class public Lorg/jcodec/testing/TestTool;
.super Ljava/lang/Object;
.source "TestTool.java"


# instance fields
.field private coded:Ljava/io/File;

.field private decoded:Ljava/io/File;

.field private errs:Ljava/io/File;

.field private jm:Ljava/lang/String;

.field private jmconf:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/testing/TestTool;->jm:Ljava/lang/String;

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lorg/jcodec/testing/TestTool;->errs:Ljava/io/File;

    const-string/jumbo p1, "seq"

    const-string p2, ".264"

    invoke-static {p1, p2}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/testing/TestTool;->coded:Ljava/io/File;

    const-string/jumbo p1, "seq_dec"

    const-string p2, ".yuv"

    invoke-static {p1, p2}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/testing/TestTool;->decoded:Ljava/io/File;

    const-string p1, "ldecod"

    const-string p2, ".conf"

    invoke-static {p1, p2}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/testing/TestTool;->jmconf:Ljava/io/File;

    invoke-direct {p0}, Lorg/jcodec/testing/TestTool;->prepareJMConf()V

    return-void
.end method

.method private diff(I)V
    .locals 7

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": DIFF!!!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/jcodec/testing/TestTool;->coded:Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lorg/jcodec/testing/TestTool;->errs:Ljava/io/File;

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const-string/jumbo v5, "seq%08d.264"

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    iget-object v0, p0, Lorg/jcodec/testing/TestTool;->decoded:Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lorg/jcodec/testing/TestTool;->errs:Ljava/io/File;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v6

    const-string/jumbo p1, "seq%08d_dec.yuv"

    invoke-static {p1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    return-void
.end method

.method private doIt(Ljava/lang/String;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lorg/jcodec/common/io/FileChannelWrapper;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/jcodec/common/io/FileChannelWrapper;-><init>(Ljava/nio/channels/FileChannel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-static {v1}, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->createMP4Demuxer(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->getVideoTrack()Lorg/jcodec/common/DemuxerTrack;

    move-result-object p1

    check-cast p1, Lorg/jcodec/common/SeekableDemuxerTrack;

    const v2, 0xbf4000

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-interface {p1}, Lorg/jcodec/common/SeekableDemuxerTrack;->getMeta()Lorg/jcodec/common/DemuxerTrackMeta;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jcodec/common/DemuxerTrackMeta;->getCodecPrivate()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/codecs/h264/H264Decoder;->createH264DecoderFromCodecPrivate(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/H264Decoder;

    move-result-object v4

    const/16 v5, 0xa28

    int-to-long v6, v5

    invoke-interface {p1, v6, v7}, Lorg/jcodec/common/SeekableDemuxerTrack;->gotoFrame(J)Z

    :goto_0
    invoke-interface {p1}, Lorg/jcodec/common/SeekableDemuxerTrack;->nextFrame()Lorg/jcodec/common/model/Packet;

    move-result-object v6

    if-eqz v6, :cond_0

    invoke-virtual {v6}, Lorg/jcodec/common/model/Packet;->isKeyFrame()Z

    move-result v7

    if-nez v7, :cond_0

    goto :goto_0

    :cond_0
    if-eqz v6, :cond_8

    invoke-virtual {v6}, Lorg/jcodec/common/model/Packet;->getFrameNo()J

    move-result-wide v6

    invoke-interface {p1, v6, v7}, Lorg/jcodec/common/SeekableDemuxerTrack;->gotoFrame(J)Z

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Lorg/jcodec/common/SeekableDemuxerTrack;->getMeta()Lorg/jcodec/common/DemuxerTrackMeta;

    move-result-object v7

    invoke-virtual {v7}, Lorg/jcodec/common/DemuxerTrackMeta;->getTotalFrames()I

    move-result v7

    const/4 v8, 0x0

    :goto_1
    invoke-interface {p1}, Lorg/jcodec/common/SeekableDemuxerTrack;->nextFrame()Lorg/jcodec/common/model/Packet;

    move-result-object v9

    if-eqz v9, :cond_5

    invoke-virtual {v9}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v9

    invoke-static {v9}, Lorg/jcodec/codecs/h264/H264Utils;->splitFrame(Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object v9

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-static {v9, v2}, Lorg/jcodec/codecs/h264/H264Utils;->joinNALUnitsToBuffer(Ljava/util/List;Ljava/nio/ByteBuffer;)V

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-static {v2}, Lorg/jcodec/codecs/h264/H264Utils;->isByteBufferIDRSlice(Ljava/nio/ByteBuffer;)Z

    move-result v10

    if-eqz v10, :cond_2

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->close()V

    invoke-direct {p0, v6, v8}, Lorg/jcodec/testing/TestTool;->runJMCompareResults(Ljava/util/List;I)V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    move v8, v5

    :cond_1
    new-instance v10, Lorg/jcodec/common/io/FileChannelWrapper;

    new-instance v11, Ljava/io/FileOutputStream;

    iget-object v12, p0, Lorg/jcodec/testing/TestTool;->coded:Ljava/io/File;

    invoke-direct {v11, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v11}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v11

    invoke-direct {v10, v11}, Lorg/jcodec/common/io/FileChannelWrapper;-><init>(Ljava/nio/channels/FileChannel;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-interface {v10, v3}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v0, v10

    goto :goto_2

    :catchall_0
    move-exception p1

    goto/16 :goto_3

    :cond_2
    :goto_2
    if-eqz v0, :cond_4

    :try_start_3
    invoke-interface {v0, v2}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    invoke-interface {p1}, Lorg/jcodec/common/SeekableDemuxerTrack;->getMeta()Lorg/jcodec/common/DemuxerTrackMeta;

    move-result-object v10

    invoke-virtual {v10}, Lorg/jcodec/common/DemuxerTrackMeta;->getVideoCodecMeta()Lorg/jcodec/common/VideoCodecMeta;

    move-result-object v10

    invoke-virtual {v10}, Lorg/jcodec/common/VideoCodecMeta;->getSize()Lorg/jcodec/common/model/Size;

    move-result-object v10

    invoke-virtual {v10}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v11

    add-int/lit8 v11, v11, 0xf

    and-int/lit8 v11, v11, -0x10

    invoke-virtual {v10}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result v10

    add-int/lit8 v10, v10, 0xf

    and-int/lit8 v10, v10, -0x10

    sget-object v12, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v11, v10, v12}, Lorg/jcodec/common/model/Picture;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v10

    invoke-virtual {v10}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v10

    invoke-virtual {v4, v9, v10}, Lorg/jcodec/codecs/h264/H264Decoder;->decodeFrameFromNals(Ljava/util/List;[[B)Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    rem-int/lit16 v9, v5, 0x1f4

    if-nez v9, :cond_3

    sget-object v9, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    mul-int/lit8 v11, v5, 0x64

    div-int/2addr v11, v7

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, "%"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v2, "IDR slice not found"

    invoke-direct {p1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_6

    invoke-direct {p0, v6, v8}, Lorg/jcodec/testing/TestTool;->runJMCompareResults(Ljava/util/List;I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_6
    invoke-interface {v1}, Lorg/jcodec/common/io/SeekableByteChannel;->close()V

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->close()V

    :cond_7
    return-void

    :cond_8
    :try_start_4
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v2, "inFrame == null"

    invoke-direct {p1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p1

    move-object v10, v0

    :goto_3
    move-object v0, v1

    goto :goto_4

    :catchall_2
    move-exception p1

    move-object v10, v0

    :goto_4
    if-eqz v0, :cond_9

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->close()V

    :cond_9
    if-eqz v10, :cond_a

    invoke-interface {v10}, Lorg/jcodec/common/io/SeekableByteChannel;->close()V

    :cond_a
    goto :goto_6

    :goto_5
    throw p1

    :goto_6
    goto :goto_5
.end method

.method public static main1([Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    array-length v0, p0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "JCodec h.264 test tool"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "Syntax: <path to ldecod> <movie file> <foder for errors>"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v0, Lorg/jcodec/testing/TestTool;

    const/4 v1, 0x0

    aget-object v1, p0, v1

    const/4 v2, 0x2

    aget-object v2, p0, v2

    invoke-direct {v0, v1, v2}, Lorg/jcodec/testing/TestTool;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    aget-object p0, p0, v1

    invoke-direct {v0, p0}, Lorg/jcodec/testing/TestTool;->doIt(Ljava/lang/String;)V

    return-void
.end method

.method private prepareJMConf()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "org/jcodec/testing/jm.conf"

    invoke-static {v1, v2}, Lorg/jcodec/platform/Platform;->getResourceAsStream(Ljava/lang/Class;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/io/IOUtils;->readToString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "%input_file%"

    iget-object v3, p0, Lorg/jcodec/testing/TestTool;->coded:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "%output_file%"

    iget-object v3, p0, Lorg/jcodec/testing/TestTool;->decoded:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/jcodec/testing/TestTool;->jmconf:Ljava/io/File;

    invoke-static {v2, v1}, Lorg/jcodec/common/io/IOUtils;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v0}, Lorg/jcodec/common/io/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :catchall_0
    move-exception v1

    invoke-static {v0}, Lorg/jcodec/common/io/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    throw v1
.end method

.method private runJMCompareResults(Ljava/util/List;I)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jcodec/common/model/Picture;",
            ">;I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lorg/jcodec/testing/TestTool;->jm:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " -d "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/jcodec/testing/TestTool;->jmconf:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    iget-object v0, p0, Lorg/jcodec/testing/TestTool;->decoded:Ljava/io/File;

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->fetchFromFile(Ljava/io/File;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/common/model/Picture;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Picture;->cropped()Lorg/jcodec/common/model/Picture;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v3

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v4

    mul-int v3, v3, v4

    invoke-static {v0, v3}, Lorg/jcodec/common/JCodecUtil2;->getAsIntArray(Ljava/nio/ByteBuffer;I)[I

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/common/ArrayUtil;->toByteArrayShifted([I)[B

    move-result-object v3

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v2

    invoke-static {v3, v2}, Lorg/jcodec/platform/Platform;->arrayEqualsByte([B[B)Z

    move-result v2

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    invoke-virtual {v1, v3}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    mul-int v4, v4, v5

    invoke-static {v0, v4}, Lorg/jcodec/common/JCodecUtil2;->getAsIntArray(Ljava/nio/ByteBuffer;I)[I

    move-result-object v4

    invoke-static {v4}, Lorg/jcodec/common/ArrayUtil;->toByteArrayShifted([I)[B

    move-result-object v4

    invoke-virtual {v1, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    invoke-static {v4, v3}, Lorg/jcodec/platform/Platform;->arrayEqualsByte([B[B)Z

    move-result v3

    and-int/2addr v2, v3

    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    invoke-virtual {v1, v3}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    mul-int v4, v4, v5

    invoke-static {v0, v4}, Lorg/jcodec/common/JCodecUtil2;->getAsIntArray(Ljava/nio/ByteBuffer;I)[I

    move-result-object v4

    invoke-static {v4}, Lorg/jcodec/common/ArrayUtil;->toByteArrayShifted([I)[B

    move-result-object v4

    invoke-virtual {v1, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    invoke-static {v4, v1}, Lorg/jcodec/platform/Platform;->arrayEqualsByte([B[B)Z

    move-result v1

    and-int/2addr v1, v2

    if-nez v1, :cond_0

    invoke-direct {p0, p2}, Lorg/jcodec/testing/TestTool;->diff(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    invoke-direct {p0, p2}, Lorg/jcodec/testing/TestTool;->diff(I)V

    :cond_1
    return-void
.end method
