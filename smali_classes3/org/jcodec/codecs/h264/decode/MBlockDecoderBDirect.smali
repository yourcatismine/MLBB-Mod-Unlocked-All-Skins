.class public Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;
.super Lorg/jcodec/codecs/h264/decode/MBlockDecoderBase;
.source "MBlockDecoderBDirect.java"


# instance fields
.field private mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;


# direct methods
.method public constructor <init>(Lorg/jcodec/codecs/h264/decode/aso/Mapper;Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/decode/DeblockerInput;ILorg/jcodec/codecs/h264/decode/DecoderState;)V
    .locals 0

    invoke-direct {p0, p2, p3, p4, p5}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBase;-><init>(Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/decode/DeblockerInput;ILorg/jcodec/codecs/h264/decode/DecoderState;)V

    iput-object p1, p0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    return-void
.end method

.method private calcRef(IIIIZZZZI)I
    .locals 0

    const/4 p9, -0x1

    if-eqz p5, :cond_0

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    if-eqz p6, :cond_1

    invoke-static {p2}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result p2

    goto :goto_1

    :cond_1
    const/4 p2, -0x1

    :goto_1
    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->minPos(II)I

    move-result p1

    if-eqz p8, :cond_2

    invoke-static {p3}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result p9

    goto :goto_2

    :cond_2
    if-eqz p7, :cond_3

    invoke-static {p4}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result p9

    :cond_3
    :goto_2
    invoke-direct {p0, p1, p9}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->minPos(II)I

    move-result p1

    return p1
.end method

