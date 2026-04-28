.class public Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;
.super Lorg/jcodec/codecs/h264/decode/MBlockDecoderBase;
.source "MBlockDecoderInter.java"


# instance fields
.field private mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;


# direct methods
.method public constructor <init>(Lorg/jcodec/codecs/h264/decode/aso/Mapper;Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/decode/DeblockerInput;ILorg/jcodec/codecs/h264/decode/DecoderState;)V
    .locals 0

    invoke-direct {p0, p2, p3, p4, p5}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBase;-><init>(Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/decode/DeblockerInput;ILorg/jcodec/codecs/h264/decode/DecoderState;)V

    iput-object p1, p0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    return-void
.end method

.method private predictInter16x8(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/common/model/Picture;IIZZZZILorg/jcodec/codecs/h264/H264Utils$MvList;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V
    .locals 33

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move/from16 v13, p10

    move-object/from16 v14, p11

    move-object/from16 v0, p12

    move/from16 v15, p14

    invoke-static {v0, v15}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    const/16 v16, 0x7

    const/16 v17, 0x5

    const-string v18, "MVP: (%d, %d), MVD: (%d, %d), MV: (%d,%d,%d)"

    const/16 v19, 0x3

    const/16 v10, 0x8

    const/4 v9, 0x4

    const/16 v20, 0x6

    const/4 v8, 0x1

    const/4 v7, 0x2

    const/4 v6, 0x0

    const/16 v21, -0x1

    if-eqz v0, :cond_0

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v0, v6, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v1

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    shl-int/lit8 v5, p4, 0x2

    invoke-virtual {v0, v5, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v2

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    add-int/lit8 v4, v5, 0x4

    invoke-virtual {v0, v4, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v3

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTopLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v0, v6, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v22

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx1:[I

    aget v23, v0, v15

    const/16 v24, 0x0

    move-object/from16 v0, p0

    move/from16 v25, v4

    move/from16 v4, v22

    move/from16 v26, v5

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p9

    move/from16 v8, p8

    const/4 v14, 0x4

    move/from16 v9, v23

    const/16 v14, 0x8

    move/from16 v10, v24

    invoke-virtual/range {v0 .. v10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->calcMVPrediction16x8Top(IIIIZZZZII)I

    move-result v22

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v10, 0x0

    invoke-virtual {v0, v10, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v1

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move/from16 v2, v26

    invoke-virtual {v0, v2, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v2

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move/from16 v5, v25

    invoke-virtual {v0, v5, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v3

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTopLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v0, v10, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v4

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx1:[I

    aget v9, v0, v15

    const/16 v23, 0x1

    move-object/from16 v0, p0

    move/from16 v5, p6

    move/from16 v10, v23

    invoke-virtual/range {v0 .. v10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->calcMVPrediction16x8Top(IIIIZZZZII)I

    move-result v0

    iget-object v1, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdX1:[I

    aget v1, v1, v15

    add-int v6, v1, v22

    iget-object v1, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdY1:[I

    aget v1, v1, v15

    add-int/2addr v1, v0

    new-array v2, v14, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v18, v2, v10

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v9, 0x1

    aput-object v3, v2, v9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v8, 0x2

    aput-object v0, v2, v8

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdX1:[I

    aget v0, v0, v15

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v19

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdY1:[I

    aget v0, v0, v15

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x4

    aput-object v0, v2, v3

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v17

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v20

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx1:[I

    aget v0, v0, v15

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v16

    invoke-static {v2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v2, p3, v15

    iget-object v3, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx1:[I

    aget v3, v3, v15

    aget-object v23, v2, v3

    const/16 v25, 0x0

    shl-int/lit8 v2, p4, 0x6

    add-int v26, v2, v6

    shl-int/lit8 v2, p5, 0x6

    add-int v27, v2, v1

    const/16 v28, 0x10

    const/16 v29, 0x8

    move-object/from16 v22, v0

    move-object/from16 v24, p2

    invoke-virtual/range {v22 .. v29}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx1:[I

    aget v0, v0, v15

    goto :goto_0

    :cond_0
    const/4 v8, 0x2

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/16 v14, 0x8

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v6, 0x0

    :goto_0
    invoke-static {v6, v1, v0}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v7

    invoke-static/range {p13 .. p14}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v1

    sget v3, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->NULL_VECTOR:I

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v0, v9, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v4

    const/4 v6, 0x1

    const/16 v21, 0x0

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx2:[I

    aget v22, v0, v15

    const/16 v23, 0x0

    move-object/from16 v0, p0

    move v2, v7

    move/from16 v5, p6

    move/from16 p7, v7

    move/from16 v7, v21

    const/4 v14, 0x2

    move/from16 v8, p6

    move/from16 v9, v22

    move/from16 v10, v23

    invoke-virtual/range {v0 .. v10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->calcMVPrediction16x8Bottom(IIIIZZZZII)I

    move-result v21

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v0, v14, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v1

    sget v3, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->NULL_VECTOR:I

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v10, 0x1

    invoke-virtual {v0, v10, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v4

    const/4 v7, 0x0

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx2:[I

    aget v9, v0, v15

    const/16 v22, 0x1

    move-object/from16 v0, p0

    move/from16 v2, p7

    const/16 v23, 0x1

    move/from16 v10, v22

    invoke-virtual/range {v0 .. v10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->calcMVPrediction16x8Bottom(IIIIZZZZII)I

    move-result v0

    iget-object v1, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdX2:[I

    aget v1, v1, v15

    add-int v6, v1, v21

    iget-object v1, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdY2:[I

    aget v1, v1, v15

    add-int/2addr v1, v0

    const/16 v2, 0x8

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v18, v3, v2

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v23

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v14

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdX2:[I

    aget v0, v0, v15

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v19

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdY2:[I

    aget v0, v0, v15

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v4, 0x4

    aput-object v0, v3, v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v17

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v20

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx2:[I

    aget v0, v0, v15

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v16

    invoke-static {v3}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v3, p3, v15

    iget-object v4, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx2:[I

    aget v4, v4, v15

    aget-object v26, v3, v4

    const/16 v28, 0x80

    shl-int/lit8 v3, p4, 0x6

    add-int v29, v3, v6

    shl-int/lit8 v3, p5, 0x6

    add-int/lit8 v3, v3, 0x20

    add-int v30, v3, v1

    const/16 v31, 0x10

    const/16 v32, 0x8

    move-object/from16 v25, v0

    move-object/from16 v27, p2

    invoke-virtual/range {v25 .. v32}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx2:[I

    aget v21, v0, v15

    move/from16 v0, v21

    goto :goto_1

    :cond_1
    move/from16 p7, v7

    const/4 v2, 0x0

    const/4 v14, 0x2

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v6, 0x0

    :goto_1
    invoke-static {v6, v1, v0}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v0

    iget-object v1, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTopLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    iget-object v3, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    add-int/lit8 v4, v13, 0x3

    invoke-virtual {v3, v4, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v3

    invoke-virtual {v1, v2, v15, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    iget-object v1, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move/from16 v3, p7

    invoke-static {v1, v15, v2, v14, v3}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->saveVect(Lorg/jcodec/codecs/h264/H264Utils$MvList;IIII)V

    iget-object v1, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v4, 0x4

    invoke-static {v1, v15, v14, v4, v0}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->saveVect(Lorg/jcodec/codecs/h264/H264Utils$MvList;IIII)V

    iget-object v1, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    add-int/lit8 v4, v13, 0x4

    invoke-static {v1, v15, v13, v4, v0}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->saveVect(Lorg/jcodec/codecs/h264/H264Utils$MvList;IIII)V

    const/16 v1, 0x8

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v1, :cond_2

    move-object/from16 v2, p11

    invoke-virtual {v2, v6, v15, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_2
    move-object/from16 v2, p11

    const/16 v10, 0x8

    :goto_3
    const/16 v1, 0x10

    if-ge v10, v1, :cond_3

    invoke-virtual {v2, v10, v15, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_3
    return-void
.end method

.method private predictInter8x16(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/common/model/Picture;IIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;ILorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;)V
    .locals 31

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p10

    move/from16 v14, p11

    shl-int/lit8 v15, p4, 0x2

    move-object/from16 v0, p12

    invoke-static {v0, v14}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    const/4 v10, 0x1

    const/16 v16, 0x6

    const/4 v9, 0x4

    const/4 v8, 0x0

    const/16 v17, -0x1

    if-eqz v0, :cond_0

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v0, v8, v14}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v1

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v0, v15, v14}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v2

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    add-int/lit8 v7, v15, 0x2

    invoke-virtual {v0, v7, v14}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v3

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTopLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v0, v8, v14}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v4

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx1:[I

    aget v18, v0, v14

    const/16 v19, 0x0

    move-object/from16 v0, p0

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v20, v7

    move/from16 v7, p7

    move/from16 v8, p8

    const/4 v13, 0x4

    move/from16 v9, v18

    const/4 v13, 0x1

    move/from16 v10, v19

    invoke-virtual/range {v0 .. v10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->calcMVPrediction8x16Left(IIIIZZZZII)I

    move-result v18

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v10, 0x0

    invoke-virtual {v0, v10, v14}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v1

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v0, v15, v14}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v2

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move/from16 v3, v20

    invoke-virtual {v0, v3, v14}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v3

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTopLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v0, v10, v14}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v4

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx1:[I

    aget v9, v0, v14

    const/16 v19, 0x1

    move-object/from16 v0, p0

    const/4 v13, 0x0

    move/from16 v10, v19

    invoke-virtual/range {v0 .. v10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->calcMVPrediction8x16Left(IIIIZZZZII)I

    move-result v0

    iget-object v1, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdX1:[I

    aget v1, v1, v14

    add-int v8, v1, v18

    iget-object v1, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdY1:[I

    aget v1, v1, v14

    add-int/2addr v1, v0

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "MVP: (%d, %d), MVD: (%d, %d), MV: (%d,%d,%d)"

    aput-object v3, v2, v13

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x2

    aput-object v0, v2, v3

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdX1:[I

    aget v0, v0, v14

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x3

    aput-object v0, v2, v3

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdY1:[I

    aget v0, v0, v14

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x4

    aput-object v0, v2, v3

    const/4 v0, 0x5

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v16

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx1:[I

    aget v0, v0, v14

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x7

    aput-object v0, v2, v3

    invoke-static {v2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v2, p3, v14

    iget-object v3, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx1:[I

    aget v3, v3, v14

    aget-object v22, v2, v3

    const/16 v24, 0x0

    shl-int/lit8 v2, p4, 0x6

    add-int v25, v2, v8

    shl-int/lit8 v2, p5, 0x6

    add-int v26, v2, v1

    const/16 v27, 0x8

    const/16 v28, 0x10

    move-object/from16 v21, v0

    move-object/from16 v23, p2

    invoke-virtual/range {v21 .. v28}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx1:[I

    aget v0, v0, v14

    goto :goto_0

    :cond_0
    const/4 v13, 0x0

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v8, 0x0

    :goto_0
    invoke-static {v8, v1, v0}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v10

    move-object/from16 v0, p13

    invoke-static {v0, v14}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    add-int/lit8 v9, v15, 0x2

    invoke-virtual {v0, v9, v14}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v2

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    add-int/lit8 v8, v15, 0x4

    invoke-virtual {v0, v8, v14}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v3

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    add-int/lit8 v7, v15, 0x1

    invoke-virtual {v0, v7, v14}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v4

    const/4 v5, 0x1

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx2:[I

    aget v17, v0, v14

    const/16 v18, 0x0

    move-object/from16 v0, p0

    move v1, v10

    move/from16 v6, p7

    move v13, v7

    move/from16 v7, p9

    move/from16 v29, v8

    move/from16 v8, p7

    move/from16 v30, v9

    move/from16 v9, v17

    move/from16 p6, v10

    move/from16 v10, v18

    invoke-virtual/range {v0 .. v10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->calcMVPrediction8x16Right(IIIIZZZZII)I

    move-result v10

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move/from16 v1, v30

    invoke-virtual {v0, v1, v14}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v2

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move/from16 v1, v29

    invoke-virtual {v0, v1, v14}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v3

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v0, v13, v14}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v4

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx2:[I

    aget v9, v0, v14

    const/4 v13, 0x1

    move-object/from16 v0, p0

    move/from16 v1, p6

    move/from16 v18, v15

    move v15, v10

    move v10, v13

    invoke-virtual/range {v0 .. v10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->calcMVPrediction8x16Right(IIIIZZZZII)I

    move-result v0

    iget-object v1, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdX2:[I

    aget v1, v1, v14

    add-int v8, v1, v15

    iget-object v1, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdY2:[I

    aget v1, v1, v14

    add-int/2addr v1, v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "MVP: ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "), MVD: ("

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdX2:[I

    aget v0, v0, v14

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->mvdY2:[I

    aget v0, v0, v14

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "), MV: ("

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx2:[I

    aget v0, v0, v14

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {v2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    iget-object v0, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v2, p3, v14

    iget-object v3, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx2:[I

    aget v3, v3, v14

    aget-object v23, v2, v3

    const/16 v25, 0x8

    shl-int/lit8 v2, p4, 0x6

    add-int/lit8 v2, v2, 0x20

    add-int v26, v2, v8

    shl-int/lit8 v2, p5, 0x6

    add-int v27, v2, v1

    const/16 v28, 0x8

    const/16 v29, 0x10

    move-object/from16 v22, v0

    move-object/from16 v24, p2

    invoke-virtual/range {v22 .. v29}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlock;->pb168x168:Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB168x168;->refIdx2:[I

    aget v17, v0, v14

    move/from16 v0, v17

    goto :goto_1

    :cond_1
    move/from16 p6, v10

    move/from16 v18, v15

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v8, 0x0

    :goto_1
    invoke-static {v8, v1, v0}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v0

    iget-object v1, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTopLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    iget-object v2, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    add-int/lit8 v15, v18, 0x3

    invoke-virtual {v2, v15, v14}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v14, v2}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    iget-object v1, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    add-int/lit8 v15, v18, 0x2

    move/from16 v3, p6

    move/from16 v2, v18

    invoke-static {v1, v14, v2, v15, v3}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->saveVect(Lorg/jcodec/codecs/h264/H264Utils$MvList;IIII)V

    iget-object v1, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v4, 0x4

    add-int/2addr v2, v4

    invoke-static {v1, v14, v15, v2, v0}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->saveVect(Lorg/jcodec/codecs/h264/H264Utils$MvList;IIII)V

    iget-object v1, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v2, 0x0

    invoke-static {v1, v14, v2, v4, v0}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->saveVect(Lorg/jcodec/codecs/h264/H264Utils$MvList;IIII)V

    const/4 v8, 0x0

    :goto_2
    const/16 v1, 0x10

    if-ge v8, v1, :cond_2

    move-object/from16 v1, p10

    invoke-virtual {v1, v8, v14, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    add-int/lit8 v2, v8, 0x1

    invoke-virtual {v1, v2, v14, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    add-int/lit8 v2, v8, 0x2

    invoke-virtual {v1, v2, v14, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    add-int/lit8 v2, v8, 0x3

    invoke-virtual {v1, v2, v14, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    add-int/lit8 v8, v8, 0x4

    goto :goto_2

    :cond_2
    return-void
.end method

.method private residualInter(Lorg/jcodec/codecs/h264/decode/MBlock;[[Lorg/jcodec/codecs/h264/io/model/Frame;ZZIII)V
    .locals 13

    move-object v8, p0

    move-object v9, p1

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result v0

    if-gtz v0, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpChroma()I

    move-result v0

    if-lez v0, :cond_1

    :cond_0
    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    iget v2, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->mbQPDelta:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x34

    rem-int/lit8 v1, v1, 0x34

    iput v1, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    :cond_1
    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->mbQps:[[I

    const/4 v6, 0x0

    aget-object v0, v0, v6

    iget-object v1, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    aput v1, v0, p7

    move-object v0, p0

    move-object v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    invoke-virtual/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->residualLuma(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->chromaFormat:Lorg/jcodec/common/model/ColorSpace;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->MONO:Lorg/jcodec/common/model/ColorSpace;

    if-eq v0, v1, :cond_2

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    iget-object v1, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->chromaQpOffset:[I

    aget v1, v1, v6

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->calcQpChroma(II)I

    move-result v10

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    iget-object v1, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->chromaQpOffset:[I

    const/4 v11, 0x1

    aget v1, v1, v11

    invoke-virtual {p0, v0, v1}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->calcQpChroma(II)I

    move-result v12

    move-object v0, p0

    move-object v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move v6, v10

    move v7, v12

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->decodeChromaResidual(Lorg/jcodec/codecs/h264/decode/MBlock;ZZIIII)V

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->mbQps:[[I

    aget-object v0, v0, v11

    aput v10, v0, p7

    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->mbQps:[[I

    const/4 v1, 0x2

    aget-object v0, v0, v1

    aput v12, v0, p7

    :cond_2
    iget-object v0, v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->tr8x8Used:[Z

    iget-boolean v1, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    aput-boolean v1, v0, p7

    return-void
.end method


# virtual methods
.method public calcMVPrediction16x8Bottom(IIIIZZZZII)I
    .locals 1

    if-eqz p5, :cond_0

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result v0

    if-ne v0, p9, :cond_0

    invoke-static {p1, p10}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvC(II)I

    move-result p1

    return p1

    :cond_0
    invoke-static/range {p1 .. p10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result p1

    return p1
.end method

.method public calcMVPrediction16x8Top(IIIIZZZZII)I
    .locals 1

    if-eqz p6, :cond_0

    invoke-static {p2}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result v0

    if-ne v0, p9, :cond_0

    invoke-static {p2, p10}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvC(II)I

    move-result p1

    return p1

    :cond_0
    invoke-static/range {p1 .. p10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result p1

    return p1
.end method

.method public calcMVPrediction8x16Left(IIIIZZZZII)I
    .locals 1

    if-eqz p5, :cond_0

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result v0

    if-ne v0, p9, :cond_0

    invoke-static {p1, p10}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvC(II)I

    move-result p1

    return p1

    :cond_0
    invoke-static/range {p1 .. p10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result p1

    return p1
.end method

.method public calcMVPrediction8x16Right(IIIIZZZZII)I
    .locals 2

    if-eqz p7, :cond_0

    move v0, p3

    goto :goto_0

    :cond_0
    if-eqz p8, :cond_1

    move v0, p4

    goto :goto_0

    :cond_1
    sget v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->NULL_VECTOR:I

    :goto_0
    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result v1

    if-ne v1, p9, :cond_2

    invoke-static {v0, p10}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvC(II)I

    move-result p1

    return p1

    :cond_2
    invoke-static/range {p1 .. p10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result p1

    return p1
.end method

.method public decode16x16(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Const$PartPred;)V
    .locals 26

    move-object/from16 v14, p0

    move-object/from16 v15, p1

    move-object/from16 v13, p2

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result v12

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbY(I)I

    move-result v11

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->leftAvailable(I)Z

    move-result v16

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topAvailable(I)Z

    move-result v17

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topLeftAvailable(I)Z

    move-result v18

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topRightAvailable(I)Z

    move-result v19

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getAddress(I)I

    move-result v20

    shl-int/lit8 v21, v12, 0x2

    const/4 v10, 0x0

    const/4 v9, 0x0

    :goto_0
    const/4 v8, 0x2

    if-ge v9, v8, :cond_0

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v2, v0, v9

    iget-object v8, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v3, p3

    move v4, v12

    move v5, v11

    move/from16 v6, v16

    move/from16 v7, v17

    move-object/from16 v22, v8

    move/from16 v8, v18

    move/from16 v23, v9

    move/from16 v9, v19

    move-object/from16 v10, v22

    move/from16 v24, v11

    move/from16 v11, v21

    move/from16 v25, v12

    move/from16 v12, v23

    move-object/from16 v13, p4

    invoke-virtual/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->predictInter16x16(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/common/model/Picture;IIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IILorg/jcodec/codecs/h264/H264Const$PartPred;)V

    add-int/lit8 v9, v23, 0x1

    move-object/from16 v13, p2

    move/from16 v11, v24

    move/from16 v12, v25

    const/4 v10, 0x0

    goto :goto_0

    :cond_0
    move/from16 v24, v11

    move/from16 v25, v12

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v13, 0x0

    invoke-virtual {v1, v13}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0R(I)I

    move-result v1

    iget-object v2, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v2, v13}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1R(I)I

    move-result v2

    const/4 v4, 0x0

    iget-object v3, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v3, v3, v13

    invoke-virtual {v3, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v5

    iget-object v3, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mbb:[Lorg/jcodec/common/model/Picture;

    const/16 v18, 0x1

    aget-object v3, v3, v18

    invoke-virtual {v3, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v6

    const/4 v7, 0x0

    const/16 v9, 0x10

    const/16 v10, 0x10

    const/16 v11, 0x10

    move-object/from16 v12, p2

    invoke-virtual {v12, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v19

    iget v3, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->poc:I

    move/from16 v21, v3

    move-object/from16 v3, p4

    const/16 v22, 0x2

    move v8, v9

    move v9, v10

    move v10, v11

    move-object/from16 v11, v19

    move-object/from16 v12, p3

    const/16 v19, 0x0

    move/from16 v13, v21

    invoke-static/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/PredictionMerger;->mergePrediction(Lorg/jcodec/codecs/h264/io/model/SliceHeader;IILorg/jcodec/codecs/h264/H264Const$PartPred;I[B[BIIII[B[[Lorg/jcodec/codecs/h264/io/model/Frame;I)V

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget-object v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget-object v2, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget-object v3, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/4 v4, 0x3

    aput-object p4, v3, v4

    aput-object p4, v2, v22

    aput-object p4, v1, v18

    aput-object p4, v0, v19

    iget-object v2, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move/from16 v8, v25

    shl-int/lit8 v9, v8, 0x3

    move/from16 v10, v24

    shl-int/lit8 v11, v10, 0x3

    const/4 v5, 0x1

    iget-object v7, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move v3, v9

    move v4, v11

    move-object/from16 v6, p2

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->predictChromaInter([[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Utils$MvList;IIILorg/jcodec/common/model/Picture;[Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    iget-object v2, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v5, 0x2

    iget-object v7, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->predictChromaInter([[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Utils$MvList;IIILorg/jcodec/common/model/Picture;[Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getAddress(I)I

    move-result v7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move/from16 v3, v16

    move/from16 v4, v17

    move v5, v8

    move v6, v10

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->residualInter(Lorg/jcodec/codecs/h264/decode/MBlock;[[Lorg/jcodec/codecs/h264/io/model/Frame;ZZIII)V

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-static {v0, v1, v8, v10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->saveMvs(Lorg/jcodec/codecs/h264/decode/DeblockerInput;Lorg/jcodec/codecs/h264/H264Utils$MvList;II)V

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    iget-boolean v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    if-eqz v1, :cond_1

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->COMP_BLOCK_8x8_LUT:[[I

    goto :goto_1

    :cond_1
    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->COMP_BLOCK_4x4_LUT:[[I

    :goto_1
    iget-boolean v2, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    if-eqz v2, :cond_2

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->COMP_POS_8x8_LUT:[[I

    goto :goto_2

    :cond_2
    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->COMP_POS_4x4_LUT:[[I

    :goto_2
    move-object/from16 v3, p2

    invoke-static {v3, v0, v1, v2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->mergeResidual(Lorg/jcodec/common/model/Picture;[[[I[[I[[I)V

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    invoke-static {v0, v3, v8}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->collectPredictors(Lorg/jcodec/codecs/h264/decode/DecoderState;Lorg/jcodec/common/model/Picture;I)V

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->mbTypes:[Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v1, v0, v20

    return-void
.end method

.method public decode16x8(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;)V
    .locals 26

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move-object/from16 v13, p2

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result v12

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbY(I)I

    move-result v11

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->leftAvailable(I)Z

    move-result v16

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topAvailable(I)Z

    move-result v17

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topLeftAvailable(I)Z

    move-result v18

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topRightAvailable(I)Z

    move-result v19

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getAddress(I)I

    move-result v20

    shl-int/lit8 v21, v12, 0x2

    const/4 v10, 0x0

    const/4 v9, 0x0

    :goto_0
    const/4 v8, 0x2

    if-ge v9, v8, :cond_0

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v2, v0, v9

    iget-object v8, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v3, p3

    move v4, v12

    move v5, v11

    move/from16 v6, v16

    move/from16 v7, v17

    move-object/from16 v22, v8

    move/from16 v8, v18

    move/from16 v23, v9

    move/from16 v9, v19

    move/from16 v10, v21

    move/from16 v24, v11

    move-object/from16 v11, v22

    move/from16 v25, v12

    move-object/from16 v12, p4

    move-object/from16 v13, p5

    move/from16 v14, v23

    invoke-direct/range {v0 .. v14}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->predictInter16x8(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/common/model/Picture;IIZZZZILorg/jcodec/codecs/h264/H264Utils$MvList;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;I)V

    add-int/lit8 v9, v23, 0x1

    move-object/from16 v14, p1

    move-object/from16 v13, p2

    move/from16 v11, v24

    move/from16 v12, v25

    const/4 v10, 0x0

    goto :goto_0

    :cond_0
    move/from16 v24, v11

    move/from16 v25, v12

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    move-object/from16 v14, p1

    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v13, 0x0

    invoke-virtual {v1, v13}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0R(I)I

    move-result v1

    iget-object v2, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v2, v13}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1R(I)I

    move-result v2

    const/4 v4, 0x0

    iget-object v3, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v3, v3, v13

    invoke-virtual {v3, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v5

    iget-object v3, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mbb:[Lorg/jcodec/common/model/Picture;

    const/16 v18, 0x1

    aget-object v3, v3, v18

    invoke-virtual {v3, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v6

    const/4 v7, 0x0

    const/16 v9, 0x10

    const/16 v10, 0x10

    const/16 v11, 0x8

    move-object/from16 v12, p2

    invoke-virtual {v12, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v19

    iget v3, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->poc:I

    move/from16 v21, v3

    move-object/from16 v3, p4

    const/16 v22, 0x2

    move v8, v9

    move v9, v10

    move v10, v11

    move-object/from16 v11, v19

    move-object/from16 v12, p3

    move/from16 v13, v21

    invoke-static/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/PredictionMerger;->mergePrediction(Lorg/jcodec/codecs/h264/io/model/SliceHeader;IILorg/jcodec/codecs/h264/H264Const$PartPred;I[B[BIIII[B[[Lorg/jcodec/codecs/h264/io/model/Frame;I)V

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0R(I)I

    move-result v1

    iget-object v3, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v3, v2}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1R(I)I

    move-result v2

    iget-object v3, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mbb:[Lorg/jcodec/common/model/Picture;

    const/4 v13, 0x0

    aget-object v3, v3, v13

    invoke-virtual {v3, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v5

    iget-object v3, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v3, v3, v18

    invoke-virtual {v3, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v6

    const/16 v7, 0x80

    const/16 v8, 0x10

    const/16 v9, 0x10

    const/16 v10, 0x8

    move-object/from16 v12, p2

    invoke-virtual {v12, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v11

    iget v3, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->poc:I

    move/from16 v19, v3

    move-object/from16 v3, p5

    move-object/from16 v12, p3

    const/16 v21, 0x0

    move/from16 v13, v19

    invoke-static/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/PredictionMerger;->mergePrediction(Lorg/jcodec/codecs/h264/io/model/SliceHeader;IILorg/jcodec/codecs/h264/H264Const$PartPred;I[B[BIIII[B[[Lorg/jcodec/codecs/h264/io/model/Frame;I)V

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object p4, v1, v18

    aput-object p4, v0, v21

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/4 v2, 0x3

    aput-object p5, v1, v2

    aput-object p5, v0, v22

    iget-object v2, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move/from16 v8, v25

    shl-int/lit8 v9, v8, 0x3

    move/from16 v10, v24

    shl-int/lit8 v11, v10, 0x3

    const/4 v5, 0x1

    iget-object v7, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move v3, v9

    move v4, v11

    move-object/from16 v6, p2

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->predictChromaInter([[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Utils$MvList;IIILorg/jcodec/common/model/Picture;[Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    iget-object v2, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v5, 0x2

    iget-object v7, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->predictChromaInter([[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Utils$MvList;IIILorg/jcodec/common/model/Picture;[Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getAddress(I)I

    move-result v7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move/from16 v3, v16

    move/from16 v4, v17

    move v5, v8

    move v6, v10

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->residualInter(Lorg/jcodec/codecs/h264/decode/MBlock;[[Lorg/jcodec/codecs/h264/io/model/Frame;ZZIII)V

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-static {v0, v1, v8, v10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->saveMvs(Lorg/jcodec/codecs/h264/decode/DeblockerInput;Lorg/jcodec/codecs/h264/H264Utils$MvList;II)V

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    iget-boolean v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    if-eqz v1, :cond_1

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->COMP_BLOCK_8x8_LUT:[[I

    goto :goto_1

    :cond_1
    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->COMP_BLOCK_4x4_LUT:[[I

    :goto_1
    iget-boolean v2, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    if-eqz v2, :cond_2

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->COMP_POS_8x8_LUT:[[I

    goto :goto_2

    :cond_2
    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->COMP_POS_4x4_LUT:[[I

    :goto_2
    move-object/from16 v3, p2

    invoke-static {v3, v0, v1, v2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->mergeResidual(Lorg/jcodec/common/model/Picture;[[[I[[I[[I)V

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    invoke-static {v0, v3, v8}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->collectPredictors(Lorg/jcodec/codecs/h264/decode/DecoderState;Lorg/jcodec/common/model/Picture;I)V

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->mbTypes:[Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v1, v0, v20

    return-void
.end method

.method public decode8x16(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;)V
    .locals 25

    move-object/from16 v14, p0

    move-object/from16 v15, p1

    move-object/from16 v13, p2

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result v12

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbY(I)I

    move-result v11

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->leftAvailable(I)Z

    move-result v16

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topAvailable(I)Z

    move-result v17

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topLeftAvailable(I)Z

    move-result v18

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topRightAvailable(I)Z

    move-result v19

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getAddress(I)I

    move-result v20

    const/4 v10, 0x0

    const/4 v9, 0x0

    :goto_0
    const/4 v8, 0x2

    if-ge v9, v8, :cond_0

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v2, v0, v9

    iget-object v8, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v3, p3

    move v4, v12

    move v5, v11

    move/from16 v6, v16

    move/from16 v7, v17

    move-object/from16 v21, v8

    move/from16 v8, v18

    move/from16 v22, v9

    move/from16 v9, v19

    move-object/from16 v10, v21

    move/from16 v23, v11

    move/from16 v11, v22

    move/from16 v24, v12

    move-object/from16 v12, p4

    move-object/from16 v13, p5

    invoke-direct/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->predictInter8x16(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/common/model/Picture;IIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;ILorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    add-int/lit8 v9, v22, 0x1

    move-object/from16 v13, p2

    move/from16 v11, v23

    move/from16 v12, v24

    const/4 v10, 0x0

    goto :goto_0

    :cond_0
    move/from16 v23, v11

    move/from16 v24, v12

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v13, 0x0

    invoke-virtual {v1, v13}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0R(I)I

    move-result v1

    iget-object v2, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v2, v13}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1R(I)I

    move-result v2

    const/4 v4, 0x0

    iget-object v3, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v3, v3, v13

    invoke-virtual {v3, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v5

    iget-object v3, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mbb:[Lorg/jcodec/common/model/Picture;

    const/16 v18, 0x1

    aget-object v3, v3, v18

    invoke-virtual {v3, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v6

    const/4 v7, 0x0

    const/16 v9, 0x10

    const/16 v10, 0x8

    const/16 v11, 0x10

    move-object/from16 v12, p2

    invoke-virtual {v12, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v19

    iget v3, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->poc:I

    move/from16 v21, v3

    move-object/from16 v3, p4

    move v8, v9

    move v9, v10

    move v10, v11

    move-object/from16 v11, v19

    move-object/from16 v12, p3

    move/from16 v13, v21

    invoke-static/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/PredictionMerger;->mergePrediction(Lorg/jcodec/codecs/h264/io/model/SliceHeader;IILorg/jcodec/codecs/h264/H264Const$PartPred;I[B[BIIII[B[[Lorg/jcodec/codecs/h264/io/model/Frame;I)V

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v13, 0x2

    invoke-virtual {v1, v13}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0R(I)I

    move-result v1

    iget-object v2, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v2, v13}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1R(I)I

    move-result v2

    iget-object v3, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mbb:[Lorg/jcodec/common/model/Picture;

    const/4 v12, 0x0

    aget-object v3, v3, v12

    invoke-virtual {v3, v12}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v5

    iget-object v3, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v3, v3, v18

    invoke-virtual {v3, v12}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v6

    const/16 v7, 0x8

    const/16 v8, 0x10

    const/16 v9, 0x8

    const/16 v10, 0x10

    move-object/from16 v11, p2

    invoke-virtual {v11, v12}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v19

    iget v3, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->poc:I

    move/from16 v21, v3

    move-object/from16 v3, p5

    move-object/from16 v11, v19

    const/16 v19, 0x0

    move-object/from16 v12, p3

    const/16 v22, 0x2

    move/from16 v13, v21

    invoke-static/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/PredictionMerger;->mergePrediction(Lorg/jcodec/codecs/h264/io/model/SliceHeader;IILorg/jcodec/codecs/h264/H264Const$PartPred;I[B[BIIII[B[[Lorg/jcodec/codecs/h264/io/model/Frame;I)V

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget-object v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    aput-object p4, v1, v22

    aput-object p4, v0, v19

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget-object v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    const/4 v2, 0x3

    aput-object p5, v1, v2

    aput-object p5, v0, v18

    iget-object v2, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move/from16 v8, v24

    shl-int/lit8 v9, v8, 0x3

    move/from16 v10, v23

    shl-int/lit8 v11, v10, 0x3

    const/4 v5, 0x1

    iget-object v7, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move v3, v9

    move v4, v11

    move-object/from16 v6, p2

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->predictChromaInter([[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Utils$MvList;IIILorg/jcodec/common/model/Picture;[Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    iget-object v2, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v5, 0x2

    iget-object v7, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->predictChromaInter([[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Utils$MvList;IIILorg/jcodec/common/model/Picture;[Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getAddress(I)I

    move-result v7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move/from16 v3, v16

    move/from16 v4, v17

    move v5, v8

    move v6, v10

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->residualInter(Lorg/jcodec/codecs/h264/decode/MBlock;[[Lorg/jcodec/codecs/h264/io/model/Frame;ZZIII)V

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-static {v0, v1, v8, v10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->saveMvs(Lorg/jcodec/codecs/h264/decode/DeblockerInput;Lorg/jcodec/codecs/h264/H264Utils$MvList;II)V

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    iget-boolean v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    if-eqz v1, :cond_1

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->COMP_BLOCK_8x8_LUT:[[I

    goto :goto_1

    :cond_1
    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->COMP_BLOCK_4x4_LUT:[[I

    :goto_1
    iget-boolean v2, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    if-eqz v2, :cond_2

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->COMP_POS_8x8_LUT:[[I

    goto :goto_2

    :cond_2
    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->COMP_POS_4x4_LUT:[[I

    :goto_2
    move-object/from16 v3, p2

    invoke-static {v3, v0, v1, v2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->mergeResidual(Lorg/jcodec/common/model/Picture;[[[I[[I[[I)V

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    invoke-static {v0, v3, v8}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->collectPredictors(Lorg/jcodec/codecs/h264/decode/DecoderState;Lorg/jcodec/common/model/Picture;I)V

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->mbTypes:[Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v1, v0, v20

    return-void
.end method

.method predictInter16x16(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/common/model/Picture;IIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IILorg/jcodec/codecs/h264/H264Const$PartPred;)V
    .locals 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p11

    move/from16 v3, p12

    move-object/from16 v4, p13

    invoke-static {v4, v3}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v4

    const/4 v6, 0x0

    if-eqz v4, :cond_0

    iget-object v4, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v4, v6, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v7

    iget-object v4, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    shl-int/lit8 v15, p4, 0x2

    invoke-virtual {v4, v15, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v8

    iget-object v4, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    add-int/lit8 v14, v15, 0x4

    invoke-virtual {v4, v14, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v9

    iget-object v4, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTopLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v4, v6, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v10

    iget-object v4, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb16x16:Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;->refIdx:[I

    aget v4, v4, v3

    const/16 v16, 0x0

    move/from16 v11, p6

    move/from16 v12, p7

    move/from16 v13, p9

    move v5, v14

    move/from16 v14, p8

    move/from16 v17, v15

    move v15, v4

    invoke-static/range {v7 .. v16}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v4

    iget-object v7, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v7, v7, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v7, v6, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v18

    iget-object v7, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v7, v7, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move/from16 v8, v17

    invoke-virtual {v7, v8, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v19

    iget-object v7, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v7, v7, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v7, v5, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v20

    iget-object v5, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v5, v5, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTopLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v5, v6, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v21

    iget-object v5, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb16x16:Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;

    iget-object v5, v5, Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;->refIdx:[I

    aget v26, v5, v3

    const/16 v27, 0x1

    move/from16 v22, p6

    move/from16 v23, p7

    move/from16 v24, p9

    move/from16 v25, p8

    invoke-static/range {v18 .. v27}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v5

    iget-object v7, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb16x16:Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;

    iget-object v7, v7, Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;->mvdX:[I

    aget v7, v7, v3

    add-int/2addr v7, v4

    iget-object v8, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb16x16:Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;

    iget-object v8, v8, Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;->mvdY:[I

    aget v8, v8, v3

    add-int/2addr v8, v5

    const/16 v9, 0x8

    new-array v9, v9, [Ljava/lang/Object;

    const-string v10, "MVP: (%d, %d), MVD: (%d, %d), MV: (%d,%d,%d)"

    aput-object v10, v9, v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v10, 0x1

    aput-object v4, v9, v10

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x2

    aput-object v4, v9, v5

    iget-object v4, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb16x16:Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;->mvdX:[I

    aget v4, v4, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x3

    aput-object v4, v9, v5

    iget-object v4, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb16x16:Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;->mvdY:[I

    aget v4, v4, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x4

    aput-object v4, v9, v5

    const/4 v4, 0x5

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v9, v4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x6

    aput-object v4, v9, v5

    iget-object v4, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb16x16:Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;->refIdx:[I

    aget v4, v4, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v10, 0x7

    aput-object v4, v9, v10

    invoke-static {v9}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb16x16:Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB16x16;->refIdx:[I

    aget v1, v1, v3

    iget-object v9, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v4, p3, v3

    aget-object v10, v4, v1

    const/4 v12, 0x0

    shl-int/lit8 v4, p4, 0x6

    add-int v13, v4, v7

    shl-int/lit8 v4, p5, 0x6

    add-int v14, v4, v8

    const/16 v15, 0x10

    const/16 v16, 0x10

    move-object/from16 v11, p2

    invoke-virtual/range {v9 .. v16}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    invoke-static {v7, v8, v1}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v1

    iget-object v4, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTopLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    iget-object v5, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v5, v5, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    add-int/lit8 v7, v2, 0x3

    invoke-virtual {v5, v7, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v5

    invoke-virtual {v4, v6, v3, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    iget-object v4, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    add-int/lit8 v5, v2, 0x4

    invoke-static {v4, v3, v2, v5, v1}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->saveVect(Lorg/jcodec/codecs/h264/H264Utils$MvList;IIII)V

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v4, 0x4

    invoke-static {v2, v3, v6, v4, v1}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->saveVect(Lorg/jcodec/codecs/h264/H264Utils$MvList;IIII)V

    :goto_1
    const/16 v2, 0x10

    if-ge v6, v2, :cond_1

    move-object/from16 v2, p10

    invoke-virtual {v2, v6, v3, v1}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method
