.class public Lorg/jcodec/containers/mps/MTSUtils;
.super Ljava/lang/Object;
.source "MTSUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/mps/MTSUtils$TSReader;,
        Lorg/jcodec/containers/mps/MTSUtils$PMTExtractor;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static filterMediaPids([Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;)[I
    .locals 5

    invoke-static {}, Lorg/jcodec/common/IntArrayList;->createIntArrayList()Lorg/jcodec/common/IntArrayList;

    move-result-object v0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    invoke-virtual {v3}, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->getStreamType()Lorg/jcodec/containers/mps/MTSStreamType;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jcodec/containers/mps/MTSStreamType;->isVideo()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v3}, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->getStreamType()Lorg/jcodec/containers/mps/MTSStreamType;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jcodec/containers/mps/MTSStreamType;->isAudio()Z

    move-result v4

    if-eqz v4, :cond_1

    :cond_0
    invoke-virtual {v3}, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->getPid()I

    move-result v3

    invoke-virtual {v0, v3}, Lorg/jcodec/common/IntArrayList;->add(I)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object p0

    return-object p0
.end method

.method public static getAudioPid(Ljava/io/File;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lorg/jcodec/containers/mps/MTSUtils;->getProgramGuids(Ljava/io/File;)[Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    invoke-virtual {v2}, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->getStreamType()Lorg/jcodec/containers/mps/MTSStreamType;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jcodec/containers/mps/MTSStreamType;->isAudio()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->getPid()I

    move-result p0

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "No audio stream"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static getMediaPids(Ljava/io/File;)[I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lorg/jcodec/containers/mps/MTSUtils;->getProgramGuids(Ljava/io/File;)[Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/containers/mps/MTSUtils;->filterMediaPids([Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;)[I

    move-result-object p0

    return-object p0
.end method

.method public static getMediaPidsFromChannel(Lorg/jcodec/common/io/SeekableByteChannel;)[I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lorg/jcodec/containers/mps/MTSUtils;->getProgramGuidsFromChannel(Lorg/jcodec/common/io/SeekableByteChannel;)[Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/containers/mps/MTSUtils;->filterMediaPids([Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;)[I

    move-result-object p0

    return-object p0
.end method

.method public static getProgramGuids(Ljava/io/File;)[Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->readableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {p0}, Lorg/jcodec/containers/mps/MTSUtils;->getProgramGuidsFromChannel(Lorg/jcodec/common/io/SeekableByteChannel;)[Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-object v0

    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    throw v0
.end method

.method public static getProgramGuidsFromChannel(Lorg/jcodec/common/io/SeekableByteChannel;)[Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/containers/mps/MTSUtils$PMTExtractor;

    invoke-direct {v0}, Lorg/jcodec/containers/mps/MTSUtils$PMTExtractor;-><init>()V

    invoke-virtual {v0, p0}, Lorg/jcodec/containers/mps/MTSUtils$PMTExtractor;->readTsFile(Lorg/jcodec/common/io/SeekableByteChannel;)V

    invoke-virtual {v0}, Lorg/jcodec/containers/mps/MTSUtils$PMTExtractor;->getPmt()Lorg/jcodec/containers/mps/psi/PMTSection;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/containers/mps/psi/PMTSection;->getStreams()[Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;

    move-result-object p0

    return-object p0
.end method

.method public static getVideoPid(Ljava/io/File;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lorg/jcodec/containers/mps/MTSUtils;->getProgramGuids(Ljava/io/File;)[Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    invoke-virtual {v2}, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->getStreamType()Lorg/jcodec/containers/mps/MTSStreamType;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jcodec/containers/mps/MTSStreamType;->isVideo()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->getPid()I

    move-result p0

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "No video stream"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method private static parseEsInfo(Ljava/nio/ByteBuffer;)V
    .locals 0

    return-void
.end method

.method public static parsePAT(Ljava/nio/ByteBuffer;)I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Lorg/jcodec/containers/mps/psi/PATSection;->parsePAT(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/psi/PATSection;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/containers/mps/psi/PATSection;->getPrograms()Lorg/jcodec/common/IntIntMap;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/IntIntMap;->size()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lorg/jcodec/containers/mps/psi/PATSection;->getPrograms()Lorg/jcodec/common/IntIntMap;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/common/IntIntMap;->values()[I

    move-result-object p0

    const/4 v0, 0x0

    aget p0, p0, v0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public static parsePMT(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/psi/PMTSection;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Lorg/jcodec/containers/mps/psi/PMTSection;->parsePMT(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/psi/PMTSection;

    move-result-object p0

    return-object p0
.end method

.method public static parseSection(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/psi/PSISection;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Lorg/jcodec/containers/mps/psi/PSISection;->parsePSI(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/psi/PSISection;

    move-result-object p0

    return-object p0
.end method
