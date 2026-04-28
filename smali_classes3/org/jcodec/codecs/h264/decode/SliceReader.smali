.class public Lorg/jcodec/codecs/h264/decode/SliceReader;
.super Ljava/lang/Object;
.source "SliceReader.java"


# instance fields
.field private activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

.field private cabac:Lorg/jcodec/codecs/h264/io/CABAC;

.field private cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

.field chromaFormat:Lorg/jcodec/common/model/ColorSpace;

.field private endOfData:Z

.field i4x4PredLeft:[I

.field i4x4PredTop:[I

.field leftCBPChroma:I

.field leftCBPLuma:I

.field leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

.field private mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

.field private mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

.field private mbIdx:I

.field private mbSkipRun:I

.field private nalUnit:Lorg/jcodec/codecs/h264/io/model/NALUnit;

.field numRef:[I

.field predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

.field predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

.field private prevMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

.field private prevMbSkipped:Z

.field private reader:Lorg/jcodec/common/io/BitReader;

.field private sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

.field tf8x8Left:Z

.field tf8x8Top:[Z

.field topCBPChroma:[I

.field topCBPLuma:[I

.field topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

.field transform8x8:Z


# direct methods
.method public constructor <init>(Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;Lorg/jcodec/codecs/h264/io/CABAC;[Lorg/jcodec/codecs/h264/io/CAVLC;Lorg/jcodec/codecs/common/biari/MDecoder;Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/h264/decode/aso/Mapper;Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/io/model/NALUnit;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->prevMbSkipped:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->prevMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iput-object p1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iput-object p2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iput-object p4, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    iput-object p3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    iput-object p5, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    iput-object p6, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iput-object p7, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iput-object p8, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->nalUnit:Lorg/jcodec/codecs/h264/io/model/NALUnit;

    iget-object p1, p7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget p1, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    const/4 p2, 0x1

    add-int/2addr p1, p2

    new-array p3, p1, [Lorg/jcodec/codecs/h264/io/model/MBType;

    iput-object p3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    new-array p3, p1, [I

    iput-object p3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topCBPLuma:[I

    new-array p3, p1, [I

    iput-object p3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topCBPChroma:[I

    iget-object p3, p7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object p3, p3, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->chromaFormatIdc:Lorg/jcodec/common/model/ColorSpace;

    iput-object p3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->chromaFormat:Lorg/jcodec/common/model/ColorSpace;

    iget-object p3, p7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-object p3, p3, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->extended:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet$PPSExt;

    if-nez p3, :cond_0

    const/4 p3, 0x0

    goto :goto_0

    :cond_0
    iget-object p3, p7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-object p3, p3, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->extended:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet$PPSExt;

    iget-boolean p3, p3, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet$PPSExt;->transform8x8ModeFlag:Z

    :goto_0
    iput-boolean p3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->transform8x8:Z

    iget-boolean p3, p7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->numRefIdxActiveOverrideFlag:Z

    const/4 p4, 0x2

    if-eqz p3, :cond_1

    new-array p3, p4, [I

    iget-object p5, p7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->numRefIdxActiveMinus1:[I

    aget p5, p5, v0

    add-int/2addr p5, p2

    aput p5, p3, v0

    iget-object p5, p7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->numRefIdxActiveMinus1:[I

    aget p5, p5, p2

    add-int/2addr p5, p2

    aput p5, p3, p2

    iput-object p3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->numRef:[I

    goto :goto_1

    :cond_1
    new-array p3, p4, [I

    iget-object p5, p7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-object p5, p5, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->numRefIdxActiveMinus1:[I

    aget p5, p5, v0

    add-int/2addr p5, p2

    aput p5, p3, v0

    iget-object p5, p7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-object p5, p5, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->numRefIdxActiveMinus1:[I

    aget p5, p5, p2

    add-int/2addr p5, p2

    aput p5, p3, p2

    iput-object p3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->numRef:[I

    :goto_1
    new-array p2, p1, [Z

    iput-object p2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->tf8x8Top:[Z

    new-array p2, p4, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iput-object p2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    shl-int/lit8 p2, p1, 0x1

    new-array p2, p2, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iput-object p2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/4 p2, 0x4

    new-array p2, p2, [I

    iput-object p2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->i4x4PredLeft:[I

    shl-int/2addr p1, p4

    new-array p1, p1, [I

    iput-object p1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->i4x4PredTop:[I

    return-void
.end method

.method private _readChromaAC(ZZI[IILorg/jcodec/codecs/h264/io/model/MBType;Z[[I)V
    .locals 13

    move-object v10, p0

    const/4 v0, 0x0

    move-object/from16 v12, p4

    const/4 v11, 0x0

    :goto_0
    array-length v0, v12

    if-ge v11, v0, :cond_2

    aget-object v6, p8, v11

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->MB_BLK_OFF_LEFT:[I

    aget v7, v0, v11

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->MB_BLK_OFF_TOP:[I

    aget v8, v0, v11

    shl-int/lit8 v0, p3, 0x1

    add-int v9, v0, v7

    if-eqz p7, :cond_0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move/from16 v3, p3

    move/from16 v4, p5

    move-object/from16 v5, p6

    invoke-virtual/range {v0 .. v9}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readChromaAC(ZZIILorg/jcodec/codecs/h264/io/model/MBType;[IIII)V

    goto :goto_1

    :cond_0
    iget-object v0, v10, Lorg/jcodec/codecs/h264/decode/SliceReader;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v0, :cond_1

    move/from16 v0, p5

    invoke-virtual {p0, v0, v9, v8}, Lorg/jcodec/codecs/h264/decode/SliceReader;->setZeroCoeff(III)V

    goto :goto_2

    :cond_1
    :goto_1
    move/from16 v0, p5

    :goto_2
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private readIPCM(Lorg/jcodec/codecs/h264/decode/MBlock;)V
    .locals 6

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->align()I

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x100

    const/16 v3, 0x8

    if-ge v1, v2, :cond_0

    iget-object v2, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->ipcm:Lorg/jcodec/codecs/h264/decode/MBlock$IPCM;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/MBlock$IPCM;->samplesLuma:[I

    iget-object v4, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    invoke-virtual {v4, v3}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->chromaFormat:Lorg/jcodec/common/model/ColorSpace;

    iget-object v1, v1, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    const/16 v4, 0x10

    shr-int v1, v4, v1

    iget-object v5, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->chromaFormat:Lorg/jcodec/common/model/ColorSpace;

    iget-object v5, v5, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v2, v5, v2

    shr-int v2, v4, v2

    :goto_1
    mul-int/lit8 v4, v1, 0x2

    mul-int v4, v4, v2

    if-ge v0, v4, :cond_1

    iget-object v4, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->ipcm:Lorg/jcodec/codecs/h264/decode/MBlock$IPCM;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/MBlock$IPCM;->samplesChroma:[I

    iget-object v5, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    invoke-virtual {v5, v3}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    aput v5, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method private readLuma(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V
    .locals 16

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_0
    const/16 v0, 0x10

    if-ge v14, v0, :cond_2

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->MB_BLK_OFF_LEFT:[I

    aget v6, v0, v14

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->MB_BLK_OFF_TOP:[I

    aget v7, v0, v14

    shl-int/lit8 v0, p4, 0x2

    add-int v8, v0, v6

    shl-int/lit8 v0, p5, 0x2

    add-int v9, v0, v7

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result v0

    shr-int/lit8 v1, v14, 0x2

    const/4 v2, 0x1

    shl-int v1, v2, v1

    and-int/2addr v0, v1

    if-nez v0, :cond_0

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/SliceReader;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v0, :cond_1

    invoke-virtual {v11, v13, v8, v7}, Lorg/jcodec/codecs/h264/decode/SliceReader;->setZeroCoeff(III)V

    goto :goto_1

    :cond_0
    iget-object v15, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->nCoeff:[I

    iget-object v4, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result v5

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    aget-object v0, v0, v13

    aget-object v10, v0, v14

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    invoke-virtual/range {v0 .. v10}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readResidualAC(ZZILorg/jcodec/codecs/h264/io/model/MBType;IIIII[I)I

    move-result v0

    aput v0, v15, v14

    :cond_1
    :goto_1
    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    :cond_2
    iget v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->_cbp:I

    invoke-virtual {v11, v0}, Lorg/jcodec/codecs/h264/decode/SliceReader;->savePrevCBP(I)V

    return-void
.end method

.method private readLuma8x8CABAC(Lorg/jcodec/codecs/h264/decode/MBlock;II)V
    .locals 11

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    and-int/lit8 v2, v1, 0x1

    const/4 v3, 0x1

    shl-int/2addr v2, v3

    and-int/lit8 v4, v1, 0x2

    shl-int/lit8 v5, p2, 0x2

    add-int/2addr v5, v2

    shl-int/lit8 v2, p3, 0x2

    add-int/2addr v2, v4

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result v4

    shl-int/2addr v3, v1

    and-int/2addr v3, v4

    if-nez v3, :cond_0

    goto :goto_1

    :cond_0
    iget-object v3, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    aget-object v3, v3, v0

    aget-object v3, v3, v1

    invoke-virtual {p0, v5, v2, v3}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readLumaAC8x8(II[I)I

    move-result v2

    shl-int/lit8 v3, v1, 0x2

    iget-object v4, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->nCoeff:[I

    iget-object v5, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->nCoeff:[I

    add-int/lit8 v6, v3, 0x1

    iget-object v7, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->nCoeff:[I

    add-int/lit8 v8, v3, 0x2

    iget-object v9, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->nCoeff:[I

    add-int/lit8 v10, v3, 0x3

    aput v2, v9, v10

    aput v2, v7, v8

    aput v2, v5, v6

    aput v2, v4, v3

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    iget p1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->_cbp:I

    invoke-virtual {p0, p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->savePrevCBP(I)V

    return-void
.end method

.method private readLuma8x8CAVLC(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V
    .locals 22

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_0
    const/4 v14, 0x4

    if-ge v13, v14, :cond_3

    and-int/lit8 v0, v13, 0x1

    const/4 v1, 0x1

    shl-int/lit8 v15, v0, 0x1

    and-int/lit8 v9, v13, 0x2

    shl-int/lit8 v0, p4, 0x2

    add-int v8, v0, v15

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result v0

    shl-int/2addr v1, v13

    and-int/2addr v0, v1

    if-nez v0, :cond_0

    invoke-virtual {v10, v12, v8, v9}, Lorg/jcodec/codecs/h264/decode/SliceReader;->setZeroCoeff(III)V

    add-int/lit8 v0, v8, 0x1

    invoke-virtual {v10, v12, v0, v9}, Lorg/jcodec/codecs/h264/decode/SliceReader;->setZeroCoeff(III)V

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v10, v12, v8, v9}, Lorg/jcodec/codecs/h264/decode/SliceReader;->setZeroCoeff(III)V

    invoke-virtual {v10, v12, v0, v9}, Lorg/jcodec/codecs/h264/decode/SliceReader;->setZeroCoeff(III)V

    goto/16 :goto_3

    :cond_0
    const/4 v7, 0x0

    const/16 v16, 0x0

    :goto_1
    if-ge v7, v14, :cond_2

    const/16 v6, 0x10

    new-array v5, v6, [I

    and-int/lit8 v0, v7, 0x1

    add-int v17, v15, v0

    shr-int/lit8 v0, v7, 0x1

    add-int v18, v9, v0

    iget-object v4, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v19, v5

    move v5, v8

    const/16 v14, 0x10

    move v6, v7

    move/from16 v20, v7

    move-object/from16 v7, v19

    move/from16 v21, v8

    move/from16 v8, v17

    move/from16 v17, v9

    move/from16 v9, v18

    invoke-virtual/range {v0 .. v9}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readLumaAC(ZZILorg/jcodec/codecs/h264/io/model/MBType;II[III)I

    move-result v0

    add-int v16, v16, v0

    const/4 v0, 0x0

    :goto_2
    if-ge v0, v14, :cond_1

    iget-object v1, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    aget-object v1, v1, v12

    aget-object v1, v1, v13

    sget-object v2, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->zigzag8x8:[I

    shl-int/lit8 v3, v0, 0x2

    add-int v3, v3, v20

    aget v2, v2, v3

    aget v3, v19, v0

    aput v3, v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v7, v20, 0x1

    move/from16 v9, v17

    move/from16 v8, v21

    const/4 v14, 0x4

    goto :goto_1

    :cond_2
    shl-int/lit8 v0, v13, 0x2

    iget-object v1, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->nCoeff:[I

    iget-object v2, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->nCoeff:[I

    add-int/lit8 v3, v0, 0x1

    iget-object v4, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->nCoeff:[I

    add-int/lit8 v5, v0, 0x2

    iget-object v6, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->nCoeff:[I

    add-int/lit8 v7, v0, 0x3

    aput v16, v6, v7

    aput v16, v4, v5

    aput v16, v2, v3

    aput v16, v1, v0

    :goto_3
    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_0

    :cond_3
    return-void
.end method

.method private readMBlockB(Lorg/jcodec/codecs/h264/decode/MBlock;)V
    .locals 7

    iget v1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v2, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v2}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->leftAvailable(I)Z

    move-result v2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v3, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v3}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topAvailable(I)Z

    move-result v3

    iget-object v4, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v5, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v6, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v5, v6}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result v5

    aget-object v5, v0, v5

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBTypeB(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result v0

    iput v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    iget v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    iget v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    sub-int/2addr v0, v1

    invoke-direct {p0, p1, v0}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBlockIInt(Lorg/jcodec/codecs/h264/decode/MBlock;I)V

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bMbTypes:[Lorg/jcodec/codecs/h264/io/model/MBType;

    iget v1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    aget-object v0, v0, v1

    iput-object v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBlockBDirect(Lorg/jcodec/codecs/h264/decode/MBlock;)V

    goto :goto_0

    :cond_1
    iget v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-gt v0, v1, :cond_2

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bPredModes:[[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget v1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    aget-object v0, v0, v1

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readInter16x16(Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/decode/MBlock;)V

    goto :goto_0

    :cond_2
    iget v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    const/16 v1, 0x16

    if-ne v0, v1, :cond_3

    invoke-virtual {p0, p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBlock8x8(Lorg/jcodec/codecs/h264/decode/MBlock;)V

    goto :goto_0

    :cond_3
    iget v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-nez v0, :cond_4

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bPredModes:[[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget v3, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    aget-object v0, v0, v3

    aget-object v0, v0, v2

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->bPredModes:[[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget v3, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    aget-object v2, v2, v3

    aget-object v1, v2, v1

    invoke-virtual {p0, v0, v1, p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readInter16x8(Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/decode/MBlock;)V

    goto :goto_0

    :cond_4
    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bPredModes:[[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget v3, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    aget-object v0, v0, v3

    aget-object v0, v0, v2

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->bPredModes:[[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget v3, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    aget-object v2, v2, v3

    aget-object v1, v2, v1

    invoke-virtual {p0, v0, v1, p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readIntra8x16(Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/decode/MBlock;)V

    :goto_0
    return-void
.end method

.method private readMBlockI(Lorg/jcodec/codecs/h264/decode/MBlock;)V
    .locals 7

    iget v1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v2, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v2}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->leftAvailable(I)Z

    move-result v2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v3, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v3}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topAvailable(I)Z

    move-result v3

    iget-object v4, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v5, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v6, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v5, v6}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result v5

    aget-object v5, v0, v5

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/SliceReader;->decodeMBTypeI(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result v0

    iput v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    iget v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    invoke-direct {p0, p1, v0}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBlockIInt(Lorg/jcodec/codecs/h264/decode/MBlock;I)V

    return-void
.end method

.method private readMBlockIInt(Lorg/jcodec/codecs/h264/decode/MBlock;I)V
    .locals 2

    if-nez p2, :cond_0

    sget-object p2, Lorg/jcodec/codecs/h264/io/model/MBType;->I_NxN:Lorg/jcodec/codecs/h264/io/model/MBType;

    iput-object p2, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    invoke-virtual {p0, p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readIntraNxN(Lorg/jcodec/codecs/h264/decode/MBlock;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-lt p2, v0, :cond_1

    const/16 v1, 0x18

    if-gt p2, v1, :cond_1

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->I_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    iput-object v1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    sub-int/2addr p2, v0

    invoke-virtual {p0, p2, p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readIntra16x16(ILorg/jcodec/codecs/h264/decode/MBlock;)V

    goto :goto_0

    :cond_1
    const-string p2, "IPCM macroblock found. Not tested, may cause unpredictable behavior."

    invoke-static {p2}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    sget-object p2, Lorg/jcodec/codecs/h264/io/model/MBType;->I_PCM:Lorg/jcodec/codecs/h264/io/model/MBType;

    iput-object p2, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readIPCM(Lorg/jcodec/codecs/h264/decode/MBlock;)V

    :goto_0
    return-void
.end method

.method private readMBlockP(Lorg/jcodec/codecs/h264/decode/MBlock;)V
    .locals 2

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBTypeP()I

    move-result v0

    iput v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    iget v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    iget v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    add-int/lit8 v0, v0, -0x5

    invoke-direct {p0, p1, v0}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBlockIInt(Lorg/jcodec/codecs/h264/decode/MBlock;I)V

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8ref0:Lorg/jcodec/codecs/h264/io/model/MBType;

    iput-object v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    invoke-virtual {p0, p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBlock8x8(Lorg/jcodec/codecs/h264/decode/MBlock;)V

    goto :goto_0

    :cond_1
    sget-object v0, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    iput-object v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    invoke-virtual {p0, p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBlock8x8(Lorg/jcodec/codecs/h264/decode/MBlock;)V

    goto :goto_0

    :cond_2
    sget-object v0, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    iput-object v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    invoke-virtual {p0, v0, v1, p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readIntra8x16(Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/decode/MBlock;)V

    goto :goto_0

    :cond_3
    sget-object v0, Lorg/jcodec/codecs/h264/io/model/MBType;->P_16x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    iput-object v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    invoke-virtual {p0, v0, v1, p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readInter16x8(Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/decode/MBlock;)V

    goto :goto_0

    :cond_4
    sget-object v0, Lorg/jcodec/codecs/h264/io/model/MBType;->P_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    iput-object v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    invoke-virtual {p0, v0, p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readInter16x16(Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/decode/MBlock;)V

    :goto_0
    return-void
.end method

.method private readPredInter8x16(Lorg/jcodec/codecs/h264/decode/MBlock;IZZILorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;)V
    .locals 22

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move/from16 v13, p5

    shl-int/lit8 v16, p2, 0x1

    move-object/from16 v12, p6

    invoke-static {v12, v13}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v11, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdX1:[I

    const/4 v1, 0x0

    iget-object v4, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v5, v0, p2

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/16 v17, 0x0

    aget-object v6, v0, v17

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v7, v0, v16

    const/4 v10, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x2

    const/16 v20, 0x4

    move-object/from16 v0, p0

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v8, p6

    move/from16 v9, p2

    move-object/from16 v21, v11

    move/from16 v11, v18

    move/from16 v12, v19

    move/from16 v13, v20

    move-object v15, v14

    move/from16 v14, p5

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v21, v14

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v13, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdY1:[I

    const/4 v1, 0x1

    move-object v12, v15

    move-object/from16 v15, p0

    iget-object v4, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v5, v0, p2

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v6, v0, v17

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v7, v0, v16

    const/4 v11, 0x0

    const/16 v17, 0x2

    const/16 v18, 0x4

    move-object/from16 v0, p0

    move/from16 v12, v17

    move-object/from16 v17, v13

    move/from16 v13, v18

    move v15, v14

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v17, v15

    goto :goto_0

    :cond_0
    move v15, v13

    :goto_0
    move-object/from16 v14, p7

    invoke-static {v14, v15}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_1

    move-object/from16 v13, p1

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v12, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdX2:[I

    const/4 v1, 0x0

    const/4 v2, 0x1

    sget-object v4, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    move-object/from16 v15, p0

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v5, v0, p2

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    add-int/lit8 v16, v16, 0x1

    aget-object v7, v0, v16

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/16 v17, 0x2

    const/16 v18, 0x4

    move-object/from16 v0, p0

    move/from16 v3, p4

    move-object/from16 v6, p6

    move-object/from16 v8, p7

    move/from16 v9, p2

    move-object/from16 v19, v12

    move/from16 v12, v17

    move/from16 v13, v18

    move/from16 v14, p5

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v19, p5

    move-object/from16 v0, p1

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v14, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdY2:[I

    const/4 v1, 0x1

    sget-object v4, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v5, v0, p2

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v7, v0, v16

    const/4 v12, 0x2

    const/4 v13, 0x4

    move-object/from16 v0, p0

    move-object/from16 v16, v14

    move/from16 v14, p5

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v16, p5

    goto :goto_1

    :cond_1
    move-object/from16 v15, p0

    :goto_1
    return-void
.end method

.method private readPrediction8x8B(Lorg/jcodec/codecs/h264/decode/MBlock;IZZ)V
    .locals 25

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    const/4 v0, 0x4

    new-array v13, v0, [Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/16 v16, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readSubMBTypeB()I

    move-result v3

    aput v3, v2, v1

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->bPartPredModes:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget-object v3, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v3, v3, v1

    aget-object v2, v2, v3

    aput-object v2, v13, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v12, 0x0

    :goto_1
    const/16 v17, 0x3

    const/4 v11, 0x2

    const/4 v10, 0x1

    if-ge v12, v11, :cond_6

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->numRef:[I

    aget v0, v0, v12

    if-gt v0, v10, :cond_1

    move v15, v12

    move-object/from16 v20, v13

    goto/16 :goto_5

    :cond_1
    aget-object v0, v13, v16

    invoke-static {v0, v12}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->refIdx:[[I

    aget-object v18, v0, v12

    iget-object v3, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v4, v0, p2

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v5, v0, v16

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    shl-int/lit8 v1, p2, 0x1

    aget-object v6, v0, v1

    aget-object v7, v13, v16

    const/4 v9, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x2

    const/16 v21, 0x2

    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v8, p2

    move/from16 v10, v19

    move/from16 v11, v20

    move/from16 v19, v12

    move/from16 v12, v21

    move-object/from16 v20, v13

    move/from16 v13, v19

    invoke-virtual/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readRefIdx(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v18, v16

    goto :goto_2

    :cond_2
    move/from16 v19, v12

    move-object/from16 v20, v13

    :goto_2
    const/4 v13, 0x1

    aget-object v0, v20, v13

    move/from16 v12, v19

    invoke-static {v0, v12}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->refIdx:[[I

    aget-object v18, v0, v12

    const/4 v1, 0x1

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/MBType;->B_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v4, v0, p2

    aget-object v5, v20, v16

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    shl-int/lit8 v2, p2, 0x1

    add-int/2addr v2, v13

    aget-object v6, v0, v2

    aget-object v7, v20, v13

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x2

    const/16 v19, 0x2

    move-object/from16 v0, p0

    move/from16 v2, p4

    move/from16 v8, p2

    move/from16 v21, v12

    move/from16 v12, v19

    const/4 v15, 0x1

    move/from16 v13, v21

    invoke-virtual/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readRefIdx(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v18, v15

    goto :goto_3

    :cond_3
    move/from16 v21, v12

    const/4 v15, 0x1

    :goto_3
    const/4 v13, 0x2

    aget-object v0, v20, v13

    move/from16 v12, v21

    invoke-static {v0, v12}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->refIdx:[[I

    aget-object v18, v0, v12

    const/4 v2, 0x1

    const/4 v11, 0x1

    move-object/from16 v15, p0

    iget-object v3, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v4, Lorg/jcodec/codecs/h264/io/model/MBType;->B_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v5, v0, v11

    aget-object v6, v20, v16

    aget-object v7, v20, v13

    const/4 v9, 0x0

    const/4 v10, 0x2

    const/16 v19, 0x2

    const/16 v21, 0x2

    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v8, p2

    move/from16 v11, v19

    move/from16 v19, v12

    move/from16 v12, v21

    const/4 v15, 0x2

    move/from16 v13, v19

    invoke-virtual/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readRefIdx(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v18, v15

    goto :goto_4

    :cond_4
    move/from16 v19, v12

    const/4 v15, 0x2

    :goto_4
    aget-object v0, v20, v17

    move/from16 v13, v19

    invoke-static {v0, v13}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->refIdx:[[I

    aget-object v18, v0, v13

    const/4 v1, 0x1

    const/4 v2, 0x1

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/MBType;->B_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v4, Lorg/jcodec/codecs/h264/io/model/MBType;->B_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v5, v20, v15

    const/4 v12, 0x1

    aget-object v6, v20, v12

    aget-object v7, v20, v17

    const/4 v9, 0x2

    const/4 v10, 0x2

    const/4 v11, 0x2

    const/4 v12, 0x2

    move-object/from16 v0, p0

    move/from16 v8, p2

    move v15, v13

    invoke-virtual/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readRefIdx(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v18, v17

    goto :goto_5

    :cond_5
    move v15, v13

    :goto_5
    add-int/lit8 v12, v15, 0x1

    move-object/from16 v15, p0

    move-object/from16 v13, v20

    goto/16 :goto_1

    :cond_6
    move-object/from16 v20, v13

    const/4 v12, 0x1

    const/4 v15, 0x2

    new-array v0, v12, [Ljava/lang/Object;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Pred: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v2, v20, v16

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, v20, v12

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, v20, v15

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v20, v17

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v16

    invoke-static {v0}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    shl-int/lit8 v18, p2, 0x1

    const/4 v13, 0x0

    :goto_6
    if-ge v13, v15, :cond_b

    aget-object v0, v20, v16

    invoke-static {v0, v13}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v2, 0x0

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bSubMbTypes:[I

    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v1, v1, v16

    aget v3, v0, v1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v19, 0x2

    move-object/from16 v15, p0

    iget-object v9, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v10, v0, p2

    sget-object v11, Lorg/jcodec/codecs/h264/io/model/MBType;->B_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v21, v0, v16

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v22, v0, v18

    aget-object v23, v20, v16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p4

    move/from16 v5, p3

    move/from16 v8, p2

    const/16 v24, 0x1

    move-object/from16 v12, v21

    move/from16 v21, v13

    move-object/from16 v13, v22

    move-object/from16 v14, v23

    move/from16 v15, v21

    invoke-direct/range {v0 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;IIZZIIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V

    goto :goto_7

    :cond_7
    move/from16 v21, v13

    const/16 v19, 0x2

    const/16 v24, 0x1

    :goto_7
    aget-object v0, v20, v24

    move/from16 v15, v21

    invoke-static {v0, v15}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v2, 0x1

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bSubMbTypes:[I

    move-object/from16 v14, p1

    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v1, v1, v24

    aget v3, v0, v1

    const/4 v5, 0x1

    const/4 v6, 0x2

    const/4 v7, 0x0

    sget-object v9, Lorg/jcodec/codecs/h264/io/model/MBType;->B_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    move-object/from16 v13, p0

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v10, v0, p2

    sget-object v11, Lorg/jcodec/codecs/h264/io/model/MBType;->B_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v12, v20, v16

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    add-int/lit8 v1, v18, 0x1

    aget-object v21, v0, v1

    aget-object v22, v20, v24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p4

    move/from16 v8, p2

    move-object/from16 v13, v21

    move-object/from16 v14, v22

    move/from16 v21, v15

    invoke-direct/range {v0 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;IIZZIIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V

    goto :goto_8

    :cond_8
    move/from16 v21, v15

    :goto_8
    aget-object v0, v20, v19

    move/from16 v15, v21

    invoke-static {v0, v15}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_9

    const/4 v2, 0x2

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bSubMbTypes:[I

    move-object/from16 v14, p1

    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v1, v1, v19

    aget v3, v0, v1

    const/4 v4, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x2

    move-object/from16 v13, p0

    iget-object v9, v13, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v10, Lorg/jcodec/codecs/h264/io/model/MBType;->B_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v11, Lorg/jcodec/codecs/h264/io/model/MBType;->B_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v12, v0, v24

    aget-object v21, v20, v16

    aget-object v22, v20, v19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v5, p3

    move/from16 v8, p2

    move-object/from16 v13, v21

    move-object/from16 v14, v22

    move/from16 v21, v15

    invoke-direct/range {v0 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;IIZZIIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V

    goto :goto_9

    :cond_9
    move/from16 v21, v15

    :goto_9
    aget-object v0, v20, v17

    move/from16 v15, v21

    invoke-static {v0, v15}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v2, 0x3

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bSubMbTypes:[I

    move-object/from16 v14, p1

    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v1, v1, v17

    aget v3, v0, v1

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x2

    const/4 v7, 0x2

    sget-object v9, Lorg/jcodec/codecs/h264/io/model/MBType;->B_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v10, Lorg/jcodec/codecs/h264/io/model/MBType;->B_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v11, Lorg/jcodec/codecs/h264/io/model/MBType;->B_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v12, v20, v19

    aget-object v13, v20, v24

    aget-object v21, v20, v17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v8, p2

    move-object/from16 v14, v21

    move/from16 v21, v15

    invoke-direct/range {v0 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;IIZZIIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V

    goto :goto_a

    :cond_a
    move/from16 v21, v15

    :goto_a
    add-int/lit8 v13, v21, 0x1

    move-object/from16 v14, p1

    const/4 v12, 0x1

    const/4 v15, 0x2

    goto/16 :goto_6

    :cond_b
    move-object/from16 v0, p0

    const/16 v19, 0x2

    const/16 v24, 0x1

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v2, v20, v24

    aput-object v2, v1, v16

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v3, v20, v19

    aput-object v3, v2, v18

    add-int/lit8 v18, v18, 0x1

    aget-object v3, v20, v17

    aput-object v3, v2, v18

    aput-object v3, v1, v24

    return-void
.end method

.method private readPrediction8x8P(Lorg/jcodec/codecs/h264/decode/MBlock;IZZ)V
    .locals 22

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    const/16 v16, 0x0

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readSubMBTypeP()I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->numRef:[I

    aget v0, v0, v16

    const/16 v17, 0x3

    const/16 v18, 0x2

    const/4 v13, 0x1

    if-le v0, v13, :cond_1

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8ref0:Lorg/jcodec/codecs/h264/io/model/MBType;

    if-eq v0, v1, :cond_1

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->refIdx:[[I

    aget-object v19, v0, v16

    iget-object v3, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v4, v0, p2

    sget-object v5, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v6, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v7, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x2

    const/16 v20, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v8, p2

    const/16 v21, 0x1

    move/from16 v13, v20

    invoke-virtual/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readRefIdx(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v19, v16

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->refIdx:[[I

    aget-object v19, v0, v16

    const/4 v1, 0x1

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v4, v0, p2

    sget-object v5, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v6, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v7, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/4 v9, 0x2

    const/4 v13, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readRefIdx(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v19, v21

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->refIdx:[[I

    aget-object v19, v0, v16

    const/4 v2, 0x1

    iget-object v3, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v4, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v5, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v6, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v7, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/4 v9, 0x0

    const/4 v10, 0x2

    move-object/from16 v0, p0

    move/from16 v1, p3

    invoke-virtual/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readRefIdx(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v19, v18

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->refIdx:[[I

    aget-object v19, v0, v16

    const/4 v1, 0x1

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v4, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v5, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v6, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v7, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/4 v9, 0x2

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readRefIdx(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v19, v17

    goto :goto_1

    :cond_1
    const/16 v21, 0x1

    :goto_1
    const/4 v2, 0x0

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v3, v0, v16

    const/4 v6, 0x0

    const/4 v7, 0x0

    iget-object v9, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v10, v0, p2

    sget-object v11, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v12, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v13, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v19, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/16 v20, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p4

    move/from16 v5, p3

    move/from16 v8, p2

    move-object/from16 v14, v19

    move/from16 v15, v20

    invoke-direct/range {v0 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;IIZZIIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V

    const/4 v2, 0x1

    move-object/from16 v15, p1

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v3, v0, v21

    const/4 v5, 0x1

    const/4 v6, 0x2

    sget-object v9, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    move-object/from16 v14, p0

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v10, v0, p2

    sget-object v11, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v12, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v13, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v19, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    move-object/from16 v0, p0

    move-object/from16 v14, v19

    move/from16 v15, v20

    invoke-direct/range {v0 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;IIZZIIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V

    const/4 v2, 0x2

    move-object/from16 v15, p1

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v3, v0, v18

    const/4 v4, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x2

    move-object/from16 v14, p0

    iget-object v9, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v10, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v11, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v12, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v13, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v18, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/16 v19, 0x0

    move-object/from16 v0, p0

    move/from16 v5, p3

    move-object/from16 v14, v18

    move/from16 v15, v19

    invoke-direct/range {v0 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;IIZZIIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V

    const/4 v2, 0x3

    iget-object v0, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v3, v0, v17

    const/4 v5, 0x1

    const/4 v6, 0x2

    sget-object v9, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v10, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v11, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v12, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v13, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v14, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/4 v15, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;IIZZIIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V

    shl-int/lit8 v0, p2, 0x1

    move-object/from16 v1, p0

    iget-object v2, v1, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    add-int/lit8 v4, v0, 0x1

    sget-object v5, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v5, v3, v4

    aput-object v5, v3, v0

    aput-object v5, v2, v21

    aput-object v5, v2, v16

    return-void
.end method

.method private readPredictionInter16x16(Lorg/jcodec/codecs/h264/decode/MBlock;IZZILorg/jcodec/codecs/h264/H264Const$PartPred;)V
    .locals 22

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move/from16 v13, p5

    shl-int/lit8 v16, p2, 0x1

    move-object/from16 v12, p6

    invoke-static {v12, v13}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb16x16:Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;

    iget-object v11, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;->mvdX:[I

    const/4 v1, 0x0

    iget-object v4, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v5, v0, p2

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/16 v17, 0x0

    aget-object v6, v0, v17

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v7, v0, v16

    const/4 v10, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x4

    const/16 v20, 0x4

    move-object/from16 v0, p0

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v8, p6

    move/from16 v9, p2

    move-object/from16 v21, v11

    move/from16 v11, v18

    move/from16 v12, v19

    move/from16 v13, v20

    move-object v15, v14

    move/from16 v14, p5

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v21, p5

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->pb16x16:Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;

    iget-object v15, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;->mvdY:[I

    const/4 v1, 0x1

    move-object/from16 v14, p0

    iget-object v4, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v5, v0, p2

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v6, v0, v17

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v7, v0, v16

    const/4 v11, 0x0

    const/4 v12, 0x4

    const/4 v13, 0x4

    move-object/from16 v0, p0

    move/from16 v14, p5

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v15, p5

    :cond_0
    return-void
.end method

.method private readPredictionInter16x8(Lorg/jcodec/codecs/h264/decode/MBlock;IZZLorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V
    .locals 22

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move/from16 v13, p7

    shl-int/lit8 v16, p2, 0x1

    move-object/from16 v12, p5

    invoke-static {v12, v13}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v11, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdX1:[I

    const/4 v1, 0x0

    iget-object v4, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v5, v0, p2

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/16 v17, 0x0

    aget-object v6, v0, v17

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v7, v0, v16

    const/4 v10, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x4

    const/16 v20, 0x2

    move-object/from16 v0, p0

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v8, p5

    move/from16 v9, p2

    move-object/from16 v21, v11

    move/from16 v11, v18

    move/from16 v12, v19

    move/from16 v13, v20

    move-object v15, v14

    move/from16 v14, p7

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v21, p7

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v14, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdY1:[I

    const/4 v1, 0x1

    move-object v13, v15

    move-object/from16 v15, p0

    iget-object v4, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v5, v0, p2

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v6, v0, v17

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v7, v0, v16

    const/4 v11, 0x0

    const/4 v12, 0x4

    const/16 v16, 0x2

    move-object/from16 v0, p0

    move/from16 v13, v16

    move-object/from16 v16, v14

    move/from16 v14, p7

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v16, p7

    :cond_0
    invoke-static/range {p6 .. p7}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_1

    move-object/from16 v14, p1

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v13, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdX2:[I

    const/4 v1, 0x0

    const/4 v3, 0x1

    iget-object v4, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v5, Lorg/jcodec/codecs/h264/io/model/MBType;->P_16x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/16 v16, 0x1

    aget-object v6, v0, v16

    const/4 v10, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x4

    const/16 v17, 0x2

    move-object/from16 v0, p0

    move/from16 v2, p3

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move/from16 v9, p2

    move-object/from16 v18, v13

    move/from16 v13, v17

    move-object v15, v14

    move/from16 v14, p7

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v18, p7

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v15, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdY2:[I

    const/4 v1, 0x1

    move-object/from16 v14, p0

    iget-object v4, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v5, Lorg/jcodec/codecs/h264/io/model/MBType;->P_16x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v6, v0, v16

    const/4 v13, 0x2

    move-object/from16 v0, p0

    move/from16 v14, p7

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v15, p7

    :cond_1
    return-void
.end method

.method private readResidualInter(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V
    .locals 9

    iget v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftCBPLuma:I

    iget v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftCBPChroma:I

    shl-int/lit8 v1, v1, 0x4

    or-int v5, v0, v1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topCBPLuma:[I

    aget v0, v0, p4

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topCBPChroma:[I

    aget v1, v1, p4

    shl-int/lit8 v1, v1, 0x4

    or-int v6, v0, v1

    iget-object v7, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v8, v0, p4

    move-object v2, p0

    move v3, p2

    move v4, p3

    invoke-virtual/range {v2 .. v8}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readCodedBlockPatternInter(ZZIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result v0

    iput v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->_cbp:I

    const/4 v0, 0x0

    iput-boolean v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->transform8x8:Z

    if-eqz v0, :cond_0

    iget-object v4, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v5, v0, p4

    iget-boolean v6, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->tf8x8Left:Z

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->tf8x8Top:[Z

    aget-boolean v7, v0, p4

    move-object v1, p0

    move v2, p2

    move v3, p3

    invoke-virtual/range {v1 .. v7}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readTransform8x8Flag(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;ZZ)Z

    move-result v0

    iput-boolean v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result v0

    if-gtz v0, :cond_1

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpChroma()I

    move-result v0

    if-lez v0, :cond_2

    :cond_1
    iget-object v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->prevMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    invoke-virtual {p0, v0}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBQpDelta(Lorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result v0

    iput v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbQPDelta:I

    :cond_2
    invoke-virtual/range {p0 .. p5}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readResidualLuma(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V

    iget-object p5, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->chromaFormat:Lorg/jcodec/common/model/ColorSpace;

    sget-object v0, Lorg/jcodec/common/model/ColorSpace;->MONO:Lorg/jcodec/common/model/ColorSpace;

    if-eq p5, v0, :cond_3

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readChromaResidual(Lorg/jcodec/codecs/h264/decode/MBlock;ZZI)V

    :cond_3
    return-void
.end method

.method private readSub4x4(Lorg/jcodec/codecs/h264/decode/MBlock;IZZIIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V
    .locals 19

    move-object/from16 v0, p1

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX1:[[I

    aget-object v16, v1, p14

    const/4 v2, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x1

    move-object/from16 v1, p0

    move/from16 v3, p4

    move/from16 v4, p3

    move-object/from16 v5, p8

    move-object/from16 v6, p9

    move-object/from16 v7, p11

    move-object/from16 v8, p12

    move-object/from16 v9, p13

    move/from16 v10, p7

    move/from16 v11, p5

    move/from16 v12, p6

    move/from16 v15, p14

    invoke-virtual/range {v1 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v1

    aput v1, v16, p2

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY1:[[I

    aget-object v16, v1, p14

    const/4 v2, 0x1

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v1

    aput v1, v16, p2

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX2:[[I

    aget-object v16, v1, p14

    const/4 v2, 0x0

    const/4 v3, 0x1

    add-int/lit8 v17, p5, 0x1

    move-object/from16 v1, p0

    move-object/from16 v5, p10

    move-object/from16 v7, p13

    move/from16 v11, v17

    invoke-virtual/range {v1 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v1

    aput v1, v16, p2

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY2:[[I

    aget-object v16, v1, p14

    const/4 v2, 0x1

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v1

    aput v1, v16, p2

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX3:[[I

    aget-object v16, v1, p14

    const/4 v2, 0x0

    const/4 v4, 0x1

    add-int/lit8 v18, p6, 0x1

    move-object/from16 v1, p0

    move/from16 v3, p4

    move-object/from16 v5, p8

    move-object/from16 v6, p10

    move-object/from16 v7, p11

    move-object/from16 v8, p13

    move/from16 v11, p5

    move/from16 v12, v18

    invoke-virtual/range {v1 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v1

    aput v1, v16, p2

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY3:[[I

    aget-object v16, v1, p14

    const/4 v2, 0x1

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v1

    aput v1, v16, p2

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX4:[[I

    aget-object v16, v1, p14

    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object/from16 v1, p0

    move-object/from16 v5, p10

    move-object/from16 v7, p13

    move/from16 v11, v17

    invoke-virtual/range {v1 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v1

    aput v1, v16, p2

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY4:[[I

    aget-object v15, v0, p14

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v12, 0x1

    move-object/from16 v0, p0

    move-object/from16 v4, p10

    move-object/from16 v6, p13

    move/from16 v9, p7

    move/from16 v10, v17

    move/from16 v11, v18

    move/from16 v14, p14

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v15, p2

    return-void
.end method

.method private readSub4x8(Lorg/jcodec/codecs/h264/decode/MBlock;IZZIIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V
    .locals 18

    move-object/from16 v0, p1

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX1:[[I

    aget-object v16, v1, p14

    const/4 v2, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x2

    move-object/from16 v1, p0

    move/from16 v3, p4

    move/from16 v4, p3

    move-object/from16 v5, p8

    move-object/from16 v6, p9

    move-object/from16 v7, p11

    move-object/from16 v8, p12

    move-object/from16 v9, p13

    move/from16 v10, p7

    move/from16 v11, p5

    move/from16 v12, p6

    move/from16 v15, p14

    invoke-virtual/range {v1 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v1

    aput v1, v16, p2

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY1:[[I

    aget-object v16, v1, p14

    const/4 v2, 0x1

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v1

    aput v1, v16, p2

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX2:[[I

    aget-object v16, v1, p14

    const/4 v2, 0x0

    const/4 v3, 0x1

    add-int/lit8 v17, p5, 0x1

    move-object/from16 v1, p0

    move-object/from16 v5, p10

    move-object/from16 v7, p13

    move/from16 v11, v17

    invoke-virtual/range {v1 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v1

    aput v1, v16, p2

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY2:[[I

    aget-object v15, v0, p14

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v12, 0x1

    const/4 v13, 0x2

    move-object/from16 v0, p0

    move/from16 v3, p3

    move-object/from16 v4, p10

    move-object/from16 v5, p9

    move-object/from16 v6, p13

    move-object/from16 v7, p12

    move-object/from16 v8, p13

    move/from16 v9, p7

    move/from16 v10, v17

    move/from16 v11, p6

    move/from16 v14, p14

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v15, p2

    return-void
.end method

.method private readSub8x4(Lorg/jcodec/codecs/h264/decode/MBlock;IZZIIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V
    .locals 18

    move-object/from16 v0, p1

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX1:[[I

    aget-object v16, v1, p14

    const/4 v2, 0x0

    const/4 v13, 0x2

    const/4 v14, 0x1

    move-object/from16 v1, p0

    move/from16 v3, p4

    move/from16 v4, p3

    move-object/from16 v5, p8

    move-object/from16 v6, p9

    move-object/from16 v7, p11

    move-object/from16 v8, p12

    move-object/from16 v9, p13

    move/from16 v10, p7

    move/from16 v11, p5

    move/from16 v12, p6

    move/from16 v15, p14

    invoke-virtual/range {v1 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v1

    aput v1, v16, p2

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY1:[[I

    aget-object v16, v1, p14

    const/4 v2, 0x1

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v1

    aput v1, v16, p2

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX2:[[I

    aget-object v16, v1, p14

    const/4 v2, 0x0

    const/4 v4, 0x1

    add-int/lit8 v17, p6, 0x1

    move-object/from16 v1, p0

    move-object/from16 v6, p10

    move-object/from16 v8, p13

    move/from16 v12, v17

    invoke-virtual/range {v1 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v1

    aput v1, v16, p2

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY2:[[I

    aget-object v15, v0, p14

    const/4 v1, 0x1

    const/4 v3, 0x1

    const/4 v12, 0x2

    const/4 v13, 0x1

    move-object/from16 v0, p0

    move/from16 v2, p4

    move-object/from16 v4, p8

    move-object/from16 v5, p10

    move-object/from16 v6, p11

    move-object/from16 v7, p13

    move/from16 v9, p7

    move/from16 v10, p5

    move/from16 v11, v17

    move/from16 v14, p14

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v15, p2

    return-void
.end method

.method private readSub8x8(Lorg/jcodec/codecs/h264/decode/MBlock;IZZIIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V
    .locals 17

    move-object/from16 v0, p1

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX1:[[I

    aget-object v16, v1, p13

    const/4 v2, 0x0

    const/4 v13, 0x2

    const/4 v14, 0x2

    move-object/from16 v1, p0

    move/from16 v3, p4

    move/from16 v4, p3

    move-object/from16 v5, p8

    move-object/from16 v6, p9

    move-object/from16 v7, p10

    move-object/from16 v8, p11

    move-object/from16 v9, p12

    move/from16 v10, p7

    move/from16 v11, p5

    move/from16 v12, p6

    move/from16 v15, p13

    invoke-virtual/range {v1 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v1

    aput v1, v16, p2

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY1:[[I

    aget-object v16, v1, p13

    const/4 v2, 0x1

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v1

    aput v1, v16, p2

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "mvd: (%d, %d)"

    aput-object v3, v1, v2

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX1:[[I

    aget-object v2, v2, p13

    aget v2, v2, p2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY1:[[I

    aget-object v0, v0, p13

    aget v0, v0, p2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x2

    aput-object v0, v1, v2

    invoke-static {v1}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    return-void
.end method

.method private readSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;IIZZIIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V
    .locals 15

    move/from16 v0, p3

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto/16 :goto_0

    :cond_0
    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move-object/from16 v8, p9

    move-object/from16 v9, p10

    move-object/from16 v10, p11

    move-object/from16 v11, p12

    move-object/from16 v12, p13

    move-object/from16 v13, p14

    move/from16 v14, p15

    invoke-direct/range {v0 .. v14}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readSub4x4(Lorg/jcodec/codecs/h264/decode/MBlock;IZZIIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V

    goto/16 :goto_0

    :cond_1
    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move-object/from16 v8, p9

    move-object/from16 v9, p10

    move-object/from16 v10, p11

    move-object/from16 v11, p12

    move-object/from16 v12, p13

    move-object/from16 v13, p14

    move/from16 v14, p15

    invoke-direct/range {v0 .. v14}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readSub4x8(Lorg/jcodec/codecs/h264/decode/MBlock;IZZIIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V

    goto :goto_0

    :cond_2
    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move-object/from16 v8, p9

    move-object/from16 v9, p10

    move-object/from16 v10, p11

    move-object/from16 v11, p12

    move-object/from16 v12, p13

    move-object/from16 v13, p14

    move/from16 v14, p15

    invoke-direct/range {v0 .. v14}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readSub8x4(Lorg/jcodec/codecs/h264/decode/MBlock;IZZIIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V

    goto :goto_0

    :cond_3
    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move-object/from16 v8, p9

    move-object/from16 v9, p10

    move-object/from16 v10, p12

    move-object/from16 v11, p13

    move-object/from16 v12, p14

    move/from16 v13, p15

    invoke-direct/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readSub8x8(Lorg/jcodec/codecs/h264/decode/MBlock;IZZIIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V

    :goto_0
    return-void
.end method


# virtual methods
.method public decodeMBTypeI(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)I
    .locals 6

    iget-object p1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean p1, p1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    const-string p2, "MB: mb_type"

    invoke-static {p1, p2}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->readUEtrace(Lorg/jcodec/common/io/BitReader;Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    move-object v2, p4

    move-object v3, p5

    move v4, p2

    move v5, p3

    invoke-virtual/range {v0 .. v5}, Lorg/jcodec/codecs/h264/io/CABAC;->readMBTypeI(Lorg/jcodec/codecs/common/biari/MDecoder;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;ZZ)I

    move-result p1

    :goto_0
    return p1
.end method

.method public getNALUnit()Lorg/jcodec/codecs/h264/io/model/NALUnit;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->nalUnit:Lorg/jcodec/codecs/h264/io/model/NALUnit;

    return-object v0
.end method

.method public getSliceHeader()Lorg/jcodec/codecs/h264/io/model/SliceHeader;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    return-object v0
.end method

.method prev4x4PredMode()Z
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    const-string v1, "MBP: prev_intra4x4_pred_mode_flag"

    invoke-static {v0, v1}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->readBool(Lorg/jcodec/common/io/BitReader;Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    invoke-virtual {v0, v1}, Lorg/jcodec/codecs/h264/io/CABAC;->prev4x4PredModeFlag(Lorg/jcodec/codecs/common/biari/MDecoder;)Z

    move-result v0

    return v0
.end method

.method read16x16AC(ZZII[IIIII)I
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v1, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    const/4 v15, 0x1

    const/16 v16, 0x0

    if-nez v1, :cond_6

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    aget-object v1, v1, v16

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    if-nez p6, :cond_1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v6, 0x1

    :goto_1
    if-nez p6, :cond_2

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    goto :goto_2

    :cond_2
    sget-object v3, Lorg/jcodec/codecs/h264/io/model/MBType;->I_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    :goto_2
    move-object v7, v3

    if-nez p7, :cond_4

    if-eqz p2, :cond_3

    goto :goto_3

    :cond_3
    const/4 v8, 0x0

    goto :goto_4

    :cond_4
    :goto_3
    const/4 v8, 0x1

    :goto_4
    if-nez p7, :cond_5

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v3, v3, p3

    goto :goto_5

    :cond_5
    sget-object v3, Lorg/jcodec/codecs/h264/io/model/MBType;->I_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    :goto_5
    move-object v9, v3

    const/4 v10, 0x1

    const/16 v11, 0xf

    sget-object v12, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->zigzag4x4:[I

    move-object/from16 v3, p5

    move/from16 v4, p8

    move/from16 v5, p7

    invoke-virtual/range {v1 .. v12}, Lorg/jcodec/codecs/h264/io/CAVLC;->readACBlock(Lorg/jcodec/common/io/BitReader;[IIIZLorg/jcodec/codecs/h264/io/model/MBType;ZLorg/jcodec/codecs/h264/io/model/MBType;II[I)I

    move-result v1

    return v1

    :cond_6
    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    sget-object v3, Lorg/jcodec/codecs/h264/io/CABAC$BlockType;->LUMA_15_AC:Lorg/jcodec/codecs/h264/io/CABAC$BlockType;

    const/4 v6, 0x0

    iget-object v7, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v4, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v8, v4, p3

    iget v11, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftCBPLuma:I

    iget-object v4, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topCBPLuma:[I

    aget v12, v4, p3

    sget-object v14, Lorg/jcodec/codecs/h264/io/model/MBType;->I_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    move/from16 v4, p8

    move/from16 v5, p7

    move/from16 v9, p1

    move/from16 v10, p2

    move/from16 v13, p4

    invoke-virtual/range {v1 .. v14}, Lorg/jcodec/codecs/h264/io/CABAC;->readCodedBlockFlagLumaAC(Lorg/jcodec/codecs/common/biari/MDecoder;Lorg/jcodec/codecs/h264/io/CABAC$BlockType;IIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;ZZIIILorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result v1

    if-ne v1, v15, :cond_7

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    sget-object v4, Lorg/jcodec/codecs/h264/io/CABAC$BlockType;->LUMA_15_AC:Lorg/jcodec/codecs/h264/io/CABAC$BlockType;

    const/4 v6, 0x1

    const/16 v7, 0xf

    sget-object v8, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->zigzag4x4:[I

    sget-object v9, Lorg/jcodec/codecs/h264/H264Const;->identityMapping16:[I

    sget-object v10, Lorg/jcodec/codecs/h264/H264Const;->identityMapping16:[I

    move-object/from16 v5, p5

    invoke-virtual/range {v2 .. v10}, Lorg/jcodec/codecs/h264/io/CABAC;->readCoeffs(Lorg/jcodec/codecs/common/biari/MDecoder;Lorg/jcodec/codecs/h264/io/CABAC$BlockType;[III[I[I[I)I

    move-result v1

    return v1

    :cond_7
    return v16
.end method

.method read16x16DC(ZZI[I)V
    .locals 12

    move-object v0, p0

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v1, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v1, :cond_0

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    iget-object v6, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v8, v3, p3

    sget-object v9, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->zigzag4x4:[I

    move-object/from16 v3, p4

    move v4, p3

    move v5, p1

    move v7, p2

    invoke-virtual/range {v1 .. v9}, Lorg/jcodec/codecs/h264/io/CAVLC;->readLumaDCBlock(Lorg/jcodec/common/io/BitReader;[IIZLorg/jcodec/codecs/h264/io/model/MBType;ZLorg/jcodec/codecs/h264/io/model/MBType;[I)V

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    iget-object v4, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v5, v3, p3

    sget-object v8, Lorg/jcodec/codecs/h264/io/model/MBType;->I_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    move v3, p3

    move v6, p1

    move v7, p2

    invoke-virtual/range {v1 .. v8}, Lorg/jcodec/codecs/h264/io/CABAC;->readCodedBlockFlagLumaDC(Lorg/jcodec/codecs/common/biari/MDecoder;ILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;ZZLorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v4, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    sget-object v5, Lorg/jcodec/codecs/h264/io/CABAC$BlockType;->LUMA_16_DC:Lorg/jcodec/codecs/h264/io/CABAC$BlockType;

    const/4 v7, 0x0

    const/16 v8, 0x10

    sget-object v9, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->zigzag4x4:[I

    sget-object v10, Lorg/jcodec/codecs/h264/H264Const;->identityMapping16:[I

    sget-object v11, Lorg/jcodec/codecs/h264/H264Const;->identityMapping16:[I

    move-object/from16 v6, p4

    invoke-virtual/range {v3 .. v11}, Lorg/jcodec/codecs/h264/io/CABAC;->readCoeffs(Lorg/jcodec/codecs/common/biari/MDecoder;Lorg/jcodec/codecs/h264/io/CABAC$BlockType;[III[I[I[I)I

    :cond_1
    :goto_0
    return-void
.end method

.method public readChromaAC(ZZIILorg/jcodec/codecs/h264/io/model/MBType;[IIII)V
    .locals 14

    move-object v0, p0

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v1, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    const/4 v13, 0x1

    if-nez v1, :cond_7

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    invoke-virtual {v1}, Lorg/jcodec/common/io/BitReader;->remaining()I

    move-result v1

    if-gtz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    aget-object v1, v1, p4

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    const/4 v3, 0x0

    if-nez p7, :cond_2

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v6, 0x1

    :goto_1
    if-nez p7, :cond_3

    iget-object v4, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    move-object v7, v4

    goto :goto_2

    :cond_3
    move-object/from16 v7, p5

    :goto_2
    if-nez p8, :cond_5

    if-eqz p2, :cond_4

    goto :goto_3

    :cond_4
    const/4 v8, 0x0

    goto :goto_4

    :cond_5
    :goto_3
    const/4 v8, 0x1

    :goto_4
    if-nez p8, :cond_6

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v3, v3, p3

    move-object v9, v3

    goto :goto_5

    :cond_6
    move-object/from16 v9, p5

    :goto_5
    const/4 v10, 0x1

    const/16 v11, 0xf

    sget-object v12, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->zigzag4x4:[I

    move-object/from16 v3, p6

    move/from16 v4, p9

    move/from16 v5, p8

    invoke-virtual/range {v1 .. v12}, Lorg/jcodec/codecs/h264/io/CAVLC;->readACBlock(Lorg/jcodec/common/io/BitReader;[IIIZLorg/jcodec/codecs/h264/io/model/MBType;ZLorg/jcodec/codecs/h264/io/model/MBType;II[I)I

    goto :goto_6

    :cond_7
    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    iget-object v6, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v7, v3, p3

    iget v10, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftCBPChroma:I

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topCBPChroma:[I

    aget v11, v3, p3

    move/from16 v3, p9

    move/from16 v4, p8

    move/from16 v5, p4

    move v8, p1

    move/from16 v9, p2

    move-object/from16 v12, p5

    invoke-virtual/range {v1 .. v12}, Lorg/jcodec/codecs/h264/io/CABAC;->readCodedBlockFlagChromaAC(Lorg/jcodec/codecs/common/biari/MDecoder;IIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;ZZIILorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result v1

    if-ne v1, v13, :cond_8

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    sget-object v4, Lorg/jcodec/codecs/h264/io/CABAC$BlockType;->CHROMA_AC:Lorg/jcodec/codecs/h264/io/CABAC$BlockType;

    const/4 v6, 0x1

    const/16 v7, 0xf

    sget-object v8, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->zigzag4x4:[I

    sget-object v9, Lorg/jcodec/codecs/h264/H264Const;->identityMapping16:[I

    sget-object v10, Lorg/jcodec/codecs/h264/H264Const;->identityMapping16:[I

    move-object/from16 v5, p6

    invoke-virtual/range {v2 .. v10}, Lorg/jcodec/codecs/h264/io/CABAC;->readCoeffs(Lorg/jcodec/codecs/common/biari/MDecoder;Lorg/jcodec/codecs/h264/io/CABAC$BlockType;[III[I[I[I)I

    :cond_8
    :goto_6
    return-void
.end method

.method public readChromaDC(IZZ[IILorg/jcodec/codecs/h264/io/model/MBType;)V
    .locals 13

    move-object v0, p0

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v1, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v1, :cond_0

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    aget-object v1, v1, p5

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    move v7, p2

    move/from16 v8, p3

    move-object/from16 v12, p4

    invoke-virtual {v1, v2, v12, p2, v8}, Lorg/jcodec/codecs/h264/io/CAVLC;->readChromaDCBlock(Lorg/jcodec/common/io/BitReader;[IZZ)V

    goto :goto_0

    :cond_0
    move v7, p2

    move/from16 v8, p3

    move-object/from16 v12, p4

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    iget-object v5, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v6, v3, p1

    iget v9, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftCBPChroma:I

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topCBPChroma:[I

    aget v10, v3, p1

    move v3, p1

    move/from16 v4, p5

    move-object/from16 v11, p6

    invoke-virtual/range {v1 .. v11}, Lorg/jcodec/codecs/h264/io/CABAC;->readCodedBlockFlagChromaDC(Lorg/jcodec/codecs/common/biari/MDecoder;IILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;ZZIILorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v4, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    sget-object v5, Lorg/jcodec/codecs/h264/io/CABAC$BlockType;->CHROMA_DC:Lorg/jcodec/codecs/h264/io/CABAC$BlockType;

    const/4 v7, 0x0

    const/4 v8, 0x4

    sget-object v9, Lorg/jcodec/codecs/h264/H264Const;->identityMapping16:[I

    sget-object v10, Lorg/jcodec/codecs/h264/H264Const;->identityMapping16:[I

    sget-object v11, Lorg/jcodec/codecs/h264/H264Const;->identityMapping16:[I

    move-object/from16 v6, p4

    invoke-virtual/range {v3 .. v11}, Lorg/jcodec/codecs/h264/io/CABAC;->readCoeffs(Lorg/jcodec/codecs/common/biari/MDecoder;Lorg/jcodec/codecs/h264/io/CABAC$BlockType;[III[I[I[I)I

    :cond_1
    :goto_0
    return-void
.end method

.method readChromaPredMode(IZZ)I
    .locals 7

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v0, :cond_0

    iget-object p1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    const-string p2, "MBP: intra_chroma_pred_mode"

    invoke-static {p1, p2}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->readUEtrace(Lorg/jcodec/common/io/BitReader;Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v4, v2, p1

    move v2, p1

    move v5, p2

    move v6, p3

    invoke-virtual/range {v0 .. v6}, Lorg/jcodec/codecs/h264/io/CABAC;->readIntraChromaPredMode(Lorg/jcodec/codecs/common/biari/MDecoder;ILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;ZZ)I

    move-result p1

    :goto_0
    return p1
.end method

.method public readChromaResidual(Lorg/jcodec/codecs/h264/decode/MBlock;ZZI)V
    .locals 14

    move-object v9, p0

    move-object v10, p1

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpChroma()I

    move-result v0

    const/4 v11, 0x0

    const/4 v12, 0x2

    const/4 v13, 0x1

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpChroma()I

    move-result v0

    and-int/lit8 v0, v0, 0x3

    if-lez v0, :cond_0

    iget-object v4, v10, Lorg/jcodec/codecs/h264/decode/MBlock;->dc1:[I

    const/4 v5, 0x1

    iget-object v6, v10, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    move-object v0, p0

    move/from16 v1, p4

    move/from16 v2, p2

    move/from16 v3, p3

    invoke-virtual/range {v0 .. v6}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readChromaDC(IZZ[IILorg/jcodec/codecs/h264/io/model/MBType;)V

    iget-object v4, v10, Lorg/jcodec/codecs/h264/decode/MBlock;->dc2:[I

    const/4 v5, 0x2

    iget-object v6, v10, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    invoke-virtual/range {v0 .. v6}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readChromaDC(IZZ[IILorg/jcodec/codecs/h264/io/model/MBType;)V

    :cond_0
    iget-object v4, v10, Lorg/jcodec/codecs/h264/decode/MBlock;->dc1:[I

    const/4 v5, 0x1

    iget-object v6, v10, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpChroma()I

    move-result v0

    and-int/2addr v0, v12

    if-lez v0, :cond_1

    const/4 v7, 0x1

    goto :goto_0

    :cond_1
    const/4 v7, 0x0

    :goto_0
    iget-object v0, v10, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    aget-object v8, v0, v13

    move-object v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    invoke-direct/range {v0 .. v8}, Lorg/jcodec/codecs/h264/decode/SliceReader;->_readChromaAC(ZZI[IILorg/jcodec/codecs/h264/io/model/MBType;Z[[I)V

    iget-object v4, v10, Lorg/jcodec/codecs/h264/decode/MBlock;->dc2:[I

    const/4 v5, 0x2

    iget-object v6, v10, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpChroma()I

    move-result v0

    and-int/2addr v0, v12

    if-lez v0, :cond_2

    const/4 v7, 0x1

    goto :goto_1

    :cond_2
    const/4 v7, 0x0

    :goto_1
    iget-object v0, v10, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    aget-object v8, v0, v12

    move-object v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    invoke-direct/range {v0 .. v8}, Lorg/jcodec/codecs/h264/decode/SliceReader;->_readChromaAC(ZZI[IILorg/jcodec/codecs/h264/io/model/MBType;Z[[I)V

    goto :goto_2

    :cond_3
    iget-object v0, v9, Lorg/jcodec/codecs/h264/decode/SliceReader;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v0, :cond_4

    shl-int/lit8 v0, p4, 0x1

    invoke-virtual {p0, v13, v0, v11}, Lorg/jcodec/codecs/h264/decode/SliceReader;->setZeroCoeff(III)V

    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p0, v13, v1, v13}, Lorg/jcodec/codecs/h264/decode/SliceReader;->setZeroCoeff(III)V

    invoke-virtual {p0, v12, v0, v11}, Lorg/jcodec/codecs/h264/decode/SliceReader;->setZeroCoeff(III)V

    invoke-virtual {p0, v12, v1, v13}, Lorg/jcodec/codecs/h264/decode/SliceReader;->setZeroCoeff(III)V

    :cond_4
    :goto_2
    return-void
.end method

.method protected readCodedBlockPatternInter(ZZIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)I
    .locals 8

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v0, :cond_0

    iget-object p1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    const-string p2, "coded_block_pattern"

    invoke-static {p1, p2}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->readUEtrace(Lorg/jcodec/common/io/BitReader;Ljava/lang/String;)I

    move-result p1

    sget-object p2, Lorg/jcodec/codecs/h264/H264Const;->CODED_BLOCK_PATTERN_INTER_COLOR:[I

    aget p1, p2, p1

    return p1

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/io/CABAC;->codedBlockPatternIntra(Lorg/jcodec/codecs/common/biari/MDecoder;ZZIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result p1

    return p1
.end method

.method protected readCodedBlockPatternIntra(ZZIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)I
    .locals 8

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v0, :cond_0

    sget-object p1, Lorg/jcodec/codecs/h264/H264Const;->CODED_BLOCK_PATTERN_INTRA_COLOR:[I

    iget-object p2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    const-string p3, "coded_block_pattern"

    invoke-static {p2, p3}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->readUEtrace(Lorg/jcodec/common/io/BitReader;Ljava/lang/String;)I

    move-result p2

    aget p1, p1, p2

    return p1

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/io/CABAC;->codedBlockPatternIntra(Lorg/jcodec/codecs/common/biari/MDecoder;ZZIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result p1

    return p1
.end method

.method public readInter16x16(Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/decode/MBlock;)V
    .locals 24

    move-object/from16 v14, p0

    move-object/from16 v15, p1

    move-object/from16 v13, p2

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result v16

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbY(I)I

    move-result v17

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->leftAvailable(I)Z

    move-result v18

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topAvailable(I)Z

    move-result v19

    const/16 v20, 0x0

    const/4 v12, 0x0

    :goto_0
    const/4 v7, 0x2

    const/4 v8, 0x1

    if-ge v12, v7, :cond_1

    invoke-static {v15, v12}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->numRef:[I

    aget v0, v0, v12

    if-le v0, v8, :cond_0

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->pb16x16:Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;

    iget-object v11, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;->refIdx:[I

    iget-object v3, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v4, v0, v16

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v5, v0, v20

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    shl-int/lit8 v1, v16, 0x1

    aget-object v6, v0, v1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v21, 0x4

    const/16 v22, 0x4

    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v19

    move-object/from16 v7, p1

    move/from16 v8, v16

    move-object/from16 v23, v11

    move/from16 v11, v21

    move/from16 v21, v12

    move/from16 v12, v22

    move/from16 v13, v21

    invoke-virtual/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readRefIdx(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v23, v21

    goto :goto_1

    :cond_0
    move/from16 v21, v12

    :goto_1
    add-int/lit8 v12, v21, 0x1

    move-object/from16 v13, p2

    goto :goto_0

    :cond_1
    const/4 v9, 0x0

    :goto_2
    if-ge v9, v7, :cond_2

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, v16

    move/from16 v3, v18

    move/from16 v4, v19

    move v5, v9

    move-object/from16 v6, p1

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readPredictionInter16x16(Lorg/jcodec/codecs/h264/decode/MBlock;IZZILorg/jcodec/codecs/h264/H264Const$PartPred;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_2
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, v18

    move/from16 v3, v19

    move/from16 v4, v16

    move/from16 v5, v17

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readResidualInter(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    shl-int/lit8 v2, v16, 0x1

    add-int/lit8 v3, v2, 0x1

    aput-object v15, v1, v3

    aput-object v15, v1, v2

    aput-object v15, v0, v8

    aput-object v15, v0, v20

    return-void
.end method

.method public readInter16x8(Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/decode/MBlock;)V
    .locals 26

    move-object/from16 v14, p0

    move-object/from16 v15, p1

    move-object/from16 v13, p2

    move-object/from16 v12, p3

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result v16

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbY(I)I

    move-result v17

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->leftAvailable(I)Z

    move-result v18

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topAvailable(I)Z

    move-result v19

    const/16 v20, 0x0

    const/4 v11, 0x0

    :goto_0
    const/4 v8, 0x2

    const/4 v10, 0x1

    if-ge v11, v8, :cond_2

    invoke-static {v15, v11}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->numRef:[I

    aget v0, v0, v11

    if-le v0, v10, :cond_0

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v9, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx1:[I

    iget-object v3, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v4, v0, v16

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v5, v0, v20

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    shl-int/lit8 v1, v16, 0x1

    aget-object v6, v0, v1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x4

    const/16 v24, 0x2

    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v19

    move-object/from16 v7, p1

    move/from16 v8, v16

    move-object/from16 v25, v9

    move/from16 v9, v21

    move/from16 v10, v22

    move/from16 v21, v11

    move/from16 v11, v23

    move/from16 v12, v24

    move-object v15, v13

    move/from16 v13, v21

    invoke-virtual/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readRefIdx(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v25, v13

    goto :goto_1

    :cond_0
    move-object v15, v13

    move v13, v11

    :goto_1
    invoke-static {v15, v13}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->numRef:[I

    aget v0, v0, v13

    const/4 v9, 0x1

    if-le v0, v9, :cond_1

    move-object/from16 v12, p3

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v11, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx2:[I

    const/4 v2, 0x1

    iget-object v3, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v4, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v5, v0, v9

    const/4 v9, 0x0

    const/4 v10, 0x2

    const/16 v21, 0x4

    const/16 v22, 0x2

    move-object/from16 v0, p0

    move/from16 v1, v18

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move/from16 v8, v16

    move-object/from16 v23, v11

    move/from16 v11, v21

    move/from16 v12, v22

    move/from16 v21, v13

    invoke-virtual/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readRefIdx(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v23, v21

    goto :goto_2

    :cond_1
    move/from16 v21, v13

    :goto_2
    add-int/lit8 v11, v21, 0x1

    move-object/from16 v12, p3

    move-object v13, v15

    move-object/from16 v15, p1

    goto/16 :goto_0

    :cond_2
    move-object v15, v13

    const/4 v9, 0x1

    const/4 v10, 0x0

    :goto_3
    if-ge v10, v8, :cond_3

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move/from16 v2, v16

    move/from16 v3, v18

    move/from16 v4, v19

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move v7, v10

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readPredictionInter16x8(Lorg/jcodec/codecs/h264/decode/MBlock;IZZLorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_3
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move/from16 v2, v18

    move/from16 v3, v19

    move/from16 v4, v16

    move/from16 v5, v17

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readResidualInter(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object p1, v0, v20

    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    shl-int/lit8 v2, v16, 0x1

    add-int/lit8 v3, v2, 0x1

    aput-object p2, v1, v3

    aput-object p2, v1, v2

    aput-object p2, v0, v9

    return-void
.end method

.method public readIntra16x16(ILorg/jcodec/codecs/h264/decode/MBlock;)V
    .locals 20

    move-object/from16 v10, p0

    move-object/from16 v11, p2

    iget-object v0, v10, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result v12

    iget-object v0, v10, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbY(I)I

    move-result v13

    iget-object v0, v10, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->leftAvailable(I)Z

    move-result v14

    iget-object v0, v10, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topAvailable(I)Z

    move-result v15

    div-int/lit8 v0, p1, 0xc

    mul-int/lit8 v0, v0, 0xf

    div-int/lit8 v1, p1, 0x4

    rem-int/lit8 v1, v1, 0x3

    invoke-virtual {v11, v0, v1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbp(II)V

    rem-int/lit8 v0, p1, 0x4

    iput v0, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->luma16x16Mode:I

    invoke-virtual {v10, v12, v14, v15}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readChromaPredMode(IZZ)I

    move-result v0

    iput v0, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->chromaPredictionMode:I

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->prevMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    invoke-virtual {v10, v0}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBQpDelta(Lorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result v0

    iput v0, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->mbQPDelta:I

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->dc:[I

    invoke-virtual {v10, v14, v15, v12, v0}, Lorg/jcodec/codecs/h264/decode/SliceReader;->read16x16DC(ZZI[I)V

    const/4 v9, 0x0

    const/4 v8, 0x0

    :goto_0
    const/16 v0, 0x10

    if-ge v8, v0, :cond_2

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->MB_BLK_OFF_LEFT:[I

    aget v6, v0, v8

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->MB_BLK_OFF_TOP:[I

    aget v7, v0, v8

    shl-int/lit8 v0, v12, 0x2

    add-int v5, v0, v6

    shl-int/lit8 v0, v13, 0x2

    add-int v16, v0, v7

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result v0

    shr-int/lit8 v1, v8, 0x2

    const/4 v2, 0x1

    shl-int v1, v2, v1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    iget-object v4, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->nCoeff:[I

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result v17

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    aget-object v0, v0, v9

    aget-object v18, v0, v8

    move-object/from16 v0, p0

    move v1, v14

    move v2, v15

    move v3, v12

    move-object/from16 v19, v4

    move/from16 v4, v17

    move/from16 p1, v5

    move-object/from16 v5, v18

    move/from16 v17, v8

    move/from16 v8, p1

    move/from16 v18, v13

    const/4 v13, 0x0

    move/from16 v9, v16

    invoke-virtual/range {v0 .. v9}, Lorg/jcodec/codecs/h264/decode/SliceReader;->read16x16AC(ZZII[IIIII)I

    move-result v0

    aput v0, v19, v17

    goto :goto_1

    :cond_0
    move/from16 p1, v5

    move/from16 v17, v8

    move/from16 v18, v13

    const/4 v13, 0x0

    iget-object v0, v10, Lorg/jcodec/codecs/h264/decode/SliceReader;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v0, :cond_1

    move/from16 v0, p1

    invoke-virtual {v10, v13, v0, v7}, Lorg/jcodec/codecs/h264/decode/SliceReader;->setZeroCoeff(III)V

    :cond_1
    :goto_1
    add-int/lit8 v8, v17, 0x1

    move/from16 v13, v18

    const/4 v9, 0x0

    goto :goto_0

    :cond_2
    iget-object v0, v10, Lorg/jcodec/codecs/h264/decode/SliceReader;->chromaFormat:Lorg/jcodec/common/model/ColorSpace;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->MONO:Lorg/jcodec/common/model/ColorSpace;

    if-eq v0, v1, :cond_3

    invoke-virtual {v10, v11, v14, v15, v12}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readChromaResidual(Lorg/jcodec/codecs/h264/decode/MBlock;ZZI)V

    :cond_3
    return-void
.end method

.method public readIntra8x16(Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/decode/MBlock;)V
    .locals 26

    move-object/from16 v14, p0

    move-object/from16 v15, p1

    move-object/from16 v13, p2

    move-object/from16 v12, p3

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result v16

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbY(I)I

    move-result v17

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->leftAvailable(I)Z

    move-result v18

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topAvailable(I)Z

    move-result v19

    const/16 v20, 0x0

    const/4 v11, 0x0

    :goto_0
    const/4 v8, 0x2

    const/4 v10, 0x1

    if-ge v11, v8, :cond_2

    invoke-static {v15, v11}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->numRef:[I

    aget v0, v0, v11

    if-le v0, v10, :cond_0

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v9, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx1:[I

    iget-object v3, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v4, v0, v16

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aget-object v5, v0, v20

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    shl-int/lit8 v1, v16, 0x1

    aget-object v6, v0, v1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x2

    const/16 v24, 0x4

    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v19

    move-object/from16 v7, p1

    move/from16 v8, v16

    move-object/from16 v25, v9

    move/from16 v9, v21

    move/from16 v10, v22

    move/from16 v21, v11

    move/from16 v11, v23

    move/from16 v12, v24

    move-object v15, v13

    move/from16 v13, v21

    invoke-virtual/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readRefIdx(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v25, v13

    goto :goto_1

    :cond_0
    move-object v15, v13

    move v13, v11

    :goto_1
    invoke-static {v15, v13}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->numRef:[I

    aget v0, v0, v13

    const/4 v9, 0x1

    if-le v0, v9, :cond_1

    move-object/from16 v12, p3

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v11, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx2:[I

    const/4 v1, 0x1

    iget-object v3, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v4, v0, v16

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    shl-int/lit8 v2, v16, 0x1

    add-int/2addr v2, v9

    aget-object v6, v0, v2

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/16 v21, 0x2

    const/16 v22, 0x4

    move-object/from16 v0, p0

    move/from16 v2, v19

    move-object/from16 v5, p1

    move-object/from16 v7, p2

    move/from16 v8, v16

    move-object/from16 v23, v11

    move/from16 v11, v21

    move/from16 v12, v22

    move/from16 v21, v13

    invoke-virtual/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readRefIdx(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v0

    aput v0, v23, v21

    goto :goto_2

    :cond_1
    move/from16 v21, v13

    :goto_2
    add-int/lit8 v11, v21, 0x1

    move-object/from16 v12, p3

    move-object v13, v15

    move-object/from16 v15, p1

    goto/16 :goto_0

    :cond_2
    move-object v15, v13

    const/4 v9, 0x1

    const/4 v10, 0x0

    :goto_3
    if-ge v10, v8, :cond_3

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move/from16 v2, v16

    move/from16 v3, v18

    move/from16 v4, v19

    move v5, v10

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readPredInter8x16(Lorg/jcodec/codecs/h264/decode/MBlock;IZZILorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_3
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move/from16 v2, v18

    move/from16 v3, v19

    move/from16 v4, v16

    move/from16 v5, v17

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readResidualInter(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    shl-int/lit8 v1, v16, 0x1

    aput-object p1, v0, v1

    add-int/2addr v1, v9

    iget-object v2, v14, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object p2, v2, v9

    aput-object p2, v2, v20

    aput-object p2, v0, v1

    return-void
.end method

.method public readIntraNxN(Lorg/jcodec/codecs/h264/decode/MBlock;)V
    .locals 19

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result v10

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbY(I)I

    move-result v11

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->leftAvailable(I)Z

    move-result v12

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topAvailable(I)Z

    move-result v13

    const/4 v7, 0x0

    iput-boolean v7, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    iget-boolean v0, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->transform8x8:Z

    if-eqz v0, :cond_0

    iget-object v3, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v4, v0, v10

    iget-boolean v5, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->tf8x8Left:Z

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->tf8x8Top:[Z

    aget-boolean v6, v0, v10

    move-object/from16 v0, p0

    move v1, v12

    move v2, v13

    invoke-virtual/range {v0 .. v6}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readTransform8x8Flag(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;ZZ)Z

    move-result v0

    iput-boolean v0, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    :cond_0
    iget-boolean v0, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    const/4 v14, 0x4

    if-nez v0, :cond_1

    const/4 v15, 0x0

    :goto_0
    const/16 v0, 0x10

    if-ge v15, v0, :cond_2

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->MB_BLK_OFF_LEFT:[I

    aget v5, v0, v15

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->MB_BLK_OFF_TOP:[I

    aget v6, v0, v15

    iget-object v7, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->lumaModes:[I

    iget-object v3, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v4, v0, v10

    move-object/from16 v0, p0

    move v1, v12

    move v2, v13

    move-object/from16 v16, v7

    move v7, v10

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readPredictionI4x4Block(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;III)I

    move-result v0

    aput v0, v16, v15

    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    :cond_1
    const/4 v15, 0x0

    :goto_1
    if-ge v15, v14, :cond_2

    and-int/lit8 v0, v15, 0x1

    shl-int/lit8 v16, v0, 0x1

    and-int/lit8 v17, v15, 0x2

    iget-object v7, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->lumaModes:[I

    iget-object v3, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v4, v0, v10

    move-object/from16 v0, p0

    move v1, v12

    move v2, v13

    move/from16 v5, v16

    move/from16 v6, v17

    move-object/from16 v18, v7

    move v7, v10

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readPredictionI4x4Block(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;III)I

    move-result v0

    aput v0, v18, v15

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->i4x4PredLeft:[I

    add-int/lit8 v1, v17, 0x1

    aget v2, v0, v17

    aput v2, v0, v1

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->i4x4PredTop:[I

    shl-int/lit8 v1, v10, 0x2

    add-int v1, v1, v16

    add-int/lit8 v2, v1, 0x1

    aget v1, v0, v1

    aput v1, v0, v2

    add-int/lit8 v15, v15, 0x1

    goto :goto_1

    :cond_2
    invoke-virtual {v8, v10, v12, v13}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readChromaPredMode(IZZ)I

    move-result v0

    iput v0, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->chromaPredictionMode:I

    iget v0, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftCBPLuma:I

    iget v1, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftCBPChroma:I

    shl-int/2addr v1, v14

    or-int v3, v0, v1

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->topCBPLuma:[I

    aget v0, v0, v10

    iget-object v1, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->topCBPChroma:[I

    aget v1, v1, v10

    shl-int/2addr v1, v14

    or-int v4, v0, v1

    iget-object v5, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v6, v0, v10

    move-object/from16 v0, p0

    move v1, v12

    move v2, v13

    invoke-virtual/range {v0 .. v6}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readCodedBlockPatternIntra(ZZIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result v0

    iput v0, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->_cbp:I

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result v0

    if-gtz v0, :cond_3

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpChroma()I

    move-result v0

    if-lez v0, :cond_4

    :cond_3
    iget-object v0, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->prevMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    invoke-virtual {v8, v0}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBQpDelta(Lorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result v0

    iput v0, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->mbQPDelta:I

    :cond_4
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v13

    move v4, v10

    move v5, v11

    invoke-virtual/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readResidualLuma(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/SliceReader;->chromaFormat:Lorg/jcodec/common/model/ColorSpace;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->MONO:Lorg/jcodec/common/model/ColorSpace;

    if-eq v0, v1, :cond_5

    invoke-virtual {v8, v9, v12, v13, v10}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readChromaResidual(Lorg/jcodec/codecs/h264/decode/MBlock;ZZI)V

    :cond_5
    return-void
.end method

.method public readLumaAC(ZZILorg/jcodec/codecs/h264/io/model/MBType;II[III)I
    .locals 13

    move-object v0, p0

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    const/4 v4, 0x1

    and-int/lit8 v5, p6, 0x1

    add-int v5, p5, v5

    if-nez p8, :cond_1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v6, 0x1

    :goto_1
    if-nez p8, :cond_2

    iget-object v7, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    goto :goto_2

    :cond_2
    move-object/from16 v7, p4

    :goto_2
    if-nez p9, :cond_4

    if-eqz p2, :cond_3

    goto :goto_3

    :cond_3
    const/4 v8, 0x0

    goto :goto_4

    :cond_4
    :goto_3
    const/4 v8, 0x1

    :goto_4
    if-nez p9, :cond_5

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v2, v2, p3

    move-object v9, v2

    goto :goto_5

    :cond_5
    move-object/from16 v9, p4

    :goto_5
    const/4 v10, 0x0

    const/16 v11, 0x10

    sget-object v12, Lorg/jcodec/codecs/h264/H264Const;->identityMapping16:[I

    move-object v2, v3

    move-object/from16 v3, p7

    move v4, v5

    move/from16 v5, p9

    invoke-virtual/range {v1 .. v12}, Lorg/jcodec/codecs/h264/io/CAVLC;->readACBlock(Lorg/jcodec/common/io/BitReader;[IIIZLorg/jcodec/codecs/h264/io/model/MBType;ZLorg/jcodec/codecs/h264/io/model/MBType;II[I)I

    move-result v1

    return v1
.end method

.method public readLumaAC8x8(II[I)I
    .locals 9

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    sget-object v2, Lorg/jcodec/codecs/h264/io/CABAC$BlockType;->LUMA_64:Lorg/jcodec/codecs/h264/io/CABAC$BlockType;

    const/4 v4, 0x0

    const/16 v5, 0x40

    sget-object v6, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->zigzag8x8:[I

    sget-object v7, Lorg/jcodec/codecs/h264/H264Const;->sig_coeff_map_8x8:[I

    sget-object v8, Lorg/jcodec/codecs/h264/H264Const;->last_sig_coeff_map_8x8:[I

    move-object v3, p3

    invoke-virtual/range {v0 .. v8}, Lorg/jcodec/codecs/h264/io/CABAC;->readCoeffs(Lorg/jcodec/codecs/common/biari/MDecoder;Lorg/jcodec/codecs/h264/io/CABAC$BlockType;[III[I[I[I)I

    move-result p3

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/codecs/h264/io/CABAC;->setCodedBlock(II)V

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1, p2}, Lorg/jcodec/codecs/h264/io/CABAC;->setCodedBlock(II)V

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/codecs/h264/io/CABAC;->setCodedBlock(II)V

    iget-object p1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    invoke-virtual {p1, v1, p2}, Lorg/jcodec/codecs/h264/io/CABAC;->setCodedBlock(II)V

    return p3
.end method

.method readMBQpDelta(Lorg/jcodec/codecs/h264/io/model/MBType;)I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v0, :cond_0

    iget-object p1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    const-string v0, "mb_qp_delta"

    invoke-static {p1, v0}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->readSE(Lorg/jcodec/common/io/BitReader;Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    invoke-virtual {v0, v1, p1}, Lorg/jcodec/codecs/h264/io/CABAC;->readMBQpDelta(Lorg/jcodec/codecs/common/biari/MDecoder;Lorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result p1

    :goto_0
    return p1
.end method

.method public readMBSkipFlag(Lorg/jcodec/codecs/h264/io/model/SliceType;ZZI)Z
    .locals 6

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lorg/jcodec/codecs/h264/io/CABAC;->readMBSkipFlag(Lorg/jcodec/codecs/common/biari/MDecoder;Lorg/jcodec/codecs/h264/io/model/SliceType;ZZI)Z

    move-result p1

    return p1
.end method

.method public readMBTypeB(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)I
    .locals 6

    iget-object p1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean p1, p1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    const-string p2, "MB: mb_type"

    invoke-static {p1, p2}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->readUEtrace(Lorg/jcodec/common/io/BitReader;Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    move-object v2, p4

    move-object v3, p5

    move v4, p2

    move v5, p3

    invoke-virtual/range {v0 .. v5}, Lorg/jcodec/codecs/h264/io/CABAC;->readMBTypeB(Lorg/jcodec/codecs/common/biari/MDecoder;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;ZZ)I

    move-result p1

    :goto_0
    return p1
.end method

.method public readMBTypeP()I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    const-string v1, "MB: mb_type"

    invoke-static {v0, v1}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->readUEtrace(Lorg/jcodec/common/io/BitReader;Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    invoke-virtual {v0, v1}, Lorg/jcodec/codecs/h264/io/CABAC;->readMBTypeP(Lorg/jcodec/codecs/common/biari/MDecoder;)I

    move-result v0

    :goto_0
    return v0
.end method

.method public readMBlock(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/codecs/h264/io/model/SliceType;)V
    .locals 2

    sget-object v0, Lorg/jcodec/codecs/h264/io/model/SliceType;->I:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne p2, v0, :cond_0

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBlockI(Lorg/jcodec/codecs/h264/decode/MBlock;)V

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/h264/io/model/SliceType;->P:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne p2, v0, :cond_1

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBlockP(Lorg/jcodec/codecs/h264/decode/MBlock;)V

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBlockB(Lorg/jcodec/codecs/h264/decode/MBlock;)V

    :goto_0
    iget-object p2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {p2, v0}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result p2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topCBPLuma:[I

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result v1

    iput v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftCBPLuma:I

    aput v1, v0, p2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topCBPChroma:[I

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpChroma()I

    move-result v1

    iput v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftCBPChroma:I

    aput v1, v0, p2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->tf8x8Top:[Z

    iget-boolean p1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    aput-boolean p1, v0, p2

    iput-boolean p1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->tf8x8Left:Z

    return-void
.end method

.method public readMBlock8x8(Lorg/jcodec/codecs/h264/decode/MBlock;)V
    .locals 15

    move-object v7, p0

    move-object/from16 v8, p1

    iget-object v0, v7, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result v9

    iget-object v0, v7, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbY(I)I

    move-result v10

    iget-object v0, v7, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->leftAvailable(I)Z

    move-result v11

    iget-object v0, v7, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topAvailable(I)Z

    move-result v12

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v13, 0x0

    if-eq v0, v1, :cond_1

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8ref0:Lorg/jcodec/codecs/h264/io/model/MBType;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0, v8, v9, v11, v12}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readPrediction8x8B(Lorg/jcodec/codecs/h264/decode/MBlock;IZZ)V

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bSubMbTypes:[I

    iget-object v1, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v1, v1, v13

    aget v0, v0, v1

    if-nez v0, :cond_2

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bSubMbTypes:[I

    iget-object v1, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v1, v1, v4

    aget v0, v0, v1

    if-nez v0, :cond_2

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bSubMbTypes:[I

    iget-object v1, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v1, v1, v3

    aget v0, v0, v1

    if-nez v0, :cond_2

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bSubMbTypes:[I

    iget-object v1, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v1, v1, v2

    aget v0, v0, v1

    if-nez v0, :cond_2

    goto :goto_1

    :cond_1
    :goto_0
    invoke-direct {p0, v8, v9, v11, v12}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readPrediction8x8P(Lorg/jcodec/codecs/h264/decode/MBlock;IZZ)V

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v0, v0, v13

    if-nez v0, :cond_2

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v0, v0, v4

    if-nez v0, :cond_2

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v0, v0, v3

    if-nez v0, :cond_2

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v0, v0, v2

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    move v14, v4

    iget v0, v7, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftCBPLuma:I

    iget v1, v7, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftCBPChroma:I

    shl-int/lit8 v1, v1, 0x4

    or-int v3, v0, v1

    iget-object v0, v7, Lorg/jcodec/codecs/h264/decode/SliceReader;->topCBPLuma:[I

    aget v0, v0, v9

    iget-object v1, v7, Lorg/jcodec/codecs/h264/decode/SliceReader;->topCBPChroma:[I

    aget v1, v1, v9

    shl-int/lit8 v1, v1, 0x4

    or-int v4, v0, v1

    iget-object v5, v7, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v7, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v6, v0, v9

    move-object v0, p0

    move v1, v11

    move v2, v12

    invoke-virtual/range {v0 .. v6}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readCodedBlockPatternInter(ZZIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result v0

    iput v0, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->_cbp:I

    iput-boolean v13, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    iget-boolean v0, v7, Lorg/jcodec/codecs/h264/decode/SliceReader;->transform8x8:Z

    if-eqz v0, :cond_3

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result v0

    if-eqz v0, :cond_3

    if-eqz v14, :cond_3

    iget-object v3, v7, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, v7, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v4, v0, v9

    iget-boolean v5, v7, Lorg/jcodec/codecs/h264/decode/SliceReader;->tf8x8Left:Z

    iget-object v0, v7, Lorg/jcodec/codecs/h264/decode/SliceReader;->tf8x8Top:[Z

    aget-boolean v6, v0, v9

    move-object v0, p0

    move v1, v11

    move v2, v12

    invoke-virtual/range {v0 .. v6}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readTransform8x8Flag(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;ZZ)Z

    move-result v0

    iput-boolean v0, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    :cond_3
    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result v0

    if-gtz v0, :cond_4

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpChroma()I

    move-result v0

    if-lez v0, :cond_5

    :cond_4
    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->prevMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    invoke-virtual {p0, v0}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBQpDelta(Lorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result v0

    iput v0, v8, Lorg/jcodec/codecs/h264/decode/MBlock;->mbQPDelta:I

    :cond_5
    move-object v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v12

    move v4, v9

    move v5, v10

    invoke-virtual/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readResidualLuma(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V

    invoke-virtual {p0, v8, v11, v12, v9}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readChromaResidual(Lorg/jcodec/codecs/h264/decode/MBlock;ZZI)V

    return-void
.end method

.method public readMBlockBDirect(Lorg/jcodec/codecs/h264/decode/MBlock;)V
    .locals 12

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result v7

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbY(I)I

    move-result v8

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->leftAvailable(I)Z

    move-result v9

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topAvailable(I)Z

    move-result v10

    iget v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftCBPLuma:I

    iget v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftCBPChroma:I

    shl-int/lit8 v1, v1, 0x4

    or-int v3, v0, v1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topCBPLuma:[I

    aget v0, v0, v7

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topCBPChroma:[I

    aget v1, v1, v7

    shl-int/lit8 v1, v1, 0x4

    or-int v4, v0, v1

    iget-object v5, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v6, v0, v7

    move-object v0, p0

    move v1, v9

    move v2, v10

    invoke-virtual/range {v0 .. v6}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readCodedBlockPatternInter(ZZIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result v0

    iput v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->_cbp:I

    const/4 v11, 0x0

    iput-boolean v11, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    iget-boolean v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->transform8x8:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->direct8x8InferenceFlag:Z

    if-eqz v0, :cond_0

    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v4, v0, v7

    iget-boolean v5, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->tf8x8Left:Z

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->tf8x8Top:[Z

    aget-boolean v6, v0, v7

    move-object v0, p0

    move v1, v9

    move v2, v10

    invoke-virtual/range {v0 .. v6}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readTransform8x8Flag(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;ZZ)Z

    move-result v0

    iput-boolean v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result v0

    if-gtz v0, :cond_1

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpChroma()I

    move-result v0

    if-lez v0, :cond_2

    :cond_1
    iget-object v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->prevMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    invoke-virtual {p0, v0}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBQpDelta(Lorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result v0

    iput v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbQPDelta:I

    :cond_2
    move-object v0, p0

    move-object v1, p1

    move v2, v9

    move v3, v10

    move v4, v7

    move v5, v8

    invoke-virtual/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readResidualLuma(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V

    invoke-virtual {p0, p1, v9, v10, v7}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readChromaResidual(Lorg/jcodec/codecs/h264/decode/MBlock;ZZI)V

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/4 v1, 0x1

    shl-int/lit8 v2, v7, 0x1

    add-int/lit8 v3, v2, 0x1

    iget-object v4, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v5, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Direct:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v5, v4, v1

    aput-object v5, v4, v11

    aput-object v5, v0, v3

    aput-object v5, v0, v2

    return-void
.end method

.method readMVD(IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I
    .locals 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v1, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v1, :cond_0

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    const-string v2, "mvd_l0_x"

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->readSE(Lorg/jcodec/common/io/BitReader;Ljava/lang/String;)I

    move-result v1

    return v1

    :cond_0
    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    move/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move-object/from16 v10, p7

    move-object/from16 v11, p8

    move/from16 v12, p9

    move/from16 v13, p10

    move/from16 v14, p11

    move/from16 v15, p12

    move/from16 v16, p13

    move/from16 v17, p14

    invoke-virtual/range {v2 .. v17}, Lorg/jcodec/codecs/h264/io/CABAC;->readMVD(Lorg/jcodec/codecs/common/biari/MDecoder;IZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v1

    return v1
.end method

.method public readMacroblock(Lorg/jcodec/codecs/h264/decode/MBlock;)Z
    .locals 10

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v2, v2, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picHeightInMapUnitsMinus1:I

    add-int/2addr v2, v1

    iget-boolean v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->endOfData:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    iget v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mbSkipRun:I

    if-eqz v3, :cond_1

    :cond_0
    iget v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mbIdx:I

    mul-int v2, v2, v0

    if-lt v3, v2, :cond_2

    :cond_1
    return v4

    :cond_2
    iput v3, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->prevMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iput-object v2, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->prevMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-boolean v2, v2, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->mbAdaptiveFrameFieldFlag:Z

    if-eqz v2, :cond_3

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-boolean v2, v2, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->fieldPicFlag:Z

    if-nez v2, :cond_3

    const/4 v2, 0x1

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    invoke-virtual {v3}, Lorg/jcodec/codecs/h264/io/model/SliceType;->isInter()Z

    move-result v3

    const-string v5, "---------------------- MB (%d,%d) ---------------------"

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v8, 0x2

    if-eqz v3, :cond_6

    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v3, v3, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v3, :cond_6

    iget-boolean v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->prevMbSkipped:Z

    if-nez v3, :cond_4

    iget v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mbSkipRun:I

    if-nez v3, :cond_4

    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    const-string v9, "mb_skip_run"

    invoke-static {v3, v9}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->readUEtrace(Lorg/jcodec/common/io/BitReader;Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mbSkipRun:I

    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    invoke-static {v3}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->moreRBSPData(Lorg/jcodec/common/io/BitReader;)Z

    move-result v3

    if-nez v3, :cond_4

    iput-boolean v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->endOfData:Z

    :cond_4
    iget v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mbSkipRun:I

    if-lez v3, :cond_5

    sub-int/2addr v3, v1

    iput v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mbSkipRun:I

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mbIdx:I

    invoke-interface {v2, v3}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getAddress(I)I

    move-result v2

    iput-boolean v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->prevMbSkipped:Z

    iput-object v7, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->prevMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    new-array v3, v6, [Ljava/lang/Object;

    aput-object v5, v3, v4

    rem-int v5, v2, v0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v1

    div-int/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v8

    invoke-static {v3}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    iput-boolean v1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->skipped:Z

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget p1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, p1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result p1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    iput-object v7, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v7, v0, p1

    shl-int/2addr p1, v1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    add-int/lit8 v3, p1, 0x1

    sget-object v5, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v5, v2, v3

    aput-object v5, v2, p1

    aput-object v5, v0, v1

    aput-object v5, v0, v4

    iget p1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mbIdx:I

    add-int/2addr p1, v1

    iput p1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mbIdx:I

    return v1

    :cond_5
    iput-boolean v4, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->prevMbSkipped:Z

    :cond_6
    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v9, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mbIdx:I

    invoke-interface {v3, v9}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getAddress(I)I

    move-result v3

    rem-int v9, v3, v0

    div-int/2addr v3, v0

    new-array v0, v6, [Ljava/lang/Object;

    aput-object v5, v0, v4

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v0, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v8

    invoke-static {v0}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    invoke-virtual {v0}, Lorg/jcodec/codecs/h264/io/model/SliceType;->isIntra()Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v5, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mbIdx:I

    invoke-interface {v3, v5}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->leftAvailable(I)Z

    move-result v3

    iget-object v5, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v6, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mbIdx:I

    invoke-interface {v5, v6}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topAvailable(I)Z

    move-result v5

    invoke-virtual {p0, v0, v3, v5, v9}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBSkipFlag(Lorg/jcodec/codecs/h264/io/model/SliceType;ZZI)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_1

    :cond_7
    iput-object v7, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->prevMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iput-boolean v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->prevMbSkipped:Z

    iput-boolean v1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->skipped:Z

    shl-int/lit8 v0, v9, 0x1

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeLeft:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->predModeTop:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    add-int/lit8 v5, v0, 0x1

    sget-object v6, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v6, v3, v5

    aput-object v6, v3, v0

    aput-object v6, v2, v1

    aput-object v6, v2, v4

    goto :goto_3

    :cond_8
    :goto_1
    if-eqz v2, :cond_a

    iget v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mbIdx:I

    rem-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_9

    rem-int/2addr v0, v8

    if-ne v0, v1, :cond_a

    iget-boolean v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->prevMbSkipped:Z

    if-eqz v0, :cond_a

    :cond_9
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    const-string v2, "mb_field_decoding_flag"

    invoke-static {v0, v2}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->readBool(Lorg/jcodec/common/io/BitReader;Ljava/lang/String;)Z

    move-result v0

    goto :goto_2

    :cond_a
    const/4 v0, 0x0

    :goto_2
    iput-boolean v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->fieldDecoding:Z

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    invoke-virtual {p0, p1, v0}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMBlock(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/codecs/h264/io/model/SliceType;)V

    iget-object v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iput-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->prevMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    :goto_3
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    invoke-virtual {v0}, Lorg/jcodec/codecs/common/biari/MDecoder;->decodeFinalBin()I

    move-result v0

    if-eq v0, v1, :cond_c

    :cond_b
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v0, :cond_d

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    invoke-static {v0}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->moreRBSPData(Lorg/jcodec/common/io/BitReader;)Z

    move-result v0

    if-nez v0, :cond_d

    :cond_c
    const/4 v4, 0x1

    :cond_d
    iput-boolean v4, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->endOfData:Z

    iget v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mbIdx:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mbIdx:I

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v3, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v2, v3}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result v2

    iget-object p1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iput-object p1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object p1, v0, v2

    return v1
.end method

.method readPredictionI4x4Block(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;III)I
    .locals 1

    const/4 v0, 0x2

    if-nez p1, :cond_0

    if-lez p5, :cond_1

    :cond_0
    if-nez p2, :cond_2

    if-lez p6, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x2

    goto :goto_5

    :cond_2
    :goto_0
    sget-object p1, Lorg/jcodec/codecs/h264/io/model/MBType;->I_NxN:Lorg/jcodec/codecs/h264/io/model/MBType;

    if-eq p4, p1, :cond_4

    if-lez p6, :cond_3

    goto :goto_1

    :cond_3
    const/4 p1, 0x2

    goto :goto_2

    :cond_4
    :goto_1
    iget-object p1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->i4x4PredTop:[I

    shl-int/lit8 p2, p7, 0x2

    add-int/2addr p2, p5

    aget p1, p1, p2

    :goto_2
    sget-object p2, Lorg/jcodec/codecs/h264/io/model/MBType;->I_NxN:Lorg/jcodec/codecs/h264/io/model/MBType;

    if-eq p3, p2, :cond_6

    if-lez p5, :cond_5

    goto :goto_3

    :cond_5
    const/4 p2, 0x2

    goto :goto_4

    :cond_6
    :goto_3
    iget-object p2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->i4x4PredLeft:[I

    aget p2, p2, p6

    :goto_4
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    :goto_5
    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/decode/SliceReader;->prev4x4PredMode()Z

    move-result p2

    if-nez p2, :cond_8

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/decode/SliceReader;->rem4x4PredMode()I

    move-result p2

    if-ge p2, p1, :cond_7

    const/4 p1, 0x0

    goto :goto_6

    :cond_7
    const/4 p1, 0x1

    :goto_6
    add-int/2addr p1, p2

    :cond_8
    iget-object p2, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->i4x4PredTop:[I

    shl-int/lit8 p3, p7, 0x2

    add-int/2addr p3, p5

    iget-object p4, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->i4x4PredLeft:[I

    aput p1, p4, p6

    aput p1, p2, p3

    return p1
.end method

.method readRefIdx(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I
    .locals 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v1, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v1, :cond_0

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->numRef:[I

    aget v2, v2, p13

    add-int/lit8 v2, v2, -0x1

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->readTE(Lorg/jcodec/common/io/BitReader;I)I

    move-result v1

    return v1

    :cond_0
    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v4, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    move/from16 v5, p1

    move/from16 v6, p2

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    move-object/from16 v11, p7

    move/from16 v12, p8

    move/from16 v13, p9

    move/from16 v14, p10

    move/from16 v15, p11

    move/from16 v16, p12

    move/from16 v17, p13

    invoke-virtual/range {v3 .. v17}, Lorg/jcodec/codecs/h264/io/CABAC;->readRefIdx(Lorg/jcodec/codecs/common/biari/MDecoder;ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIII)I

    move-result v1

    return v1
.end method

.method readResidualAC(ZZILorg/jcodec/codecs/h264/io/model/MBType;IIIII[I)I
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v1, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    const/4 v15, 0x1

    const/16 v16, 0x0

    if-nez v1, :cond_7

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    invoke-virtual {v1}, Lorg/jcodec/common/io/BitReader;->remaining()I

    move-result v1

    if-gtz v1, :cond_0

    return v16

    :cond_0
    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    aget-object v1, v1, v16

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    if-nez p6, :cond_2

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v6, 0x1

    :goto_1
    if-nez p6, :cond_3

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    move-object v7, v3

    goto :goto_2

    :cond_3
    move-object/from16 v7, p4

    :goto_2
    if-nez p7, :cond_5

    if-eqz p2, :cond_4

    goto :goto_3

    :cond_4
    const/4 v8, 0x0

    goto :goto_4

    :cond_5
    :goto_3
    const/4 v8, 0x1

    :goto_4
    if-nez p7, :cond_6

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v3, v3, p3

    move-object v9, v3

    goto :goto_5

    :cond_6
    move-object/from16 v9, p4

    :goto_5
    const/4 v10, 0x0

    const/16 v11, 0x10

    sget-object v12, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->zigzag4x4:[I

    move-object/from16 v3, p10

    move/from16 v4, p8

    move/from16 v5, p7

    invoke-virtual/range {v1 .. v12}, Lorg/jcodec/codecs/h264/io/CAVLC;->readACBlock(Lorg/jcodec/common/io/BitReader;[IIIZLorg/jcodec/codecs/h264/io/model/MBType;ZLorg/jcodec/codecs/h264/io/model/MBType;II[I)I

    move-result v1

    return v1

    :cond_7
    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    sget-object v3, Lorg/jcodec/codecs/h264/io/CABAC$BlockType;->LUMA_16:Lorg/jcodec/codecs/h264/io/CABAC$BlockType;

    const/4 v6, 0x0

    iget-object v7, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftMBType:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v4, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topMBType:[Lorg/jcodec/codecs/h264/io/model/MBType;

    aget-object v8, v4, p3

    iget v11, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->leftCBPLuma:I

    iget-object v4, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->topCBPLuma:[I

    aget v12, v4, p3

    move/from16 v4, p8

    move/from16 v5, p7

    move/from16 v9, p1

    move/from16 v10, p2

    move/from16 v13, p5

    move-object/from16 v14, p4

    invoke-virtual/range {v1 .. v14}, Lorg/jcodec/codecs/h264/io/CABAC;->readCodedBlockFlagLumaAC(Lorg/jcodec/codecs/common/biari/MDecoder;Lorg/jcodec/codecs/h264/io/CABAC$BlockType;IIILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;ZZIIILorg/jcodec/codecs/h264/io/model/MBType;)I

    move-result v1

    if-ne v1, v15, :cond_8

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    sget-object v3, Lorg/jcodec/codecs/h264/io/CABAC$BlockType;->LUMA_16:Lorg/jcodec/codecs/h264/io/CABAC$BlockType;

    const/4 v4, 0x0

    const/16 v5, 0x10

    sget-object v6, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->zigzag4x4:[I

    sget-object v7, Lorg/jcodec/codecs/h264/H264Const;->identityMapping16:[I

    sget-object v8, Lorg/jcodec/codecs/h264/H264Const;->identityMapping16:[I

    move-object/from16 p1, v1

    move-object/from16 p2, v2

    move-object/from16 p3, v3

    move-object/from16 p4, p10

    move/from16 p5, v4

    move/from16 p6, v5

    move-object/from16 p7, v6

    move-object/from16 p8, v7

    move-object/from16 p9, v8

    invoke-virtual/range {p1 .. p9}, Lorg/jcodec/codecs/h264/io/CABAC;->readCoeffs(Lorg/jcodec/codecs/common/biari/MDecoder;Lorg/jcodec/codecs/h264/io/CABAC$BlockType;[III[I[I[I)I

    move-result v1

    return v1

    :cond_8
    return v16
.end method

.method public readResidualLuma(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V
    .locals 1

    iget-boolean v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    if-nez v0, :cond_0

    invoke-direct/range {p0 .. p5}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readLuma(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-eqz v0, :cond_1

    invoke-direct {p0, p1, p4, p5}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readLuma8x8CABAC(Lorg/jcodec/codecs/h264/decode/MBlock;II)V

    goto :goto_0

    :cond_1
    invoke-direct/range {p0 .. p5}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readLuma8x8CAVLC(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V

    :goto_0
    return-void
.end method

.method public readSubMBTypeB()I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    const-string v1, "SUB: sub_mb_type"

    invoke-static {v0, v1}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->readUEtrace(Lorg/jcodec/common/io/BitReader;Ljava/lang/String;)I

    move-result v0

    return v0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    invoke-virtual {v0, v1}, Lorg/jcodec/codecs/h264/io/CABAC;->readSubMbTypeB(Lorg/jcodec/codecs/common/biari/MDecoder;)I

    move-result v0

    return v0
.end method

.method public readSubMBTypeP()I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    const-string v1, "SUB: sub_mb_type"

    invoke-static {v0, v1}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->readUEtrace(Lorg/jcodec/common/io/BitReader;Ljava/lang/String;)I

    move-result v0

    return v0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    invoke-virtual {v0, v1}, Lorg/jcodec/codecs/h264/io/CABAC;->readSubMbTypeP(Lorg/jcodec/codecs/common/biari/MDecoder;)I

    move-result v0

    return v0
.end method

.method readTransform8x8Flag(ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;ZZ)Z
    .locals 8

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v0, :cond_0

    iget-object p1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    const-string/jumbo p2, "transform_size_8x8_flag"

    invoke-static {p1, p2}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->readBool(Lorg/jcodec/common/io/BitReader;Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    move v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    move v7, p6

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/io/CABAC;->readTransform8x8Flag(Lorg/jcodec/codecs/common/biari/MDecoder;ZZLorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;ZZ)Z

    move-result p1

    return p1
.end method

.method rem4x4PredMode()I
    .locals 3

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->reader:Lorg/jcodec/common/io/BitReader;

    const/4 v1, 0x3

    const-string v2, "MB: rem_intra4x4_pred_mode"

    invoke-static {v0, v1, v2}, Lorg/jcodec/codecs/h264/decode/CAVLCReader;->readNBit(Lorg/jcodec/common/io/BitReader;ILjava/lang/String;)I

    move-result v0

    return v0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->mDecoder:Lorg/jcodec/codecs/common/biari/MDecoder;

    invoke-virtual {v0, v1}, Lorg/jcodec/codecs/h264/io/CABAC;->rem4x4PredMode(Lorg/jcodec/codecs/common/biari/MDecoder;)I

    move-result v0

    return v0
.end method

.method public savePrevCBP(I)V
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->activePps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cabac:Lorg/jcodec/codecs/h264/io/CABAC;

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/h264/io/CABAC;->setPrevCBP(I)V

    :cond_0
    return-void
.end method

.method public setZeroCoeff(III)V
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceReader;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    aget-object p1, v0, p1

    invoke-virtual {p1, p2, p3}, Lorg/jcodec/codecs/h264/io/CAVLC;->setZeroCoeff(II)V

    return-void
.end method
