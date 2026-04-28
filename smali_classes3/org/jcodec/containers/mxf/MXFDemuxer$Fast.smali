.class public Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;
.super Lorg/jcodec/containers/mxf/MXFDemuxer;
.source "MXFDemuxer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mxf/MXFDemuxer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Fast"
.end annotation


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mxf/MXFDemuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    return-void
.end method


# virtual methods
.method public parseHeader(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;->partitions:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;->metadata:Ljava/util/List;

    invoke-static {p1}, Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;->readHeaderPartition(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mxf/model/MXFPartition;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;->header:Lorg/jcodec/containers/mxf/model/MXFPartition;

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;->metadata:Ljava/util/List;

    iget-object v1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;->header:Lorg/jcodec/containers/mxf/model/MXFPartition;

    invoke-static {p1, v1}, Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;->readPartitionMeta(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/containers/mxf/model/MXFPartition;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;->partitions:Ljava/util/List;

    iget-object v1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;->header:Lorg/jcodec/containers/mxf/model/MXFPartition;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;->header:Lorg/jcodec/containers/mxf/model/MXFPartition;

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/MXFPartition;->getPack()Lorg/jcodec/containers/mxf/model/MXFPartitionPack;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->getFooterPartition()J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {p1}, Lorg/jcodec/containers/mxf/model/KLV;->readKL(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mxf/model/KLV;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-wide v1, v0, Lorg/jcodec/containers/mxf/model/KLV;->len:J

    long-to-int v2, v1

    invoke-static {p1, v2}, Lorg/jcodec/common/io/NIOUtils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object v4

    iget-object v3, v0, Lorg/jcodec/containers/mxf/model/KLV;->key:Lorg/jcodec/containers/mxf/model/UL;

    invoke-interface {p1}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v1

    iget-wide v5, v0, Lorg/jcodec/containers/mxf/model/KLV;->offset:J

    sub-long v5, v1, v5

    invoke-interface {p1}, Lorg/jcodec/common/io/SeekableByteChannel;->size()J

    move-result-wide v7

    invoke-static/range {v3 .. v8}, Lorg/jcodec/containers/mxf/model/MXFPartition;->read(Lorg/jcodec/containers/mxf/model/UL;Ljava/nio/ByteBuffer;JJ)Lorg/jcodec/containers/mxf/model/MXFPartition;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;->metadata:Ljava/util/List;

    invoke-static {p1, v0}, Lorg/jcodec/containers/mxf/MXFDemuxer$Fast;->readPartitionMeta(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/containers/mxf/model/MXFPartition;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    return-void
.end method
