.class public Lorg/jcodec/movtool/Util;
.super Ljava/lang/Object;
.source "Util.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/movtool/Util$Pair;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendChunkOffsets(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)V
    .locals 5

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStco()Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;

    move-result-object v0

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getCo64()Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;

    move-result-object v1

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStco()Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;

    move-result-object v2

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getCo64()Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;

    move-result-object p1

    if-nez v0, :cond_0

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;->getChunkOffsets()[J

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;->getChunkOffsets()[J

    move-result-object v0

    :goto_0
    if-nez v2, :cond_1

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;->getChunkOffsets()[J

    move-result-object v2

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;->getChunkOffsets()[J

    move-result-object v2

    :goto_1
    const-class v3, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    const-string v4, "mdia.minf.stbl"

    invoke-static {v4}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v3, v4}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p0

    check-cast p0, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    const-string/jumbo v3, "stco"

    const-string v4, "co64"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->removeChildren([Ljava/lang/String;)V

    if-nez v1, :cond_2

    if-nez p1, :cond_2

    invoke-static {v0, v2}, Lorg/jcodec/common/ArrayUtil;->addAllLong([J[J)[J

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;->createChunkOffsetsBox([J)Lorg/jcodec/containers/mp4/boxes/ChunkOffsetsBox;

    move-result-object p1

    goto :goto_2

    :cond_2
    invoke-static {v0, v2}, Lorg/jcodec/common/ArrayUtil;->addAllLong([J[J)[J

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;->createChunkOffsets64Box([J)Lorg/jcodec/containers/mp4/boxes/ChunkOffsets64Box;

    move-result-object p1

    :goto_2
    invoke-virtual {p0, p1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    return-void
.end method

.method private static appendDrefs(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)V
    .locals 3

    const-class v0, Lorg/jcodec/containers/mp4/boxes/DataRefBox;

    const-string v1, "mdia.minf.dinf.dref"

    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v2}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p0

    check-cast p0, Lorg/jcodec/containers/mp4/boxes/DataRefBox;

    const-class v0, Lorg/jcodec/containers/mp4/boxes/DataRefBox;

    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p1

    check-cast p1, Lorg/jcodec/containers/mp4/boxes/DataRefBox;

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/DataRefBox;->getBoxes()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/DataRefBox;->getBoxes()Ljava/util/List;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method private static appendEdits(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;I)V
    .locals 4

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getEdits()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/Edit;

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getMediaDuration()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lorg/jcodec/containers/mp4/boxes/Edit;->shift(J)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getEdits()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getEdits()Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p2, p1}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getEdits()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->setEdits(Ljava/util/List;)V

    return-void
.end method

.method private static appendEntries(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)I
    .locals 6

    invoke-static {p0, p1}, Lorg/jcodec/movtool/Util;->appendDrefs(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)V

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getSampleEntries()[Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getSampleEntries()[Lorg/jcodec/containers/mp4/boxes/SampleEntry;

    move-result-object p1

    invoke-static {v0}, Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;->createSampleDescriptionBox([Lorg/jcodec/containers/mp4/boxes/SampleEntry;)Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_0

    aget-object v3, p1, v2

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/SampleEntry;->getDrefInd()S

    move-result v4

    array-length v5, v0

    add-int/2addr v4, v5

    int-to-short v4, v4

    invoke-virtual {v3, v4}, Lorg/jcodec/containers/mp4/boxes/SampleEntry;->setDrefInd(S)V

    invoke-virtual {v1, v3}, Lorg/jcodec/containers/mp4/boxes/SampleDescriptionBox;->add(Lorg/jcodec/containers/mp4/boxes/Box;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const-class p1, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    const-string v2, "mdia.minf.stbl"

    invoke-static {v2}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, p1, v2}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p0

    check-cast p0, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    const-string/jumbo p1, "stsd"

    invoke-virtual {p0, p1, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->replace(Ljava/lang/String;Lorg/jcodec/containers/mp4/boxes/Box;)V

    array-length p0, v0

    return p0
.end method

.method private static appendSampleSizes(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)V
    .locals 3

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStsz()Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStsz()Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    move-result-object p1

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->getDefaultSize()I

    move-result v1

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->getDefaultSize()I

    move-result v2

    if-ne v1, v2, :cond_1

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->getDefaultSize()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->getDefaultSize()I

    move-result v1

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->getCount()I

    move-result v0

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->getCount()I

    move-result p1

    add-int/2addr v0, p1

    invoke-static {v1, v0}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->createSampleSizesBox(II)Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->getSizes()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->getSizes()[I

    move-result-object p1

    invoke-static {v0, p1}, Lorg/jcodec/common/ArrayUtil;->addAllInt([I[I)[I

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;->createSampleSizesBox2([I)Lorg/jcodec/containers/mp4/boxes/SampleSizesBox;

    move-result-object p1

    :goto_0
    const-class v0, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    const-string v1, "mdia.minf.stbl"

    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p0

    check-cast p0, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    const-string/jumbo v0, "stsz"

    invoke-virtual {p0, v0, p1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->replace(Ljava/lang/String;Lorg/jcodec/containers/mp4/boxes/Box;)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Can\'t append to track that has different default sample size"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static appendSampleToChunk(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;I)V
    .locals 8

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStsc()Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStsc()Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;->getSampleToChunk()[Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    move-result-object p1

    array-length v1, p1

    new-array v1, v1, [Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    const/4 v2, 0x0

    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_0

    new-instance v3, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    aget-object v4, p1, v2

    invoke-virtual {v4}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;->getFirst()J

    move-result-wide v4

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;->getSampleToChunk()[Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    move-result-object v6

    array-length v6, v6

    int-to-long v6, v6

    add-long/2addr v4, v6

    aget-object v6, p1, v2

    invoke-virtual {v6}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;->getCount()I

    move-result v6

    aget-object v7, p1, v2

    invoke-virtual {v7}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;->getEntry()I

    move-result v7

    add-int/2addr v7, p2

    invoke-direct {v3, v4, v5, v6, v7}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;-><init>(JII)V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const-class p1, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    const-string p2, "mdia.minf.stbl"

    invoke-static {p2}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p0

    check-cast p0, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;->getSampleToChunk()[Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    move-result-object p1

    invoke-static {p1, v1}, Lorg/jcodec/common/ArrayUtil;->addAllObj([Ljava/lang/Object;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    check-cast p1, [Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;

    invoke-static {p1}, Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;->createSampleToChunkBox([Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox$SampleToChunkEntry;)Lorg/jcodec/containers/mp4/boxes/SampleToChunkBox;

    move-result-object p1

    const-string/jumbo p2, "stsc"

    invoke-virtual {p0, p2, p1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->replace(Ljava/lang/String;Lorg/jcodec/containers/mp4/boxes/Box;)V

    return-void
.end method

.method private static appendTimeToSamples(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)V
    .locals 2

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStts()Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStts()Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox;

    move-result-object p1

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox;->getEntries()[Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox;->getEntries()[Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/jcodec/common/ArrayUtil;->addAllObj([Ljava/lang/Object;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    check-cast p1, [Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    invoke-static {p1}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox;->createTimeToSampleBox([Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;)Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox;

    move-result-object p1

    const-class v0, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    const-string v1, "mdia.minf.stbl"

    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p0

    check-cast p0, Lorg/jcodec/containers/mp4/boxes/NodeBox;

    const-string/jumbo v0, "stts"

    invoke-virtual {p0, v0, p1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->replace(Ljava/lang/String;Lorg/jcodec/containers/mp4/boxes/Box;)V

    return-void
.end method

.method public static appendTo(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/jcodec/movtool/Util;->appendToInternal(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)V

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getEdits()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-static {p1, p2, p0}, Lorg/jcodec/movtool/Util;->appendEdits(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;I)V

    invoke-static {p1, p2}, Lorg/jcodec/movtool/Util;->updateDuration(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)V

    return-void
.end method

.method private static appendToInternal(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)V
    .locals 0

    invoke-static {p1, p2}, Lorg/jcodec/movtool/Util;->appendEntries(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)I

    move-result p0

    invoke-static {p1, p2}, Lorg/jcodec/movtool/Util;->appendChunkOffsets(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)V

    invoke-static {p1, p2}, Lorg/jcodec/movtool/Util;->appendTimeToSamples(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)V

    invoke-static {p1, p2, p0}, Lorg/jcodec/movtool/Util;->appendSampleToChunk(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;I)V

    invoke-static {p1, p2}, Lorg/jcodec/movtool/Util;->appendSampleSizes(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)V

    return-void
.end method

.method public static editsOnEdits(Lorg/jcodec/common/model/Rational;Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jcodec/common/model/Rational;",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/Edit;",
            ">;",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/Edit;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/Edit;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/jcodec/containers/mp4/boxes/Edit;

    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/boxes/Edit;->getMediaTime()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Lorg/jcodec/common/model/Rational;->multiplyLong(J)J

    move-result-wide v2

    invoke-virtual {p0}, Lorg/jcodec/common/model/Rational;->flip()Lorg/jcodec/common/model/Rational;

    move-result-object v4

    invoke-static {v1, v4, v2, v3}, Lorg/jcodec/movtool/Util;->splitEdits(Ljava/util/List;Lorg/jcodec/common/model/Rational;J)Lorg/jcodec/movtool/Util$Pair;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/movtool/Util$Pair;->getB()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-virtual {p0}, Lorg/jcodec/common/model/Rational;->flip()Lorg/jcodec/common/model/Rational;

    move-result-object v4

    invoke-virtual {p2}, Lorg/jcodec/containers/mp4/boxes/Edit;->getDuration()J

    move-result-wide v5

    add-long/2addr v2, v5

    invoke-static {v1, v4, v2, v3}, Lorg/jcodec/movtool/Util;->splitEdits(Ljava/util/List;Lorg/jcodec/common/model/Rational;J)Lorg/jcodec/movtool/Util$Pair;

    move-result-object p2

    invoke-virtual {p2}, Lorg/jcodec/movtool/Util$Pair;->getA()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p2}, Lorg/jcodec/movtool/Util$Pair;->getB()Ljava/lang/Object;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Ljava/util/List;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static forceEditList(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)V
    .locals 8

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getEdits()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const-class v0, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;

    const-string v1, "mvhd"

    invoke-static {p0, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirst(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p0

    check-cast p0, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1, v0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->setEdits(Ljava/util/List;)V

    new-instance v7, Lorg/jcodec/containers/mp4/boxes/Edit;

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieHeaderBox;->getDuration()J

    move-result-wide v1

    long-to-int p0, v1

    int-to-long v2, p0

    const-wide/16 v4, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lorg/jcodec/containers/mp4/boxes/Edit;-><init>(JJF)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1, v0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->setEdits(Ljava/util/List;)V

    :cond_1
    return-void
.end method

.method public static forceEditListMov(Lorg/jcodec/containers/mp4/boxes/MovieBox;)V
    .locals 3

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTracks()[Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    aget-object v2, v0, v1

    invoke-static {p0, v2}, Lorg/jcodec/movtool/Util;->forceEditList(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static getTimevalues(Lorg/jcodec/containers/mp4/boxes/TrakBox;)[J
    .locals 10

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStts()Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox;->getEntries()[Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    array-length v3, p0

    if-ge v1, v3, :cond_0

    aget-object v3, p0, v1

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;->getSampleCount()I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    new-array v1, v2, [J

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1
    array-length v4, p0

    if-ge v2, v4, :cond_2

    const/4 v4, 0x0

    :goto_2
    aget-object v5, p0, v2

    invoke-virtual {v5}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;->getSampleCount()I

    move-result v5

    if-ge v4, v5, :cond_1

    add-int/lit8 v5, v3, 0x1

    aget-wide v6, v1, v3

    aget-object v3, p0, v2

    invoke-virtual {v3}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;->getSampleDuration()I

    move-result v3

    int-to-long v8, v3

    add-long/2addr v6, v8

    aput-wide v6, v1, v5

    add-int/lit8 v4, v4, 0x1

    move v3, v5

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return-object v1
.end method

.method private static insertEdits(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;J)V
    .locals 0

    invoke-static {p0, p1, p3, p4}, Lorg/jcodec/movtool/Util;->split(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;J)Lorg/jcodec/movtool/Util$Pair;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/movtool/Util$Pair;->getA()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-static {p1, p2, p0}, Lorg/jcodec/movtool/Util;->appendEdits(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;I)V

    return-void
.end method

.method public static insertTo(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;J)V
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/jcodec/movtool/Util;->appendToInternal(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)V

    invoke-static {p0, p1, p2, p3, p4}, Lorg/jcodec/movtool/Util;->insertEdits(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;J)V

    invoke-static {p1, p2}, Lorg/jcodec/movtool/Util;->updateDuration(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)V

    return-void
.end method

.method public static shift(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;J)V
    .locals 6

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getEdits()Ljava/util/List;

    move-result-object p0

    new-instance p1, Lorg/jcodec/containers/mp4/boxes/Edit;

    const-wide/16 v3, -0x1

    const/high16 v5, 0x3f800000    # 1.0f

    move-object v0, p1

    move-wide v1, p2

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/containers/mp4/boxes/Edit;-><init>(JJF)V

    const/4 p2, 0x0

    invoke-interface {p0, p2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void
.end method

.method public static split(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;J)Lorg/jcodec/movtool/Util$Pair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jcodec/containers/mp4/boxes/MovieBox;",
            "Lorg/jcodec/containers/mp4/boxes/TrakBox;",
            "J)",
            "Lorg/jcodec/movtool/Util$Pair<",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/Edit;",
            ">;>;"
        }
    .end annotation

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getEdits()Ljava/util/List;

    move-result-object v0

    new-instance v1, Lorg/jcodec/common/model/Rational;

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getTimescale()I

    move-result p1

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTimescale()I

    move-result p0

    invoke-direct {v1, p1, p0}, Lorg/jcodec/common/model/Rational;-><init>(II)V

    invoke-static {v0, v1, p2, p3}, Lorg/jcodec/movtool/Util;->splitEdits(Ljava/util/List;Lorg/jcodec/common/model/Rational;J)Lorg/jcodec/movtool/Util$Pair;

    move-result-object p0

    return-object p0
.end method

.method public static splitEdits(Ljava/util/List;Lorg/jcodec/common/model/Rational;J)Lorg/jcodec/movtool/Util$Pair;
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/Edit;",
            ">;",
            "Lorg/jcodec/common/model/Rational;",
            "J)",
            "Lorg/jcodec/movtool/Util$Pair<",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mp4/boxes/Edit;",
            ">;>;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p0 .. p0}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v2

    const-wide/16 v3, 0x0

    move-wide v5, v3

    :goto_0
    invoke-interface {v2}, Ljava/util/ListIterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v2}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jcodec/containers/mp4/boxes/Edit;

    invoke-virtual {v7}, Lorg/jcodec/containers/mp4/boxes/Edit;->getDuration()J

    move-result-wide v8

    add-long/2addr v8, v5

    cmp-long v10, v8, p2

    if-lez v10, :cond_1

    sub-long v5, p2, v5

    long-to-int v6, v5

    move-object/from16 v8, p1

    invoke-virtual {v8, v6}, Lorg/jcodec/common/model/Rational;->multiplyS(I)I

    move-result v5

    new-instance v14, Lorg/jcodec/containers/mp4/boxes/Edit;

    int-to-long v11, v6

    invoke-virtual {v7}, Lorg/jcodec/containers/mp4/boxes/Edit;->getMediaTime()J

    move-result-wide v15

    const/high16 v13, 0x3f800000    # 1.0f

    move-object v8, v14

    move-wide v9, v11

    move-wide/from16 v17, v11

    move-wide v11, v15

    invoke-direct/range {v8 .. v13}, Lorg/jcodec/containers/mp4/boxes/Edit;-><init>(JJF)V

    new-instance v6, Lorg/jcodec/containers/mp4/boxes/Edit;

    invoke-virtual {v7}, Lorg/jcodec/containers/mp4/boxes/Edit;->getDuration()J

    move-result-wide v8

    sub-long v20, v8, v17

    int-to-long v8, v5

    invoke-virtual {v7}, Lorg/jcodec/containers/mp4/boxes/Edit;->getMediaTime()J

    move-result-wide v10

    add-long v22, v8, v10

    const/high16 v24, 0x3f800000    # 1.0f

    move-object/from16 v19, v6

    invoke-direct/range {v19 .. v24}, Lorg/jcodec/containers/mp4/boxes/Edit;-><init>(JJF)V

    invoke-interface {v2}, Ljava/util/ListIterator;->remove()V

    invoke-virtual {v14}, Lorg/jcodec/containers/mp4/boxes/Edit;->getDuration()J

    move-result-wide v7

    cmp-long v5, v7, v3

    if-lez v5, :cond_0

    invoke-interface {v2, v14}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    invoke-interface {v0, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    invoke-virtual {v6}, Lorg/jcodec/containers/mp4/boxes/Edit;->getDuration()J

    move-result-wide v7

    cmp-long v5, v7, v3

    if-lez v5, :cond_2

    invoke-interface {v2, v6}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    move-object/from16 v8, p1

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7}, Lorg/jcodec/containers/mp4/boxes/Edit;->getDuration()J

    move-result-wide v9

    add-long/2addr v5, v9

    goto :goto_0

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/ListIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    new-instance v2, Lorg/jcodec/movtool/Util$Pair;

    invoke-direct {v2, v0, v1}, Lorg/jcodec/movtool/Util$Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2
.end method

.method public static spread(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;JJ)V
    .locals 6

    invoke-static {p0, p1, p2, p3}, Lorg/jcodec/movtool/Util;->split(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;J)Lorg/jcodec/movtool/Util$Pair;

    move-result-object p0

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getEdits()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0}, Lorg/jcodec/movtool/Util$Pair;->getA()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    new-instance p2, Lorg/jcodec/containers/mp4/boxes/Edit;

    const-wide/16 v3, -0x1

    const/high16 v5, 0x3f800000    # 1.0f

    move-object v0, p2

    move-wide v1, p4

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/containers/mp4/boxes/Edit;-><init>(JJF)V

    invoke-interface {p1, p0, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void
.end method

.method private static updateDuration(Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;)V
    .locals 4

    const-class v0, Lorg/jcodec/containers/mp4/boxes/MediaHeaderBox;

    const-string v1, "mdia.mdhd"

    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v2}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p0

    check-cast p0, Lorg/jcodec/containers/mp4/boxes/MediaHeaderBox;

    const-class v0, Lorg/jcodec/containers/mp4/boxes/MediaHeaderBox;

    invoke-static {v1}, Lorg/jcodec/containers/mp4/boxes/Box;->path(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lorg/jcodec/containers/mp4/boxes/NodeBox;->findFirstPath(Lorg/jcodec/containers/mp4/boxes/NodeBox;Ljava/lang/Class;[Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/Box;

    move-result-object p1

    check-cast p1, Lorg/jcodec/containers/mp4/boxes/MediaHeaderBox;

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MediaHeaderBox;->getDuration()J

    move-result-wide v0

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/MediaHeaderBox;->getDuration()J

    move-result-wide v2

    add-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/containers/mp4/boxes/MediaHeaderBox;->setDuration(J)V

    return-void
.end method
