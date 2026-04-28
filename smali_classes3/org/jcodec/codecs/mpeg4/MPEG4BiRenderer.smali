.class public Lorg/jcodec/codecs/mpeg4/MPEG4BiRenderer;
.super Ljava/lang/Object;
.source "MPEG4BiRenderer.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static mergePred(Lorg/jcodec/codecs/mpeg4/Macroblock;)V
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x100

    const/4 v3, 0x3

    const/4 v4, 0x1

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v2, v2, v0

    iget-object v5, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v5, v5, v0

    aget-byte v5, v5, v1

    iget-object v6, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v3, v6, v3

    aget-byte v3, v3, v1

    add-int/2addr v5, v3

    add-int/2addr v5, v4

    shr-int/lit8 v3, v5, 0x1

    int-to-byte v3, v3

    aput-byte v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_1
    if-ge v1, v3, :cond_2

    const/4 v2, 0x0

    :goto_2
    const/16 v5, 0x40

    if-ge v2, v5, :cond_1

    iget-object v5, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v5, v5, v1

    iget-object v6, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v6, v6, v1

    aget-byte v6, v6, v2

    iget-object v7, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    add-int/lit8 v8, v1, 0x3

    aget-object v7, v7, v8

    aget-byte v7, v7, v2

    add-int/2addr v6, v7

    add-int/2addr v6, v4

    shr-int/2addr v6, v4

    int-to-byte v6, v6

    aput-byte v6, v5, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public static renderBi(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/common/model/Picture;IILorg/jcodec/codecs/mpeg4/Macroblock;)V
    .locals 8

    iget v0, p4, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    if-eq v0, v1, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 p3, 0x3

    if-eq v0, p3, :cond_0

    const/4 p2, 0x4

    if-eq v0, p2, :cond_3

    goto :goto_0

    :cond_0
    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, p1

    move-object v4, p4

    move v5, p2

    invoke-static/range {v2 .. v7}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->renderInter(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/mpeg4/Macroblock;IIZ)V

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p4

    move v3, p3

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->renderInter(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/mpeg4/Macroblock;IIZ)V

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    invoke-static {p0, p1, p4, p2}, Lorg/jcodec/codecs/mpeg4/MPEG4BiRenderer;->renderBiDir(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/mpeg4/Macroblock;Z)V

    goto :goto_0

    :cond_3
    invoke-static {p0, p1, p4, v1}, Lorg/jcodec/codecs/mpeg4/MPEG4BiRenderer;->renderBiDir(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/mpeg4/Macroblock;Z)V

    :goto_0
    return-void
.end method

