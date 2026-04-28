.class public Lorg/jcodec/containers/mxf/MXFDemuxer;
.super Ljava/lang/Object;
.source "MXFDemuxer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;,
        Lorg/jcodec/containers/mxf/MXFDemuxer$MXFPacket;,
        Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;,
        Lorg/jcodec/containers/mxf/MXFDemuxer$OP;
    }
.end annotation


# instance fields
.field protected ch:Lorg/jcodec/common/io/SeekableByteChannel;

.field protected duration:D

.field protected header:Lorg/jcodec/containers/mxf/model/MXFPartition;

.field protected indexSegments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mxf/model/IndexSegment;",
            ">;"
        }
    .end annotation
.end field

.field protected metadata:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mxf/model/MXFMetadata;",
            ">;"
        }
    .end annotation
.end field

.field protected partitions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mxf/model/MXFPartition;",
            ">;"
        }
    .end annotation
.end field

.field protected timecode:Lorg/jcodec/containers/mxf/model/TimecodeComponent;

.field protected totalFrames:I

.field protected tracks:[Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    const-wide/16 v0, 0x0

    invoke-interface {p1, v0, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {p0, p1}, Lorg/jcodec/containers/mxf/MXFDemuxer;->parseHeader(Lorg/jcodec/common/io/SeekableByteChannel;)V

    invoke-direct {p0}, Lorg/jcodec/containers/mxf/MXFDemuxer;->findIndex()V

    invoke-virtual {p0}, Lorg/jcodec/containers/mxf/MXFDemuxer;->findTracks()[Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->tracks:[Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;

    iget-object p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->metadata:Ljava/util/List;

    const-class v0, Lorg/jcodec/containers/mxf/model/TimecodeComponent;

    invoke-static {p1, v0}, Lorg/jcodec/containers/mxf/model/MXFUtil;->findMeta(Ljava/util/Collection;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/jcodec/containers/mxf/model/TimecodeComponent;

    iput-object p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->timecode:Lorg/jcodec/containers/mxf/model/TimecodeComponent;

    return-void
.end method

.method public static findDescriptor(Ljava/util/List;I)Lorg/jcodec/containers/mxf/model/FileDescriptor;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mxf/model/FileDescriptor;",
            ">;I)",
            "Lorg/jcodec/containers/mxf/model/FileDescriptor;"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mxf/model/FileDescriptor;

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/FileDescriptor;->getLinkedTrackId()I

    move-result v1

    if-ne v1, p1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private findIndex()V
    .locals 8

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->indexSegments:Ljava/util/List;

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->metadata:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mxf/model/MXFMetadata;

    instance-of v2, v1, Lorg/jcodec/containers/mxf/model/IndexSegment;

    if-eqz v2, :cond_0

    check-cast v1, Lorg/jcodec/containers/mxf/model/IndexSegment;

    iget-object v2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->indexSegments:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->totalFrames:I

    int-to-long v2, v2

    invoke-virtual {v1}, Lorg/jcodec/containers/mxf/model/IndexSegment;->getIndexDuration()J

    move-result-wide v4

    add-long/2addr v2, v4

    long-to-int v3, v2

    iput v3, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->totalFrames:I

    iget-wide v2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->duration:D

    invoke-virtual {v1}, Lorg/jcodec/containers/mxf/model/IndexSegment;->getIndexEditRateDen()I

    move-result v4

    int-to-double v4, v4

    invoke-virtual {v1}, Lorg/jcodec/containers/mxf/model/IndexSegment;->getIndexDuration()J

    move-result-wide v6

    long-to-double v6, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v6

    invoke-virtual {v1}, Lorg/jcodec/containers/mxf/model/IndexSegment;->getIndexEditRateNum()I

    move-result v1

    int-to-double v6, v1

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v6

    add-double/2addr v2, v4

    iput-wide v2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->duration:D

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static parseMeta(Lorg/jcodec/containers/mxf/model/UL;Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mxf/model/MXFMetadata;
    .locals 7

    sget-object v0, Lorg/jcodec/containers/mxf/MXFConst;->klMetadata:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    const/4 v1, 0x0

    const-string v2, "Unknown metadata piece: "

    if-nez v0, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    return-object v1

    :cond_0
    const/4 v3, 0x1

    :try_start_0
    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Lorg/jcodec/containers/mxf/model/UL;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p0, v3, v6

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mxf/model/MXFMetadata;

    invoke-virtual {v0, p1}, Lorg/jcodec/containers/mxf/model/MXFMetadata;->readBuf(Ljava/nio/ByteBuffer;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    return-object v1
.end method

.method public static readHeaderPartition(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mxf/model/MXFPartition;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    invoke-static {p0}, Lorg/jcodec/containers/mxf/model/KLV;->readKL(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mxf/model/KLV;

    move-result-object v0

    if-eqz v0, :cond_1

    sget-object v1, Lorg/jcodec/containers/mxf/MXFConst;->HEADER_PARTITION_KLV:Lorg/jcodec/containers/mxf/model/UL;

    iget-object v2, v0, Lorg/jcodec/containers/mxf/model/KLV;->key:Lorg/jcodec/containers/mxf/model/UL;

    invoke-virtual {v1, v2}, Lorg/jcodec/containers/mxf/model/UL;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-wide v1, v0, Lorg/jcodec/containers/mxf/model/KLV;->len:J

    long-to-int v2, v1

    invoke-static {p0, v2}, Lorg/jcodec/common/io/NIOUtils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v4

    iget-object v3, v0, Lorg/jcodec/containers/mxf/model/KLV;->key:Lorg/jcodec/containers/mxf/model/UL;

    invoke-interface {p0}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v1

    iget-wide v5, v0, Lorg/jcodec/containers/mxf/model/KLV;->offset:J

    sub-long v5, v1, v5

    const-wide/16 v7, 0x0

    invoke-static/range {v3 .. v8}, Lorg/jcodec/containers/mxf/model/MXFPartition;->read(Lorg/jcodec/containers/mxf/model/UL;Ljava/nio/ByteBuffer;JJ)Lorg/jcodec/containers/mxf/model/MXFPartition;

    move-result-object p0

    goto :goto_1

    :cond_0
    invoke-interface {p0}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v1

    iget-wide v3, v0, Lorg/jcodec/containers/mxf/model/KLV;->len:J

    add-long/2addr v1, v3

    invoke-interface {p0, v1, v2}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method public static readPartitionMeta(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/containers/mxf/model/MXFPartition;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jcodec/common/io/SeekableByteChannel;",
            "Lorg/jcodec/containers/mxf/model/MXFPartition;",
            ")",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mxf/model/MXFMetadata;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-interface {p0}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Lorg/jcodec/containers/mxf/model/MXFPartition;->getEssenceFilePos()J

    move-result-wide v3

    sub-long/2addr v3, v0

    const-wide/16 v5, 0x0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    long-to-int p1, v3

    invoke-static {p0, p1}, Lorg/jcodec/common/io/NIOUtils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p0, v0, v1}, Lorg/jcodec/containers/mxf/model/KLV;->readKLFromBuffer(Ljava/nio/ByteBuffer;J)Lorg/jcodec/containers/mxf/model/KLV;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    int-to-long v3, v3

    iget-wide v5, p1, Lorg/jcodec/containers/mxf/model/KLV;->len:J

    cmp-long v7, v3, v5

    if-ltz v7, :cond_1

    iget-object v3, p1, Lorg/jcodec/containers/mxf/model/KLV;->key:Lorg/jcodec/containers/mxf/model/UL;

    iget-wide v4, p1, Lorg/jcodec/containers/mxf/model/KLV;->len:J

    long-to-int p1, v4

    invoke-static {p0, p1}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {v3, p1}, Lorg/jcodec/containers/mxf/MXFDemuxer;->parseMeta(Lorg/jcodec/containers/mxf/model/UL;Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mxf/model/MXFMetadata;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v2
.end method

.method public static readTapeTimecode(Ljava/io/File;)Lorg/jcodec/common/model/TapeTimecode;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->readableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object p0

    :try_start_0
    new-instance v0, Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;

    invoke-direct {v0, p0}, Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;->getVideoTrack()Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;

    move-result-object v1

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;->getTimecode()Lorg/jcodec/containers/mxf/model/TimecodeComponent;

    move-result-object v2

    invoke-virtual {v1}, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->getTrackId()I

    move-result v3

    invoke-virtual {v0, v3}, Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;->getSourceClips(I)Ljava/util/List;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->getEditRate()Lorg/jcodec/common/model/Rational;

    move-result-object v1

    invoke-virtual {v2}, Lorg/jcodec/containers/mxf/model/TimecodeComponent;->getDropFrame()I

    move-result v5

    if-eqz v5, :cond_0

    const/4 v4, 0x1

    :cond_0
    invoke-virtual {v2}, Lorg/jcodec/containers/mxf/model/TimecodeComponent;->getStart()J

    move-result-wide v5

    goto :goto_0

    :cond_1
    const-wide/16 v5, 0x0

    move-object v1, v3

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mxf/model/SourceClip;

    invoke-virtual {v2}, Lorg/jcodec/containers/mxf/model/SourceClip;->getStartPosition()J

    move-result-wide v7

    add-long/2addr v5, v7

    goto :goto_1

    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rational;->toDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    invoke-static {v5, v6, v4, v0}, Lorg/jcodec/common/model/TapeTimecode;->tapeTimecode(JZI)Lorg/jcodec/common/model/TapeTimecode;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Lorg/jcodec/common/io/FileChannelWrapper;->close()V

    return-object v0

    :cond_3
    invoke-virtual {p0}, Lorg/jcodec/common/io/FileChannelWrapper;->close()V

    return-object v3

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lorg/jcodec/common/io/FileChannelWrapper;->close()V

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method


# virtual methods
.method protected createTrack(Lorg/jcodec/containers/mxf/model/UL;Lorg/jcodec/containers/mxf/model/TimelineTrack;Lorg/jcodec/containers/mxf/model/GenericDescriptor;)Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;

    invoke-direct {v0, p0, p1, p2, p3}, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;-><init>(Lorg/jcodec/containers/mxf/MXFDemuxer;Lorg/jcodec/containers/mxf/model/UL;Lorg/jcodec/containers/mxf/model/TimelineTrack;Lorg/jcodec/containers/mxf/model/GenericDescriptor;)V

    return-object v0
.end method

.method public findTracks()[Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->metadata:Ljava/util/List;

    const-class v1, Lorg/jcodec/containers/mxf/model/TimelineTrack;

    invoke-static {v0, v1}, Lorg/jcodec/containers/mxf/model/MXFUtil;->findAllMeta(Ljava/util/Collection;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->metadata:Ljava/util/List;

    const-class v2, Lorg/jcodec/containers/mxf/model/FileDescriptor;

    invoke-static {v1, v2}, Lorg/jcodec/containers/mxf/model/MXFUtil;->findAllMeta(Ljava/util/Collection;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mxf/model/TimelineTrack;

    invoke-virtual {v3}, Lorg/jcodec/containers/mxf/model/TimelineTrack;->getTrackId()I

    move-result v4

    if-eqz v4, :cond_6

    invoke-virtual {v3}, Lorg/jcodec/containers/mxf/model/TimelineTrack;->getTrackNumber()I

    move-result v4

    if-nez v4, :cond_1

    goto/16 :goto_1

    :cond_1
    invoke-virtual {v3}, Lorg/jcodec/containers/mxf/model/TimelineTrack;->getTrackId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "duplicate trackId "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v3}, Lorg/jcodec/containers/mxf/model/TimelineTrack;->getTrackId()I

    move-result v5

    invoke-static {v1, v5}, Lorg/jcodec/containers/mxf/MXFDemuxer;->findDescriptor(Ljava/util/List;I)Lorg/jcodec/containers/mxf/model/FileDescriptor;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-nez v5, :cond_3

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "No generic descriptor for track: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lorg/jcodec/containers/mxf/model/TimelineTrack;->getTrackId()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    if-ne v8, v7, :cond_3

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/jcodec/containers/mxf/model/FileDescriptor;

    invoke-virtual {v8}, Lorg/jcodec/containers/mxf/model/FileDescriptor;->getLinkedTrackId()I

    move-result v8

    if-nez v8, :cond_3

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jcodec/containers/mxf/model/FileDescriptor;

    :cond_3
    if-nez v5, :cond_4

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Track without descriptor: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lorg/jcodec/containers/mxf/model/TimelineTrack;->getTrackId()I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_4
    invoke-virtual {v3}, Lorg/jcodec/containers/mxf/model/TimelineTrack;->getTrackNumber()I

    move-result v8

    const/16 v9, 0x10

    new-array v9, v9, [I

    const/4 v10, 0x6

    aput v10, v9, v6

    const/16 v6, 0xe

    aput v6, v9, v7

    const/16 v11, 0x2b

    const/4 v12, 0x2

    aput v11, v9, v12

    const/16 v11, 0x34

    const/4 v13, 0x3

    aput v11, v9, v13

    const/4 v11, 0x4

    aput v7, v9, v11

    const/4 v11, 0x5

    aput v12, v9, v11

    aput v7, v9, v10

    const/4 v10, 0x7

    aput v7, v9, v10

    const/16 v10, 0x8

    const/16 v11, 0xd

    aput v11, v9, v10

    const/16 v10, 0x9

    aput v7, v9, v10

    const/16 v10, 0xa

    aput v13, v9, v10

    const/16 v10, 0xb

    aput v7, v9, v10

    ushr-int/lit8 v7, v8, 0x18

    and-int/lit16 v7, v7, 0xff

    const/16 v10, 0xc

    aput v7, v9, v10

    ushr-int/lit8 v7, v8, 0x10

    and-int/lit16 v7, v7, 0xff

    aput v7, v9, v11

    ushr-int/lit8 v7, v8, 0x8

    and-int/lit16 v7, v7, 0xff

    aput v7, v9, v6

    const/16 v6, 0xf

    and-int/lit16 v7, v8, 0xff

    aput v7, v9, v6

    invoke-static {v9}, Lorg/jcodec/containers/mxf/model/UL;->newUL([I)Lorg/jcodec/containers/mxf/model/UL;

    move-result-object v6

    invoke-virtual {p0, v6, v3, v5}, Lorg/jcodec/containers/mxf/MXFDemuxer;->createTrack(Lorg/jcodec/containers/mxf/model/UL;Lorg/jcodec/containers/mxf/model/TimelineTrack;Lorg/jcodec/containers/mxf/model/GenericDescriptor;)Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->getCodec()Lorg/jcodec/containers/mxf/MXFCodec;

    move-result-object v6

    if-nez v6, :cond_5

    instance-of v5, v5, Lorg/jcodec/containers/mxf/model/WaveAudioDescriptor;

    if-eqz v5, :cond_0

    :cond_5
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    :cond_6
    :goto_1
    const-string/jumbo v3, "trackId == 0 || trackNumber == 0"

    invoke-static {v3}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_7
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v1

    new-array v1, v1, [Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;

    invoke-interface {v0, v1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;

    return-object v0
.end method

.method public getAudioTracks()[Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;
    .locals 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->tracks:[Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    invoke-virtual {v5}, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->isAudio()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    new-array v1, v3, [Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;

    return-object v0
.end method

.method public getEssencePartitions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mxf/model/MXFPartition;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->partitions:Ljava/util/List;

    return-object v0
.end method

.method public getIndexes()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mxf/model/IndexSegment;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->indexSegments:Ljava/util/List;

    return-object v0
.end method

.method public getMetadata()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mxf/model/MXFMetadata;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->metadata:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getOp()Lorg/jcodec/containers/mxf/MXFDemuxer$OP;
    .locals 6

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->header:Lorg/jcodec/containers/mxf/model/MXFPartition;

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/MXFPartition;->getPack()Lorg/jcodec/containers/mxf/model/MXFPartitionPack;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->getOp()Lorg/jcodec/containers/mxf/model/UL;

    move-result-object v0

    invoke-static {}, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->values()[Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_1

    aget-object v3, v1, v2

    const/16 v4, 0xc

    invoke-virtual {v0, v4}, Lorg/jcodec/containers/mxf/model/UL;->get(I)I

    move-result v4

    iget v5, v3, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->major:I

    if-ne v4, v5, :cond_0

    const/16 v4, 0xd

    invoke-virtual {v0, v4}, Lorg/jcodec/containers/mxf/model/UL;->get(I)I

    move-result v4

    iget v5, v3, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->minor:I

    if-ne v4, v5, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object v0, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->OPAtom:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    return-object v0
.end method

.method public getSourceClips(I)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mxf/model/SourceClip;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->metadata:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jcodec/containers/mxf/model/MXFMetadata;

    instance-of v5, v4, Lorg/jcodec/containers/mxf/model/TimelineTrack;

    if-eqz v5, :cond_2

    move-object v3, v4

    check-cast v3, Lorg/jcodec/containers/mxf/model/TimelineTrack;

    invoke-virtual {v3}, Lorg/jcodec/containers/mxf/model/TimelineTrack;->getTrackId()I

    move-result v3

    if-ne v3, p1, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :cond_2
    :goto_1
    if-eqz v3, :cond_0

    instance-of v5, v4, Lorg/jcodec/containers/mxf/model/SourceClip;

    if-eqz v5, :cond_0

    check-cast v4, Lorg/jcodec/containers/mxf/model/SourceClip;

    invoke-virtual {v4}, Lorg/jcodec/containers/mxf/model/SourceClip;->getSourceTrackId()I

    move-result v5

    if-ne v5, p1, :cond_0

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public getTimecode()Lorg/jcodec/containers/mxf/model/TimecodeComponent;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->timecode:Lorg/jcodec/containers/mxf/model/TimecodeComponent;

    return-object v0
.end method

.method public getTracks()[Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->tracks:[Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;

    return-object v0
.end method

.method public getVideoTrack()Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;
    .locals 5

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->tracks:[Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lorg/jcodec/containers/mxf/MXFDemuxer$MXFDemuxerTrack;->isVideo()Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public parseHeader(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lorg/jcodec/containers/mxf/MXFDemuxer;->readHeaderPartition(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mxf/model/MXFPartition;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->header:Lorg/jcodec/containers/mxf/model/MXFPartition;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->metadata:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->partitions:Ljava/util/List;

    invoke-interface {p1}, Lorg/jcodec/common/io/SeekableByteChannel;->size()J

    move-result-wide v0

    iget-object v2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->header:Lorg/jcodec/containers/mxf/model/MXFPartition;

    invoke-virtual {v2}, Lorg/jcodec/containers/mxf/model/MXFPartition;->getPack()Lorg/jcodec/containers/mxf/model/MXFPartitionPack;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->getFooterPartition()J

    move-result-wide v2

    invoke-interface {p1, v2, v3}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    :cond_0
    move-wide v8, v0

    invoke-interface {p1}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v0

    invoke-static {p1}, Lorg/jcodec/containers/mxf/model/KLV;->readKL(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mxf/model/KLV;

    move-result-object v2

    iget-wide v3, v2, Lorg/jcodec/containers/mxf/model/KLV;->len:J

    long-to-int v4, v3

    invoke-static {p1, v4}, Lorg/jcodec/common/io/NIOUtils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v5

    iget-object v4, v2, Lorg/jcodec/containers/mxf/model/KLV;->key:Lorg/jcodec/containers/mxf/model/UL;

    invoke-interface {p1}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v6

    iget-wide v2, v2, Lorg/jcodec/containers/mxf/model/KLV;->offset:J

    sub-long/2addr v6, v2

    invoke-static/range {v4 .. v9}, Lorg/jcodec/containers/mxf/model/MXFPartition;->read(Lorg/jcodec/containers/mxf/model/UL;Ljava/nio/ByteBuffer;JJ)Lorg/jcodec/containers/mxf/model/MXFPartition;

    move-result-object v2

    iput-object v2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->header:Lorg/jcodec/containers/mxf/model/MXFPartition;

    invoke-virtual {v2}, Lorg/jcodec/containers/mxf/model/MXFPartition;->getPack()Lorg/jcodec/containers/mxf/model/MXFPartitionPack;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->getNbEssenceContainers()I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_1

    iget-object v2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->partitions:Ljava/util/List;

    iget-object v4, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->header:Lorg/jcodec/containers/mxf/model/MXFPartition;

    invoke-interface {v2, v3, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_1
    iget-object v2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->metadata:Ljava/util/List;

    iget-object v4, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->header:Lorg/jcodec/containers/mxf/model/MXFPartition;

    invoke-static {p1, v4}, Lorg/jcodec/containers/mxf/MXFDemuxer;->readPartitionMeta(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/containers/mxf/model/MXFPartition;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    iget-object v2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->header:Lorg/jcodec/containers/mxf/model/MXFPartition;

    invoke-virtual {v2}, Lorg/jcodec/containers/mxf/model/MXFPartition;->getPack()Lorg/jcodec/containers/mxf/model/MXFPartitionPack;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->getPrevPartition()J

    move-result-wide v2

    invoke-interface {p1, v2, v3}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer;->header:Lorg/jcodec/containers/mxf/model/MXFPartition;

    invoke-virtual {v2}, Lorg/jcodec/containers/mxf/model/MXFPartition;->getPack()Lorg/jcodec/containers/mxf/model/MXFPartitionPack;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->getThisPartition()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_0

    return-void
.end method
