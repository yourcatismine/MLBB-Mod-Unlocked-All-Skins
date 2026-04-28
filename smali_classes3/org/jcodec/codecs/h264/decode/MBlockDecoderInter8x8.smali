.class public Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;
.super Lorg/jcodec/codecs/h264/decode/MBlockDecoderBase;
.source "MBlockDecoderInter8x8.java"


# instance fields
.field private bDirectDecoder:Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;

.field private mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;


# direct methods
.method public constructor <init>(Lorg/jcodec/codecs/h264/decode/aso/Mapper;Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/decode/DeblockerInput;ILorg/jcodec/codecs/h264/decode/DecoderState;)V
    .locals 0

    invoke-direct {p0, p3, p4, p5, p6}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBase;-><init>(Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/decode/DeblockerInput;ILorg/jcodec/codecs/h264/decode/DecoderState;)V

    iput-object p1, p0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iput-object p2, p0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->bDirectDecoder:Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;

    return-void
.end method

.method private decodeSub4x4(Lorg/jcodec/codecs/h264/decode/MBlock;I[Lorg/jcodec/common/model/Picture;IIIIIIIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IIIIILorg/jcodec/common/model/Picture;II)V
    .locals 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p16

    move/from16 v13, p21

    move/from16 v14, p24

    const/4 v12, 0x0

    move/from16 v3, p10

    move/from16 v4, p7

    move/from16 v5, p8

    move/from16 v6, p6

    move/from16 v7, p15

    move/from16 v8, p13

    move/from16 v9, p13

    move/from16 v10, p12

    move/from16 v11, p21

    invoke-static/range {v3 .. v12}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v15

    const/4 v12, 0x1

    invoke-static/range {v3 .. v12}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v3

    iget-object v4, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX1:[[I

    aget-object v4, v4, v14

    aget v4, v4, p2

    add-int/2addr v4, v15

    iget-object v5, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v5, v5, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY1:[[I

    aget-object v5, v5, v14

    aget v5, v5, p2

    add-int/2addr v5, v3

    invoke-static {v4, v5, v13}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v12

    move/from16 v4, p17

    invoke-virtual {v2, v4, v14, v12}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    const/16 v11, 0x8

    new-array v4, v11, [Ljava/lang/Object;

    const/16 v16, 0x0

    const-string v17, "MVP: (%d, %d), MVD: (%d, %d), MV: (%d,%d,%d)"

    aput-object v17, v4, v16

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v15, 0x1

    aput-object v5, v4, v15

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v18, 0x2

    aput-object v3, v4, v18

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX1:[[I

    aget-object v3, v3, v14

    aget v3, v3, p2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v19, 0x3

    aput-object v3, v4, v19

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY1:[[I

    aget-object v3, v3, v14

    aget v3, v3, p2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v20, 0x4

    aput-object v3, v4, v20

    invoke-static {v12}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v21, 0x5

    aput-object v3, v4, v21

    invoke-static {v12}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v22, 0x6

    aput-object v3, v4, v22

    invoke-static/range {p21 .. p21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v23, 0x7

    aput-object v3, v4, v23

    invoke-static {v4}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    const/4 v7, 0x1

    const/16 v24, 0x0

    move v3, v12

    move/from16 v4, p8

    move/from16 v5, p9

    move/from16 v6, p7

    move/from16 v9, p14

    move/from16 v10, p13

    const/16 v15, 0x8

    move/from16 v11, p21

    move/from16 v25, v12

    move/from16 v12, v24

    invoke-static/range {v3 .. v12}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v24

    const/4 v12, 0x1

    move/from16 v3, v25

    invoke-static/range {v3 .. v12}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v3

    iget-object v4, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX2:[[I

    aget-object v4, v4, v14

    aget v4, v4, p2

    add-int v4, v4, v24

    iget-object v5, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v5, v5, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY2:[[I

    aget-object v5, v5, v14

    aget v5, v5, p2

    add-int/2addr v5, v3

    invoke-static {v4, v5, v13}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v12

    move/from16 v4, p18

    invoke-virtual {v2, v4, v14, v12}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    new-array v4, v15, [Ljava/lang/Object;

    aput-object v17, v4, v16

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x1

    aput-object v5, v4, v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v18

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX2:[[I

    aget-object v3, v3, v14

    aget v3, v3, p2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v19

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY2:[[I

    aget-object v3, v3, v14

    aget v3, v3, p2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v20

    invoke-static {v12}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v21

    invoke-static {v12}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v22

    invoke-static/range {p21 .. p21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v23

    invoke-static {v4}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    const/4 v8, 0x1

    const/4 v9, 0x1

    const/16 v24, 0x0

    move/from16 v3, p11

    move/from16 v4, v25

    move v5, v12

    move/from16 v6, p10

    move/from16 v7, p15

    move/from16 v10, p15

    move/from16 v26, v12

    move/from16 v12, v24

    invoke-static/range {v3 .. v12}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v24

    const/4 v12, 0x1

    move/from16 v5, v26

    invoke-static/range {v3 .. v12}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v3

    iget-object v4, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX3:[[I

    aget-object v4, v4, v14

    aget v4, v4, p2

    add-int v4, v4, v24

    iget-object v5, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v5, v5, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY3:[[I

    aget-object v5, v5, v14

    aget v5, v5, p2

    add-int/2addr v5, v3

    invoke-static {v4, v5, v13}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v4

    move/from16 v5, p19

    invoke-virtual {v2, v5, v14, v4}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    new-array v5, v15, [Ljava/lang/Object;

    aput-object v17, v5, v16

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v5, v7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v5, v18

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX3:[[I

    aget-object v3, v3, v14

    aget v3, v3, p2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v5, v19

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY3:[[I

    aget-object v3, v3, v14

    aget v3, v3, p2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v5, v20

    invoke-static {v4}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v5, v21

    invoke-static {v4}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v5, v22

    invoke-static/range {p21 .. p21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v5, v23

    invoke-static {v5}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    sget v3, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->NULL_VECTOR:I

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v9, 0x0

    move/from16 p6, v4

    move/from16 p7, v26

    move/from16 p8, v3

    move/from16 p9, v25

    move/from16 p10, v5

    move/from16 p11, v6

    move/from16 p12, v7

    move/from16 p13, v8

    move/from16 p14, p21

    move/from16 p15, v9

    invoke-static/range {p6 .. p15}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v3

    sget v5, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->NULL_VECTOR:I

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x1

    move/from16 p8, v5

    move/from16 p10, v6

    move/from16 p11, v7

    move/from16 p12, v8

    move/from16 p13, v9

    move/from16 p15, v10

    invoke-static/range {p6 .. p15}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v5

    iget-object v6, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v6, v6, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX4:[[I

    aget-object v6, v6, v14

    aget v6, v6, p2

    add-int/2addr v6, v3

    iget-object v7, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v7, v7, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY4:[[I

    aget-object v7, v7, v14

    aget v7, v7, p2

    add-int/2addr v7, v5

    invoke-static {v6, v7, v13}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v6

    move/from16 v7, p20

    invoke-virtual {v2, v7, v14, v6}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    new-array v2, v15, [Ljava/lang/Object;

    aput-object v17, v2, v16

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v7, 0x1

    aput-object v3, v2, v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v18

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX4:[[I

    aget-object v3, v3, v14

    aget v3, v3, p2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v19

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY4:[[I

    aget-object v1, v1, v14

    aget v1, v1, p2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v20

    invoke-static {v6}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v21

    invoke-static {v6}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v22

    invoke-static/range {p21 .. p21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v23

    invoke-static {v2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v2, p3, v13

    invoke-static/range {v25 .. v25}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v3

    add-int v3, p4, v3

    invoke-static/range {v25 .. v25}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v5

    add-int v5, p5, v5

    const/4 v7, 0x4

    const/4 v8, 0x4

    move-object/from16 p6, v1

    move-object/from16 p7, v2

    move-object/from16 p8, p22

    move/from16 p9, p23

    move/from16 p10, v3

    move/from16 p11, v5

    move/from16 p12, v7

    move/from16 p13, v8

    invoke-virtual/range {p6 .. p13}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v2, p3, v13

    add-int/lit8 v3, p23, 0x4

    invoke-static/range {v26 .. v26}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v5

    add-int v5, p4, v5

    add-int/lit8 v5, v5, 0x10

    invoke-static/range {v26 .. v26}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v7

    add-int v7, p5, v7

    const/4 v9, 0x4

    move-object/from16 p6, v1

    move-object/from16 p7, v2

    move/from16 p9, v3

    move/from16 p10, v5

    move/from16 p11, v7

    move/from16 p12, v8

    move/from16 p13, v9

    invoke-virtual/range {p6 .. p13}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v2, p3, v13

    invoke-virtual/range {p22 .. p22}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v3

    mul-int/lit8 v3, v3, 0x4

    add-int v3, p23, v3

    invoke-static {v4}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v5

    add-int v5, p4, v5

    invoke-static {v4}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v4

    add-int v4, p5, v4

    add-int/lit8 v4, v4, 0x10

    const/4 v7, 0x4

    move-object/from16 p6, v1

    move-object/from16 p7, v2

    move/from16 p9, v3

    move/from16 p10, v5

    move/from16 p11, v4

    move/from16 p12, v7

    move/from16 p13, v8

    invoke-virtual/range {p6 .. p13}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v2, p3, v13

    invoke-virtual/range {p22 .. p22}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v3

    mul-int/lit8 v3, v3, 0x4

    add-int v3, p23, v3

    add-int/lit8 v3, v3, 0x4

    invoke-static {v6}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v4

    add-int v4, p4, v4

    add-int/lit8 v4, v4, 0x10

    invoke-static {v6}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v5

    add-int v5, p5, v5

    add-int/lit8 v5, v5, 0x10

    const/4 v6, 0x4

    move-object/from16 p1, v1

    move-object/from16 p2, v2

    move-object/from16 p3, p22

    move/from16 p4, v3

    move/from16 p5, v4

    move/from16 p6, v5

    move/from16 p7, v6

    move/from16 p8, v7

    invoke-virtual/range {p1 .. p8}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    return-void
.end method

.method private decodeSub4x8(Lorg/jcodec/codecs/h264/decode/MBlock;I[Lorg/jcodec/common/model/Picture;IIIIIIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IIIIILorg/jcodec/common/model/Picture;II)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p15

    move/from16 v13, p20

    move/from16 v14, p23

    const/4 v12, 0x0

    move/from16 v3, p10

    move/from16 v4, p7

    move/from16 v5, p8

    move/from16 v6, p6

    move/from16 v7, p14

    move/from16 v8, p12

    move/from16 v9, p12

    move/from16 v10, p11

    move/from16 v11, p20

    invoke-static/range {v3 .. v12}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v15

    const/4 v12, 0x1

    invoke-static/range {v3 .. v12}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v3

    iget-object v4, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX1:[[I

    aget-object v4, v4, v14

    aget v4, v4, p2

    add-int/2addr v4, v15

    iget-object v5, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v5, v5, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY1:[[I

    aget-object v5, v5, v14

    aget v5, v5, p2

    add-int/2addr v5, v3

    invoke-static {v4, v5, v13}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v12

    move/from16 v4, p16

    invoke-virtual {v2, v4, v14, v12}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    move/from16 v4, p18

    invoke-virtual {v2, v4, v14, v12}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    const/16 v11, 0x8

    new-array v4, v11, [Ljava/lang/Object;

    const/16 v16, 0x0

    const-string v17, "MVP: (%d, %d), MVD: (%d, %d), MV: (%d,%d,%d)"

    aput-object v17, v4, v16

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v15, 0x1

    aput-object v5, v4, v15

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v18, 0x2

    aput-object v3, v4, v18

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX1:[[I

    aget-object v3, v3, v14

    aget v3, v3, p2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v19, 0x3

    aput-object v3, v4, v19

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY1:[[I

    aget-object v3, v3, v14

    aget v3, v3, p2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v20, 0x4

    aput-object v3, v4, v20

    invoke-static {v12}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v21, 0x5

    aput-object v3, v4, v21

    invoke-static {v12}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v22, 0x6

    aput-object v3, v4, v22

    invoke-static/range {p20 .. p20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v23, 0x7

    aput-object v3, v4, v23

    invoke-static {v4}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    const/4 v7, 0x1

    const/16 v24, 0x0

    move v3, v12

    move/from16 v4, p8

    move/from16 v5, p9

    move/from16 v6, p7

    move/from16 v9, p13

    move/from16 v10, p12

    const/16 v15, 0x8

    move/from16 v11, p20

    move/from16 v25, v12

    move/from16 v12, v24

    invoke-static/range {v3 .. v12}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v24

    const/4 v12, 0x1

    move/from16 v3, v25

    invoke-static/range {v3 .. v12}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v3

    iget-object v4, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX2:[[I

    aget-object v4, v4, v14

    aget v4, v4, p2

    add-int v4, v4, v24

    iget-object v5, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v5, v5, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY2:[[I

    aget-object v5, v5, v14

    aget v5, v5, p2

    add-int/2addr v5, v3

    invoke-static {v4, v5, v13}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v4

    move/from16 v5, p17

    invoke-virtual {v2, v5, v14, v4}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    move/from16 v5, p19

    invoke-virtual {v2, v5, v14, v4}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    new-array v2, v15, [Ljava/lang/Object;

    aput-object v17, v2, v16

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x1

    aput-object v5, v2, v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v18

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX2:[[I

    aget-object v3, v3, v14

    aget v3, v3, p2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v19

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY2:[[I

    aget-object v1, v1, v14

    aget v1, v1, p2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v20

    invoke-static {v4}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v21

    invoke-static {v4}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v22

    invoke-static/range {p20 .. p20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v23

    invoke-static {v2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v2, p3, v13

    invoke-static/range {v25 .. v25}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v3

    add-int v3, p4, v3

    invoke-static/range {v25 .. v25}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v5

    add-int v5, p5, v5

    const/4 v6, 0x4

    const/16 v7, 0x8

    move-object/from16 p6, v1

    move-object/from16 p7, v2

    move-object/from16 p8, p21

    move/from16 p9, p22

    move/from16 p10, v3

    move/from16 p11, v5

    move/from16 p12, v6

    move/from16 p13, v7

    invoke-virtual/range {p6 .. p13}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v2, p3, v13

    add-int/lit8 v3, p22, 0x4

    invoke-static {v4}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v5

    add-int v5, p4, v5

    add-int/lit8 v5, v5, 0x10

    invoke-static {v4}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v4

    add-int v4, p5, v4

    move-object/from16 p1, v1

    move-object/from16 p2, v2

    move-object/from16 p3, p21

    move/from16 p4, v3

    move/from16 p5, v5

    move/from16 p6, v4

    move/from16 p7, v6

    move/from16 p8, v7

    invoke-virtual/range {p1 .. p8}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    return-void
.end method

.method private decodeSub8x4(Lorg/jcodec/codecs/h264/decode/MBlock;I[Lorg/jcodec/common/model/Picture;IIIIIIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IIIIILorg/jcodec/common/model/Picture;II)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p15

    move/from16 v13, p20

    move/from16 v14, p23

    const/4 v12, 0x0

    move/from16 v3, p9

    move/from16 v4, p7

    move/from16 v5, p8

    move/from16 v6, p6

    move/from16 v7, p14

    move/from16 v8, p12

    move/from16 v9, p13

    move/from16 v10, p11

    move/from16 v11, p20

    invoke-static/range {v3 .. v12}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v15

    const/4 v12, 0x1

    invoke-static/range {v3 .. v12}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v3

    iget-object v4, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX1:[[I

    aget-object v4, v4, v14

    aget v4, v4, p2

    add-int/2addr v4, v15

    iget-object v5, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v5, v5, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY1:[[I

    aget-object v5, v5, v14

    aget v5, v5, p2

    add-int/2addr v5, v3

    invoke-static {v4, v5, v13}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v12

    move/from16 v4, p16

    invoke-virtual {v2, v4, v14, v12}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    move/from16 v4, p17

    invoke-virtual {v2, v4, v14, v12}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    const/16 v11, 0x8

    new-array v4, v11, [Ljava/lang/Object;

    const/16 v16, 0x0

    const-string v17, "MVP: (%d, %d), MVD: (%d, %d), MV: (%d,%d,%d)"

    aput-object v17, v4, v16

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v15, 0x1

    aput-object v5, v4, v15

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v18, 0x2

    aput-object v3, v4, v18

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX1:[[I

    aget-object v3, v3, v14

    aget v3, v3, p2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v19, 0x3

    aput-object v3, v4, v19

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY1:[[I

    aget-object v3, v3, v14

    aget v3, v3, p2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v20, 0x4

    aput-object v3, v4, v20

    invoke-static {v12}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v21, 0x5

    aput-object v3, v4, v21

    invoke-static {v12}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v22, 0x6

    aput-object v3, v4, v22

    invoke-static/range {p20 .. p20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v23, 0x7

    aput-object v3, v4, v23

    invoke-static {v4}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    sget v5, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->NULL_VECTOR:I

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/16 v24, 0x0

    move/from16 v3, p10

    move v4, v12

    move/from16 v6, p9

    move/from16 v10, p14

    const/16 v15, 0x8

    move/from16 v11, p20

    move/from16 v25, v12

    move/from16 v12, v24

    invoke-static/range {v3 .. v12}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v24

    sget v5, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->NULL_VECTOR:I

    const/4 v12, 0x1

    move/from16 v4, v25

    invoke-static/range {v3 .. v12}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v3

    iget-object v4, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX2:[[I

    aget-object v4, v4, v14

    aget v4, v4, p2

    add-int v4, v4, v24

    iget-object v5, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v5, v5, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY2:[[I

    aget-object v5, v5, v14

    aget v5, v5, p2

    add-int/2addr v5, v3

    invoke-static {v4, v5, v13}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v4

    move/from16 v5, p18

    invoke-virtual {v2, v5, v14, v4}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    move/from16 v5, p19

    invoke-virtual {v2, v5, v14, v4}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    new-array v2, v15, [Ljava/lang/Object;

    aput-object v17, v2, v16

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x1

    aput-object v5, v2, v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v18

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX2:[[I

    aget-object v3, v3, v14

    aget v3, v3, p2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v19

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY2:[[I

    aget-object v1, v1, v14

    aget v1, v1, p2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v20

    invoke-static {v4}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v21

    invoke-static {v4}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v22

    invoke-static/range {p20 .. p20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v23

    invoke-static {v2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v2, p3, v13

    invoke-static/range {v25 .. v25}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v3

    add-int v3, p4, v3

    invoke-static/range {v25 .. v25}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v5

    add-int v5, p5, v5

    const/16 v6, 0x8

    const/4 v7, 0x4

    move-object/from16 p6, v1

    move-object/from16 p7, v2

    move-object/from16 p8, p21

    move/from16 p9, p22

    move/from16 p10, v3

    move/from16 p11, v5

    move/from16 p12, v6

    move/from16 p13, v7

    invoke-virtual/range {p6 .. p13}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v2, p3, v13

    invoke-virtual/range {p21 .. p21}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v3

    mul-int/lit8 v3, v3, 0x4

    add-int v3, p22, v3

    invoke-static {v4}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v5

    add-int v5, p4, v5

    invoke-static {v4}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v4

    add-int v4, p5, v4

    add-int/lit8 v4, v4, 0x10

    move-object/from16 p1, v1

    move-object/from16 p2, v2

    move-object/from16 p3, p21

    move/from16 p4, v3

    move/from16 p5, v5

    move/from16 p6, v4

    move/from16 p7, v6

    move/from16 p8, v7

    invoke-virtual/range {p1 .. p8}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    return-void
.end method

.method private decodeSub8x8(Lorg/jcodec/codecs/h264/decode/MBlock;I[Lorg/jcodec/common/model/Picture;IIIIIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IIIIILorg/jcodec/common/model/Picture;II)V
    .locals 15

    move-object/from16 v0, p1

    move-object/from16 v1, p14

    move/from16 v12, p19

    move/from16 v13, p22

    const/4 v11, 0x0

    move/from16 v2, p9

    move/from16 v3, p7

    move/from16 v4, p8

    move/from16 v5, p6

    move/from16 v6, p13

    move/from16 v7, p11

    move/from16 v8, p12

    move/from16 v9, p10

    move/from16 v10, p19

    invoke-static/range {v2 .. v11}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v14

    const/4 v11, 0x1

    invoke-static/range {v2 .. v11}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->calcMVPredictionMedian(IIIIZZZZII)I

    move-result v2

    iget-object v3, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX1:[[I

    aget-object v3, v3, v13

    aget v3, v3, p2

    add-int/2addr v3, v14

    iget-object v4, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY1:[[I

    aget-object v4, v4, v13

    aget v4, v4, p2

    add-int/2addr v4, v2

    invoke-static {v3, v4, v12}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v3

    move/from16 v4, p15

    invoke-virtual {v1, v4, v13, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    move/from16 v4, p16

    invoke-virtual {v1, v4, v13, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    move/from16 v4, p17

    invoke-virtual {v1, v4, v13, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    move/from16 v4, p18

    invoke-virtual {v1, v4, v13, v3}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->setMv(III)V

    const/16 v1, 0x8

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v4, 0x0

    const-string v5, "MVP: (%d, %d), MVD: (%d, %d), MV: (%d,%d,%d)"

    aput-object v5, v1, v4

    const/4 v4, 0x1

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v4

    const/4 v4, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v4

    iget-object v2, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdX1:[[I

    aget-object v2, v2, v13

    aget v2, v2, p2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x3

    aput-object v2, v1, v4

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->mvdY1:[[I

    aget-object v0, v0, v13

    aget v0, v0, p2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x4

    aput-object v0, v1, v2

    invoke-static {v3}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x5

    aput-object v0, v1, v2

    invoke-static {v3}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x6

    aput-object v0, v1, v2

    const/4 v0, 0x7

    invoke-static/range {p19 .. p19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v0

    invoke-static {v1}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    move-object v0, p0

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->interpolator:Lorg/jcodec/codecs/h264/decode/BlockInterpolator;

    aget-object v2, p3, v12

    invoke-static {v3}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v4

    add-int v4, p4, v4

    invoke-static {v3}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v3

    add-int v3, p5, v3

    const/16 v5, 0x8

    const/16 v6, 0x8

    move-object/from16 p1, v1

    move-object/from16 p2, v2

    move-object/from16 p3, p20

    move/from16 p4, p21

    move/from16 p5, v4

    move/from16 p6, v3

    move/from16 p7, v5

    move/from16 p8, v6

    invoke-virtual/range {p1 .. p8}, Lorg/jcodec/codecs/h264/decode/BlockInterpolator;->getBlockLuma(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    return-void
.end method

.method private decodeSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;II[Lorg/jcodec/common/model/Picture;IIIIIIIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IIIIILorg/jcodec/common/model/Picture;II)V
    .locals 25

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
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move/from16 v8, p9

    move/from16 v9, p10

    move/from16 v10, p11

    move/from16 v11, p12

    move/from16 v12, p13

    move/from16 v13, p14

    move/from16 v14, p15

    move/from16 v15, p16

    move-object/from16 v16, p17

    move/from16 v17, p18

    move/from16 v18, p19

    move/from16 v19, p20

    move/from16 v20, p21

    move/from16 v21, p22

    move-object/from16 v22, p23

    move/from16 v23, p24

    move/from16 v24, p25

    invoke-direct/range {v0 .. v24}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->decodeSub4x4(Lorg/jcodec/codecs/h264/decode/MBlock;I[Lorg/jcodec/common/model/Picture;IIIIIIIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IIIIILorg/jcodec/common/model/Picture;II)V

    goto/16 :goto_0

    :cond_1
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move/from16 v8, p9

    move/from16 v9, p10

    move/from16 v10, p11

    move/from16 v11, p13

    move/from16 v12, p14

    move/from16 v13, p15

    move/from16 v14, p16

    move-object/from16 v15, p17

    move/from16 v16, p18

    move/from16 v17, p19

    move/from16 v18, p20

    move/from16 v19, p21

    move/from16 v20, p22

    move-object/from16 v21, p23

    move/from16 v22, p24

    move/from16 v23, p25

    invoke-direct/range {v0 .. v23}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->decodeSub4x8(Lorg/jcodec/codecs/h264/decode/MBlock;I[Lorg/jcodec/common/model/Picture;IIIIIIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IIIIILorg/jcodec/common/model/Picture;II)V

    goto/16 :goto_0

    :cond_2
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move/from16 v8, p10

    move/from16 v9, p11

    move/from16 v10, p12

    move/from16 v11, p13

    move/from16 v12, p14

    move/from16 v13, p15

    move/from16 v14, p16

    move-object/from16 v15, p17

    move/from16 v16, p18

    move/from16 v17, p19

    move/from16 v18, p20

    move/from16 v19, p21

    move/from16 v20, p22

    move-object/from16 v21, p23

    move/from16 v22, p24

    move/from16 v23, p25

    invoke-direct/range {v0 .. v23}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->decodeSub8x4(Lorg/jcodec/codecs/h264/decode/MBlock;I[Lorg/jcodec/common/model/Picture;IIIIIIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IIIIILorg/jcodec/common/model/Picture;II)V

    goto :goto_0

    :cond_3
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move/from16 v8, p10

    move/from16 v9, p11

    move/from16 v10, p13

    move/from16 v11, p14

    move/from16 v12, p15

    move/from16 v13, p16

    move-object/from16 v14, p17

    move/from16 v15, p18

    move/from16 v16, p19

    move/from16 v17, p20

    move/from16 v18, p21

    move/from16 v19, p22

    move-object/from16 v20, p23

    move/from16 v21, p24

    move/from16 v22, p25

    invoke-direct/range {v0 .. v22}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->decodeSub8x8(Lorg/jcodec/codecs/h264/decode/MBlock;I[Lorg/jcodec/common/model/Picture;IIIIIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IIIIILorg/jcodec/common/model/Picture;II)V

    :goto_0
    return-void
.end method

.method private predict8x8B(Lorg/jcodec/codecs/h264/decode/MBlock;[[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/common/model/Picture;ZIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;[Lorg/jcodec/codecs/h264/H264Const$PartPred;)V
    .locals 28

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move/from16 v13, p5

    move-object/from16 v12, p11

    const/4 v11, 0x0

    const/4 v0, 0x0

    :goto_0
    const/4 v10, 0x4

    if-ge v0, v10, :cond_0

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->bPartPredModes:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget-object v2, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v2, v2, v0

    aget-object v1, v1, v2

    aput-object v1, p12, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v9, 0x0

    :goto_1
    if-ge v9, v10, :cond_2

    aget-object v0, p12, v9

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const$PartPred;->Direct:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    if-ne v0, v1, :cond_1

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->bDirectDecoder:Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->ARRAY:[[I

    aget-object v16, v1, v9

    move-object/from16 v1, p2

    move/from16 v2, p5

    move/from16 v3, p6

    move/from16 v4, p7

    move/from16 v5, p8

    move/from16 v6, p9

    move/from16 v7, p10

    move-object/from16 v8, p11

    move/from16 v17, v9

    move-object/from16 v9, p12

    move-object/from16 v10, p3

    const/4 v12, 0x0

    move-object/from16 v11, v16

    invoke-virtual/range {v0 .. v11}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->predictBDirect([[Lorg/jcodec/codecs/h264/io/model/Frame;IIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;[Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/common/model/Picture;[I)V

    goto :goto_2

    :cond_1
    move/from16 v17, v9

    const/4 v12, 0x0

    :goto_2
    add-int/lit8 v9, v17, 0x1

    move-object/from16 v12, p11

    const/4 v10, 0x4

    const/4 v11, 0x0

    goto :goto_1

    :cond_2
    const/4 v12, 0x0

    const/4 v1, 0x0

    :goto_3
    const/4 v0, 0x2

    if-ge v1, v0, :cond_7

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->bPartPredModes:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget-object v3, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v3, v3, v12

    aget-object v2, v2, v3

    invoke-static {v2, v1}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x0

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->bSubMbTypes:[I

    iget-object v4, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v4, v4, v12

    aget v3, v3, v4

    aget-object v4, p2, v1

    shl-int/lit8 v5, v13, 0x6

    shl-int/lit8 v6, p6, 0x6

    iget-object v7, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v7, v7, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTopLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v7, v12, v1}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v7

    iget-object v8, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v8, v8, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    shl-int/lit8 v10, v13, 0x2

    invoke-virtual {v8, v10, v1}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v8

    iget-object v9, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v9, v9, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    add-int/lit8 v11, v10, 0x1

    invoke-virtual {v9, v11, v1}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v9

    iget-object v11, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v11, v11, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    add-int/2addr v10, v0

    invoke-virtual {v11, v10, v1}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v10

    iget-object v11, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v11, v11, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v11, v12, v1}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v11

    const/4 v2, 0x1

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v0, v2, v1}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v0

    const/4 v2, 0x0

    move v12, v0

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x4

    const/16 v21, 0x5

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->refIdx:[[I

    aget-object v0, v0, v1

    aget v22, v0, v2

    iget-object v0, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v23, v0, v1

    const/16 v24, 0x0

    move-object/from16 v0, p0

    move/from16 p4, v1

    move-object/from16 v1, p1

    move/from16 v13, p9

    move/from16 v14, p8

    move/from16 v15, p8

    move/from16 v16, p7

    move-object/from16 v17, p11

    move/from16 v25, p4

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v25}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->decodeSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;II[Lorg/jcodec/common/model/Picture;IIIIIIIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IIIIILorg/jcodec/common/model/Picture;II)V

    goto :goto_4

    :cond_3
    move/from16 p4, v1

    :goto_4
    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bPartPredModes:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    move-object/from16 v15, p1

    iget-object v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    const/4 v14, 0x1

    aget v1, v1, v14

    aget-object v0, v0, v1

    move/from16 v13, p4

    invoke-static {v0, v13}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    const/4 v1, 0x5

    if-eqz v0, :cond_4

    const/4 v2, 0x1

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bSubMbTypes:[I

    iget-object v3, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v3, v3, v14

    aget v3, v0, v3

    aget-object v4, p2, v13

    move/from16 v0, p5

    shl-int/lit8 v5, v0, 0x6

    add-int/lit8 v5, v5, 0x20

    shl-int/lit8 v6, p6, 0x6

    move-object/from16 v12, p0

    iget-object v7, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v7, v7, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    shl-int/lit8 v10, v0, 0x2

    add-int/lit8 v8, v10, 0x1

    invoke-virtual {v7, v8, v13}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v7

    iget-object v8, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v8, v8, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    add-int/lit8 v9, v10, 0x2

    invoke-virtual {v8, v9, v13}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v8

    iget-object v9, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v9, v9, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    add-int/lit8 v11, v10, 0x3

    invoke-virtual {v9, v11, v13}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v9

    iget-object v11, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v11, v11, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v2, 0x4

    add-int/2addr v10, v2

    invoke-virtual {v11, v10, v13}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v10

    move-object/from16 v11, p11

    invoke-virtual {v11, v14, v13}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v16

    move-object v2, v11

    move/from16 v11, v16

    invoke-virtual {v2, v1, v13}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v16

    move-object v2, v12

    move/from16 v12, v16

    const/16 v16, 0x1

    const/16 v18, 0x2

    const/16 v19, 0x3

    const/16 v20, 0x6

    const/16 v21, 0x7

    iget-object v1, v15, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->refIdx:[[I

    aget-object v1, v1, v13

    aget v22, v1, v14

    iget-object v1, v2, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v23, v1, v13

    const/16 v24, 0x8

    move v1, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 p12, v13

    move/from16 v13, p8

    move/from16 v14, p8

    move/from16 v15, p10

    move-object/from16 v17, p11

    move/from16 v25, p12

    const/4 v2, 0x1

    invoke-direct/range {v0 .. v25}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->decodeSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;II[Lorg/jcodec/common/model/Picture;IIIIIIIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IIIIILorg/jcodec/common/model/Picture;II)V

    goto :goto_5

    :cond_4
    move/from16 p12, v13

    :goto_5
    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bPartPredModes:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    move-object/from16 v13, p1

    iget-object v1, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    const/4 v15, 0x2

    aget v1, v1, v15

    aget-object v0, v0, v1

    move/from16 v1, p12

    invoke-static {v0, v1}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    const/4 v14, 0x3

    const/4 v12, 0x6

    if-eqz v0, :cond_5

    const/4 v2, 0x2

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bSubMbTypes:[I

    iget-object v3, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v3, v3, v15

    aget v3, v0, v3

    aget-object v4, p2, v1

    move/from16 v0, p5

    shl-int/lit8 v5, v0, 0x6

    shl-int/lit8 v6, p6, 0x6

    add-int/lit8 v6, v6, 0x20

    move-object/from16 v11, p0

    iget-object v7, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v7, v7, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v10, 0x1

    invoke-virtual {v7, v10, v1}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v7

    move-object/from16 v10, p11

    const/4 v9, 0x4

    invoke-virtual {v10, v9, v1}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v8

    const/4 v2, 0x5

    invoke-virtual {v10, v2, v1}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v16

    move/from16 v9, v16

    invoke-virtual {v10, v12, v1}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v16

    move/from16 v10, v16

    iget-object v2, v11, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v2, v15, v1}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v2

    move-object v15, v11

    move v11, v2

    iget-object v2, v15, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v2, v14, v1}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v2

    move v12, v2

    const/4 v2, 0x1

    const/16 v26, 0x3

    move v14, v2

    move-object v14, v15

    const/16 v16, 0x2

    move v15, v2

    const/16 v18, 0x8

    const/16 v19, 0x9

    const/16 v20, 0xc

    const/16 v21, 0xd

    iget-object v2, v13, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->refIdx:[[I

    aget-object v2, v2, v1

    aget v22, v2, v16

    iget-object v2, v14, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v23, v2, v1

    const/16 v24, 0x80

    move v2, v0

    move-object/from16 v0, p0

    move/from16 v27, v1

    move-object/from16 v1, p1

    move/from16 v13, p7

    move/from16 v16, p7

    move-object/from16 v17, p11

    move/from16 v25, v27

    const/4 v2, 0x2

    const/4 v14, 0x1

    invoke-direct/range {v0 .. v25}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->decodeSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;II[Lorg/jcodec/common/model/Picture;IIIIIIIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IIIIILorg/jcodec/common/model/Picture;II)V

    goto :goto_6

    :cond_5
    move/from16 v27, v1

    const/16 v26, 0x3

    :goto_6
    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bPartPredModes:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    move-object/from16 v1, p1

    iget-object v2, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v2, v2, v26

    aget-object v0, v0, v2

    move/from16 v15, v27

    invoke-static {v0, v15}, Lorg/jcodec/codecs/h264/H264Const;->usesList(Lorg/jcodec/codecs/h264/H264Const$PartPred;I)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v2, 0x3

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bSubMbTypes:[I

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v3, v3, v26

    aget v3, v0, v3

    aget-object v4, p2, v15

    move/from16 v0, p5

    shl-int/lit8 v5, v0, 0x6

    add-int/lit8 v5, v5, 0x20

    shl-int/lit8 v6, p6, 0x6

    add-int/lit8 v6, v6, 0x20

    move-object/from16 v14, p11

    const/4 v7, 0x5

    invoke-virtual {v14, v7, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v7

    const/4 v8, 0x6

    invoke-virtual {v14, v8, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v8

    const/4 v9, 0x7

    invoke-virtual {v14, v9, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v9

    sget v10, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->NULL_VECTOR:I

    const/16 v11, 0x9

    invoke-virtual {v14, v11, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v11

    const/16 v12, 0xd

    invoke-virtual {v14, v12, v15}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v12

    const/4 v13, 0x1

    const/16 v16, 0x1

    move/from16 v14, v16

    const/16 v16, 0x0

    move/from16 v27, v15

    move/from16 v15, v16

    const/16 v16, 0x1

    const/16 v18, 0xa

    const/16 v19, 0xb

    const/16 v20, 0xe

    const/16 v21, 0xf

    iget-object v2, v1, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->refIdx:[[I

    aget-object v2, v2, v27

    aget v22, v2, v26

    move-object/from16 v2, p0

    iget-object v13, v2, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v23, v13, v27

    const/16 v24, 0x88

    move v13, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v17, p11

    move/from16 v25, v27

    const/4 v2, 0x3

    const/4 v13, 0x1

    invoke-direct/range {v0 .. v25}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->decodeSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;II[Lorg/jcodec/common/model/Picture;IIIIIIIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IIIIILorg/jcodec/common/model/Picture;II)V

    goto :goto_7

    :cond_6
    move/from16 v27, v15

    :goto_7
    add-int/lit8 v1, v27, 0x1

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move/from16 v13, p5

    const/4 v12, 0x0

    goto/16 :goto_3

    :cond_7
    const/4 v10, 0x1

    const/4 v14, 0x0

    :goto_8
    const/4 v15, 0x4

    if-ge v14, v15, :cond_8

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->BLK8x8_BLOCKS:[[I

    aget-object v0, v0, v14

    const/4 v13, 0x0

    aget v0, v0, v13

    move-object/from16 v12, p0

    iget-object v1, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    move-object/from16 v11, p11

    invoke-virtual {v11, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0R(I)I

    move-result v2

    invoke-virtual {v11, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv1R(I)I

    move-result v3

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->bPartPredModes:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    move-object/from16 v9, p1

    iget-object v4, v9, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v4, v4, v14

    aget-object v4, v0, v4

    const/4 v5, 0x0

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v0, v0, v13

    invoke-virtual {v0, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v6

    iget-object v0, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->mbb:[Lorg/jcodec/common/model/Picture;

    aget-object v0, v0, v10

    invoke-virtual {v0, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v7

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->BLK_8x8_MB_OFF_LUMA:[I

    aget v8, v0, v14

    const/16 v16, 0x10

    const/16 v17, 0x8

    const/16 v18, 0x8

    move-object/from16 v0, p3

    invoke-virtual {v0, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v19

    iget v13, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->poc:I

    move-object v0, v1

    move v1, v2

    move v2, v3

    move-object v3, v4

    move v4, v5

    move-object v5, v6

    move-object v6, v7

    move v7, v8

    move/from16 v8, v16

    move/from16 v9, v17

    const/16 v16, 0x1

    move/from16 v10, v18

    move-object v15, v11

    move-object/from16 v11, v19

    move-object/from16 v12, p2

    const/16 v17, 0x0

    invoke-static/range {v0 .. v13}, Lorg/jcodec/codecs/h264/decode/PredictionMerger;->mergePrediction(Lorg/jcodec/codecs/h264/io/model/SliceHeader;IILorg/jcodec/codecs/h264/H264Const$PartPred;I[B[BIIII[B[[Lorg/jcodec/codecs/h264/io/model/Frame;I)V

    add-int/lit8 v14, v14, 0x1

    const/4 v10, 0x1

    goto :goto_8

    :cond_8
    move-object/from16 v0, p0

    move-object/from16 v15, p11

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    move/from16 v2, p5

    invoke-static {v1, v2, v15}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->savePrediction8x8(Lorg/jcodec/codecs/h264/decode/DecoderState;ILorg/jcodec/codecs/h264/H264Utils$MvList;)V

    return-void
.end method

.method private predict8x8P(Lorg/jcodec/codecs/h264/decode/MBlock;[Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;ZIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;[Lorg/jcodec/codecs/h264/H264Const$PartPred;)V
    .locals 106

    move-object/from16 v12, p0

    move-object/from16 v11, p1

    move-object/from16 v10, p3

    move/from16 v9, p5

    move-object/from16 v8, p11

    move-object/from16 v78, p0

    move-object/from16 v79, p1

    move-object/from16 v82, p2

    move-object/from16 v101, p3

    move-object/from16 v95, p11

    move-object/from16 v52, p0

    move-object/from16 v53, p1

    move-object/from16 v56, p2

    move-object/from16 v75, p3

    move/from16 v68, p7

    move/from16 v65, p7

    move-object/from16 v69, p11

    move-object/from16 v26, p0

    move-object/from16 v27, p1

    move-object/from16 v30, p2

    move-object/from16 v49, p3

    move/from16 v39, p8

    move/from16 v40, p8

    move/from16 v41, p10

    move-object/from16 v43, p11

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v4, p2

    move-object/from16 v23, p3

    move/from16 v16, p7

    move/from16 v15, p8

    move/from16 v14, p8

    move/from16 v13, p9

    const/4 v2, 0x0

    iget-object v3, v11, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    const/4 v7, 0x0

    aget v3, v3, v7

    shl-int/lit8 v31, v9, 0x6

    move/from16 v57, v31

    move/from16 v5, v31

    const/4 v6, 0x6

    shl-int/lit8 v58, p6, 0x6

    move/from16 v32, v58

    move/from16 v6, v58

    iget-object v2, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTopLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v2, v7, v7}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v2

    move-object/from16 p4, v0

    const/4 v0, 0x0

    move v7, v2

    iget-object v2, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move-object/from16 p10, v1

    shl-int/lit8 v1, v9, 0x2

    invoke-virtual {v2, v1, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v2

    move v8, v2

    iget-object v2, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move/from16 p7, v3

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v2

    move v9, v2

    iget-object v2, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move/from16 p6, v3

    add-int/lit8 v3, v1, 0x2

    invoke-virtual {v2, v3, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v2

    move v10, v2

    iget-object v2, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v2, v0, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v2

    move v11, v2

    iget-object v2, v12, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move/from16 p8, v1

    const/4 v1, 0x1

    invoke-virtual {v2, v1, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v2

    move v12, v2

    move-object/from16 v2, p1

    iget-object v1, v2, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move-object/from16 v17, v1

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x4

    const/16 v21, 0x5

    iget-object v1, v2, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->refIdx:[[I

    aget-object v1, v1, v0

    aget v22, v1, v0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v0, p4

    move/from16 v104, p6

    move/from16 v36, p8

    move-object/from16 v1, p10

    move/from16 v105, v3

    const/4 v2, 0x0

    move/from16 v3, p7

    invoke-direct/range {v0 .. v25}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->decodeSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;II[Lorg/jcodec/common/model/Picture;IIIIIIIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IIIIILorg/jcodec/common/model/Picture;II)V

    const/16 v28, 0x1

    move-object/from16 v0, p1

    iget-object v1, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    const/4 v2, 0x1

    aget v29, v1, v2

    add-int/lit8 v31, v31, 0x20

    move/from16 v83, v31

    move-object/from16 v1, p0

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move/from16 v4, v104

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v33

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move/from16 v4, v105

    invoke-virtual {v3, v4, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v34

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    add-int/lit8 v4, v36, 0x3

    invoke-virtual {v3, v4, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v35

    iget-object v3, v1, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v4, 0x4

    add-int/lit8 v6, v36, 0x4

    invoke-virtual {v3, v6, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v36

    move-object/from16 v3, p11

    invoke-virtual {v3, v2, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v37

    const/4 v6, 0x5

    invoke-virtual {v3, v6, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v38

    const/16 v42, 0x1

    const/16 v44, 0x2

    const/16 v45, 0x3

    const/16 v46, 0x6

    const/16 v47, 0x7

    iget-object v7, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v7, v7, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->refIdx:[[I

    aget-object v7, v7, v5

    aget v48, v7, v2

    const/16 v50, 0x8

    const/16 v51, 0x0

    invoke-direct/range {v26 .. v51}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->decodeSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;II[Lorg/jcodec/common/model/Picture;IIIIIIIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IIIIILorg/jcodec/common/model/Picture;II)V

    const/16 v54, 0x2

    iget-object v7, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v7, v7, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    const/4 v8, 0x2

    aget v55, v7, v8

    add-int/lit8 v58, v58, 0x20

    move/from16 v84, v58

    iget-object v7, v1, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v7, v7, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v7, v2, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v59

    invoke-virtual {v3, v4, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v60

    invoke-virtual {v3, v6, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v61

    const/4 v2, 0x6

    invoke-virtual {v3, v2, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v62

    iget-object v7, v1, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v7, v7, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-virtual {v7, v8, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v63

    iget-object v7, v1, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v7, v7, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v9, 0x3

    invoke-virtual {v7, v9, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v64

    const/16 v66, 0x1

    const/16 v67, 0x1

    const/16 v70, 0x8

    const/16 v71, 0x9

    const/16 v72, 0xc

    const/16 v73, 0xd

    iget-object v7, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v7, v7, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->refIdx:[[I

    aget-object v7, v7, v5

    aget v74, v7, v8

    const/16 v76, 0x80

    const/16 v77, 0x0

    invoke-direct/range {v52 .. v77}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->decodeSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;II[Lorg/jcodec/common/model/Picture;IIIIIIIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IIIIILorg/jcodec/common/model/Picture;II)V

    const/16 v80, 0x3

    iget-object v7, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v7, v7, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->subMbTypes:[I

    aget v81, v7, v9

    invoke-virtual {v3, v6, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v85

    invoke-virtual {v3, v2, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v86

    const/4 v2, 0x7

    invoke-virtual {v3, v2, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v87

    sget v88, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->NULL_VECTOR:I

    const/16 v2, 0x9

    invoke-virtual {v3, v2, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v89

    const/16 v2, 0xd

    invoke-virtual {v3, v2, v5}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->getMv(II)I

    move-result v90

    const/16 v91, 0x1

    const/16 v92, 0x1

    const/16 v93, 0x0

    const/16 v94, 0x1

    const/16 v96, 0xa

    const/16 v97, 0xb

    const/16 v98, 0xe

    const/16 v99, 0xf

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock;->pb8x8:Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/MBlock$PB8x8;->refIdx:[[I

    aget-object v0, v0, v5

    aget v100, v0, v9

    const/16 v102, 0x88

    const/16 v103, 0x0

    invoke-direct/range {v78 .. v103}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->decodeSubMb8x8(Lorg/jcodec/codecs/h264/decode/MBlock;II[Lorg/jcodec/common/model/Picture;IIIIIIIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;IIIIILorg/jcodec/common/model/Picture;II)V

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v4, :cond_0

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const;->BLK8x8_BLOCKS:[[I

    aget-object v0, v0, v7

    aget v0, v0, v5

    iget-object v8, v1, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->sh:Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    invoke-virtual {v3, v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList;->mv0R(I)I

    move-result v9

    const/4 v10, 0x0

    move-object/from16 v0, p3

    invoke-virtual {v0, v5}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v11

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->BLK_8x8_MB_OFF_LUMA:[I

    aget v12, v2, v7

    const/16 v13, 0x10

    const/16 v14, 0x8

    const/16 v15, 0x8

    invoke-virtual {v0, v5}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v16

    invoke-static/range {v8 .. v16}, Lorg/jcodec/codecs/h264/decode/PredictionMerger;->weightPrediction(Lorg/jcodec/codecs/h264/io/model/SliceHeader;II[BIIII[B)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, v1, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    move/from16 v2, p5

    invoke-static {v0, v2, v3}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->savePrediction8x8(Lorg/jcodec/codecs/h264/decode/DecoderState;ILorg/jcodec/codecs/h264/H264Utils$MvList;)V

    sget-object v0, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    move-object/from16 v2, p12

    invoke-static {v2, v0}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public decode(Lorg/jcodec/codecs/h264/decode/MBlock;[[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/h264/io/model/SliceType;Z)V
    .locals 22

    move-object/from16 v13, p0

    move-object/from16 v14, p1

    move-object/from16 v15, p3

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbX(I)I

    move-result v12

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getMbY(I)I

    move-result v11

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->leftAvailable(I)Z

    move-result v16

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topAvailable(I)Z

    move-result v17

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getAddress(I)I

    move-result v18

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topLeftAvailable(I)Z

    move-result v9

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->topRightAvailable(I)Z

    move-result v10

    sget-object v0, Lorg/jcodec/codecs/h264/io/model/SliceType;->P:Lorg/jcodec/codecs/h264/io/model/SliceType;

    const/16 v19, 0x0

    move-object/from16 v1, p4

    if-ne v1, v0, :cond_0

    aget-object v2, p2, v19

    iget-object v8, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    iget-object v7, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v3, p3

    move/from16 v4, p5

    move v5, v12

    move v6, v11

    move-object/from16 v20, v7

    move/from16 v7, v16

    move-object/from16 v21, v8

    move/from16 v8, v17

    move/from16 p4, v11

    move-object/from16 v11, v21

    move/from16 v21, v12

    move-object/from16 v12, v20

    invoke-direct/range {v0 .. v12}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->predict8x8P(Lorg/jcodec/codecs/h264/decode/MBlock;[Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;ZIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;[Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    goto :goto_0

    :cond_0
    move/from16 p4, v11

    move/from16 v21, v12

    iget-object v11, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    iget-object v12, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p5

    move/from16 v5, v21

    move/from16 v6, p4

    move/from16 v7, v16

    move/from16 v8, v17

    invoke-direct/range {v0 .. v12}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->predict8x8B(Lorg/jcodec/codecs/h264/decode/MBlock;[[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/common/model/Picture;ZIIZZZZLorg/jcodec/codecs/h264/H264Utils$MvList;[Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    :goto_0
    iget-object v2, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    move/from16 v8, v21

    shl-int/lit8 v9, v8, 0x3

    move/from16 v10, p4

    shl-int/lit8 v11, v10, 0x3

    const/4 v5, 0x1

    iget-object v7, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move v3, v9

    move v4, v11

    move-object/from16 v6, p3

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->predictChromaInter([[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Utils$MvList;IIILorg/jcodec/common/model/Picture;[Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    iget-object v2, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v5, 0x2

    iget-object v7, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->partPreds:[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->predictChromaInter([[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Utils$MvList;IIILorg/jcodec/common/model/Picture;[Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpLuma()I

    move-result v0

    if-gtz v0, :cond_1

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/decode/MBlock;->cbpChroma()I

    move-result v0

    if-lez v0, :cond_2

    :cond_1
    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    iget v2, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->mbQPDelta:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x34

    rem-int/lit8 v1, v1, 0x34

    iput v1, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    :cond_2
    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->mbQps:[[I

    aget-object v0, v0, v19

    iget-object v1, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    aput v1, v0, v18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v16

    move/from16 v3, v17

    move v4, v8

    move v5, v10

    invoke-virtual/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->residualLuma(Lorg/jcodec/codecs/h264/decode/MBlock;ZZII)V

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->x:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-static {v0, v1, v8, v10}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->saveMvs(Lorg/jcodec/codecs/h264/decode/DeblockerInput;Lorg/jcodec/codecs/h264/H264Utils$MvList;II)V

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    iget-object v1, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->chromaQpOffset:[I

    aget v1, v1, v19

    invoke-virtual {v13, v0, v1}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->calcQpChroma(II)I

    move-result v9

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget v0, v0, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    iget-object v1, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    iget-object v1, v1, Lorg/jcodec/codecs/h264/decode/DecoderState;->chromaQpOffset:[I

    const/4 v11, 0x1

    aget v1, v1, v11

    invoke-virtual {v13, v0, v1}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->calcQpChroma(II)I

    move-result v12

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v6, v9

    move v7, v12

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->decodeChromaResidual(Lorg/jcodec/codecs/h264/decode/MBlock;ZZIIII)V

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->mbQps:[[I

    aget-object v0, v0, v11

    aput v9, v0, v18

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->mbQps:[[I

    const/4 v1, 0x2

    aget-object v0, v0, v1

    aput v12, v0, v18

    iget-object v0, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->ac:[[[I

    iget-boolean v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    if-eqz v1, :cond_3

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->COMP_BLOCK_8x8_LUT:[[I

    goto :goto_1

    :cond_3
    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->COMP_BLOCK_4x4_LUT:[[I

    :goto_1
    iget-boolean v2, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    if-eqz v2, :cond_4

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->COMP_POS_8x8_LUT:[[I

    goto :goto_2

    :cond_4
    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->COMP_POS_4x4_LUT:[[I

    :goto_2
    invoke-static {v15, v0, v1, v2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->mergeResidual(Lorg/jcodec/common/model/Picture;[[[I[[I[[I)V

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->s:Lorg/jcodec/codecs/h264/decode/DecoderState;

    invoke-static {v0, v15, v8}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->collectPredictors(Lorg/jcodec/codecs/h264/decode/DecoderState;Lorg/jcodec/common/model/Picture;I)V

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->mbTypes:[Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    aput-object v1, v0, v18

    iget-object v0, v13, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->tr8x8Used:[Z

    iget-boolean v1, v14, Lorg/jcodec/codecs/h264/decode/MBlock;->transform8x8Used:Z

    aput-boolean v1, v0, v18

    return-void
.end method
