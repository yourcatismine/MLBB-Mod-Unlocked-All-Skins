.class public Lorg/jcodec/containers/mxf/model/MXFPartitionPack;
.super Lorg/jcodec/containers/mxf/model/MXFMetadata;
.source "MXFPartitionPack.java"


# instance fields
.field private bodySid:I

.field private footerPartition:J

.field private headerByteCount:J

.field private indexByteCount:J

.field private indexSid:I

.field private kagSize:I

.field private nbEssenceContainers:I

.field private op:Lorg/jcodec/containers/mxf/model/UL;

.field private prevPartition:J

.field private thisPartition:J


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mxf/model/UL;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mxf/model/MXFMetadata;-><init>(Lorg/jcodec/containers/mxf/model/UL;)V

    return-void
.end method


# virtual methods
.method public getBodySid()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->bodySid:I

    return v0
.end method

.method public getFooterPartition()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->footerPartition:J

    return-wide v0
.end method

.method public getHeaderByteCount()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->headerByteCount:J

    return-wide v0
.end method

.method public getIndexByteCount()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->indexByteCount:J

    return-wide v0
.end method

.method public getIndexSid()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->indexSid:I

    return v0
.end method

.method public getKagSize()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->kagSize:I

    return v0
.end method

.method public getNbEssenceContainers()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->nbEssenceContainers:I

    return v0
.end method

.method public getOp()Lorg/jcodec/containers/mxf/model/UL;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->op:Lorg/jcodec/containers/mxf/model/UL;

    return-object v0
.end method

.method public getPrevPartition()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->prevPartition:J

    return-wide v0
.end method

.method public getThisPartition()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->thisPartition:J

    return-wide v0
.end method

.method public readBuf(Ljava/nio/ByteBuffer;)V
    .locals 2

    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/4 v0, 0x4

    invoke-static {p1, v0}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->kagSize:I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->thisPartition:J

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->prevPartition:J

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->footerPartition:J

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->headerByteCount:J

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->indexByteCount:J

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->indexSid:I

    const/16 v0, 0x8

    invoke-static {p1, v0}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->bodySid:I

    invoke-static {p1}, Lorg/jcodec/containers/mxf/model/UL;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mxf/model/UL;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->op:Lorg/jcodec/containers/mxf/model/UL;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/mxf/model/MXFPartitionPack;->nbEssenceContainers:I

    return-void
.end method