.method private static renderBiDir(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/mpeg4/Macroblock;Z)V
    .locals 9

    iget v0, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->cbp:I

    iget-object v1, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    iget v2, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iget v3, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    invoke-static {v1, p0, v2, v3}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->validateVector([Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;II)V

    iget-object v1, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->bmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    iget v2, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iget v3, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    invoke-static {v1, p0, v2, v3}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->validateVector([Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;II)V

    const/4 v1, 0x1

    aget-object v5, p1, v1

    iget-object v6, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, p2

    move v4, p3

    invoke-static/range {v2 .. v7}, Lorg/jcodec/codecs/mpeg4/MPEG4BiRenderer;->renderOneDir(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;Lorg/jcodec/codecs/mpeg4/Macroblock;ZLorg/jcodec/common/model/Picture;[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;I)V

    const/4 v2, 0x0

    aget-object v6, p1, v2

    iget-object v7, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->bmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    const/4 v8, 0x3

    move-object v3, p0

    move-object v4, p2

    move v5, p3

    invoke-static/range {v3 .. v8}, Lorg/jcodec/codecs/mpeg4/MPEG4BiRenderer;->renderOneDir(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;Lorg/jcodec/codecs/mpeg4/Macroblock;ZLorg/jcodec/common/model/Picture;[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;I)V

    invoke-static {p2}, Lorg/jcodec/codecs/mpeg4/MPEG4BiRenderer;->mergePred(Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    if-eqz v0, :cond_2

    const/4 p1, 0x0

    :goto_0
    const/4 p3, 0x6

    if-ge p1, p3, :cond_2

    iget-object p3, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->block:[[S

    aget-object p3, p3, p1

    iget v0, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->cbp:I

    rsub-int/lit8 v3, p1, 0x5

    shl-int v3, v1, v3

    and-int/2addr v0, v3

    if-eqz v0, :cond_1

    iget-object v0, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    iget-boolean v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->interlacing:Z

    if-eqz v3, :cond_0

    iget-boolean v3, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldDCT:Z

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_1
    invoke-static {v0, p3, p1, v3}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctAdd([[B[SIZ)V

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static renderOneDir(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;Lorg/jcodec/codecs/mpeg4/Macroblock;ZLorg/jcodec/common/model/Picture;[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;I)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    iget v4, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    mul-int/lit8 v4, v4, 0x10

    iget v5, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    mul-int/lit8 v18, v5, 0x10

    iget v5, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    shl-int/lit8 v19, v5, 0x4

    iget v5, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbHeight:I

    shl-int/lit8 v20, v5, 0x4

    iget v5, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    const/16 v21, 0x3

    shl-int/lit8 v22, v5, 0x3

    iget v5, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbHeight:I

    shl-int/lit8 v23, v5, 0x3

    iget-boolean v5, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quarterPel:Z

    const/4 v15, 0x2

    const/4 v14, 0x1

    const/4 v13, 0x0

    if-eqz v5, :cond_1

    if-nez p2, :cond_0

    iget-object v5, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v5, v5, p5

    invoke-virtual {v2, v13}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v6

    aget-object v7, v3, v13

    iget v11, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v7, v3, v13

    iget v12, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v16

    const/16 v17, 0x0

    move v7, v4

    move/from16 v8, v18

    move/from16 v9, v19

    move/from16 v10, v20

    const/4 v4, 0x0

    move/from16 v13, v16

    move/from16 v14, v17

    invoke-static/range {v5 .. v14}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate16x16QP([B[BIIIIIIIZ)V

    goto/16 :goto_0

    :cond_0
    const/4 v14, 0x0

    iget-object v5, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v5, v5, p5

    const/4 v6, 0x0

    invoke-virtual {v2, v14}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v7

    aget-object v8, v3, v14

    iget v12, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v8, v3, v14

    iget v13, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v16

    const/16 v17, 0x0

    move v8, v4

    move/from16 v9, v18

    move/from16 v10, v19

    move/from16 v11, v20

    move/from16 v14, v16

    const/4 v0, 0x2

    move/from16 v15, v17

    invoke-static/range {v5 .. v15}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8QP([BI[BIIIIIIIZ)V

    iget-object v5, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v6, v5, p5

    const/16 v7, 0x8

    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v8

    add-int/lit8 v17, v4, 0x8

    const/4 v15, 0x1

    aget-object v9, v3, v15

    iget v13, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v9, v3, v15

    iget v14, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v16

    const/16 v24, 0x0

    move/from16 v9, v17

    move/from16 v10, v18

    move/from16 v11, v19

    move/from16 v12, v20

    move/from16 v15, v16

    move/from16 v16, v24

    invoke-static/range {v6 .. v16}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8QP([BI[BIIIIIIIZ)V

    iget-object v6, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v6, v6, p5

    const/16 v7, 0x80

    invoke-virtual {v2, v5}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v8

    add-int/lit8 v16, v18, 0x8

    aget-object v9, v3, v0

    iget v12, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v9, v3, v0

    iget v13, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v14

    const/4 v15, 0x0

    const/4 v11, 0x0

    move-object v5, v6

    move v6, v7

    move-object v7, v8

    move v8, v4

    move/from16 v9, v16

    move/from16 v10, v19

    const/4 v4, 0x0

    move/from16 v11, v20

    invoke-static/range {v5 .. v15}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8QP([BI[BIIIIIIIZ)V

    iget-object v5, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v6, v5, p5

    const/16 v7, 0x88

    invoke-virtual {v2, v4}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v8

    aget-object v5, v3, v21

    iget v13, v5, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v5, v3, v21

    iget v14, v5, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v15

    const/4 v5, 0x0

    move/from16 v9, v17

    move/from16 v10, v16

    move/from16 v11, v19

    move/from16 v12, v20

    move/from16 v16, v5

    invoke-static/range {v6 .. v16}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8QP([BI[BIIIIIIIZ)V

    :goto_0
    const/4 v0, 0x0

    const/4 v4, 0x1

    const/16 v18, 0x2

    goto/16 :goto_1

    :cond_1
    const/4 v0, 0x2

    const/4 v15, 0x0

    iget-object v5, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v5, v5, p5

    const/4 v6, 0x0

    const/16 v7, 0x10

    invoke-virtual {v2, v15}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v8

    aget-object v9, v3, v15

    iget v13, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v9, v3, v15

    iget v14, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v16

    const/16 v17, 0x0

    move v9, v4

    move/from16 v10, v18

    move/from16 v11, v19

    move/from16 v12, v20

    const/4 v0, 0x0

    move/from16 v15, v16

    move/from16 v16, v17

    invoke-static/range {v5 .. v16}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8Planar([BII[BIIIIIIIZ)V

    iget-object v5, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v6, v5, p5

    const/16 v7, 0x8

    const/16 v8, 0x10

    invoke-virtual {v2, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v9

    add-int/lit8 v25, v4, 0x8

    const/4 v5, 0x1

    aget-object v10, v3, v5

    iget v14, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v10, v3, v5

    iget v15, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v16

    move/from16 v10, v25

    move/from16 v11, v18

    move/from16 v12, v19

    move/from16 v13, v20

    invoke-static/range {v6 .. v17}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8Planar([BII[BIIIIIIIZ)V

    iget-object v6, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v6, v6, p5

    const/16 v7, 0x80

    invoke-virtual {v2, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v9

    add-int/lit8 v17, v18, 0x8

    const/16 v18, 0x2

    aget-object v10, v3, v18

    iget v13, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v10, v3, v18

    iget v14, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v15

    const/16 v16, 0x0

    const/4 v12, 0x1

    move-object v5, v6

    move v6, v7

    move v7, v8

    move-object v8, v9

    move v9, v4

    move/from16 v10, v17

    move/from16 v11, v19

    const/4 v4, 0x1

    move/from16 v12, v20

    invoke-static/range {v5 .. v16}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8Planar([BII[BIIIIIIIZ)V

    iget-object v5, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v6, v5, p5

    const/16 v7, 0x88

    const/16 v8, 0x10

    invoke-virtual {v2, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v9

    aget-object v5, v3, v21

    iget v14, v5, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v5, v3, v21

    iget v15, v5, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v16

    const/4 v5, 0x0

    move/from16 v10, v25

    move/from16 v11, v17

    move/from16 v12, v19

    move/from16 v13, v20

    move/from16 v17, v5

    invoke-static/range {v6 .. v17}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8Planar([BII[BIIIIIIIZ)V

    :goto_1
    if-nez p2, :cond_2

    aget-object v5, v3, v0

    iget v5, v5, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    const/4 v15, 0x2

    move-object/from16 v6, p0

    invoke-static {v6, v5}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->calcChromaMv(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;I)I

    move-result v5

    aget-object v0, v3, v0

    iget v0, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-static {v6, v0}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->calcChromaMv(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;I)I

    move-result v0

    goto :goto_2

    :cond_2
    move-object/from16 v6, p0

    const/4 v15, 0x2

    invoke-static {v6, v3, v4}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->calcChromaMvAvg(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;Z)I

    move-result v5

    invoke-static {v6, v3, v0}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->calcChromaMvAvg(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;Z)I

    move-result v0

    :goto_2
    iget-object v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    add-int/lit8 v6, p5, 0x1

    aget-object v6, v3, v6

    const/4 v7, 0x0

    const/16 v8, 0x8

    invoke-virtual {v2, v4}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v9

    iget v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    mul-int/lit8 v10, v3, 0x8

    iget v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    mul-int/lit8 v11, v3, 0x8

    invoke-virtual {v2, v4}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v16

    const/16 v17, 0x0

    move/from16 v12, v22

    move/from16 v13, v23

    move v14, v5

    const/4 v3, 0x2

    move v15, v0

    invoke-static/range {v6 .. v17}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8Planar([BII[BIIIIIIIZ)V

    iget-object v4, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    add-int/lit8 v6, p5, 0x2

    aget-object v6, v4, v6

    invoke-virtual {v2, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v9

    iget v4, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    mul-int/lit8 v10, v4, 0x8

    iget v1, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    mul-int/lit8 v11, v1, 0x8

    invoke-virtual {v2, v3}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v16

    invoke-static/range {v6 .. v17}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8Planar([BII[BIIIIIIIZ)V

    return-void
.end method
