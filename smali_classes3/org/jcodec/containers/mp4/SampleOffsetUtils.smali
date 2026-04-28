.class public Lorg/jcodec/containers/mp4/SampleOffsetUtils;
.super Ljava/lang/Object;
.source "SampleOffsetUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getChunkBySample(ILorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;)I
    .locals 3

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;->getChunkOffsets()[J

    move-result-object p1

    array-length p1, p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    :goto_0
    if-gt v1, p1, :cond_1

    invoke-static {v1, p2}, Lorg/jcodec/containers/mp4/SampleOffsetUtils;->getSamplesInChunk(ILorg/jcodec/containers/mp4/boxes/SampleToChunkBox;)I

    move-result v2

    add-int/2addr v2, v0

    if-lt p0, v0, :cond_0

    if-ge p0, v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    move v0, v2

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public static getFirstSampleAtChunk(ILorg/jcodec/containers/mp4/boxes/SampleToChunkBox;Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;)I
    .locals 3

    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;->getChunkOffsets()[J

    move-result-object p2

    array-length p2, p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    :goto_0
    if-gt v1, p2, :cond_1

    if-ne v1, p0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {v1, p1}, Lorg/jcodec/containers/mp4/SampleOffsetUtils;->getSamplesInChunk(ILorg/jcodec/containers/mp4/boxes/SampleToChunkBox;)I

    move-result v2

    add-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v0
.end method

.method public static getSampleData(ILjava/io/File;)Ljava/nio/ByteBuffer;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lorg/jcodec/containers/mp4/MP4Util;->parseMovie(Ljava/io/File;)Lorg/jcodec/containers/mp4/boxes/MovieBox;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getAudioTracks()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/TrakBox;

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getMdia()Lorg/jcodec/containers/mp4/boxes/MediaBox;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/MediaBox;->getMinf()Lorg/jcodec/containers/mp4/boxes/MediaInfoBox;

    move-result-object v0

    const-class v1, Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;

    const-string/jumbo v2, "stbl.stco"

    invoke-static {v2}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;

    const-class v2, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;

    const-string/jumbo v3, "stbl.stsc"

    invoke-static {v3}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;

    const-class v3, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    const-string/jumbo v4, "stbl.stsz"

    invoke-static {v4}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v3, v4}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    invoke-static {p0, v2, v1, v0}, Lorg/jcodec/containers/mp4/SampleOffsetUtils;->getSampleOffset(ILorg/jcodec/containers/mp4/boxes/SampleToChunkBox;Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;)J

    move-result-wide v1

    invoke-static {p1}, Lorg/jcodec/common/io/NIOUtils;->mapFile(Ljava/io/File;)Ljava/nio/MappedByteBuffer;

    move-result-object p1

    long-to-int v2, v1

    invoke-virtual {p1, v2}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p1}, Ljava/nio/MappedByteBuffer;->position()I

    move-result v1

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->getSizes()[I

    move-result-object v0

    aget p0, v0, p0

    add-int/2addr v1, p0

    invoke-virtual {p1, v1}, Ljava/nio/MappedByteBuffer;->limit(I)Ljava/nio/Buffer;

    return-object p1
.end method

.method public static getSampleOffset(ILorg/jcodec/containers/mp4/boxes/SampleToChunkBox;Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;)J
    .locals 4

    invoke-static {p0, p2, p1}, Lorg/jcodec/containers/mp4/SampleOffsetUtils;->getChunkBySample(ILorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;)I

    move-result v0

    invoke-static {v0, p1, p2}, Lorg/jcodec/containers/mp4/SampleOffsetUtils;->getFirstSampleAtChunk(ILorg/jcodec/containers/mp4/boxes/SampleToChunkBox;Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;)I

    move-result p1

    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;->getChunkOffsets()[J

    move-result-object p2

    add-int/lit8 v0, v0, -0x1

    aget-wide v0, p2, v0

    invoke-virtual {p3}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->getSizes()[I

    move-result-object p2

    :goto_0
    if-ge p1, p0, :cond_0

    aget p3, p2, p1

    int-to-long v2, p3

    add-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method public static getSamplesInChunk(ILorg/jcodec/containers/mp4/boxes/SampleToChunkBox;)I
    .locals 9

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;->getSampleToChunk()[Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v3, p1, v1

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;->getFirst()J

    move-result-wide v4

    int-to-long v6, p0

    cmp-long v8, v4, v6

    if-lez v8, :cond_0

    return v2

    :cond_0
    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;->getCount()I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method
