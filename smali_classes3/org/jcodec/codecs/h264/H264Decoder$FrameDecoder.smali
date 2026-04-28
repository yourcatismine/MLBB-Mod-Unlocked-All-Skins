.class Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;
.super Ljava/lang/Object;
.source "H264Decoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/h264/H264Decoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "FrameDecoder"
.end annotation


# instance fields
.field private activeSps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

.field private dec:Lorg/jcodec/codecs/h264/H264Decoder;

.field private di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

.field private filter:Lorg/jcodec/codecs/h264/decode/deblock/DeblockingFilter;

.field private firstNu:Lorg/jcodec/codecs/h264/io/model/NALUnit;

.field private firstSliceHeader:Lorg/jcodec/codecs/h264/io/model/SliceHeader;


# direct methods
.method public constructor <init>(Lorg/jcodec/codecs/h264/H264Decoder;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    return-void
.end method

.method static synthetic access$000(Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;)Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;
    .locals 0

    iget-object p0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->activeSps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    return-object p0
.end method

.method static synthetic access$100(Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;)Lorg/jcodec/codecs/h264/H264Decoder;
    .locals 0

    iget-object p0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    return-object p0
.end method

.method static synthetic access$400(Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;)Lorg/jcodec/codecs/h264/decode/DeblockerInput;
    .locals 0

    iget-object p0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    return-object p0
.end method

.method private convert(II)V
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstSliceHeader:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->frameNum:I

    sub-int/2addr v0, p1

    iget-object p1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstSliceHeader:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object p1, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget p1, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->log2MaxFrameNumMinus4:I

    add-int/lit8 p1, p1, 0x4

    const/4 v1, 0x1

    shl-int p1, v1, p1

    invoke-static {v0, p1}, Lorg/jcodec/common/tools/MathUtil;->wrap(II)I

    move-result p1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;

    move-result-object v0

    invoke-virtual {v0, p2}, Lorg/jcodec/common/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->releaseRef(Lorg/jcodec/codecs/h264/io/model/Frame;)V

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v1}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v1

    aget-object v1, v1, p1

    invoke-virtual {v0, p2, v1}, Lorg/jcodec/common/IntObjectMap;->put(ILjava/lang/Object;)V

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v1, v0, p1

    iget-object p1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Decoder;->access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/jcodec/common/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/jcodec/codecs/h264/io/model/Frame;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lorg/jcodec/codecs/h264/io/model/Frame;->setShortTerm(Z)V

    return-void
.end method

