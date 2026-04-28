.class public Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;
.super Ljava/lang/Object;
.source "MBEncoderP16x16.java"

# interfaces
.implements Lorg/jcodec/common/SaveRestore;


# instance fields
.field private cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

.field private interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

.field private me:Lorg/jcodec/codecs/h264/encode/MotionEstimator;

.field private mvLeftX:I

.field private mvLeftXSave:I

.field private mvLeftY:I

.field private mvLeftYSave:I

.field private mvTopLeftX:I

.field private mvTopLeftXSave:I

.field private mvTopLeftY:I

.field private mvTopLeftYSave:I

.field private mvTopX:[I

.field private mvTopXSave:[I

.field private mvTopY:[I

.field private mvTopYSave:[I

.field private ref:Lorg/jcodec/common/model/Picture;

.field private sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;


# direct methods
.method public constructor <init>(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;Lorg/jcodec/common/model/Picture;[Lorg/jcodec/codecs/h264/io/CAVLC;Lorg/jcodec/codecs/h264/encode/MotionEstimator;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iput-object p3, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    iput-object p2, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->ref:Lorg/jcodec/common/model/Picture;

    iput-object p4, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->me:Lorg/jcodec/codecs/h264/encode/MotionEstimator;

    iget p2, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    add-int/lit8 p2, p2, 0x1

    new-array p2, p2, [I

    iput-object p2, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopX:[I

    iget p2, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    add-int/lit8 p2, p2, 0x1

    new-array p2, p2, [I

    iput-object p2, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopY:[I

    iget p2, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    add-int/lit8 p2, p2, 0x1

    new-array p2, p2, [I

    iput-object p2, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopXSave:[I

    iget p1, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    add-int/lit8 p1, p1, 0x1

    new-array p1, p1, [I

    iput-object p1, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopYSave:[I

    new-instance p1, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    invoke-direct {p1}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    return-void
.end method

.method private chroma(Lorg/jcodec/common/model/Picture;[I[IIILorg/jcodec/common/io/BitWriter;I)V
    .locals 16

    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    new-array v2, v0, [I

    fill-array-data v2, :array_1

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, [[I

    const/4 v14, 0x0

    const/4 v2, 0x0

    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_1

    const/4 v3, 0x0

    :goto_1
    sget-object v4, Lorg/jcodec/codecs/h264/H264Const;->PIX_MAP_SPLIT_2x2:[[I

    aget-object v4, v4, v2

    array-length v4, v4

    if-ge v3, v4, :cond_0

    aget-object v4, v1, v2

    sget-object v5, Lorg/jcodec/codecs/h264/H264Const;->PIX_MAP_SPLIT_2x2:[[I

    aget-object v5, v5, v2

    aget v5, v5, v3

    aget v5, p2, v5

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_2
    array-length v3, v13

    if-ge v2, v3, :cond_3

    const/4 v3, 0x0

    :goto_3
    sget-object v4, Lorg/jcodec/codecs/h264/H264Const;->PIX_MAP_SPLIT_2x2:[[I

    aget-object v4, v4, v2

    array-length v4, v4

    if-ge v3, v4, :cond_2

    aget-object v4, v13, v2

    sget-object v5, Lorg/jcodec/codecs/h264/H264Const;->PIX_MAP_SPLIT_2x2:[[I

    aget-object v5, v5, v2

    aget v5, v5, v3

    aget v5, p3, v5

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    move-object/from16 v15, p0

    iget-object v2, v15, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    const/4 v3, 0x1

    aget-object v9, v2, v3

    aget-object v10, v2, v0

    sget-object v11, Lorg/jcodec/codecs/h264/io/model/MBType;->P_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v12, Lorg/jcodec/codecs/h264/io/model/MBType;->P_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    move-object/from16 v2, p1

    move/from16 v3, p4

    move/from16 v4, p5

    move-object/from16 v5, p6

    move/from16 v6, p7

    move-object v7, v1

    move-object v8, v13

    invoke-static/range {v2 .. v12}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->chromaResidual(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitWriter;I[[I[[ILorg/jcodec/codecs/h264/io/CAVLC;Lorg/jcodec/codecs/h264/io/CAVLC;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)V

    const/4 v0, 0x0

    :goto_4
    array-length v2, v1

    if-ge v0, v2, :cond_5

    const/4 v2, 0x0

    :goto_5
    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->PIX_MAP_SPLIT_2x2:[[I

    aget-object v3, v3, v0

    array-length v3, v3

    if-ge v2, v3, :cond_4

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->PIX_MAP_SPLIT_2x2:[[I

    aget-object v3, v3, v0

    aget v3, v3, v2

    aget-object v4, v1, v0

    aget v4, v4, v2

    aput v4, p2, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_5
    const/4 v0, 0x0

    :goto_6
    array-length v1, v13

    if-ge v0, v1, :cond_7

    const/4 v1, 0x0

    :goto_7
    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->PIX_MAP_SPLIT_2x2:[[I

    aget-object v2, v2, v0

    array-length v2, v2

    if-ge v1, v2, :cond_6

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->PIX_MAP_SPLIT_2x2:[[I

    aget-object v2, v2, v0

    aget v2, v2, v1

    aget-object v3, v13, v0

    aget v3, v3, v1

    aput v3, p3, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_7
    return-void

    :array_0
    .array-data 4
        0x4
        0x10
    .end array-data

    :array_1
    .array-data 4
        0x4
        0x10
    .end array-data
.end method

.method private decideRef()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private getCodedBlockPattern()I
    .locals 1

    const/16 v0, 0x2f

    return v0
.end method

.method private luma(Lorg/jcodec/common/model/Picture;[IIILorg/jcodec/common/io/BitWriter;I[I)V
    .locals 11

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    const/4 v10, 0x0

    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    const/4 v2, 0x0

    :goto_1
    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->PIX_MAP_SPLIT_4x4:[[I

    aget-object v3, v3, v1

    array-length v3, v3

    if-ge v2, v3, :cond_0

    aget-object v3, v0, v1

    sget-object v4, Lorg/jcodec/codecs/h264/H264Const;->PIX_MAP_SPLIT_4x4:[[I

    aget-object v4, v4, v1

    aget v4, v4, v2

    aget v4, p2, v4

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    aget-object v2, v0, v1

    invoke-static {v2}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->fdct4x4([I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    shl-int/lit8 v6, p3, 0x2

    shl-int/lit8 v7, p4, 0x2

    move-object v1, p0

    move v3, p3

    move v4, p4

    move-object/from16 v5, p5

    move-object v8, v0

    move/from16 v9, p6

    invoke-direct/range {v1 .. v9}, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->writeAC(IIILorg/jcodec/common/io/BitWriter;II[[II)V

    const/4 v1, 0x0

    :goto_2
    array-length v2, v0

    if-ge v1, v2, :cond_3

    aget-object v2, v0, v1

    const/4 v3, 0x0

    move/from16 v4, p6

    invoke-static {v2, v4, v3}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->dequantizeAC([II[I)V

    aget-object v2, v0, v1

    invoke-static {v2}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->idct4x4([I)V

    const/4 v2, 0x0

    :goto_3
    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->PIX_MAP_SPLIT_4x4:[[I

    aget-object v3, v3, v1

    array-length v3, v3

    if-ge v2, v3, :cond_2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->PIX_MAP_SPLIT_4x4:[[I

    aget-object v3, v3, v1

    aget v3, v3, v2

    aget-object v5, v0, v1

    aget v5, v5, v2

    aput v5, p2, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    return-void

    :array_0
    .array-data 4
        0x10
        0x10
    .end array-data
.end method

.method private mvEstimate(Lorg/jcodec/common/model/Picture;IIII)[I
    .locals 9

    const/16 v0, 0x100

    new-array v0, v0, [B

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v2

    invoke-virtual {p1, v1}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v3

    invoke-virtual {p1, v1}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result p1

    shl-int/lit8 v4, p2, 0x4

    shl-int/lit8 v5, p3, 0x4

    const/16 v7, 0x10

    const/16 v8, 0x10

    move-object v1, v2

    move v2, v3

    move v3, p1

    move-object v6, v0

    invoke-static/range {v1 .. v8}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->take([BIIII[BII)V

    iget-object v1, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->me:Lorg/jcodec/codecs/h264/encode/MotionEstimator;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->ref:Lorg/jcodec/common/model/Picture;

    move-object v3, v0

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-virtual/range {v1 .. v7}, Lorg/jcodec/codecs/h264/encode/MotionEstimator;->estimate(Lorg/jcodec/common/model/Picture;[BIIII)[I

    move-result-object p1

    return-object p1
.end method

.method private writeAC(IIILorg/jcodec/common/io/BitWriter;II[[II)V
    .locals 17

    move-object/from16 v0, p7

    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->BLK_INV_MAP:[I

    aget v2, v2, v1

    aget-object v3, v0, v2

    move/from16 v4, p8

    invoke-static {v3, v4}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->quantizeAC([II)V

    move-object/from16 v3, p0

    iget-object v5, v3, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    aget-object v6, v5, p1

    sget-object v5, Lorg/jcodec/codecs/h264/H264Const;->MB_BLK_OFF_LEFT:[I

    aget v5, v5, v1

    add-int v8, p5, v5

    sget-object v5, Lorg/jcodec/codecs/h264/H264Const;->MB_BLK_OFF_TOP:[I

    aget v5, v5, v1

    add-int v9, p6, v5

    sget-object v10, Lorg/jcodec/codecs/h264/io/model/MBType;->P_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v11, Lorg/jcodec/codecs/h264/io/model/MBType;->P_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v12, v0, v2

    sget-object v13, Lorg/jcodec/codecs/h264/H264Const;->totalZeros16:[Lorg/jcodec/common/io/VLC;

    const/4 v14, 0x0

    const/16 v15, 0x10

    sget-object v16, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->zigzag4x4:[I

    move-object/from16 v7, p4

    invoke-virtual/range {v6 .. v16}, Lorg/jcodec/codecs/h264/io/CAVLC;->writeACBlock(Lorg/jcodec/common/io/BitWriter;IILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;[I[Lorg/jcodec/common/io/VLC;II[I)I

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    move-object/from16 v3, p0

    return-void
.end method


# virtual methods
.method public encodeMacroblock(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitWriter;Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;II)V
    .locals 47

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move/from16 v11, p2

    move-object/from16 v12, p4

    move-object/from16 v13, p5

    iget-object v0, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->numRefFrames:I

    const/4 v14, 0x1

    if-le v0, v14, :cond_0

    invoke-direct/range {p0 .. p0}, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->decideRef()I

    move-result v0

    iget-object v1, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v1, v1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->numRefFrames:I

    sub-int/2addr v1, v14

    invoke-static {v12, v0, v1}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeTE(Lorg/jcodec/common/io/BitWriter;II)V

    :cond_0
    const/4 v15, 0x0

    if-lez p3, :cond_1

    iget-object v0, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    if-ge v11, v0, :cond_1

    const/16 v16, 0x1

    goto :goto_0

    :cond_1
    const/16 v16, 0x0

    :goto_0
    if-lez v11, :cond_2

    if-lez p3, :cond_2

    const/16 v17, 0x1

    goto :goto_1

    :cond_2
    const/16 v17, 0x0

    :goto_1
    iget v1, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvLeftX:I

    iget-object v0, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopX:[I

    aget v2, v0, v11

    if-eqz v16, :cond_3

    add-int/lit8 v3, v11, 0x1

    aget v0, v0, v3

    move v3, v0

    goto :goto_2

    :cond_3
    const/4 v3, 0x0

    :goto_2
    if-eqz v17, :cond_4

    iget v0, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopLeftX:I

    move v4, v0

    goto :goto_3

    :cond_4
    const/4 v4, 0x0

    :goto_3
    if-lez v11, :cond_5

    const/4 v5, 0x1

    goto :goto_4

    :cond_5
    const/4 v5, 0x0

    :goto_4
    if-lez p3, :cond_6

    const/4 v6, 0x1

    goto :goto_5

    :cond_6
    const/4 v6, 0x0

    :goto_5
    move-object/from16 v0, p0

    move/from16 v7, v16

    move/from16 v8, v17

    invoke-virtual/range {v0 .. v8}, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->median(IIIIZZZZ)I

    move-result v18

    iget v1, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvLeftY:I

    iget-object v0, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopY:[I

    aget v2, v0, v11

    if-eqz v16, :cond_7

    add-int/lit8 v3, v11, 0x1

    aget v0, v0, v3

    move v3, v0

    goto :goto_6

    :cond_7
    const/4 v3, 0x0

    :goto_6
    if-eqz v17, :cond_8

    iget v0, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopLeftY:I

    move v4, v0

    goto :goto_7

    :cond_8
    const/4 v4, 0x0

    :goto_7
    if-lez v11, :cond_9

    const/4 v5, 0x1

    goto :goto_8

    :cond_9
    const/4 v5, 0x0

    :goto_8
    if-lez p3, :cond_a

    const/4 v6, 0x1

    goto :goto_9

    :cond_a
    const/4 v6, 0x0

    :goto_9
    move-object/from16 v0, p0

    move/from16 v7, v16

    move/from16 v8, v17

    invoke-virtual/range {v0 .. v8}, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->median(IIIIZZZZ)I

    move-result v6

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, v18

    move v5, v6

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvEstimate(Lorg/jcodec/common/model/Picture;IIII)[I

    move-result-object v8

    iget-object v0, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopX:[I

    aget v1, v0, v11

    iput v1, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopLeftX:I

    iget-object v1, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopY:[I

    aget v2, v1, v11

    iput v2, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopLeftY:I

    aget v2, v8, v15

    aput v2, v0, v11

    aget v0, v8, v14

    aput v0, v1, v11

    aget v0, v8, v15

    iput v0, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvLeftX:I

    aget v1, v8, v14

    iput v1, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvLeftY:I

    sub-int v0, v0, v18

    invoke-static {v12, v0}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeSE(Lorg/jcodec/common/io/BitWriter;I)V

    aget v0, v8, v14

    sub-int/2addr v0, v6

    invoke-static {v12, v0}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeSE(Lorg/jcodec/common/io/BitWriter;I)V

    iget-object v0, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->chromaFormatIdc:Lorg/jcodec/common/model/ColorSpace;

    const/16 v1, 0x10

    invoke-static {v1, v1, v0}, Lorg/jcodec/common/model/Picture;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v7

    const/4 v0, 0x3

    new-array v6, v0, [[I

    const/16 v0, 0x100

    new-array v0, v0, [I

    aput-object v0, v6, v15

    const/16 v0, 0x40

    new-array v1, v0, [I

    aput-object v1, v6, v14

    new-array v0, v0, [I

    const/4 v5, 0x2

    aput-object v0, v6, v5

    iget-object v0, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    iget-object v1, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->ref:Lorg/jcodec/common/model/Picture;

    const/16 v19, 0x0

    shl-int/lit8 v2, v11, 0x6

    aget v3, v8, v15

    add-int v20, v2, v3

    shl-int/lit8 v3, p3, 0x6

    aget v4, v8, v14

    add-int v21, v3, v4

    const/16 v22, 0x10

    const/16 v23, 0x10

    move-object/from16 v16, v0

    move-object/from16 v17, v1

    move-object/from16 v18, v7

    invoke-virtual/range {v16 .. v23}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    iget-object v0, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    iget-object v1, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->ref:Lorg/jcodec/common/model/Picture;

    invoke-virtual {v1, v14}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v25

    iget-object v1, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->ref:Lorg/jcodec/common/model/Picture;

    invoke-virtual {v1, v14}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v26

    iget-object v1, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->ref:Lorg/jcodec/common/model/Picture;

    invoke-virtual {v1, v14}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v27

    invoke-virtual {v7, v14}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v28

    const/16 v29, 0x0

    invoke-virtual {v7, v14}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v30

    aget v1, v8, v15

    add-int v31, v2, v1

    aget v1, v8, v14

    add-int v32, v3, v1

    const/16 v33, 0x8

    const/16 v34, 0x8

    move-object/from16 v24, v0

    invoke-virtual/range {v24 .. v34}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockChroma([BII[BIIIIII)V

    iget-object v0, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    iget-object v1, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->ref:Lorg/jcodec/common/model/Picture;

    invoke-virtual {v1, v5}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v36

    iget-object v1, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->ref:Lorg/jcodec/common/model/Picture;

    invoke-virtual {v1, v5}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v37

    iget-object v1, v9, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->ref:Lorg/jcodec/common/model/Picture;

    invoke-virtual {v1, v5}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v38

    invoke-virtual {v7, v5}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v39

    const/16 v40, 0x0

    invoke-virtual {v7, v5}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v41

    aget v1, v8, v15

    add-int v42, v2, v1

    aget v1, v8, v14

    add-int v43, v3, v1

    const/16 v44, 0x8

    const/16 v45, 0x8

    move-object/from16 v35, v0

    invoke-virtual/range {v35 .. v45}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockChroma([BII[BIIIIII)V

    invoke-virtual {v10, v15}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v16

    invoke-virtual {v10, v15}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v17

    invoke-virtual {v10, v15}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v18

    shl-int/lit8 v19, v11, 0x4

    shl-int/lit8 v20, p3, 0x4

    aget-object v21, v6, v15

    invoke-virtual {v7, v15}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v22

    const/16 v24, 0x10

    invoke-static/range {v16 .. v24}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->takeSubtract([BIIII[I[BII)V

    invoke-virtual {v10, v14}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v25

    invoke-virtual {v10, v14}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v26

    invoke-virtual {v10, v14}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v27

    shl-int/lit8 v19, v11, 0x3

    shl-int/lit8 v20, p3, 0x3

    aget-object v30, v6, v14

    invoke-virtual {v7, v14}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v31

    const/16 v32, 0x8

    move/from16 v28, v19

    move/from16 v29, v20

    invoke-static/range {v25 .. v33}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->takeSubtract([BIIII[I[BII)V

    invoke-virtual {v10, v5}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v16

    invoke-virtual {v10, v5}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v17

    invoke-virtual {v10, v5}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v18

    aget-object v21, v6, v5

    invoke-virtual {v7, v5}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v22

    const/16 v23, 0x8

    const/16 v24, 0x8

    invoke-static/range {v16 .. v24}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->takeSubtract([BIIII[I[BII)V

    invoke-direct/range {p0 .. p0}, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->getCodedBlockPattern()I

    move-result v0

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->CODED_BLOCK_PATTERN_INTER_COLOR_INV:[I

    aget v0, v1, v0

    invoke-static {v12, v0}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUE(Lorg/jcodec/common/io/BitWriter;I)V

    move/from16 v0, p9

    invoke-static {v12, v0}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeSE(Lorg/jcodec/common/io/BitWriter;I)V

    aget-object v2, v6, v15

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getNc()[I

    move-result-object v16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p2

    move/from16 v4, p3

    const/4 v15, 0x2

    move-object/from16 v5, p4

    move-object/from16 v18, v6

    move/from16 v6, p8

    move-object/from16 v46, v7

    move-object/from16 v7, v16

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->luma(Lorg/jcodec/common/model/Picture;[IIILorg/jcodec/common/io/BitWriter;I[I)V

    aget-object v2, v18, v14

    aget-object v3, v18, v15

    move/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v6, p4

    move/from16 v7, p8

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->chroma(Lorg/jcodec/common/model/Picture;[I[IIILorg/jcodec/common/io/BitWriter;I)V

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getPixels()Lorg/jcodec/common/model/Picture;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v19

    aget-object v20, v18, v1

    move-object/from16 v0, v46

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v21

    const/16 v22, 0x4

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x10

    const/16 v26, 0x10

    invoke-static/range {v19 .. v26}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->putBlk([B[I[BIIIII)V

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getPixels()Lorg/jcodec/common/model/Picture;

    move-result-object v1

    invoke-virtual {v1, v14}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v19

    aget-object v20, v18, v14

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v21

    const/16 v22, 0x3

    const/16 v25, 0x8

    const/16 v26, 0x8

    invoke-static/range {v19 .. v26}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->putBlk([B[I[BIIIII)V

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getPixels()Lorg/jcodec/common/model/Picture;

    move-result-object v1

    invoke-virtual {v1, v15}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v19

    aget-object v20, v18, v15

    invoke-virtual {v0, v15}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v21

    invoke-static/range {v19 .. v26}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->putBlk([B[I[BIIIII)V

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getMx()[I

    move-result-object v0

    const/4 v1, 0x0

    aget v1, v8, v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getMy()[I

    move-result-object v0

    aget v1, v8, v14

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    sget-object v0, Lorg/jcodec/codecs/h264/io/model/MBType;->P_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    invoke-virtual {v13, v0}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->setType(Lorg/jcodec/codecs/h264/io/model/MBType;)V

    move/from16 v0, p8

    invoke-virtual {v13, v0}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->setQp(I)V

    new-instance v0, Lorg/jcodec/codecs/h264/encode/MBDeblocker;

    invoke-direct {v0}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;-><init>()V

    move-object/from16 v1, p6

    move-object/from16 v2, p7

    invoke-virtual {v0, v13, v1, v2}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->deblockMBP(Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;)V

    return-void
.end method

.method public median(IIIIZZZZ)I
    .locals 0

    if-nez p7, :cond_0

    move p3, p4

    move p7, p8

    :cond_0
    if-eqz p5, :cond_1

    if-nez p6, :cond_1

    if-nez p7, :cond_1

    move p2, p1

    move p3, p2

    move p6, p5

    move p7, p6

    :cond_1
    const/4 p4, 0x0

    if-eqz p5, :cond_2

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    if-eqz p6, :cond_3

    goto :goto_1

    :cond_3
    const/4 p2, 0x0

    :goto_1
    if-eqz p7, :cond_4

    goto :goto_2

    :cond_4
    const/4 p3, 0x0

    :goto_2
    add-int p4, p1, p2

    add-int/2addr p4, p3

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p5

    invoke-static {p5, p3}, Ljava/lang/Math;->min(II)I

    move-result p5

    sub-int/2addr p4, p5

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    sub-int/2addr p4, p1

    return p4
.end method

.method public restore()V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lorg/jcodec/codecs/h264/io/CAVLC;->restore()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopX:[I

    iget-object v1, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopXSave:[I

    iput-object v1, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopX:[I

    iput-object v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopXSave:[I

    iget-object v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopY:[I

    iget-object v1, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopYSave:[I

    iput-object v1, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopY:[I

    iput-object v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopYSave:[I

    iget v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvLeftXSave:I

    iput v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvLeftX:I

    iget v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvLeftYSave:I

    iput v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvLeftY:I

    iget v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopLeftXSave:I

    iput v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopLeftX:I

    iget v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopLeftYSave:I

    iput v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopLeftY:I

    return-void
.end method

.method public save()V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    array-length v3, v2

    if-ge v1, v3, :cond_0

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lorg/jcodec/codecs/h264/io/CAVLC;->save()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopX:[I

    iget-object v2, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopXSave:[I

    array-length v3, v1

    invoke-static {v1, v0, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopY:[I

    iget-object v2, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopYSave:[I

    array-length v3, v1

    invoke-static {v1, v0, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvLeftX:I

    iput v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvLeftXSave:I

    iget v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvLeftY:I

    iput v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvLeftYSave:I

    iget v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopLeftX:I

    iput v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopLeftXSave:I

    iget v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopLeftY:I

    iput v0, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->mvTopLeftYSave:I

    return-void
.end method
