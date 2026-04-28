.class Lorg/jcodec/containers/mps/index/BaseIndexer$GenericAnalyser;
.super Lorg/jcodec/containers/mps/index/BaseIndexer$BaseAnalyser;
.source "BaseIndexer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/index/BaseIndexer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "GenericAnalyser"
.end annotation


# instance fields
.field private knownDuration:I

.field private lastPts:J

.field private sizes:Lorg/jcodec/common/IntArrayList;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lorg/jcodec/containers/mps/index/BaseIndexer$BaseAnalyser;-><init>()V

    new-instance v0, Lorg/jcodec/common/IntArrayList;

    const v1, 0x3d090

    invoke-direct {v0, v1}, Lorg/jcodec/common/IntArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$GenericAnalyser;->sizes:Lorg/jcodec/common/IntArrayList;

    return-void
.end method


# virtual methods
.method public estimateSize()I
    .locals 2

    invoke-super {p0}, Lorg/jcodec/containers/mps/index/BaseIndexer$BaseAnalyser;->estimateSize()I

    move-result v0

    iget-object v1, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$GenericAnalyser;->sizes:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v1}, Lorg/jcodec/common/IntArrayList;->size()I

    move-result v1

    shl-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x20

    return v0
.end method

.method public finishAnalyse()V
    .locals 0

    return-void
.end method

.method public pkt(Ljava/nio/ByteBuffer;Lorg/jcodec/containers/mps/PESPacket;)V
    .locals 4

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$GenericAnalyser;->sizes:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/jcodec/common/IntArrayList;->add(I)V

    iget-wide v0, p2, Lorg/jcodec/containers/mps/PESPacket;->pts:J

    const-wide/16 v2, -0x1

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    iget-wide v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$GenericAnalyser;->lastPts:J

    iget p1, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$GenericAnalyser;->knownDuration:I

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p2, Lorg/jcodec/containers/mps/PESPacket;->pts:J

    goto :goto_0

    :cond_0
    iget-wide v0, p2, Lorg/jcodec/containers/mps/PESPacket;->pts:J

    iget-wide v2, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$GenericAnalyser;->lastPts:J

    sub-long/2addr v0, v2

    long-to-int p1, v0

    iput p1, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$GenericAnalyser;->knownDuration:I

    iget-wide v0, p2, Lorg/jcodec/containers/mps/PESPacket;->pts:J

    iput-wide v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$GenericAnalyser;->lastPts:J

    :goto_0
    iget-object p1, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$GenericAnalyser;->pts:Lorg/jcodec/common/IntArrayList;

    iget-wide v0, p2, Lorg/jcodec/containers/mps/PESPacket;->pts:J

    long-to-int p2, v0

    invoke-virtual {p1, p2}, Lorg/jcodec/common/IntArrayList;->add(I)V

    iget-object p1, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$GenericAnalyser;->dur:Lorg/jcodec/common/IntArrayList;

    iget p2, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$GenericAnalyser;->knownDuration:I

    invoke-virtual {p1, p2}, Lorg/jcodec/common/IntArrayList;->add(I)V

    return-void
.end method

.method public serialize(I)Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;
    .locals 7

    new-instance v6, Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$GenericAnalyser;->sizes:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v0}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object v2

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$GenericAnalyser;->pts:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v0}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object v3

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$GenericAnalyser;->dur:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v0}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object v4

    const/4 v0, 0x0

    new-array v5, v0, [I

    move-object v0, v6

    move v1, p1

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;-><init>(I[I[I[I[I)V

    return-object v6
.end method