.method private init(Lorg/jcodec/codecs/h264/decode/SliceReader;[[B)Lorg/jcodec/codecs/h264/io/model/Frame;
    .locals 9

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->getNALUnit()Lorg/jcodec/codecs/h264/io/model/NALUnit;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstNu:Lorg/jcodec/codecs/h264/io/model/NALUnit;

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->getSliceHeader()Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstSliceHeader:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object p1, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iput-object p1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->activeSps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object p1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstSliceHeader:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object p1, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstSliceHeader:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    invoke-direct {p0, p1, v0}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->validateSupportedFeatures(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;)V

    iget-object p1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->activeSps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget p1, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iget-object v1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v1}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstSliceHeader:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v2, v2, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->log2MaxFrameNumMinus4:I

    add-int/lit8 v2, v2, 0x4

    shl-int/2addr v0, v2

    new-array v0, v0, [Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-static {v1, v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$202(Lorg/jcodec/codecs/h264/H264Decoder;[Lorg/jcodec/codecs/h264/io/model/Frame;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    new-instance v1, Lorg/jcodec/common/IntObjectMap;

    invoke-direct {v1}, Lorg/jcodec/common/IntObjectMap;-><init>()V

    invoke-static {v0, v1}, Lorg/jcodec/codecs/h264/H264Decoder;->access$302(Lorg/jcodec/codecs/h264/H264Decoder;Lorg/jcodec/common/IntObjectMap;)Lorg/jcodec/common/IntObjectMap;

    :cond_0
    new-instance v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->activeSps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    invoke-direct {v0, v1}, Lorg/jcodec/codecs/h264/decode/DeblockerInput;-><init>(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;)V

    iput-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->activeSps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstSliceHeader:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget v4, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->frameNum:I

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstSliceHeader:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v5, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v6, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->mvs:Lorg/jcodec/codecs/h264/H264Utils$MvList2D;

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v7, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->refsUsed:[[[Lorg/jcodec/codecs/h264/io/model/Frame;

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$900(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/codecs/h264/POCManager;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstSliceHeader:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v3, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstNu:Lorg/jcodec/codecs/h264/io/model/NALUnit;

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/codecs/h264/POCManager;->calcPOC(Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/io/model/NALUnit;)I

    move-result v8

    move-object v3, p2

    invoke-static/range {v2 .. v8}, Lorg/jcodec/codecs/h264/H264Decoder;->createFrame(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;[[BILorg/jcodec/codecs/h264/io/model/SliceType;Lorg/jcodec/codecs/h264/H264Utils$MvList2D;[[[Lorg/jcodec/codecs/h264/io/model/Frame;I)Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object p2

    new-instance v0, Lorg/jcodec/codecs/h264/decode/deblock/DeblockingFilter;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->activeSps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v1, v1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->bitDepthChromaMinus8:I

    add-int/lit8 v1, v1, 0x8

    iget-object v2, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    invoke-direct {v0, p1, v1, v2}, Lorg/jcodec/codecs/h264/decode/deblock/DeblockingFilter;-><init>(IILorg/jcodec/codecs/h264/decode/DeblockerInput;)V

    iput-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->filter:Lorg/jcodec/codecs/h264/decode/deblock/DeblockingFilter;

    return-object p2
.end method

.method private releaseRef(Lorg/jcodec/codecs/h264/io/model/Frame;)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$1000(Lorg/jcodec/codecs/h264/H264Decoder;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private saveLong(Lorg/jcodec/codecs/h264/io/model/Frame;I)V
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;

    move-result-object v0

    invoke-virtual {v0, p2}, Lorg/jcodec/common/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/codecs/h264/io/model/Frame;

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->releaseRef(Lorg/jcodec/codecs/h264/io/model/Frame;)V

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/jcodec/codecs/h264/io/model/Frame;->setShortTerm(Z)V

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;

    move-result-object v0

    invoke-virtual {v0, p2, p1}, Lorg/jcodec/common/IntObjectMap;->put(ILjava/lang/Object;)V

    return-void
.end method

.method private saveRef(Lorg/jcodec/codecs/h264/io/model/Frame;)Lorg/jcodec/codecs/h264/io/model/Frame;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$1000(Lorg/jcodec/codecs/h264/H264Decoder;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$1000(Lorg/jcodec/codecs/h264/H264Decoder;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/codecs/h264/io/model/Frame;

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lorg/jcodec/codecs/h264/io/model/Frame;->createFrame(Lorg/jcodec/codecs/h264/io/model/Frame;)Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v0

    :goto_0
    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/h264/io/model/Frame;->copyFromFrame(Lorg/jcodec/codecs/h264/io/model/Frame;)V

    return-object v0
.end method

.method private saveShort(Lorg/jcodec/codecs/h264/io/model/Frame;)V
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstSliceHeader:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget v1, v1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->frameNum:I

    aput-object p1, v0, v1

    return-void
.end method

.method private truncateLongTerm(I)V
    .locals 4

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/IntObjectMap;->keys()[I

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    aget v2, v0, v1

    if-le v2, p1, :cond_0

    iget-object v2, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v2}, Lorg/jcodec/codecs/h264/H264Decoder;->access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;

    move-result-object v2

    aget v3, v0, v1

    invoke-virtual {v2, v3}, Lorg/jcodec/common/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-direct {p0, v2}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->releaseRef(Lorg/jcodec/codecs/h264/io/model/Frame;)V

    iget-object v2, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v2}, Lorg/jcodec/codecs/h264/H264Decoder;->access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;

    move-result-object v2

    aget v3, v0, v1

    invoke-virtual {v2, v3}, Lorg/jcodec/common/IntObjectMap;->remove(I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private unrefLongTerm(I)V
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/jcodec/common/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->releaseRef(Lorg/jcodec/codecs/h264/io/model/Frame;)V

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/jcodec/common/IntObjectMap;->remove(I)V

    return-void
.end method

.method private unrefShortTerm(I)V
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstSliceHeader:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->frameNum:I

    sub-int/2addr v0, p1

    iget-object p1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstSliceHeader:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object p1, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget p1, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->log2MaxFrameNumMinus4:I

    add-int/lit8 p1, p1, 0x4

    const/4 v1, 0x1

    shl-int p1, v1, p1

    invoke-static {v0, p1}, Lorg/jcodec/common/tools/MathUtil;->wrap(II)I

    move-result p1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v0

    aget-object v0, v0, p1

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->releaseRef(Lorg/jcodec/codecs/h264/io/model/Frame;)V

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v1, v0, p1

    return-void
.end method

.method private unwrap(III)I
    .locals 0

    if-le p2, p1, :cond_0

    sub-int/2addr p2, p3

    :cond_0
    return p2
.end method

.method private updateReferences(Lorg/jcodec/codecs/h264/io/model/Frame;)V
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstNu:Lorg/jcodec/codecs/h264/io/model/NALUnit;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/NALUnit;->nal_ref_idc:I

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstNu:Lorg/jcodec/codecs/h264/io/model/NALUnit;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstSliceHeader:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicMarkingIDR:Lorg/jcodec/codecs/h264/io/model/RefPicMarkingIDR;

    invoke-virtual {p0, v0, p1}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->performIDRMarking(Lorg/jcodec/codecs/h264/io/model/RefPicMarkingIDR;Lorg/jcodec/codecs/h264/io/model/Frame;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstSliceHeader:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicMarkingNonIDR:Lorg/jcodec/codecs/h264/io/model/RefPicMarking;

    invoke-virtual {p0, v0, p1}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->performMarking(Lorg/jcodec/codecs/h264/io/model/RefPicMarking;Lorg/jcodec/codecs/h264/io/model/Frame;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private validateSupportedFeatures(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;)V
    .locals 3

    iget-boolean v0, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->mbAdaptiveFrameFieldFlag:Z

    if-nez v0, :cond_7

    iget v0, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->bitDepthLumaMinus8:I

    if-nez v0, :cond_6

    iget v0, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->bitDepthChromaMinus8:I

    if-nez v0, :cond_6

    iget-object v0, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->chromaFormatIdc:Lorg/jcodec/common/model/ColorSpace;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420J:Lorg/jcodec/common/model/ColorSpace;

    const-string v2, "Unsupported h264 feature: "

    if-ne v0, v1, :cond_5

    iget-boolean v0, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->frameMbsOnlyFlag:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->fieldPicFlag:Z

    if-nez v0, :cond_4

    iget-boolean p2, p2, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->constrainedIntraPredFlag:Z

    if-nez p2, :cond_3

    iget-boolean p2, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->qpprimeYZeroTransformBypassFlag:Z

    if-nez p2, :cond_2

    iget p2, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->profileIdc:I

    const/16 v0, 0x42

    if-eq p2, v0, :cond_1

    iget p2, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->profileIdc:I

    const/16 v0, 0x4d

    if-eq p2, v0, :cond_1

    iget p2, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->profileIdc:I

    const/16 v0, 0x64

    if-ne p2, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p2, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->profileIdc:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " profile."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1
    :goto_0
    return-void

    :cond_2
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Unsupported h264 feature: qprime zero transform bypass."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Unsupported h264 feature: constrained intra prediction."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Unsupported h264 feature: interlace."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    new-instance p2, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->chromaFormatIdc:Lorg/jcodec/common/model/ColorSpace;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " color."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_6
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Unsupported h264 feature: High bit depth."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Unsupported h264 feature: MBAFF."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private waitForSure(Ljava/util/concurrent/Future;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Future<",
            "*>;)V"
        }
    .end annotation

    :try_start_0
    invoke-interface {p1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public clearAll()V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v2}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v2}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v2

    aget-object v2, v2, v1

    invoke-direct {p0, v2}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->releaseRef(Lorg/jcodec/codecs/h264/io/model/Frame;)V

    iget-object v2, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v2}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v1}, Lorg/jcodec/codecs/h264/H264Decoder;->access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/common/IntObjectMap;->keys()[I

    move-result-object v1

    :goto_1
    array-length v2, v1

    if-ge v0, v2, :cond_1

    iget-object v2, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v2}, Lorg/jcodec/codecs/h264/H264Decoder;->access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;

    move-result-object v2

    aget v3, v1, v0

    invoke-virtual {v2, v3}, Lorg/jcodec/common/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-direct {p0, v2}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->releaseRef(Lorg/jcodec/codecs/h264/io/model/Frame;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/IntObjectMap;->clear()V

    return-void
.end method

.method public decodeFrame(Ljava/util/List;[[B)Lorg/jcodec/codecs/h264/io/model/Frame;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;[[B)",
            "Lorg/jcodec/codecs/h264/io/model/Frame;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$500(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/codecs/h264/decode/FrameReader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/h264/decode/FrameReader;->readFrame(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/codecs/h264/decode/SliceReader;

    invoke-direct {p0, v1, p2}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->init(Lorg/jcodec/codecs/h264/decode/SliceReader;[[B)Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object p2

    iget-object v1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v1}, Lorg/jcodec/codecs/h264/H264Decoder;->access$600(Lorg/jcodec/codecs/h264/H264Decoder;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_2

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/codecs/h264/decode/SliceReader;

    iget-object v3, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v3}, Lorg/jcodec/codecs/h264/H264Decoder;->access$800(Lorg/jcodec/codecs/h264/H264Decoder;)Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    new-instance v4, Lorg/jcodec/codecs/h264/H264Decoder$SliceDecoderRunnable;

    invoke-direct {v4, p0, v2, p2, v0}, Lorg/jcodec/codecs/h264/H264Decoder$SliceDecoderRunnable;-><init>(Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;Lorg/jcodec/codecs/h264/decode/SliceReader;Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Decoder$1;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Future;

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->waitForSure(Ljava/util/concurrent/Future;)V

    goto :goto_1

    :cond_2
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/codecs/h264/decode/SliceReader;

    new-instance v1, Lorg/jcodec/codecs/h264/decode/SliceDecoder;

    iget-object v3, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->activeSps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v2}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v4

    iget-object v2, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v2}, Lorg/jcodec/codecs/h264/H264Decoder;->access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;

    move-result-object v5

    iget-object v6, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    move-object v2, v1

    move-object v7, p2

    invoke-direct/range {v2 .. v7}, Lorg/jcodec/codecs/h264/decode/SliceDecoder;-><init>(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/common/IntObjectMap;Lorg/jcodec/codecs/h264/decode/DeblockerInput;Lorg/jcodec/codecs/h264/io/model/Frame;)V

    invoke-virtual {v1, v0}, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decodeFromReader(Lorg/jcodec/codecs/h264/decode/SliceReader;)V

    goto :goto_2

    :cond_3
    iget-object p1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->filter:Lorg/jcodec/codecs/h264/decode/deblock/DeblockingFilter;

    invoke-virtual {p1, p2}, Lorg/jcodec/codecs/h264/decode/deblock/DeblockingFilter;->deblockFrame(Lorg/jcodec/common/model/Picture;)V

    invoke-direct {p0, p2}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->updateReferences(Lorg/jcodec/codecs/h264/io/model/Frame;)V

    return-object p2

    :cond_4
    :goto_3
    return-object v0
.end method

.method public performIDRMarking(Lorg/jcodec/codecs/h264/io/model/RefPicMarkingIDR;Lorg/jcodec/codecs/h264/io/model/Frame;)V
    .locals 1

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->clearAll()V

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Decoder;->access$1000(Lorg/jcodec/codecs/h264/H264Decoder;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    invoke-direct {p0, p2}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->saveRef(Lorg/jcodec/codecs/h264/io/model/Frame;)Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object p2

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/io/model/RefPicMarkingIDR;->isUseForlongTerm()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Decoder;->access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Lorg/jcodec/common/IntObjectMap;->put(ILjava/lang/Object;)V

    invoke-virtual {p2, v0}, Lorg/jcodec/codecs/h264/io/model/Frame;->setShortTerm(Z)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object p1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstSliceHeader:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->frameNum:I

    aput-object p2, p1, v0

    :goto_0
    return-void
.end method

.method public performMarking(Lorg/jcodec/codecs/h264/io/model/RefPicMarking;Lorg/jcodec/codecs/h264/io/model/Frame;)V
    .locals 8

    invoke-direct {p0, p2}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->saveRef(Lorg/jcodec/codecs/h264/io/model/Frame;)Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object p2

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking;->getInstructions()[Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;

    move-result-object v3

    const/4 v4, 0x0

    :goto_0
    array-length v5, v3

    if-ge v4, v5, :cond_0

    aget-object v5, v3, v4

    sget-object v6, Lorg/jcodec/codecs/h264/H264Decoder$2;->$SwitchMap$org$jcodec$codecs$h264$io$model$RefPicMarking$InstrType:[I

    invoke-virtual {v5}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;->getType()Lorg/jcodec/codecs/h264/io/model/RefPicMarking$InstrType;

    move-result-object v7

    invoke-virtual {v7}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$InstrType;->ordinal()I

    move-result v7

    aget v6, v6, v7

    packed-switch v6, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-virtual {v5}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;->getArg1()I

    move-result v5

    invoke-direct {p0, p2, v5}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->saveLong(Lorg/jcodec/codecs/h264/io/model/Frame;I)V

    move-object p2, v0

    goto :goto_1

    :pswitch_1
    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->clearAll()V

    goto :goto_1

    :pswitch_2
    invoke-virtual {v5}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;->getArg1()I

    move-result v5

    sub-int/2addr v5, v2

    invoke-direct {p0, v5}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->truncateLongTerm(I)V

    goto :goto_1

    :pswitch_3
    invoke-virtual {v5}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;->getArg1()I

    move-result v6

    invoke-virtual {v5}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;->getArg2()I

    move-result v5

    invoke-direct {p0, v6, v5}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->convert(II)V

    goto :goto_1

    :pswitch_4
    invoke-virtual {v5}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;->getArg1()I

    move-result v5

    invoke-direct {p0, v5}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->unrefLongTerm(I)V

    goto :goto_1

    :pswitch_5
    invoke-virtual {v5}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;->getArg1()I

    move-result v5

    invoke-direct {p0, v5}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->unrefShortTerm(I)V

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    invoke-direct {p0, p2}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->saveShort(Lorg/jcodec/codecs/h264/io/model/Frame;)V

    :cond_1
    iget-object p2, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->activeSps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget p2, p2, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->log2MaxFrameNumMinus4:I

    add-int/lit8 p2, p2, 0x4

    shl-int p2, v2, p2

    if-nez p1, :cond_5

    iget-object p1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->activeSps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget p1, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->numRefFrames:I

    iget-object v3, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v3}, Lorg/jcodec/codecs/h264/H264Decoder;->access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jcodec/common/IntObjectMap;->size()I

    move-result v3

    sub-int/2addr p1, v3

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const v2, 0x7fffffff

    const/4 v2, 0x0

    const/4 v3, 0x0

    const v4, 0x7fffffff

    :goto_2
    iget-object v5, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v5}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v5

    array-length v5, v5

    if-ge v1, v5, :cond_4

    iget-object v5, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v5}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v5

    aget-object v5, v5, v1

    if-eqz v5, :cond_3

    iget-object v5, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->firstSliceHeader:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget v5, v5, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->frameNum:I

    iget-object v6, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v6}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v6

    aget-object v6, v6, v1

    invoke-virtual {v6}, Lorg/jcodec/codecs/h264/io/model/Frame;->getFrameNo()I

    move-result v6

    invoke-direct {p0, v5, v6, p2}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->unwrap(III)I

    move-result v5

    if-ge v5, v4, :cond_2

    iget-object v3, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {v3}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v3

    aget-object v3, v3, v1

    invoke-virtual {v3}, Lorg/jcodec/codecs/h264/io/model/Frame;->getFrameNo()I

    move-result v3

    move v4, v5

    :cond_2
    add-int/lit8 v2, v2, 0x1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    if-le v2, p1, :cond_5

    iget-object p1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object p1

    aget-object p1, p1, v3

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->releaseRef(Lorg/jcodec/codecs/h264/io/model/Frame;)V

    iget-object p1, p0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->dec:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Decoder;->access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object p1

    aput-object v0, p1, v3

    :cond_5
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
