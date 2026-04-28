.class public Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;
.super Lorg/jcodec/codecs/h264/decode/MBlockDecoderBase;
.source "MBlockDecoderIntra16x16.java"


# instance fields
.field private mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;


# direct methods
.method public constructor <init>(Lorg/jcodec/codecs/h264/decode/aso/Mapper;Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/decode/DeblockerInput;ILorg/jcodec/codecs/h264/decode/DecoderState;)V
    .locals 0

    invoke-direct {p0, p2, p3, p4, p5}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBase;-><init>(Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/decode/DeblockerInput;ILorg/jcodec/codecs/h264/decode/DecoderState;)V

    iput-object p1, p0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    return-void
.end method

.method private residualLumaI16x16(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V
    .locals 2

    iget-object p2, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->dc:[I

    invoke-static {p2}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->invDC4x4([I)V

    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->getScalingList(I)[I

    move-result-object p3

    iget-object p4, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->dc:[I

    iget-object p5, p0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget p5, p5, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    invoke-static {p4, p5, p3}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->dequantizeDC4x4([II[I)V

    iget-object p4, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->dc:[I

    invoke-static {p4}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->reorderDC4x4([I)V

    const/4 p4, 0x0

    :goto_0
    const/16 p5, 0x10

    if-ge p4, p5, :cond_1

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result p5

    shr-int/lit8 v0, p4, 0x2

    const/4 v1, 0x1

    shl-int v0, v1, v0

    and-int/2addr p5, v0

    if-eqz p5, :cond_0

    iget-object p5, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    invoke-static {p5, v0, p3}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->dequantizeAC([II[I)V

    :cond_0
    iget-object p5, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    iget-object v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->dc:[I

    aget v0, v0, p4

    aput v0, p5, p2

    iget-object p5, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    invoke-static {p5}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->idct4x4([I)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public decode(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;)V
    .locals 23

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result v11

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbY(I)I

    move-result v12

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getAddress(I)I

    move-result v13

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->leftAvailable(I)Z

    move-result v6

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topAvailable(I)Z

    move-result v7

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    iget v2, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->mbQPDelta:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x34

    rem-int/lit8 v1, v1, 0x34

    iput v1, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->mbQps:[[I

    const/4 v14, 0x0

    aget-object v0, v0, v14

    iget-object v1, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    aput v1, v0, v13

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v6

    move v3, v7

    move v4, v11

    move v5, v12

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->residualLumaI16x16(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V

    iget v0, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->luma16x16Mode:I

    iget-object v1, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    aget-object v15, v1, v14

    iget-object v1, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->leftRow:[[B

    aget-object v18, v1, v14

    iget-object v1, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->topLine:[[B

    aget-object v19, v1, v14

    iget-object v1, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->topLeft:[[B

    aget-object v20, v1, v14

    shl-int/lit8 v21, v11, 0x4

    invoke-virtual {v10, v14}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v22

    move v14, v0

    move/from16 v16, v6

    move/from16 v17, v7

    invoke-static/range {v14 .. v22}, Lorg/jcodec/codecs/h264/decode/Intra16x16PredictionBuilder;->predictWithMode(I[[IZZ[B[B[BI[B)V

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget v14, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v12

    move v4, v6

    move v5, v7

    move-object/from16 v6, p2

    move v7, v14

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->decodeChroma(Lorg/jcodec/codecs/h264/decode/MBlock;IIZZLorg/jcodec/common/model/Picture;I)V

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->mbTypes:[Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v1, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v1, v0, v13

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    invoke-static {v0, v10, v11}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->collectPredictors(Lorg/jcodec/codecs/h264/decode/DecoderState;Lorg/jcodec/common/model/Picture;I)V

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    invoke-static {v0, v11, v12}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->saveMvsIntra(Lorg/jcodec/codecs/h264/decode/DeblockerInput;II)V

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v2, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v1, v2}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result v1

    invoke-static {v0, v1}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->saveVectIntra(Lorg/jcodec/codecs/h264/decode/DecoderState;I)V

    return-void
.end method
