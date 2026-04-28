.class public Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;
.super Lorg/jcodec/containers/mp4/muxer/MP4Muxer;
.source "WebOptimizedMP4Muxer.java"


# instance fields
.field private header:Ljava/nio/ByteBuffer;

.field private headerPos:J


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/containers/mp4/Brand;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/Brand;->getFileTypeBox()Lorg/jcodec/containers/mp4/boxes/FileTypeBox;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/containers/mp4/boxes/FileTypeBox;)V

    invoke-interface {p1}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v0

    const-wide/16 v2, 0x18

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->headerPos:J

    invoke-interface {p1, v0, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {p3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    iput-object p2, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->header:Ljava/nio/ByteBuffer;

    invoke-interface {p1, p2}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    iget-object p2, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->header:Ljava/nio/ByteBuffer;

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    const-string/jumbo p2, "wide"

    const-wide/16 v0, 0x8

    invoke-static {p2, v0, v1}, Lorg/jcodec/containers/mp4/boxes/Header;->createHeader(Ljava/lang/String;J)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/jcodec/containers/mp4/boxes/Header;->writeChannel(Lorg/jcodec/common/io/SeekableByteChannel;)V

    const-string p2, "mdat"

    const-wide/16 v0, 0x1

    invoke-static {p2, v0, v1}, Lorg/jcodec/containers/mp4/boxes/Header;->createHeader(Ljava/lang/String;J)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/jcodec/containers/mp4/boxes/Header;->writeChannel(Lorg/jcodec/common/io/SeekableByteChannel;)V

    invoke-interface {p1}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide p2

    iput-wide p2, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->mdatOffset:J

    const-wide/16 p2, 0x0

    invoke-static {p1, p2, p3}, Lorg/jcodec/common/io/NIOUtils;->writeLong(Ljava/nio/channels/WritableByteChannel;J)V

    return-void
.end method

.method public static withOldHeader(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/containers/mp4/Brand;Lorg/jcodec/containers/mp4/boxes/MovieBox;)Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getHeader()Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/Header;->getSize()J

    move-result-wide v0

    long-to-int v1, v0

    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getVideoTrack()Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object p2

    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStsc()Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;->getSampleToChunk()[Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    move-result-object v0

    array-length v0, v0

    mul-int/lit8 v0, v0, 0xc

    sub-int/2addr v1, v0

    add-int/lit8 v1, v1, 0xc

    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStco()Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;->getChunkOffsets()[J

    move-result-object v0

    array-length v0, v0

    shl-int/lit8 v0, v0, 0x2

    sub-int/2addr v1, v0

    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getFrameCount()I

    move-result p2

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getCo64()Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;->getChunkOffsets()[J

    move-result-object v0

    array-length v0, v0

    shl-int/lit8 v0, v0, 0x3

    sub-int/2addr v1, v0

    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getFrameCount()I

    move-result p2

    :goto_0
    shl-int/lit8 p2, p2, 0x3

    add-int/2addr v1, p2

    new-instance p2, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;

    shr-int/lit8 v0, v1, 0x1

    add-int/2addr v1, v0

    invoke-direct {p2, p0, p1, v1}, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/containers/mp4/Brand;I)V

    return-object p2
.end method


# virtual methods
.method public storeHeader(Lorg/jcodec/containers/mp4/boxes/MovieBox;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "free"

    iget-object v1, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v1}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v1

    iget-wide v3, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->mdatOffset:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x8

    add-long/2addr v3, v5

    iget-object v5, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    iget-wide v6, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->mdatOffset:J

    invoke-interface {v5, v6, v7}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v5, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {v5, v3, v4}, Lorg/jcodec/common/io/NIOUtils;->writeLong(Ljava/nio/channels/WritableByteChannel;J)V

    iget-object v3, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    iget-wide v4, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->headerPos:J

    invoke-interface {v3, v4, v5}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    :try_start_0
    iget-object v3, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->header:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v3}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->write(Ljava/nio/ByteBuffer;)V

    iget-object v3, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->header:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object v3, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->header:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    iget-object v4, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->header:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->limit()I

    move-result v4

    sub-int/2addr v3, v4

    const/16 v4, 0x8

    if-ge v3, v4, :cond_0

    iget-object v5, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->header:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v5

    iget-object v6, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->header:Ljava/nio/ByteBuffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    :cond_0
    iget-object v5, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v6, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->header:Ljava/nio/ByteBuffer;

    invoke-interface {v5, v6}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    if-lt v3, v4, :cond_1

    int-to-long v3, v3

    invoke-static {v0, v3, v4}, Lorg/jcodec/containers/mp4/boxes/Header;->createHeader(Ljava/lang/String;J)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v3

    iget-object v4, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {v3, v4}, Lorg/jcodec/containers/mp4/boxes/Header;->writeChannel(Lorg/jcodec/common/io/SeekableByteChannel;)V
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v3, "Could not web-optimize, header is bigger then allocated space."

    invoke-static {v3}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->header:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v0, v3, v4}, Lorg/jcodec/containers/mp4/boxes/Header;->createHeader(Ljava/lang/String;J)Lorg/jcodec/containers/mp4/boxes/Header;

    move-result-object v0

    iget-object v3, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {v0, v3}, Lorg/jcodec/containers/mp4/boxes/Header;->writeChannel(Lorg/jcodec/common/io/SeekableByteChannel;)V

    iget-object v0, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0, v1, v2}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v0, p0, Lorg/jcodec/containers/mp4/WebOptimizedMP4Muxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {v0, p1}, Lorg/jcodec/containers/mp4/MP4Util;->writeMovie(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/containers/mp4/boxes/MovieBox;)V

    :cond_1
    :goto_0
    return-void
.end method
