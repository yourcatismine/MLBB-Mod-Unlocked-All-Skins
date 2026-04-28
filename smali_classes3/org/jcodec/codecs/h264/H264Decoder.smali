.class public Lorg/jcodec/codecs/h264/H264Decoder;
.super Lorg/jcodec/common/VideoDecoder;
.source "H264Decoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;,
        Lorg/jcodec/codecs/h264/H264Decoder$SliceDecoderRunnable;
    }
.end annotation


# instance fields
.field private lRefs:Lorg/jcodec/common/IntObjectMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jcodec/common/IntObjectMap<",
            "Lorg/jcodec/codecs/h264/io/model/Frame;",
            ">;"
        }
    .end annotation
.end field

.field private pictureBuffer:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/codecs/h264/io/model/Frame;",
            ">;"
        }
    .end annotation
.end field

.field private poc:Lorg/jcodec/codecs/h264/POCManager;

.field private reader:Lorg/jcodec/codecs/h264/decode/FrameReader;

.field private sRefs:[Lorg/jcodec/codecs/h264/io/model/Frame;

.field private threaded:Z

.field private tp:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lorg/jcodec/common/VideoDecoder;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder;->pictureBuffer:Ljava/util/List;

    new-instance v0, Lorg/jcodec/codecs/h264/POCManager;

    invoke-direct {v0}, Lorg/jcodec/codecs/h264/POCManager;-><init>()V

    iput-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder;->poc:Lorg/jcodec/codecs/h264/POCManager;

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lorg/jcodec/codecs/h264/H264Decoder;->threaded:Z

    if-eqz v1, :cond_1

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    new-instance v1, Lorg/jcodec/codecs/h264/H264Decoder$1;

    invoke-direct {v1, p0}, Lorg/jcodec/codecs/h264/H264Decoder$1;-><init>(Lorg/jcodec/codecs/h264/H264Decoder;)V

    invoke-static {v0, v1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder;->tp:Ljava/util/concurrent/ExecutorService;

    :cond_1
    new-instance v0, Lorg/jcodec/codecs/h264/decode/FrameReader;

    invoke-direct {v0}, Lorg/jcodec/codecs/h264/decode/FrameReader;-><init>()V

    iput-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder;->reader:Lorg/jcodec/codecs/h264/decode/FrameReader;

    return-void
.end method

.method static synthetic access$1000(Lorg/jcodec/codecs/h264/H264Decoder;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lorg/jcodec/codecs/h264/H264Decoder;->pictureBuffer:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lorg/jcodec/codecs/h264/H264Decoder;)[Lorg/jcodec/codecs/h264/io/model/Frame;
    .locals 0

    iget-object p0, p0, Lorg/jcodec/codecs/h264/H264Decoder;->sRefs:[Lorg/jcodec/codecs/h264/io/model/Frame;

    return-object p0
.end method

.method static synthetic access$202(Lorg/jcodec/codecs/h264/H264Decoder;[Lorg/jcodec/codecs/h264/io/model/Frame;)[Lorg/jcodec/codecs/h264/io/model/Frame;
    .locals 0

    iput-object p1, p0, Lorg/jcodec/codecs/h264/H264Decoder;->sRefs:[Lorg/jcodec/codecs/h264/io/model/Frame;

    return-object p1
.end method

.method static synthetic access$300(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/common/IntObjectMap;
    .locals 0

    iget-object p0, p0, Lorg/jcodec/codecs/h264/H264Decoder;->lRefs:Lorg/jcodec/common/IntObjectMap;

    return-object p0
.end method

.method static synthetic access$302(Lorg/jcodec/codecs/h264/H264Decoder;Lorg/jcodec/common/IntObjectMap;)Lorg/jcodec/common/IntObjectMap;
    .locals 0

    iput-object p1, p0, Lorg/jcodec/codecs/h264/H264Decoder;->lRefs:Lorg/jcodec/common/IntObjectMap;

    return-object p1
.end method

.method static synthetic access$500(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/codecs/h264/decode/FrameReader;
    .locals 0

    iget-object p0, p0, Lorg/jcodec/codecs/h264/H264Decoder;->reader:Lorg/jcodec/codecs/h264/decode/FrameReader;

    return-object p0
.end method

.method static synthetic access$600(Lorg/jcodec/codecs/h264/H264Decoder;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/jcodec/codecs/h264/H264Decoder;->threaded:Z

    return p0
.end method

.method static synthetic access$800(Lorg/jcodec/codecs/h264/H264Decoder;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    iget-object p0, p0, Lorg/jcodec/codecs/h264/H264Decoder;->tp:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static synthetic access$900(Lorg/jcodec/codecs/h264/H264Decoder;)Lorg/jcodec/codecs/h264/POCManager;
    .locals 0

    iget-object p0, p0, Lorg/jcodec/codecs/h264/H264Decoder;->poc:Lorg/jcodec/codecs/h264/POCManager;

    return-object p0
.end method

.method public static createFrame(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;[[BILorg/jcodec/codecs/h264/io/model/SliceType;Lorg/jcodec/codecs/h264/H264Utils$MvList2D;[[[Lorg/jcodec/codecs/h264/io/model/Frame;I)Lorg/jcodec/codecs/h264/io/model/Frame;
    .locals 13

    move-object v0, p0

    iget v1, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    add-int/lit8 v1, v1, 0x1

    shl-int/lit8 v3, v1, 0x4

    invoke-static {p0}, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->getPicHeightInMbs(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;)I

    move-result v1

    shl-int/lit8 v4, v1, 0x4

    iget-boolean v1, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->frameCroppingFlag:Z

    if-eqz v1, :cond_0

    iget v1, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->frameCropLeftOffset:I

    shl-int/lit8 v1, v1, 0x1

    iget v2, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->frameCropTopOffset:I

    shl-int/lit8 v2, v2, 0x1

    iget v5, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->frameCropRightOffset:I

    shl-int/lit8 v5, v5, 0x1

    sub-int v5, v3, v5

    sub-int/2addr v5, v1

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->frameCropBottomOffset:I

    shl-int/lit8 v0, v0, 0x1

    sub-int v0, v4, v0

    sub-int/2addr v0, v2

    new-instance v6, Lorg/jcodec/common/model/Rect;

    invoke-direct {v6, v1, v2, v5, v0}, Lorg/jcodec/common/model/Rect;-><init>(IIII)V

    move-object v7, v6

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    move-object v7, v0

    :goto_0
    new-instance v0, Lorg/jcodec/codecs/h264/io/model/Frame;

    sget-object v6, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    move-object v2, v0

    move-object v5, p1

    move v8, p2

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    move/from16 v12, p6

    invoke-direct/range {v2 .. v12}, Lorg/jcodec/codecs/h264/io/model/Frame;-><init>(II[[BLorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/Rect;ILorg/jcodec/codecs/h264/io/model/SliceType;Lorg/jcodec/codecs/h264/H264Utils$MvList2D;[[[Lorg/jcodec/codecs/h264/io/model/Frame;I)V

    return-object v0
.end method

.method public static createH264DecoderFromCodecPrivate(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/H264Decoder;
    .locals 5

    new-instance v0, Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-direct {v0}, Lorg/jcodec/codecs/h264/H264Decoder;-><init>()V

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/codecs/h264/H264Utils;->splitFrame(Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lorg/jcodec/codecs/h264/io/model/NALUnit;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/NALUnit;

    move-result-object v2

    iget-object v3, v2, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    sget-object v4, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->SPS:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne v3, v4, :cond_1

    iget-object v2, v0, Lorg/jcodec/codecs/h264/H264Decoder;->reader:Lorg/jcodec/codecs/h264/decode/FrameReader;

    invoke-virtual {v2, v1}, Lorg/jcodec/codecs/h264/decode/FrameReader;->addSps(Ljava/nio/ByteBuffer;)V

    goto :goto_0

    :cond_1
    iget-object v2, v2, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->PPS:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne v2, v3, :cond_0

    iget-object v2, v0, Lorg/jcodec/codecs/h264/H264Decoder;->reader:Lorg/jcodec/codecs/h264/decode/FrameReader;

    invoke-virtual {v2, v1}, Lorg/jcodec/codecs/h264/decode/FrameReader;->addPps(Ljava/nio/ByteBuffer;)V

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static probe(Ljava/nio/ByteBuffer;)I
    .locals 7

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/codecs/h264/H264Utils;->splitFrame(Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/nio/ByteBuffer;

    invoke-static {v3}, Lorg/jcodec/codecs/h264/io/model/NALUnit;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/NALUnit;

    move-result-object v4

    iget-object v5, v4, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    sget-object v6, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-eq v5, v6, :cond_3

    iget-object v5, v4, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    sget-object v6, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->NON_IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne v5, v6, :cond_1

    goto :goto_1

    :cond_1
    iget-object v5, v4, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    sget-object v6, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->SPS:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne v5, v6, :cond_2

    invoke-static {v3}, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    move-result-object v1

    invoke-static {v1}, Lorg/jcodec/codecs/h264/H264Decoder;->validSps(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;)Z

    move-result v1

    goto :goto_0

    :cond_2
    iget-object v4, v4, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    sget-object v5, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->PPS:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne v4, v5, :cond_0

    invoke-static {v3}, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    move-result-object v2

    invoke-static {v2}, Lorg/jcodec/codecs/h264/H264Decoder;->validPps(Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;)Z

    move-result v2

    goto :goto_0

    :cond_3
    :goto_1
    invoke-static {v3}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object p0

    new-instance v3, Lorg/jcodec/codecs/h264/decode/SliceHeaderReader;

    invoke-direct {v3}, Lorg/jcodec/codecs/h264/decode/SliceHeaderReader;-><init>()V

    invoke-static {p0}, Lorg/jcodec/codecs/h264/decode/SliceHeaderReader;->readPart1(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/codecs/h264/H264Decoder;->validSh(Lorg/jcodec/codecs/h264/io/model/SliceHeader;)Z

    move-result p0

    goto :goto_2

    :cond_4
    const/4 p0, 0x0

    :goto_2
    if-eqz p0, :cond_5

    const/16 p0, 0x3c

    goto :goto_3

    :cond_5
    const/4 p0, 0x0

    :goto_3
    const/16 v3, 0x14

    if-eqz v1, :cond_6

    const/16 v1, 0x14

    goto :goto_4

    :cond_6
    const/4 v1, 0x0

    :goto_4
    add-int/2addr p0, v1

    if-eqz v2, :cond_7

    const/16 v0, 0x14

    :cond_7
    add-int/2addr p0, v0

    return p0
.end method

.method private static validPps(Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;)Z
    .locals 2

    iget v0, p0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->picInitQpMinus26:I

    const/16 v1, 0x1a

    if-gt v0, v1, :cond_0

    iget v0, p0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->seqParameterSetId:I

    const/4 v1, 0x2

    if-gt v0, v1, :cond_0

    iget p0, p0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->picParameterSetId:I

    if-gt p0, v1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static validSh(Lorg/jcodec/codecs/h264/io/model/SliceHeader;)Z
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->firstMbInSlice:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-eqz v0, :cond_0

    iget p0, p0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->picParameterSetId:I

    const/4 v0, 0x2

    if-ge p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static validSps(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;)Z
    .locals 2

    iget v0, p0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->bitDepthChromaMinus8:I

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    iget v0, p0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->bitDepthLumaMinus8:I

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->chromaFormatIdc:Lorg/jcodec/common/model/ColorSpace;

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->seqParameterSetId:I

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    iget p0, p0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picOrderCntType:I

    if-gt p0, v1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public addPps(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder;->reader:Lorg/jcodec/codecs/h264/decode/FrameReader;

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/h264/decode/FrameReader;->addPpsList(Ljava/util/List;)V

    return-void
.end method

.method public addSps(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Decoder;->reader:Lorg/jcodec/codecs/h264/decode/FrameReader;

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/h264/decode/FrameReader;->addSpsList(Ljava/util/List;)V

    return-void
.end method

.method public decodeFrame(Ljava/nio/ByteBuffer;[[B)Lorg/jcodec/codecs/h264/io/model/Frame;
    .locals 0

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils;->splitFrame(Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lorg/jcodec/codecs/h264/H264Decoder;->decodeFrameFromNals(Ljava/util/List;[[B)Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic decodeFrame(Ljava/nio/ByteBuffer;[[B)Lorg/jcodec/common/model/Picture;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lorg/jcodec/codecs/h264/H264Decoder;->decodeFrame(Ljava/nio/ByteBuffer;[[B)Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object p1

    return-object p1
.end method

.method public decodeFrameFromNals(Ljava/util/List;[[B)Lorg/jcodec/codecs/h264/io/model/Frame;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;[[B)",
            "Lorg/jcodec/codecs/h264/io/model/Frame;"
        }
    .end annotation

    new-instance v0, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;

    invoke-direct {v0, p0}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;-><init>(Lorg/jcodec/codecs/h264/H264Decoder;)V

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/codecs/h264/H264Decoder$FrameDecoder;->decodeFrame(Ljava/util/List;[[B)Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object p1

    return-object p1
.end method

.method public getCodecMeta(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoCodecMeta;
    .locals 1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Utils;->getRawSPS(Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils;->getRawPPS(Ljava/nio/ByteBuffer;)Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "Can not extract metadata from the packet not containing an SPS."

    invoke-static {p1}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const/4 p1, 0x0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    invoke-static {p1}, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils;->getPicSize(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;)Lorg/jcodec/common/model/Size;

    move-result-object p1

    sget-object v0, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {p1, v0}, Lorg/jcodec/common/VideoCodecMeta;->createSimpleVideoCodecMeta(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/VideoCodecMeta;

    move-result-object p1

    return-object p1
.end method
