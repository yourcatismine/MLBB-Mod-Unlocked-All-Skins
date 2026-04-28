.class Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;
.super Lorg/jcodec/containers/mps/index/BaseIndexer;
.source "MTSIndexer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/index/MTSIndexer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MTSAnalyser"
.end annotation


# instance fields
.field private predFileStartInTsPkt:J

.field private targetGuid:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/containers/mps/index/BaseIndexer;-><init>()V

    iput p1, p0, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;->targetGuid:I

    return-void
.end method

.method static synthetic access$100(Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;)I
    .locals 0

    iget p0, p0, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;->targetGuid:I

    return p0
.end method


# virtual methods
.method protected pes(Ljava/nio/ByteBuffer;JII)V
    .locals 9

    invoke-static {p5}, Lorg/jcodec/containers/mps/MPSUtils;->mediaStream(I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v1

    const-string v1, "PES: %08x, %d"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    invoke-static {p1, p2, p3}, Lorg/jcodec/containers/mps/MPSUtils;->readPESHeader(Ljava/nio/ByteBuffer;J)Lorg/jcodec/containers/mps/PESPacket;

    move-result-object v0

    iget-wide v3, p0, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;->predFileStartInTsPkt:J

    const-wide/16 v5, 0xbc

    cmp-long v1, v3, p2

    if-eqz v1, :cond_1

    div-long v1, p2, v5

    sub-long/2addr v1, v3

    long-to-int v2, v1

    :cond_1
    int-to-long v3, p4

    add-long/2addr v3, p2

    div-long/2addr v3, v5

    iput-wide v3, p0, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;->predFileStartInTsPkt:J

    div-long/2addr p2, v5

    sub-long/2addr v3, p2

    long-to-int p2, v3

    int-to-long v3, v2

    int-to-long v5, p2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p2

    int-to-long v7, p2

    invoke-static/range {v3 .. v8}, Lorg/jcodec/containers/mps/index/MPSIndex;->makePESToken(JJJ)J

    move-result-wide p2

    invoke-virtual {p0, p5, p2, p3}, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;->savePESMeta(IJ)V

    invoke-virtual {p0, p5}, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;->getAnalyser(I)Lorg/jcodec/containers/mps/index/BaseIndexer$BaseAnalyser;

    move-result-object p2

    invoke-virtual {p2, p1, v0}, Lorg/jcodec/containers/mps/index/BaseIndexer$BaseAnalyser;->pkt(Ljava/nio/ByteBuffer;Lorg/jcodec/containers/mps/PESPacket;)V

    return-void
.end method

.method public serializeTo()Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;
    .locals 2

    invoke-super {p0}, Lorg/jcodec/containers/mps/index/BaseIndexer;->serialize()Lorg/jcodec/containers/mps/index/MPSIndex;

    move-result-object v0

    iget v1, p0, Lorg/jcodec/containers/mps/index/MTSIndexer$MTSAnalyser;->targetGuid:I

    invoke-static {v0, v1}, Lorg/jcodec/containers/mps/index/MTSIndex;->createMTSProgram(Lorg/jcodec/containers/mps/index/MPSIndex;I)Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;

    move-result-object v0

    return-object v0
.end method