.method private findPic([Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/io/model/Frame;)I
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    aget-object v2, p1, v1

    if-ne v2, p2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const-string p1, "RefPicList0 shall contain refPicCol"

    invoke-static {p1}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    return v0
.end method

.method private minPos(II)I
    .locals 0

    if-ltz p1, :cond_0

    if-ltz p2, :cond_0

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_0
    return p1
.end method

.method private pred4x4(IILorg/jcodec/codecs/h264/H264Utils$MvList;[Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIIILorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V
    .locals 10

    move v0, p5

    move/from16 v1, p6

    move/from16 v2, p13

    and-int/lit8 v3, v2, 0x3

    shr-int/lit8 v4, v2, 0x2

    shl-int/lit8 v5, p1, 0x2

    add-int/2addr v5, v3

    shl-int/lit8 v3, p2, 0x2

    add-int/2addr v3, v4

    invoke-virtual/range {p11 .. p11}, Lorg/jcodec/codecs/h264/io/model/Frame;->getMvs()Lorg/jcodec/codecs/h264/H264Utils$MvList2D;

    move-result-object v4

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v3, v6}, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->getMv(III)I

    move-result v4

    invoke-static {v4}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result v7

    const/4 v8, -0x1

    const/4 v9, 0x1

    if-ne v7, v8, :cond_0

    invoke-virtual/range {p11 .. p11}, Lorg/jcodec/codecs/h264/io/model/Frame;->getMvs()Lorg/jcodec/codecs/h264/H264Utils$MvList2D;

    move-result-object v4

    invoke-virtual {v4, v5, v3, v9}, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->getMv(III)I

    move-result v4

    :cond_0
    invoke-virtual/range {p11 .. p11}, Lorg/jcodec/codecs/h264/io/model/Frame;->isShortTerm()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v4}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result v3

    if-nez v3, :cond_1

    invoke-static {v4}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v3

    invoke-static {v3}, Lorg/jcodec/common/tools/MathUtil;->abs(I)I

    move-result v3

    shr-int/2addr v3, v9

    if-nez v3, :cond_1

    invoke-static {v4}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v3

    invoke-static {v3}, Lorg/jcodec/common/tools/MathUtil;->abs(I)I

    move-result v3

    shr-int/2addr v3, v9

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v9, 0x0

    :goto_0
    invoke-static {v6, v6, p5}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v3

    invoke-static {v6, v6, v1}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v4

    if-gtz v0, :cond_2

    if-nez v9, :cond_3

    :cond_2
    move/from16 v3, p7

    move/from16 v5, p8

    invoke-static {v3, v5, p5}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v3

    :cond_3
    if-gtz v1, :cond_4

    if-nez v9, :cond_5

    :cond_4
    move/from16 v0, p9

    move/from16 v4, p10

    invoke-static {v0, v4, v1}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v4

    :cond_5
    move-object v0, p3

    invoke-virtual {p3, v2, v3, v4}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setPair(III)V

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->BLK_8x8_IND:[I

    aget v0, v0, v2

    aput-object p12, p4, v0

    return-void
.end method

.method private predTemp4x4([[Lorg/jcodec/codecs/h264/io/model/Frame;IILorg/jcodec/codecs/h264/H264Utils$MvList;I)V
    .locals 10

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    aget-object v2, p1, v1

    const/4 v3, 0x0

    aget-object v2, v2, v3

    and-int/lit8 v4, p5, 0x3

    shr-int/lit8 v5, p5, 0x2

    shl-int/lit8 v6, p2, 0x2

    add-int/2addr v6, v4

    shl-int/lit8 v4, p3, 0x2

    add-int/2addr v4, v5

    invoke-virtual {v2}, Lorg/jcodec/codecs/h264/io/model/Frame;->getMvs()Lorg/jcodec/codecs/h264/H264Utils$MvList2D;

    move-result-object v5

    invoke-virtual {v5, v6, v4, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->getMv(III)I

    move-result v5

    invoke-static {v5}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result v7

    const/4 v8, -0x1

    if-ne v7, v8, :cond_1

    invoke-virtual {v2}, Lorg/jcodec/codecs/h264/io/model/Frame;->getMvs()Lorg/jcodec/codecs/h264/H264Utils$MvList2D;

    move-result-object v5

    invoke-virtual {v5, v6, v4, v1}, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->getMv(III)I

    move-result v5

    invoke-static {v5}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result v4

    if-ne v4, v8, :cond_0

    aget-object p1, p1, v3

    aget-object p1, p1, v3

    const/4 p2, 0x0

    goto :goto_1

    :cond_0
    invoke-virtual {v2}, Lorg/jcodec/codecs/h264/io/model/Frame;->getRefsUsed()[[[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v4

    mul-int p3, p3, v0

    add-int/2addr p3, p2

    aget-object p2, v4, p3

    aget-object p2, p2, v1

    invoke-static {v5}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result p3

    aget-object p2, p2, p3

    aget-object p1, p1, v3

    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->findPic([Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/io/model/Frame;)I

    move-result p1

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Lorg/jcodec/codecs/h264/io/model/Frame;->getRefsUsed()[[[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object v1

    mul-int p3, p3, v0

    add-int/2addr p3, p2

    aget-object p2, v1, p3

    aget-object p2, p2, v3

    invoke-static {v5}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result p3

    aget-object p2, p2, p3

    aget-object p1, p1, v3

    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->findPic([Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/io/model/Frame;)I

    move-result p1

    :goto_0
    move-object v9, p2

    move p2, p1

    move-object p1, v9

    :goto_1
    invoke-virtual {v2}, Lorg/jcodec/codecs/h264/io/model/Frame;->getPOC()I

    move-result p3

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/io/model/Frame;->getPOC()I

    move-result v0

    sub-int/2addr p3, v0

    const/16 v0, -0x80

    const/16 v1, 0x7f

    invoke-static {p3, v0, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p3

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/io/model/Frame;->isShortTerm()Z

    move-result v2

    if-eqz v2, :cond_3

    if-nez p3, :cond_2

    goto :goto_2

    :cond_2
    iget v2, p0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->poc:I

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/io/model/Frame;->getPOC()I

    move-result p1

    sub-int/2addr v2, p1

    invoke-static {v2, v0, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p1

    div-int/lit8 v0, p3, 0x2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    add-int/lit16 v0, v0, 0x4000

    div-int/2addr v0, p3

    mul-int p1, p1, v0

    add-int/lit8 p1, p1, 0x20

    shr-int/lit8 p1, p1, 0x6

    const/16 p3, -0x400

    const/16 v0, 0x3ff

    invoke-static {p1, p3, v0}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p1

    invoke-static {v5}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result p3

    mul-int p3, p3, p1

    add-int/lit16 p3, p3, 0x80

    shr-int/lit8 p3, p3, 0x8

    invoke-static {v5}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v0

    mul-int p1, p1, v0

    add-int/lit16 p1, p1, 0x80

    shr-int/lit8 p1, p1, 0x8

    invoke-static {p3, p1, p2}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result p1

    invoke-virtual {p4, p5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0X(I)I

    move-result p2

    invoke-static {v5}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result p3

    sub-int/2addr p2, p3

    invoke-virtual {p4, p5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0Y(I)I

    move-result p3

    invoke-static {v5}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v0

    sub-int/2addr p3, v0

    invoke-static {p2, p3, v3}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result p2

    invoke-virtual {p4, p5, p1, p2}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setPair(III)V

    goto :goto_3

    :cond_3
    :goto_2
    invoke-static {v5}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result p1

    invoke-static {v5}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result p3

    invoke-static {p1, p3, p2}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result p1

    invoke-virtual {p4, p5, p1, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setPair(III)V

    :goto_3
    return-void
.end method

.method private predictBSpatialDirect([[Lorg/jcodec/codecs/h264/io/model/Frame;IIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;[Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/common/model/Picture;[I)V
    .locals 49

    move-object/from16 v14, p0

    move-object/from16 v15, p8

    move-object/from16 v13, p10

    move-object/from16 v12, p11

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v11, 0x0

    invoke-virtual {v0, v11, v11}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v16

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v10, 0x1

    invoke-virtual {v0, v11, v10}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v27

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    shl-int/lit8 v1, p2, 0x2

    invoke-virtual {v0, v1, v11}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v17

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v0, v1, v10}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v28

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/16 v29, 0x4

    add-int/lit8 v1, v1, 0x4

    invoke-virtual {v0, v1, v11}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v18

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v0, v1, v10}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v30

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTopLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v0, v11, v11}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v19

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTopLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v0, v11, v10}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v31

    move-object/from16 v0, p0

    move/from16 v1, v16

    move/from16 v2, v17

    move/from16 v3, v18

    move/from16 v4, v19

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p2

    invoke-direct/range {v0 .. v9}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->calcRef(IIIIZZZZI)I

    move-result v32

    move/from16 v1, v27

    move/from16 v2, v28

    move/from16 v3, v30

    move/from16 v4, v31

    invoke-direct/range {v0 .. v9}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->calcRef(IIIIZZZZI)I

    move-result v0

    const/4 v9, 0x3

    const/16 v33, 0x5

    const/16 v34, 0x6

    const/16 v35, 0x2

    if-gez v32, :cond_2

    if-gez v0, :cond_2

    const/4 v8, 0x0

    :goto_0
    array-length v0, v12

    if-ge v8, v0, :cond_1

    aget v16, v12, v8

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->BLK8x8_BLOCKS:[[I

    aget-object v0, v0, v16

    const/4 v1, 0x0

    :goto_1
    array-length v2, v0

    if-ge v1, v2, :cond_0

    aget v2, v0, v1

    invoke-virtual {v15, v2, v11, v11}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setPair(III)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v0, p9, v16

    and-int/lit8 v0, v16, 0x1

    shl-int/lit8 v0, v0, 0x5

    shr-int/lit8 v1, v16, 0x1

    shl-int/lit8 v1, v1, 0x5

    iget-object v2, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v3, p1, v11

    aget-object v18, v3, v11

    iget-object v3, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v19, v3, v11

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->BLK_8x8_MB_OFF_LUMA:[I

    aget v20, v3, v16

    shl-int/lit8 v3, p2, 0x6

    add-int v25, v3, v0

    shl-int/lit8 v0, p3, 0x6

    add-int v26, v0, v1

    const/16 v23, 0x8

    const/16 v24, 0x8

    move-object/from16 v17, v2

    move/from16 v21, v25

    move/from16 v22, v26

    invoke-virtual/range {v17 .. v24}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v1, p1, v10

    aget-object v22, v1, v11

    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v23, v1, v10

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->BLK_8x8_MB_OFF_LUMA:[I

    aget v24, v1, v16

    const/16 v27, 0x8

    const/16 v28, 0x8

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v28}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    const/4 v1, 0x0

    const/4 v2, 0x0

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/4 v4, 0x0

    iget-object v5, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v5, v5, v11

    invoke-virtual {v5, v11}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v5

    iget-object v6, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v6, v6, v10

    invoke-virtual {v6, v11}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v6

    sget-object v7, Lorg/jcodec/codecs/h264/H264Const;->BLK_8x8_MB_OFF_LUMA:[I

    aget v7, v7, v16

    const/16 v17, 0x10

    const/16 v18, 0x8

    const/16 v19, 0x8

    invoke-virtual {v13, v11}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v20

    iget v10, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->poc:I

    move/from16 v22, v8

    move/from16 v8, v17

    move/from16 v9, v18

    move/from16 v17, v10

    const/16 v37, 0x1

    move/from16 v10, v19

    move-object/from16 v11, v20

    move-object/from16 v12, p1

    move/from16 v13, v17

    invoke-static/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/PredictionMerger;->mergePrediction(Lorg/jcodec/codecs/h264/io/model/SliceHeader;IILorg/jcodec/codecs/h264/H264Const$PartPred;I[B[BIIII[B[[Lorg/jcodec/codecs/h264/io/model/Frame;I)V

    const/4 v13, 0x3

    new-array v0, v13, [Ljava/lang/Object;

    const-string v1, "DIRECT_8x8 [%d, %d]: (0,0,0), (0,0,0)"

    const/4 v12, 0x0

    aput-object v1, v0, v12

    and-int/lit8 v1, v16, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v37

    shl-int/lit8 v1, v16, 0x1

    and-int/lit8 v1, v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v35

    invoke-static {v0}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    add-int/lit8 v8, v22, 0x1

    move-object/from16 v13, p10

    move-object/from16 v12, p11

    const/4 v9, 0x3

    const/4 v10, 0x1

    const/4 v11, 0x0

    goto/16 :goto_0

    :cond_1
    return-void

    :cond_2
    const/4 v12, 0x0

    const/4 v13, 0x3

    const/16 v37, 0x1

    const/4 v10, 0x0

    move/from16 v1, v16

    move/from16 v2, v17

    move/from16 v3, v18

    move/from16 v4, v19

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p7

    move/from16 v8, p6

    move/from16 v9, v32

    invoke-static/range {v1 .. v10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v36

    const/4 v10, 0x1

    invoke-static/range {v1 .. v10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v16

    const/16 v26, 0x0

    move/from16 v17, v27

    move/from16 v18, v28

    move/from16 v19, v30

    move/from16 v20, v31

    move/from16 v21, p4

    move/from16 v22, p5

    move/from16 v23, p7

    move/from16 v24, p6

    move/from16 v25, v0

    invoke-static/range {v17 .. v26}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v38

    const/16 v26, 0x1

    invoke-static/range {v17 .. v26}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v17

    aget-object v1, p1, v37

    aget-object v18, v1, v12

    if-ltz v32, :cond_3

    if-ltz v0, :cond_3

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    goto :goto_2

    :cond_3
    if-ltz v32, :cond_4

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    goto :goto_2

    :cond_4
    sget-object v1, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    :goto_2
    move-object/from16 v19, v1

    move-object/from16 v10, p11

    const/4 v11, 0x0

    :goto_3
    array-length v1, v10

    if-ge v11, v1, :cond_d

    aget v9, v10, v11

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->BLK8x8_BLOCKS:[[I

    aget-object v1, v1, v9

    aget v8, v1, v12

    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-boolean v1, v1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->direct8x8InferenceFlag:Z

    const/16 v7, 0x8

    const/16 v20, 0x7

    if-nez v1, :cond_8

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->BLK8x8_BLOCKS:[[I

    aget-object v9, v1, v9

    const/4 v6, 0x0

    :goto_4
    array-length v1, v9

    if-ge v6, v1, :cond_7

    aget v5, v9, v6

    move v4, v0

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p8

    move/from16 p4, v4

    move-object/from16 v4, p9

    move/from16 p5, v5

    move/from16 v5, v32

    move/from16 v21, v6

    move/from16 v6, p4

    const/16 v14, 0x8

    move/from16 v7, v36

    move/from16 v39, v8

    move/from16 v8, v16

    move-object/from16 v22, v9

    move/from16 v9, v38

    move/from16 v10, v17

    move/from16 v23, v11

    move-object/from16 v11, v18

    move-object/from16 v12, v19

    const/16 v24, 0x3

    move/from16 v13, p5

    invoke-direct/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->pred4x4(IILorg/jcodec/codecs/h264/H264Utils$MvList;[Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIIILorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V

    move/from16 v0, p5

    and-int/lit8 v1, v0, 0x3

    shr-int/lit8 v2, v0, 0x2

    new-array v3, v14, [Ljava/lang/Object;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "DIRECT_4x4 [%d, %d]: (%d,%d,%d), (%d,%d,"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v13, p4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v12, 0x0

    aput-object v4, v3, v12

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v37

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v35

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0X(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v24

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0Y(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v29

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v33

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1X(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v34

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1Y(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v20

    invoke-static {v3}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    shl-int/lit8 v3, p2, 0x6

    shl-int/lit8 v1, v1, 0x4

    add-int/2addr v3, v1

    shl-int/lit8 v1, p3, 0x6

    shl-int/lit8 v2, v2, 0x4

    add-int/2addr v1, v2

    const/16 v25, 0x8

    move-object/from16 v14, p0

    if-ltz v32, :cond_5

    iget-object v4, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v2, p1, v12

    aget-object v5, v2, v32

    iget-object v2, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v6, v2, v12

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->BLK_4x4_MB_OFF_LUMA:[I

    aget v7, v2, v0

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0X(I)I

    move-result v2

    add-int v8, v3, v2

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0Y(I)I

    move-result v2

    add-int v9, v1, v2

    const/4 v10, 0x4

    const/4 v11, 0x4

    invoke-virtual/range {v4 .. v11}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    :cond_5
    if-ltz v13, :cond_6

    iget-object v2, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v4, p1, v37

    aget-object v41, v4, v13

    iget-object v4, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v42, v4, v37

    sget-object v4, Lorg/jcodec/codecs/h264/H264Const;->BLK_4x4_MB_OFF_LUMA:[I

    aget v43, v4, v0

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1X(I)I

    move-result v4

    add-int v44, v3, v4

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1Y(I)I

    move-result v0

    add-int v45, v1, v0

    const/16 v46, 0x4

    const/16 v47, 0x4

    move-object/from16 v40, v2

    invoke-virtual/range {v40 .. v47}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    :cond_6
    add-int/lit8 v6, v21, 0x1

    move-object/from16 v10, p11

    move v0, v13

    move-object/from16 v9, v22

    move/from16 v11, v23

    move/from16 v8, v39

    const/16 v7, 0x8

    const/4 v13, 0x3

    goto/16 :goto_4

    :cond_7
    move/from16 v23, v11

    const/16 v24, 0x3

    move/from16 v21, v0

    move v0, v8

    const/4 v13, 0x0

    goto/16 :goto_5

    :cond_8
    move v13, v0

    move/from16 v39, v8

    move/from16 v23, v11

    const/16 v24, 0x3

    const/16 v25, 0x8

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->BLK_INV_MAP:[I

    mul-int/lit8 v1, v9, 0x5

    aget v11, v0, v1

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p8

    move-object/from16 v4, p9

    move/from16 v5, v32

    move v6, v13

    move/from16 v7, v36

    move/from16 v8, v16

    move v10, v9

    move/from16 v9, v38

    move/from16 v48, v10

    move/from16 v10, v17

    move/from16 p4, v11

    move-object/from16 v11, v18

    move-object/from16 v12, v19

    move/from16 v21, v13

    move/from16 v13, p4

    invoke-direct/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->pred4x4(IILorg/jcodec/codecs/h264/H264Utils$MvList;[Lorg/jcodec/codecs/h264/H264Const$PartPred;IIIIIILorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V

    move/from16 v1, p4

    move/from16 v0, v48

    invoke-direct {v14, v15, v0, v1}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->propagatePred(Lorg/jcodec/codecs/h264/H264Utils$MvList;II)V

    move/from16 v0, v39

    and-int/lit8 v1, v0, 0x3

    shr-int/lit8 v2, v0, 0x2

    const/16 v3, 0x9

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "DIRECT_8x8 [%d, %d]: (%d,%d,%d), (%d,%d,%d)"

    const/4 v13, 0x0

    aput-object v4, v3, v13

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v37

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v35

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0X(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v24

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0Y(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v29

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v33

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1X(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v34

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1Y(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v20

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v25

    invoke-static {v3}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    shl-int/lit8 v3, p2, 0x6

    shl-int/lit8 v1, v1, 0x4

    add-int/2addr v3, v1

    shl-int/lit8 v1, p3, 0x6

    shl-int/lit8 v2, v2, 0x4

    add-int/2addr v1, v2

    if-ltz v32, :cond_9

    iget-object v4, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v2, p1, v13

    aget-object v5, v2, v32

    iget-object v2, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v6, v2, v13

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->BLK_4x4_MB_OFF_LUMA:[I

    aget v7, v2, v0

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0X(I)I

    move-result v2

    add-int v8, v3, v2

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0Y(I)I

    move-result v2

    add-int v9, v1, v2

    const/16 v10, 0x8

    const/16 v11, 0x8

    invoke-virtual/range {v4 .. v11}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    :cond_9
    if-ltz v21, :cond_a

    iget-object v2, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v4, p1, v37

    aget-object v40, v4, v21

    iget-object v4, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v41, v4, v37

    sget-object v4, Lorg/jcodec/codecs/h264/H264Const;->BLK_4x4_MB_OFF_LUMA:[I

    aget v42, v4, v0

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1X(I)I

    move-result v4

    add-int v43, v3, v4

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1Y(I)I

    move-result v3

    add-int v44, v1, v3

    const/16 v45, 0x8

    const/16 v46, 0x8

    move-object/from16 v39, v2

    invoke-virtual/range {v39 .. v46}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    :cond_a
    :goto_5
    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0R(I)I

    move-result v2

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1R(I)I

    move-result v3

    if-ltz v32, :cond_c

    if-ltz v21, :cond_b

    sget-object v4, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    goto :goto_6

    :cond_b
    sget-object v4, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    goto :goto_6

    :cond_c
    sget-object v4, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L1:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    :goto_6
    const/4 v5, 0x0

    iget-object v6, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v6, v6, v13

    invoke-virtual {v6, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v6

    iget-object v7, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v7, v7, v37

    invoke-virtual {v7, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v7

    sget-object v8, Lorg/jcodec/codecs/h264/H264Const;->BLK_4x4_MB_OFF_LUMA:[I

    aget v8, v8, v0

    const/16 v9, 0x10

    const/16 v10, 0x8

    const/16 v11, 0x8

    move-object/from16 v12, p10

    invoke-virtual {v12, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v20

    iget v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->poc:I

    move/from16 v22, v0

    move-object v0, v1

    move v1, v2

    move v2, v3

    move-object v3, v4

    move v4, v5

    move-object v5, v6

    move-object v6, v7

    move v7, v8

    move v8, v9

    move v9, v10

    move v10, v11

    move-object/from16 v11, v20

    move-object/from16 v12, p1

    const/16 v20, 0x0

    move/from16 v13, v22

    invoke-static/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/PredictionMerger;->mergePrediction(Lorg/jcodec/codecs/h264/io/model/SliceHeader;IILorg/jcodec/codecs/h264/H264Const$PartPred;I[B[BIIII[B[[Lorg/jcodec/codecs/h264/io/model/Frame;I)V

    add-int/lit8 v11, v23, 0x1

    move-object/from16 v10, p11

    move/from16 v0, v21

    const/4 v12, 0x0

    const/4 v13, 0x3

    goto/16 :goto_3

    :cond_d
    return-void
.end method

.method private predictBTemporalDirect([[Lorg/jcodec/codecs/h264/io/model/Frame;IIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;[Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/common/model/Picture;[I)V
    .locals 39

    move-object/from16 v6, p0

    move-object/from16 v15, p8

    move-object/from16 v14, p11

    const/4 v13, 0x0

    const/4 v12, 0x0

    :goto_0
    array-length v0, v14

    if-ge v12, v0, :cond_2

    aget v7, v14, v12

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->BLK8x8_BLOCKS:[[I

    aget-object v0, v0, v7

    aget v8, v0, v13

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object v0, p9, v7

    iget-object v0, v6, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->direct8x8InferenceFlag:Z

    const/16 v9, 0x8

    const/4 v10, 0x7

    const/16 v11, 0x9

    const/16 v16, 0x5

    const/16 v17, 0x2

    const/16 v18, 0x3

    const/16 v19, 0x6

    const/16 v20, 0x4

    const/16 v21, 0x1

    if-nez v0, :cond_0

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->BLK8x8_BLOCKS:[[I

    aget-object v7, v0, v7

    const/4 v5, 0x0

    :goto_1
    array-length v0, v7

    if-ge v5, v0, :cond_1

    aget v4, v7, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 p4, v4

    move-object/from16 v4, p8

    move/from16 v22, v5

    move/from16 v5, p4

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->predTemp4x4([[Lorg/jcodec/codecs/h264/io/model/Frame;IILorg/jcodec/codecs/h264/H264Utils$MvList;I)V

    move/from16 v0, p4

    and-int/lit8 v1, v0, 0x3

    shr-int/lit8 v2, v0, 0x2

    new-array v3, v11, [Ljava/lang/Object;

    const-string v4, "DIRECT_4x4 [%d, %d]: (%d,%d,%d), (%d,%d,%d)"

    aput-object v4, v3, v13

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v21

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v17

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0X(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v18

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0Y(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v20

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0R(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v16

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1X(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v19

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1Y(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v10

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1R(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v9

    invoke-static {v3}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    shl-int/lit8 v3, p2, 0x6

    shl-int/lit8 v1, v1, 0x4

    add-int/2addr v3, v1

    shl-int/lit8 v1, p3, 0x6

    shl-int/lit8 v2, v2, 0x4

    add-int/2addr v1, v2

    iget-object v2, v6, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v4, p1, v13

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0R(I)I

    move-result v5

    aget-object v24, v4, v5

    iget-object v4, v6, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v25, v4, v13

    sget-object v4, Lorg/jcodec/codecs/h264/H264Const;->BLK_4x4_MB_OFF_LUMA:[I

    aget v26, v4, v0

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0X(I)I

    move-result v4

    add-int v27, v3, v4

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0Y(I)I

    move-result v4

    add-int v28, v1, v4

    const/16 v29, 0x4

    const/16 v30, 0x4

    move-object/from16 v23, v2

    invoke-virtual/range {v23 .. v30}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    iget-object v2, v6, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v4, p1, v21

    aget-object v32, v4, v13

    iget-object v4, v6, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v33, v4, v21

    sget-object v4, Lorg/jcodec/codecs/h264/H264Const;->BLK_4x4_MB_OFF_LUMA:[I

    aget v34, v4, v0

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1X(I)I

    move-result v4

    add-int v35, v3, v4

    invoke-virtual {v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1Y(I)I

    move-result v0

    add-int v36, v1, v0

    const/16 v37, 0x4

    const/16 v38, 0x4

    move-object/from16 v31, v2

    invoke-virtual/range {v31 .. v38}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    add-int/lit8 v5, v22, 0x1

    goto/16 :goto_1

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->BLK_INV_MAP:[I

    mul-int/lit8 v1, v7, 0x5

    aget v5, v0, v1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p8

    move/from16 p4, v5

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->predTemp4x4([[Lorg/jcodec/codecs/h264/io/model/Frame;IILorg/jcodec/codecs/h264/H264Utils$MvList;I)V

    move/from16 v0, p4

    invoke-direct {v6, v15, v7, v0}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->propagatePred(Lorg/jcodec/codecs/h264/H264Utils$MvList;II)V

    and-int/lit8 v0, v8, 0x3

    shr-int/lit8 v1, v8, 0x2

    new-array v2, v11, [Ljava/lang/Object;

    const-string v3, "DIRECT_8x8 [%d, %d]: (%d,%d,%d), (%d,%d)"

    aput-object v3, v2, v13

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v21

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v17

    invoke-virtual {v15, v8}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0X(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v18

    invoke-virtual {v15, v8}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0Y(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v20

    invoke-virtual {v15, v8}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0R(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v16

    invoke-virtual {v15, v8}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1X(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v19

    invoke-virtual {v15, v8}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1Y(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v10

    invoke-virtual {v15, v8}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1R(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v9

    invoke-static {v2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    shl-int/lit8 v2, p2, 0x6

    shl-int/lit8 v0, v0, 0x4

    add-int/2addr v2, v0

    shl-int/lit8 v0, p3, 0x6

    shl-int/lit8 v1, v1, 0x4

    add-int/2addr v0, v1

    iget-object v1, v6, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v3, p1, v13

    invoke-virtual {v15, v8}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0R(I)I

    move-result v4

    aget-object v23, v3, v4

    iget-object v3, v6, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v24, v3, v13

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->BLK_4x4_MB_OFF_LUMA:[I

    aget v25, v3, v8

    invoke-virtual {v15, v8}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0X(I)I

    move-result v3

    add-int v26, v2, v3

    invoke-virtual {v15, v8}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0Y(I)I

    move-result v3

    add-int v27, v0, v3

    const/16 v28, 0x8

    const/16 v29, 0x8

    move-object/from16 v22, v1

    invoke-virtual/range {v22 .. v29}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    iget-object v1, v6, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v3, p1, v21

    aget-object v31, v3, v13

    iget-object v3, v6, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v32, v3, v21

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->BLK_4x4_MB_OFF_LUMA:[I

    aget v33, v3, v8

    invoke-virtual {v15, v8}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1X(I)I

    move-result v3

    add-int v34, v2, v3

    invoke-virtual {v15, v8}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1Y(I)I

    move-result v2

    add-int v35, v0, v2

    const/16 v36, 0x8

    const/16 v37, 0x8

    move-object/from16 v30, v1

    invoke-virtual/range {v30 .. v37}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    :cond_1
    iget-object v7, v6, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    invoke-virtual {v15, v8}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0R(I)I

    move-result v0

    invoke-virtual {v15, v8}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1R(I)I

    move-result v9

    sget-object v10, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Bi:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/4 v11, 0x0

    iget-object v1, v6, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v1, v1, v13

    invoke-virtual {v1, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    iget-object v2, v6, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v2, v2, v21

    invoke-virtual {v2, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v2

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->BLK_4x4_MB_OFF_LUMA:[I

    aget v3, v3, v8

    const/16 v4, 0x10

    const/16 v16, 0x8

    const/16 v17, 0x8

    move-object/from16 v5, p10

    invoke-virtual {v5, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v18

    iget v8, v6, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->poc:I

    move/from16 v20, v8

    move v8, v0

    move v0, v12

    move-object v12, v1

    const/4 v1, 0x0

    move-object v13, v2

    move v14, v3

    move v15, v4

    move-object/from16 v19, p1

    invoke-static/range {v7 .. v20}, Lorg/jcodec/codecs/h264/decode/PredictionMerger;->mergePrediction(Lorg/jcodec/codecs/h264/io/model/SliceHeader;IILorg/jcodec/codecs/h264/H264Const$PartPred;I[B[BIIII[B[[Lorg/jcodec/codecs/h264/io/model/Frame;I)V

    add-int/lit8 v12, v0, 0x1

    move-object/from16 v15, p8

    move-object/from16 v14, p11

    const/4 v13, 0x0

    goto/16 :goto_0

    :cond_2
    return-void
.end method

.method private propagatePred(Lorg/jcodec/codecs/h264/H264Utils$MvList;II)V
    .locals 4

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->BLK8x8_BLOCKS:[[I

    aget-object v0, v0, p2

    const/4 v1, 0x0

    aget v0, v0, v1

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->BLK8x8_BLOCKS:[[I

    aget-object v1, v1, p2

    const/4 v2, 0x1

    aget v1, v1, v2

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->BLK8x8_BLOCKS:[[I

    aget-object v2, v2, p2

    const/4 v3, 0x2

    aget v2, v2, v3

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->BLK8x8_BLOCKS:[[I

    aget-object p2, v3, p2

    const/4 v3, 0x3

    aget p2, p2, v3

    invoke-virtual {p1, v0, p1, p3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->copyPair(ILorg/jcodec/codecs/h264/H264Utils$MvList;I)V

    invoke-virtual {p1, v1, p1, p3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->copyPair(ILorg/jcodec/codecs/h264/H264Utils$MvList;I)V

    invoke-virtual {p1, v2, p1, p3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->copyPair(ILorg/jcodec/codecs/h264/H264Utils$MvList;I)V

    invoke-virtual {p1, p2, p1, p3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->copyPair(ILorg/jcodec/codecs/h264/H264Utils$MvList;I)V

    return-void
.end method


# virtual methods
.method public decode(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/codecs/h264/io/model/Frame;)V
    .locals 20

    move-object/from16 v12, p0

    move-object/from16 v13, p1

    move-object/from16 v14, p2

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result v15

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbY(I)I

    move-result v11

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->leftAvailable(I)Z

    move-result v16

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topAvailable(I)Z

    move-result v17

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getAddress(I)I

    move-result v18

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topLeftAvailable(I)Z

    move-result v6

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topRightAvailable(I)Z

    move-result v7

    iget-object v8, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    iget-object v9, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v19, Lorg/jcodec/codecs/h264/H264Const;->identityMapping4:[I

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move v2, v15

    move v3, v11

    move/from16 v4, v16

    move/from16 v5, v17

    move-object/from16 v10, p2

    move v14, v11

    move-object/from16 v11, v19

    invoke-virtual/range {v0 .. v11}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->predictBDirect([[Lorg/jcodec/codecs/h264/io/model/Frame;IIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;[Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/common/model/Picture;[I)V

    iget-object v2, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    shl-int/lit8 v8, v15, 0x3

    shl-int/lit8 v9, v14, 0x3

    const/4 v5, 0x1

    iget-object v7, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    move v3, v8

    move v4, v9

    move-object/from16 v6, p2

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->predictChromaInter([[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Utils$MvList;IIILorg/jcodec/common/model/Picture;[Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    iget-object v2, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v5, 0x2

    iget-object v7, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->predictChromaInter([[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Utils$MvList;IIILorg/jcodec/common/model/Picture;[Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result v0

    if-gtz v0, :cond_0

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpChroma()I

    move-result v0

    if-lez v0, :cond_1

    :cond_0
    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    iget v2, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->mbQPDelta:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x34

    rem-int/lit8 v1, v1, 0x34

    iput v1, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    :cond_1
    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->mbQps:[[I

    const/4 v6, 0x0

    aget-object v0, v0, v6

    iget-object v1, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    aput v1, v0, v18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v16

    move/from16 v3, v17

    move v4, v15

    move v5, v14

    invoke-virtual/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->residualLuma(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-static {v0, v15, v1}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->savePrediction8x8(Lorg/jcodec/codecs/h264/decode/DecoderState;ILorg/jcodec/codecs/h264/H264Utils$MvList;)V

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v1, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-static {v0, v1, v15, v14}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->saveMvs(Lorg/jcodec/codecs/h264/decode/DeblockerInput;Lorg/jcodec/codecs/h264/H264Utils$MvList;II)V

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    iget-object v1, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->chromaQpOffset:[I

    aget v1, v1, v6

    invoke-virtual {v12, v0, v1}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->calcQpChroma(II)I

    move-result v8

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    iget-object v1, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->chromaQpOffset:[I

    const/4 v9, 0x1

    aget v1, v1, v9

    invoke-virtual {v12, v0, v1}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->calcQpChroma(II)I

    move-result v10

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v6, v8

    move v7, v10

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->decodeChromaResidual(Lorg/jcodec/codecs/h264/decode/MBlock;ZZIIII)V

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->mbQps:[[I

    aget-object v0, v0, v9

    aput v8, v0, v18

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->mbQps:[[I

    const/4 v1, 0x2

    aget-object v0, v0, v1

    aput v10, v0, v18

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    iget-boolean v1, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    if-eqz v1, :cond_2

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->COMP_BLOCK_8x8_LUT:[[I

    goto :goto_0

    :cond_2
    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->COMP_BLOCK_4x4_LUT:[[I

    :goto_0
    iget-boolean v2, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    if-eqz v2, :cond_3

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->COMP_POS_8x8_LUT:[[I

    goto :goto_1

    :cond_3
    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->COMP_POS_4x4_LUT:[[I

    :goto_1
    move-object/from16 v3, p2

    invoke-static {v3, v0, v1, v2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->mergeResidual(Lorg/jcodec/common/model/Picture;[[[I[[I[[I)V

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    invoke-static {v0, v3, v15}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->collectPredictors(Lorg/jcodec/codecs/h264/decode/DecoderState;Lorg/jcodec/common/model/Picture;I)V

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->mbTypes:[Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v1, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v1, v0, v18

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->tr8x8Used:[Z

    iget-boolean v1, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    aput-boolean v1, v0, v18

    return-void
.end method

.method public predictBDirect([[Lorg/jcodec/codecs/h264/io/model/Frame;IIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;[Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/common/model/Picture;[I)V
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->directSpatialMvPredFlag:Z

    if-eqz v0, :cond_0

    invoke-direct/range {p0 .. p11}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->predictBSpatialDirect([[Lorg/jcodec/codecs/h264/io/model/Frame;IIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;[Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/common/model/Picture;[I)V

    goto :goto_0

    :cond_0
    invoke-direct/range {p0 .. p11}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->predictBTemporalDirect([[Lorg/jcodec/codecs/h264/io/model/Frame;IIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;[Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/common/model/Picture;[I)V

    :goto_0
    return-void
.end method
