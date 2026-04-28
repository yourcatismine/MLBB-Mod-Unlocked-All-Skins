.class Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;
.super Lorg/jcodec/containers/mps/index/BaseIndexer$BaseAnalyser;
.source "BaseIndexer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/index/BaseIndexer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MPEGVideoAnalyser"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;
    }
.end annotation


# instance fields
.field private curGop:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;",
            ">;"
        }
    .end annotation
.end field

.field private frameNo:I

.field private inFrameData:Z

.field private keyFrames:Lorg/jcodec/common/IntArrayList;

.field private lastFrame:Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

.field private lastFrameOfLastGop:Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

.field private marker:I

.field private phPos:J

.field private position:J

.field private sizes:Lorg/jcodec/common/IntArrayList;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lorg/jcodec/containers/mps/index/BaseIndexer$BaseAnalyser;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->marker:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->phPos:J

    new-instance v0, Lorg/jcodec/common/IntArrayList;

    const v1, 0x3d090

    invoke-direct {v0, v1}, Lorg/jcodec/common/IntArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->sizes:Lorg/jcodec/common/IntArrayList;

    new-instance v0, Lorg/jcodec/common/IntArrayList;

    const/16 v1, 0x4e20

    invoke-direct {v0, v1}, Lorg/jcodec/common/IntArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->keyFrames:Lorg/jcodec/common/IntArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->curGop:Ljava/util/List;

    return-void
.end method

