.class public Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;
.super Ljava/lang/Object;
.source "MPEG4Renderer.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static calcChromaMv(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;I)I
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quarterPel:Z

    if-eqz v0, :cond_1

    iget p0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->bsVersion:I

    const/4 v0, 0x1

    if-gt p0, v0, :cond_0

    shr-int/lit8 p0, p1, 0x1

    and-int/lit8 p1, p1, 0x1

    or-int/2addr p1, p0

    goto :goto_0

    :cond_0
    div-int/lit8 p1, p1, 0x2

    :cond_1
    :goto_0
    shr-int/lit8 p0, p1, 0x1

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->ROUNDTAB_79:[I

    and-int/lit8 p1, p1, 0x3

    aget p1, v0, p1

    add-int/2addr p0, p1

    return p0
.end method

.method static calcChromaMvAvg(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;Z)I
    .locals 5

    iget-boolean v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quarterPel:Z

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eqz v0, :cond_3

    iget p0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->bsVersion:I

    if-gt p0, v3, :cond_1

    const/4 p0, 0x0

    :goto_0
    const/4 v0, 0x4

    if-ge v2, v0, :cond_5

    if-eqz p2, :cond_0

    aget-object v0, p1, v2

    iget v0, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    shr-int/2addr v0, v3

    aget-object v1, p1, v2

    iget v1, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    goto :goto_1

    :cond_0
    aget-object v0, p1, v2

    iget v0, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    shr-int/2addr v0, v3

    aget-object v1, p1, v2

    iget v1, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    :goto_1
    and-int/2addr v1, v3

    or-int/2addr v0, v1

    add-int/2addr p0, v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    aget-object p0, p1, v2

    iget p0, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    div-int/2addr p0, v4

    aget-object p2, p1, v3

    iget p2, p2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    div-int/2addr p2, v4

    add-int/2addr p0, p2

    aget-object p2, p1, v4

    iget p2, p2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    div-int/2addr p2, v4

    add-int/2addr p0, p2

    aget-object p1, p1, v1

    iget p1, p1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    div-int/2addr p1, v4

    goto :goto_2

    :cond_2
    aget-object p0, p1, v2

    iget p0, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    div-int/2addr p0, v4

    aget-object p2, p1, v3

    iget p2, p2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    div-int/2addr p2, v4

    add-int/2addr p0, p2

    aget-object p2, p1, v4

    iget p2, p2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    div-int/2addr p2, v4

    add-int/2addr p0, p2

    aget-object p1, p1, v1

    iget p1, p1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    div-int/2addr p1, v4

    goto :goto_2

    :cond_3
    if-eqz p2, :cond_4

    aget-object p0, p1, v2

    iget p0, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object p2, p1, v3

    iget p2, p2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    add-int/2addr p0, p2

    aget-object p2, p1, v4

    iget p2, p2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    add-int/2addr p0, p2

    aget-object p1, p1, v1

    iget p1, p1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    goto :goto_2

    :cond_4
    aget-object p0, p1, v2

    iget p0, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    aget-object p2, p1, v3

    iget p2, p2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    add-int/2addr p0, p2

    aget-object p2, p1, v4

    iget p2, p2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    add-int/2addr p0, p2

    aget-object p1, p1, v1

    iget p1, p1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    :goto_2
    add-int/2addr p0, p1

    :cond_5
    shr-int/lit8 p1, p0, 0x3

    sget-object p2, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->ROUNDTAB_76:[I

    and-int/lit8 p0, p0, 0xf

    aget p0, p2, p0

    add-int/2addr p1, p0

    return p1
.end method

.method private static checkMV(Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;IIII)V
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    if-le v0, p1, :cond_0

    iput p1, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    goto :goto_0

    :cond_0
    iget p1, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    if-ge p1, p2, :cond_1

    iput p2, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    :cond_1
    :goto_0
    iget p1, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    if-le p1, p3, :cond_2

    iput p3, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    goto :goto_1

    :cond_2
    iget p1, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    if-ge p1, p4, :cond_3

    iput p4, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    :cond_3
    :goto_1
    return-void
.end method

.method public static renderInter(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/mpeg4/Macroblock;IIZ)V
    .locals 1

    iget-boolean p3, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->coded:Z

    if-eqz p3, :cond_4

    iget-boolean p3, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->mcsel:Z

    if-nez p3, :cond_3

    iget p3, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-eqz p3, :cond_1

    iget p3, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    const/4 v0, 0x1

    if-eq p3, v0, :cond_1

    iget p3, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    const/4 v0, 0x2

    if-ne p3, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p2, p0}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->renderIntra(Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;)V

    goto :goto_1

    :cond_1
    :goto_0
    iget-boolean p3, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldPred:Z

    if-nez p3, :cond_2

    invoke-static {p0, p1, p2, p4, p5}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->renderMBInter(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/mpeg4/Macroblock;IZ)V

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "interlaced"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "GMC"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    invoke-static {p0, p1, p2, p4, p5}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->renderMBInter(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/mpeg4/Macroblock;IZ)V

    :goto_1
    return-void
.end method

.method public static renderIntra(Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;)V
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    iget-object v1, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->block:[[S

    iget-boolean p1, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->interlacing:Z

    if-eqz p1, :cond_0

    iget-boolean p0, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldDCT:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {v0, v1, p0}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctPut([[B[[SZ)V

    return-void
.end method

.method static renderMBInter(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/mpeg4/Macroblock;IZ)V
    .locals 29

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/4 v2, 0x4

    new-array v3, v2, [Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v2, :cond_0

    new-instance v6, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    iget-object v7, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v7, v7, v5

    iget v7, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget-object v8, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v8, v8, v5

    iget v8, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-direct {v6, v7, v8}, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;-><init>(II)V

    aput-object v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    iget v5, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iget v6, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    invoke-static {v3, v0, v5, v6}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->validateVector([Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;II)V

    iget v5, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    shl-int/2addr v5, v2

    iget v6, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    shl-int/lit8 v19, v6, 0x4

    iget v6, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    shl-int/lit8 v20, v6, 0x4

    iget v6, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbHeight:I

    shl-int/lit8 v2, v6, 0x4

    iget v6, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    const/16 v21, 0x3

    shl-int/lit8 v22, v6, 0x3

    iget v6, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbHeight:I

    shl-int/lit8 v23, v6, 0x3

    iget v6, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    const/4 v15, 0x2

    const/4 v14, 0x1

    if-ne v6, v15, :cond_3

    if-eqz p4, :cond_1

    goto/16 :goto_2

    :cond_1
    invoke-static {v0, v3, v14}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->calcChromaMvAvg(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;Z)I

    move-result v24

    invoke-static {v0, v3, v4}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->calcChromaMvAvg(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;Z)I

    move-result v25

    aget-object v6, p1, v4

    invoke-virtual {v6, v4}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v26

    invoke-virtual {v6}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v27

    iget-boolean v6, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quarterPel:Z

    if-eqz v6, :cond_2

    iget-object v6, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v6, v6, v4

    const/4 v7, 0x0

    aget-object v8, v3, v4

    iget v13, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v8, v3, v4

    iget v12, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget-boolean v11, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->rounding:Z

    move-object/from16 v8, v26

    move v9, v5

    move/from16 v10, v19

    move/from16 v16, v11

    move/from16 v11, v20

    move/from16 v17, v12

    move v12, v2

    move/from16 v14, v17

    move/from16 v15, v27

    invoke-static/range {v6 .. v16}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8QP([BI[BIIIIIIIZ)V

    iget-object v6, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v7, v6, v4

    const/16 v8, 0x8

    add-int/lit8 v18, v5, 0x8

    const/4 v6, 0x1

    aget-object v9, v3, v6

    iget v14, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v9, v3, v6

    iget v15, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget-boolean v13, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->rounding:Z

    move-object/from16 v9, v26

    move/from16 v10, v18

    move/from16 v11, v19

    move/from16 v12, v20

    move/from16 v17, v13

    move v13, v2

    move/from16 v16, v27

    invoke-static/range {v7 .. v17}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8QP([BI[BIIIIIIIZ)V

    iget-object v7, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v7, v7, v4

    const/16 v8, 0x80

    add-int/lit8 v17, v19, 0x8

    const/4 v15, 0x2

    aget-object v9, v3, v15

    iget v13, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v9, v3, v15

    iget v14, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget-boolean v12, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->rounding:Z

    const/4 v11, 0x1

    move-object v6, v7

    move v7, v8

    move-object/from16 v8, v26

    move v9, v5

    move/from16 v10, v17

    const/4 v5, 0x1

    move/from16 v11, v20

    move/from16 v16, v12

    move v12, v2

    move/from16 v15, v27

    invoke-static/range {v6 .. v16}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8QP([BI[BIIIIIIIZ)V

    iget-object v6, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v7, v6, v4

    const/16 v8, 0x88

    aget-object v6, v3, v21

    iget v14, v6, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v3, v3, v21

    iget v15, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget-boolean v3, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->rounding:Z

    move-object/from16 v9, v26

    move/from16 v10, v18

    move/from16 v11, v17

    move/from16 v12, v20

    move v13, v2

    move/from16 v16, v27

    move/from16 v17, v3

    invoke-static/range {v7 .. v17}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8QP([BI[BIIIIIIIZ)V

    goto/16 :goto_1

    :cond_2
    const/4 v15, 0x1

    iget-object v6, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v6, v6, v4

    const/4 v7, 0x0

    const/16 v8, 0x10

    aget-object v9, v3, v4

    iget v14, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v9, v3, v4

    iget v13, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget-boolean v12, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->rounding:Z

    move-object/from16 v9, v26

    move v10, v5

    move/from16 v11, v19

    move/from16 v17, v12

    move/from16 v12, v20

    move/from16 v16, v13

    move v13, v2

    move/from16 v15, v16

    move/from16 v16, v27

    invoke-static/range {v6 .. v17}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8Planar([BII[BIIIIIIIZ)V

    iget-object v6, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v7, v6, v4

    const/16 v8, 0x8

    const/16 v9, 0x10

    add-int/lit8 v28, v5, 0x8

    const/4 v6, 0x1

    aget-object v10, v3, v6

    iget v15, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v10, v3, v6

    iget v14, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget-boolean v13, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->rounding:Z

    move-object/from16 v10, v26

    move/from16 v11, v28

    move/from16 v12, v19

    move/from16 v18, v13

    move/from16 v13, v20

    move/from16 v16, v14

    move v14, v2

    move/from16 v17, v27

    invoke-static/range {v7 .. v18}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8Planar([BII[BIIIIIIIZ)V

    iget-object v7, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v7, v7, v4

    const/16 v8, 0x80

    add-int/lit8 v18, v19, 0x8

    const/4 v15, 0x2

    aget-object v10, v3, v15

    iget v14, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v10, v3, v15

    iget v13, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget-boolean v12, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->rounding:Z

    const/4 v11, 0x1

    move-object v6, v7

    move v7, v8

    move v8, v9

    move-object/from16 v9, v26

    move v10, v5

    const/4 v5, 0x1

    move/from16 v11, v18

    move/from16 v17, v12

    move/from16 v12, v20

    move/from16 v16, v13

    move v13, v2

    move/from16 v15, v16

    move/from16 v16, v27

    invoke-static/range {v6 .. v17}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8Planar([BII[BIIIIIIIZ)V

    iget-object v6, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v7, v6, v4

    const/16 v8, 0x88

    const/16 v9, 0x10

    aget-object v6, v3, v21

    iget v15, v6, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v3, v3, v21

    iget v3, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget-boolean v6, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->rounding:Z

    move-object/from16 v10, v26

    move/from16 v11, v28

    move/from16 v12, v18

    move/from16 v13, v20

    move v14, v2

    move/from16 v16, v3

    move/from16 v17, v27

    move/from16 v18, v6

    invoke-static/range {v7 .. v18}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8Planar([BII[BIIIIIIIZ)V

    :goto_1
    const/4 v2, 0x1

    goto/16 :goto_4

    :cond_3
    :goto_2
    const/4 v15, 0x1

    aget-object v6, p1, p3

    aget-object v7, v3, v4

    iget v7, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    invoke-static {v0, v7}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->calcChromaMv(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;I)I

    move-result v16

    aget-object v7, v3, v4

    iget v7, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-static {v0, v7}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->calcChromaMv(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;I)I

    move-result v17

    iget-boolean v7, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quarterPel:Z

    if-eqz v7, :cond_4

    iget-object v7, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v7, v7, v4

    invoke-virtual {v6, v4}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v8

    aget-object v9, v3, v4

    iget v12, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v3, v3, v4

    iget v13, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-virtual {v6}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v14

    iget-boolean v3, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->rounding:Z

    move-object v6, v7

    move-object v7, v8

    move v8, v5

    move/from16 v9, v19

    move/from16 v10, v20

    move v11, v2

    const/4 v2, 0x1

    move v15, v3

    invoke-static/range {v6 .. v15}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate16x16QP([B[BIIIIIIIZ)V

    goto :goto_3

    :cond_4
    iget-object v7, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v7, v7, v4

    invoke-virtual {v6, v4}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v8

    aget-object v9, v3, v4

    iget v12, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v3, v3, v4

    iget v13, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-virtual {v6}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v14

    iget-boolean v3, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->rounding:Z

    move-object v6, v7

    move-object v7, v8

    move v8, v5

    move/from16 v9, v19

    move/from16 v10, v20

    move v11, v2

    const/4 v2, 0x1

    move v15, v3

    invoke-static/range {v6 .. v15}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate16x16Planar([B[BIIIIIIIZ)V

    :goto_3
    move/from16 v24, v16

    move/from16 v25, v17

    :goto_4
    iget-object v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v7, v3, v2

    const/4 v8, 0x0

    const/16 v9, 0x8

    aget-object v3, p1, p3

    invoke-virtual {v3, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v10

    iget v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    mul-int/lit8 v11, v3, 0x8

    iget v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    mul-int/lit8 v12, v3, 0x8

    aget-object v3, p1, p3

    invoke-virtual {v3, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v17

    iget-boolean v3, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->rounding:Z

    move/from16 v13, v22

    move/from16 v14, v23

    move/from16 v15, v24

    move/from16 v16, v25

    move/from16 v18, v3

    invoke-static/range {v7 .. v18}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8Planar([BII[BIIIIIIIZ)V

    iget-object v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    const/4 v5, 0x2

    aget-object v7, v3, v5

    aget-object v3, p1, p3

    invoke-virtual {v3, v5}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v10

    iget v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    mul-int/lit8 v11, v3, 0x8

    iget v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    mul-int/lit8 v12, v3, 0x8

    aget-object v3, p1, p3

    invoke-virtual {v3, v5}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v17

    iget-boolean v3, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->rounding:Z

    move/from16 v18, v3

    invoke-static/range {v7 .. v18}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8Planar([BII[BIIIIIIIZ)V

    iget v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->cbp:I

    if-eqz v3, :cond_7

    const/4 v3, 0x0

    :goto_5
    const/4 v5, 0x6

    if-ge v3, v5, :cond_7

    iget-object v5, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->block:[[S

    aget-object v5, v5, v3

    iget v6, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->cbp:I

    rsub-int/lit8 v7, v3, 0x5

    shl-int v7, v2, v7

    and-int/2addr v6, v7

    if-eqz v6, :cond_6

    iget-object v6, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    iget-boolean v7, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->interlacing:Z

    if-eqz v7, :cond_5

    iget-boolean v7, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldDCT:Z

    if-eqz v7, :cond_5

    const/4 v14, 0x1

    goto :goto_6

    :cond_5
    const/4 v14, 0x0

    :goto_6
    invoke-static {v6, v5, v3, v14}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctAdd([[B[SIZ)V

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_7
    return-void
.end method

.method public static final sanitize(IZI)I
    .locals 1

    add-int/lit8 p2, p2, 0x4

    const/4 p1, 0x1

    shl-int p2, p1, p2

    neg-int v0, p2

    if-ge p0, v0, :cond_0

    return v0

    :cond_0
    if-lt p0, p2, :cond_1

    sub-int/2addr p2, p1

    return p2

    :cond_1
    return p0
.end method

.method static validateVector([Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;II)V
    .locals 3

    iget-boolean v0, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quarterPel:Z

    add-int/lit8 v0, v0, 0x5

    iget v1, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    sub-int/2addr v1, p2

    shl-int/2addr v1, v0

    neg-int p2, p2

    const/4 v2, 0x1

    sub-int/2addr p2, v2

    shl-int/2addr p2, v0

    iget p1, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbHeight:I

    sub-int/2addr p1, p3

    shl-int/2addr p1, v0

    neg-int p3, p3

    sub-int/2addr p3, v2

    shl-int/2addr p3, v0

    const/4 v0, 0x0

    aget-object v0, p0, v0

    invoke-static {v0, v1, p2, p1, p3}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->checkMV(Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;IIII)V

    aget-object v0, p0, v2

    invoke-static {v0, v1, p2, p1, p3}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->checkMV(Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;IIII)V

    const/4 v0, 0x2

    aget-object v0, p0, v0

    invoke-static {v0, v1, p2, p1, p3}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->checkMV(Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;IIII)V

    const/4 v0, 0x3

    aget-object p0, p0, v0

    invoke-static {p0, v1, p2, p1, p3}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->checkMV(Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;IIII)V

    return-void
.end method
