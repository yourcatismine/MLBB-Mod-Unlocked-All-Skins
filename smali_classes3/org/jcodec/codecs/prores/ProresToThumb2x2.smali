.class public Lorg/jcodec/codecs/prores/ProresToThumb2x2;
.super Lorg/jcodec/codecs/prores/ProresDecoder;
.source "ProresToThumb2x2.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/codecs/prores/ProresDecoder;-><init>()V

    return-void
.end method

.method private _putChroma([B[BIIII[IIII)V
    .locals 14

    move/from16 v0, p8

    const/4 v1, 0x1

    shl-int/lit8 v2, p5, 0x1

    add-int v2, p3, v2

    shl-int/lit8 v3, p6, 0x2

    mul-int v3, v3, p4

    add-int/2addr v2, v3

    const/4 v3, 0x0

    move v5, v2

    const/4 v4, 0x0

    const/4 v6, 0x0

    :goto_0
    const/16 v7, 0xff

    const/4 v8, 0x4

    if-ge v4, v0, :cond_1

    move v10, v5

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v8, :cond_0

    aget v11, p7, v6

    add-int/lit8 v11, v11, 0x2

    shr-int/lit8 v11, v11, 0x2

    invoke-static {v11, v1, v7}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v11

    add-int/lit8 v12, v6, 0x1

    aget v12, p7, v12

    add-int/lit8 v12, v12, 0x2

    shr-int/lit8 v12, v12, 0x2

    invoke-static {v12, v1, v7}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v12

    add-int/lit8 v11, v11, -0x80

    int-to-byte v11, v11

    aput-byte v11, p1, v10

    add-int/lit8 v11, v10, 0x1

    add-int/lit8 v12, v12, -0x80

    int-to-byte v12, v12

    aput-byte v12, p1, v11

    add-int/lit8 v9, v9, 0x1

    add-int v10, v10, p4

    add-int/lit8 v6, v6, 0x2

    goto :goto_1

    :cond_0
    add-int/lit8 v5, v5, 0x2

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_2
    if-ge v4, v0, :cond_3

    move v9, v2

    const/4 v6, 0x0

    :goto_3
    if-ge v6, v8, :cond_2

    aget v10, p7, v5

    const/16 v11, 0x3fb

    invoke-static {v10, v8, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v10

    add-int/lit8 v12, v5, 0x1

    aget v13, p7, v12

    invoke-static {v13, v8, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v11

    aget v13, p7, v5

    add-int/lit8 v13, v13, 0x2

    shr-int/lit8 v13, v13, 0x2

    invoke-static {v13, v1, v7}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v13

    aget v12, p7, v12

    add-int/lit8 v12, v12, 0x2

    shr-int/lit8 v12, v12, 0x2

    invoke-static {v12, v1, v7}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v12

    shl-int/lit8 v13, v13, 0x2

    sub-int/2addr v10, v13

    int-to-byte v10, v10

    aput-byte v10, p2, v9

    add-int/lit8 v10, v9, 0x1

    shl-int/lit8 v12, v12, 0x2

    sub-int/2addr v11, v12

    int-to-byte v11, v11

    aput-byte v11, p2, v10

    add-int/lit8 v6, v6, 0x1

    add-int v9, v9, p4

    add-int/lit8 v5, v5, 0x2

    goto :goto_3

    :cond_2
    add-int/lit8 v2, v2, 0x2

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_3
    return-void
.end method

.method private _putLuma([B[BIIII[IIII)V
    .locals 17

    shl-int/lit8 v0, p5, 0x2

    shl-int/lit8 v1, p6, 0x2

    mul-int v1, v1, p4

    add-int/2addr v0, v1

    add-int v0, p3, v0

    mul-int/lit8 v1, p4, 0x3

    const/4 v2, 0x0

    move/from16 v10, p8

    const/4 v9, 0x0

    :goto_0
    if-ge v2, v10, :cond_0

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move v6, v0

    move-object/from16 v7, p7

    move v8, v9

    invoke-direct/range {v3 .. v8}, Lorg/jcodec/codecs/prores/ProresToThumb2x2;->putGroup([B[BI[II)V

    add-int v0, v0, p4

    add-int/lit8 v8, v9, 0x2

    move v6, v0

    invoke-direct/range {v3 .. v8}, Lorg/jcodec/codecs/prores/ProresToThumb2x2;->putGroup([B[BI[II)V

    add-int v0, v0, p4

    add-int/lit8 v16, v9, 0x8

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move v14, v0

    move-object/from16 v15, p7

    invoke-direct/range {v11 .. v16}, Lorg/jcodec/codecs/prores/ProresToThumb2x2;->putGroup([B[BI[II)V

    add-int v0, v0, p4

    add-int/lit8 v8, v9, 0xa

    move v6, v0

    invoke-direct/range {v3 .. v8}, Lorg/jcodec/codecs/prores/ProresToThumb2x2;->putGroup([B[BI[II)V

    rsub-int/lit8 v3, v1, 0x4

    add-int/2addr v0, v3

    add-int/lit8 v9, v9, 0x10

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private putGroup([B[BI[II)V
    .locals 13

    aget v0, p4, p5

    add-int/lit8 v0, v0, 0x2

    shr-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    const/16 v2, 0xff

    invoke-static {v0, v1, v2}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v0

    add-int/lit8 v3, p5, 0x1

    aget v4, p4, v3

    add-int/lit8 v4, v4, 0x2

    shr-int/lit8 v4, v4, 0x2

    invoke-static {v4, v1, v2}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v4

    add-int/lit8 v5, p5, 0x4

    aget v6, p4, v5

    add-int/lit8 v6, v6, 0x2

    shr-int/lit8 v6, v6, 0x2

    invoke-static {v6, v1, v2}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v6

    add-int/lit8 v7, p5, 0x5

    aget v8, p4, v7

    add-int/lit8 v8, v8, 0x2

    shr-int/lit8 v8, v8, 0x2

    invoke-static {v8, v1, v2}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v1

    add-int/lit8 v2, v0, -0x80

    int-to-byte v2, v2

    aput-byte v2, p1, p3

    add-int/lit8 v2, p3, 0x1

    add-int/lit8 v8, v4, -0x80

    int-to-byte v8, v8

    aput-byte v8, p1, v2

    add-int/lit8 v8, p3, 0x2

    add-int/lit8 v9, v6, -0x80

    int-to-byte v9, v9

    aput-byte v9, p1, v8

    add-int/lit8 v9, p3, 0x3

    add-int/lit8 v10, v1, -0x80

    int-to-byte v10, v10

    aput-byte v10, p1, v9

    if-eqz p2, :cond_0

    aget v10, p4, p5

    const/4 v11, 0x4

    const/16 v12, 0x3fb

    invoke-static {v10, v11, v12}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v10

    aget v3, p4, v3

    invoke-static {v3, v11, v12}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v3

    aget v5, p4, v5

    invoke-static {v5, v11, v12}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v5

    aget v7, p4, v7

    invoke-static {v7, v11, v12}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v7

    shl-int/lit8 v0, v0, 0x2

    sub-int/2addr v10, v0

    int-to-byte v0, v10

    aput-byte v0, p2, p3

    shl-int/lit8 v0, v4, 0x2

    sub-int/2addr v3, v0

    int-to-byte v0, v3

    aput-byte v0, p2, v2

    shl-int/lit8 v0, v6, 0x2

    sub-int/2addr v5, v0

    int-to-byte v0, v5

    aput-byte v0, p2, v8

    shl-int/lit8 v0, v1, 0x2

    sub-int/2addr v7, v0

    int-to-byte v0, v7

    aput-byte v0, p2, v9

    :cond_0
    return-void
.end method


# virtual methods
.method public decodeFrameHiBD(Ljava/nio/ByteBuffer;[[B[[B)Lorg/jcodec/common/model/Picture;
    .locals 20

    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/prores/ProresToThumb2x2;->readFrameHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;

    move-result-object v12

    iget v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->width:I

    add-int/lit8 v0, v0, 0xf

    and-int/lit8 v0, v0, -0x10

    const/4 v13, 0x2

    shr-int/lit8 v14, v0, 0x2

    iget v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->height:I

    add-int/lit8 v0, v0, 0xf

    and-int/lit8 v0, v0, -0x10

    shr-int/lit8 v15, v0, 0x2

    mul-int v0, v14, v15

    shr-int/lit8 v1, v0, 0x1

    if-eqz p2, :cond_5

    const/4 v11, 0x0

    aget-object v2, p2, v11

    array-length v2, v2

    if-lt v2, v0, :cond_5

    const/16 v16, 0x1

    aget-object v0, p2, v16

    array-length v0, v0

    if-lt v0, v1, :cond_5

    aget-object v0, p2, v13

    array-length v0, v0

    if-lt v0, v1, :cond_5

    iget v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->frameType:I

    const/4 v10, 0x4

    if-nez v0, :cond_0

    shr-int/lit8 v6, v14, 0x2

    iget-object v7, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatLuma:[I

    iget-object v8, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatChroma:[I

    new-array v9, v10, [I

    fill-array-data v9, :array_0

    const/4 v10, 0x0

    iget v5, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move v4, v14

    move/from16 v16, v5

    move v5, v15

    move/from16 v11, v16

    invoke-virtual/range {v0 .. v11}, Lorg/jcodec/codecs/prores/ProresToThumb2x2;->decodePicture(Ljava/nio/ByteBuffer;[[B[[BIII[I[I[III)V

    goto :goto_2

    :cond_0
    shr-int/lit8 v17, v15, 0x1

    shr-int/lit8 v18, v14, 0x2

    iget-object v7, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatLuma:[I

    iget-object v8, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatChroma:[I

    new-array v9, v10, [I

    fill-array-data v9, :array_1

    iget-boolean v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->topFieldFirst:Z

    if-eqz v0, :cond_1

    const/4 v11, 0x1

    goto :goto_0

    :cond_1
    const/4 v11, 0x2

    :goto_0
    iget v6, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move v4, v14

    move/from16 v5, v17

    move/from16 v19, v6

    move/from16 v6, v18

    const/4 v13, 0x4

    move v10, v11

    move/from16 v11, v19

    invoke-virtual/range {v0 .. v11}, Lorg/jcodec/codecs/prores/ProresToThumb2x2;->decodePicture(Ljava/nio/ByteBuffer;[[B[[BIII[I[I[III)V

    iget-object v7, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatLuma:[I

    iget-object v8, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatChroma:[I

    new-array v9, v13, [I

    fill-array-data v9, :array_2

    iget-boolean v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->topFieldFirst:Z

    if-eqz v0, :cond_2

    const/4 v10, 0x2

    goto :goto_1

    :cond_2
    const/4 v10, 0x1

    :goto_1
    iget v11, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move v4, v14

    move/from16 v5, v17

    move/from16 v6, v18

    invoke-virtual/range {v0 .. v11}, Lorg/jcodec/codecs/prores/ProresToThumb2x2;->decodePicture(Ljava/nio/ByteBuffer;[[B[[BIII[I[I[III)V

    :goto_2
    iget v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    sget-object v0, Lorg/jcodec/common/model/ColorSpace;->YUV422:Lorg/jcodec/common/model/ColorSpace;

    goto :goto_3

    :cond_3
    sget-object v0, Lorg/jcodec/common/model/ColorSpace;->YUV444:Lorg/jcodec/common/model/ColorSpace;

    :goto_3
    move-object v5, v0

    new-instance v8, Lorg/jcodec/common/model/Picture;

    if-nez p3, :cond_4

    const/4 v6, 0x0

    goto :goto_4

    :cond_4
    const/4 v6, 0x2

    :goto_4
    new-instance v7, Lorg/jcodec/common/model/Rect;

    iget v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->width:I

    shr-int/2addr v0, v1

    invoke-virtual {v5}, Lorg/jcodec/common/model/ColorSpace;->getWidthMask()I

    move-result v2

    and-int/2addr v0, v2

    iget v2, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->height:I

    shr-int/lit8 v1, v2, 0x2

    invoke-virtual {v5}, Lorg/jcodec/common/model/ColorSpace;->getHeightMask()I

    move-result v2

    and-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-direct {v7, v2, v2, v0, v1}, Lorg/jcodec/common/model/Rect;-><init>(IIII)V

    move-object v0, v8

    move v1, v14

    move v2, v15

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/common/model/Picture;-><init>(II[[B[[BLorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    return-object v8

    :cond_5
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Provided output picture won\'t fit into provided buffer"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x2
        0x1
        0x3
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x2
        0x1
        0x3
    .end array-data
.end method

.method protected decodeOnePlane(Lorg/jcodec/common/io/BitReader;I[I[I[IIII)V
    .locals 7

    const/4 p6, 0x4

    invoke-static {p1, p4, p3, p2, p6}, Lorg/jcodec/codecs/prores/ProresToThumb2x2;->readDCCoeffs(Lorg/jcodec/common/io/BitReader;[I[III)V

    const/4 v5, 0x4

    const/4 v6, 0x2

    move-object v0, p1

    move-object v1, p4

    move-object v2, p3

    move v3, p2

    move-object v4, p5

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/prores/ProresToThumb2x2;->readACCoeffs(Lorg/jcodec/common/io/BitReader;[I[II[III)V

    const/4 p1, 0x0

    :goto_0
    if-ge p1, p2, :cond_0

    shl-int/lit8 p4, p1, 0x2

    invoke-static {p3, p4}, Lorg/jcodec/common/dct/IDCT2x2;->idct([II)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected putSlice([[B[[BIII[I[I[IIIII)V
    .locals 16

    shr-int/lit8 v11, p3, 0x1

    const/4 v0, 0x0

    aget-object v1, p1, v0

    const/4 v12, 0x0

    if-nez p2, :cond_0

    move-object v2, v12

    goto :goto_0

    :cond_0
    aget-object v0, p2, v0

    move-object v2, v0

    :goto_0
    mul-int v13, p10, p3

    shl-int v14, p3, p9

    move-object/from16 v0, p0

    move v3, v13

    move v4, v14

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p12

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresToThumb2x2;->_putLuma([B[BIIII[IIII)V

    const/4 v15, 0x2

    const/4 v0, 0x1

    move/from16 v1, p11

    if-ne v1, v15, :cond_3

    aget-object v1, p1, v0

    if-nez p2, :cond_1

    move-object v2, v12

    goto :goto_1

    :cond_1
    aget-object v0, p2, v0

    move-object v2, v0

    :goto_1
    mul-int v13, p10, v11

    shl-int v11, v11, p9

    move-object/from16 v0, p0

    move v3, v13

    move v4, v11

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p7

    move/from16 v8, p12

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresToThumb2x2;->_putChroma([B[BIIII[IIII)V

    aget-object v1, p1, v15

    if-nez p2, :cond_2

    move-object v2, v12

    goto :goto_2

    :cond_2
    aget-object v0, p2, v15

    move-object v2, v0

    :goto_2
    move-object/from16 v0, p0

    move v3, v13

    move v4, v11

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p8

    move/from16 v8, p12

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresToThumb2x2;->_putChroma([B[BIIII[IIII)V

    goto :goto_5

    :cond_3
    aget-object v1, p1, v0

    if-nez p2, :cond_4

    move-object v2, v12

    goto :goto_3

    :cond_4
    aget-object v0, p2, v0

    move-object v2, v0

    :goto_3
    move-object/from16 v0, p0

    move v3, v13

    move v4, v14

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p7

    move/from16 v8, p12

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresToThumb2x2;->_putLuma([B[BIIII[IIII)V

    aget-object v1, p1, v15

    if-nez p2, :cond_5

    move-object v2, v12

    goto :goto_4

    :cond_5
    aget-object v0, p2, v15

    move-object v2, v0

    :goto_4
    move-object/from16 v0, p0

    move v3, v13

    move v4, v14

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p8

    move/from16 v8, p12

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresToThumb2x2;->_putLuma([B[BIIII[IIII)V

    :goto_5
    return-void
.end method