.method private fixPts(Ljava/util/List;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    invoke-interface {p1, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    new-instance v1, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$1;

    invoke-direct {v1, p0}, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$1;-><init>(Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;)V

    invoke-static {p1, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_3

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v6, -0x1

    const/4 v7, -0x1

    :goto_1
    array-length v8, p1

    if-ge v3, v8, :cond_2

    aget-object v8, p1, v3

    iget v8, v8, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->pts:I

    if-ne v8, v2, :cond_0

    if-eq v4, v2, :cond_0

    if-eq v5, v2, :cond_0

    aget-object v8, p1, v3

    sub-int v9, v4, v5

    sub-int v10, v6, v7

    invoke-static {v10}, Lorg/jcodec/common/tools/MathUtil;->abs(I)I

    move-result v10

    div-int/2addr v9, v10

    add-int/2addr v9, v4

    iput v9, v8, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->pts:I

    :cond_0
    aget-object v8, p1, v3

    iget v8, v8, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->pts:I

    if-eq v8, v2, :cond_1

    aget-object v5, p1, v3

    iget v5, v5, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->pts:I

    aget-object v7, p1, v3

    iget v7, v7, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->tempRef:I

    move v11, v5

    move v5, v4

    move v4, v11

    move v12, v7

    move v7, v6

    move v6, v12

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    invoke-static {p1}, Lorg/jcodec/common/ArrayUtil;->reverse([Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    iget-object v1, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->lastFrameOfLastGop:Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->dur:Lorg/jcodec/common/IntArrayList;

    aget-object v0, p1, v0

    iget v0, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->pts:I

    iget-object v2, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->lastFrameOfLastGop:Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    iget v2, v2, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->pts:I

    sub-int/2addr v0, v2

    invoke-virtual {v1, v0}, Lorg/jcodec/common/IntArrayList;->add(I)V

    :cond_4
    const/4 v0, 0x1

    const/4 v1, 0x1

    :goto_2
    array-length v2, p1

    if-ge v1, v2, :cond_5

    iget-object v2, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->dur:Lorg/jcodec/common/IntArrayList;

    aget-object v3, p1, v1

    iget v3, v3, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->pts:I

    add-int/lit8 v4, v1, -0x1

    aget-object v4, p1, v4

    iget v4, v4, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->pts:I

    sub-int/2addr v3, v4

    invoke-virtual {v2, v3}, Lorg/jcodec/common/IntArrayList;->add(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_5
    array-length v1, p1

    sub-int/2addr v1, v0

    aget-object p1, p1, v1

    iput-object p1, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->lastFrameOfLastGop:Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    return-void
.end method

.method private outGop()V
    .locals 4

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->curGop:Ljava/util/List;

    invoke-direct {p0, v0}, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->fixPts(Ljava/util/List;)V

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->curGop:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    iget-object v2, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->sizes:Lorg/jcodec/common/IntArrayList;

    iget v3, v1, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->size:I

    invoke-virtual {v2, v3}, Lorg/jcodec/common/IntArrayList;->add(I)V

    iget-object v2, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->pts:Lorg/jcodec/common/IntArrayList;

    iget v1, v1, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->pts:I

    invoke-virtual {v2, v1}, Lorg/jcodec/common/IntArrayList;->add(I)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->curGop:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method


# virtual methods
.method public finishAnalyse()V
    .locals 5

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->lastFrame:Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-wide v1, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->position:J

    iget-wide v3, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->offset:J

    sub-long/2addr v1, v3

    long-to-int v2, v1

    iput v2, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->size:I

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->curGop:Ljava/util/List;

    iget-object v1, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->lastFrame:Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {p0}, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->outGop()V

    return-void
.end method

.method public pkt(Ljava/nio/ByteBuffer;Lorg/jcodec/containers/mps/PESPacket;)V
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p2

    :goto_0
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    iget-wide v3, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->position:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->position:J

    iget v5, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->marker:I

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v5, v2

    iput v5, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->marker:I

    iget-wide v5, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->phPos:J

    const-wide/16 v7, -0x1

    const/4 v9, 0x1

    cmp-long v10, v5, v7

    if-eqz v10, :cond_1

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x5

    cmp-long v10, v3, v5

    if-nez v10, :cond_0

    iget-object v3, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->lastFrame:Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    shl-int/lit8 v2, v2, 0x2

    iput v2, v3, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->tempRef:I

    goto :goto_1

    :cond_0
    const-wide/16 v5, 0x6

    cmp-long v10, v3, v5

    if-nez v10, :cond_1

    shr-int/lit8 v3, v2, 0x3

    and-int/lit8 v3, v3, 0x7

    iget-object v4, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->lastFrame:Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    iget v5, v4, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->tempRef:I

    shr-int/lit8 v2, v2, 0x6

    or-int/2addr v2, v5

    iput v2, v4, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->tempRef:I

    if-ne v3, v9, :cond_1

    iget-object v2, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->keyFrames:Lorg/jcodec/common/IntArrayList;

    iget v3, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->frameNo:I

    sub-int/2addr v3, v9

    invoke-virtual {v2, v3}, Lorg/jcodec/common/IntArrayList;->add(I)V

    iget-object v2, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->curGop:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_1

    invoke-direct {p0}, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->outGop()V

    :cond_1
    :goto_1
    iget v2, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->marker:I

    and-int/lit16 v3, v2, -0x100

    const/16 v4, 0x100

    if-eq v3, v4, :cond_2

    goto :goto_0

    :cond_2
    iget-boolean v3, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->inFrameData:Z

    const/16 v5, 0x1af

    const/4 v6, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x4

    if-eqz v3, :cond_4

    if-eq v2, v4, :cond_3

    if-le v2, v5, :cond_4

    :cond_3
    iget-object v2, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->lastFrame:Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    iget-wide v13, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->position:J

    sub-long/2addr v13, v11

    iget-wide v7, v2, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->offset:J

    sub-long/2addr v13, v7

    long-to-int v3, v13

    iput v3, v2, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->size:I

    iget-object v2, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->curGop:Ljava/util/List;

    iget-object v3, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->lastFrame:Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput-object v10, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->lastFrame:Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    iput-boolean v6, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->inFrameData:Z

    goto :goto_2

    :cond_4
    if-nez v3, :cond_5

    if-le v2, v4, :cond_5

    if-gt v2, v5, :cond_5

    iput-boolean v9, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->inFrameData:Z

    :cond_5
    :goto_2
    iget-object v2, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->lastFrame:Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    if-nez v2, :cond_7

    iget v2, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->marker:I

    const/16 v3, 0x1b3

    if-eq v2, v3, :cond_6

    const/16 v3, 0x1b8

    if-eq v2, v3, :cond_6

    if-ne v2, v4, :cond_7

    :cond_6
    new-instance v2, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    invoke-direct {v2, v10}, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;-><init>(Lorg/jcodec/containers/mps/index/BaseIndexer$1;)V

    iget-wide v7, v1, Lorg/jcodec/containers/mps/PESPacket;->pts:J

    long-to-int v3, v7

    iput v3, v2, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->pts:I

    iget-wide v7, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->position:J

    sub-long/2addr v7, v11

    iput-wide v7, v2, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->offset:J

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    iget v5, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->frameNo:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v6

    iget-wide v5, v1, Lorg/jcodec/containers/mps/PESPacket;->pos:J

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v7

    int-to-long v7, v7

    add-long/2addr v5, v7

    sub-long/2addr v5, v11

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v3, v9

    iget-wide v5, v1, Lorg/jcodec/containers/mps/PESPacket;->pts:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/4 v6, 0x2

    aput-object v5, v3, v6

    const-string v5, "FRAME[%d]: %012x, %d"

    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/common/logging/Logger;->info(Ljava/lang/String;)V

    iget v3, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->frameNo:I

    add-int/2addr v3, v9

    iput v3, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->frameNo:I

    iput-object v2, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->lastFrame:Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    :cond_7
    iget-object v2, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->lastFrame:Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    if-eqz v2, :cond_8

    iget v2, v2, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->pts:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_8

    iget v2, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->marker:I

    if-ne v2, v4, :cond_8

    iget-object v2, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->lastFrame:Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;

    iget-wide v5, v1, Lorg/jcodec/containers/mps/PESPacket;->pts:J

    long-to-int v3, v5

    iput v3, v2, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser$Frame;->pts:I

    :cond_8
    iget v2, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->marker:I

    if-ne v2, v4, :cond_9

    iget-wide v2, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->position:J

    sub-long v7, v2, v11

    goto :goto_3

    :cond_9
    const-wide/16 v7, -0x1

    :goto_3
    iput-wide v7, v0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->phPos:J

    goto/16 :goto_0

    :cond_a
    return-void
.end method

.method public serialize(I)Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;
    .locals 7

    new-instance v6, Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->sizes:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v0}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object v2

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->pts:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v0}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object v3

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->dur:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v0}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object v4

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/BaseIndexer$MPEGVideoAnalyser;->keyFrames:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v0}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object v5

    move-object v0, v6

    move v1, p1

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;-><init>(I[I[I[I[I)V

    return-object v6
.end method
