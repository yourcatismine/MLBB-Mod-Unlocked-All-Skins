.class public Lorg/jcodec/codecs/prores/ProresToThumb;
.super Lorg/jcodec/codecs/prores/ProresDecoder;
.source "ProresToThumb.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/codecs/prores/ProresDecoder;-><init>()V

    return-void
.end method

.method private _putChroma([B[BIIII[IIII)V
    .locals 3

    add-int/2addr p3, p5

    const/4 p5, 0x1

    shl-int/2addr p6, p5

    mul-int p6, p6, p4

    add-int/2addr p3, p6

    const/4 p6, 0x0

    move v0, p3

    const/4 p9, 0x0

    const/4 p10, 0x0

    :goto_0
    const/16 v1, 0xff

    if-ge p9, p8, :cond_0

    aget v2, p7, p10

    add-int/lit8 v2, v2, 0x2

    shr-int/lit8 v2, v2, 0x2

    invoke-static {v2, p5, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v2

    add-int/lit8 v2, v2, -0x80

    int-to-byte v2, v2

    aput-byte v2, p1, v0

    add-int/2addr v0, p4

    add-int/lit8 v2, p10, 0x1

    aget v2, p7, v2

    add-int/lit8 v2, v2, 0x2

    shr-int/lit8 v2, v2, 0x2

    invoke-static {v2, p5, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v1

    add-int/lit8 v1, v1, -0x80

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    rsub-int/lit8 v1, p4, 0x1

    add-int/2addr v0, v1

    add-int/lit8 p10, p10, 0x2

    add-int/lit8 p9, p9, 0x1

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    const/4 p1, 0x0

    :goto_1
    if-ge p6, p8, :cond_1

    aget p9, p7, p1

    const/4 p10, 0x4

    const/16 v0, 0x3fb

    invoke-static {p9, p10, v0}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p9

    aget v2, p7, p1

    add-int/lit8 v2, v2, 0x2

    shr-int/lit8 v2, v2, 0x2

    invoke-static {v2, p5, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v2

    shl-int/lit8 v2, v2, 0x2

    sub-int/2addr p9, v2

    int-to-byte p9, p9

    aput-byte p9, p2, p3

    add-int/2addr p3, p4

    add-int/lit8 p9, p1, 0x1

    aget v2, p7, p9

    invoke-static {v2, p10, v0}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p10

    aget p9, p7, p9

    add-int/lit8 p9, p9, 0x2

    shr-int/lit8 p9, p9, 0x2

    invoke-static {p9, p5, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p9

    shl-int/lit8 p9, p9, 0x2

    sub-int/2addr p10, p9

    int-to-byte p9, p10

    aput-byte p9, p2, p3

    rsub-int/lit8 p9, p4, 0x1

    add-int/2addr p3, p9

    add-int/lit8 p1, p1, 0x2

    add-int/lit8 p6, p6, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method private _putLuma([B[BIIII[IIII)V
    .locals 5

    const/4 p9, 0x1

    shl-int/2addr p5, p9

    add-int/2addr p3, p5

    shl-int/lit8 p5, p6, 0x1

    mul-int p5, p5, p4

    add-int/2addr p3, p5

    const/4 p5, 0x0

    move v0, p3

    const/4 p6, 0x0

    const/4 p10, 0x0

    :goto_0
    const/4 v1, 0x4

    const/16 v2, 0xff

    if-ge p6, p8, :cond_0

    aget v3, p7, p10

    add-int/lit8 v3, v3, 0x2

    shr-int/lit8 v3, v3, 0x2

    invoke-static {v3, p9, v2}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v3

    add-int/lit8 v3, v3, -0x80

    int-to-byte v3, v3

    aput-byte v3, p1, v0

    add-int/lit8 v3, p10, 0x1

    aget v3, p7, v3

    add-int/lit8 v3, v3, 0x2

    shr-int/lit8 v3, v3, 0x2

    invoke-static {v3, p9, v2}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v3

    add-int/lit8 v4, v0, 0x1

    add-int/lit8 v3, v3, -0x80

    int-to-byte v3, v3

    aput-byte v3, p1, v4

    add-int/2addr v0, p4

    add-int/lit8 v3, p10, 0x2

    aget v3, p7, v3

    add-int/lit8 v3, v3, 0x2

    shr-int/lit8 v3, v3, 0x2

    invoke-static {v3, p9, v2}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v3

    add-int/lit8 v3, v3, -0x80

    int-to-byte v3, v3

    aput-byte v3, p1, v0

    add-int/lit8 v3, p10, 0x3

    aget v3, p7, v3

    add-int/lit8 v3, v3, 0x2

    shr-int/lit8 v3, v3, 0x2

    invoke-static {v3, p9, v2}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v2

    add-int/lit8 v3, v0, 0x1

    add-int/lit8 v2, v2, -0x80

    int-to-byte v2, v2

    aput-byte v2, p1, v3

    rsub-int/lit8 v2, p4, 0x2

    add-int/2addr v0, v2

    add-int/2addr p10, v1

    add-int/lit8 p6, p6, 0x1

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    const/4 p1, 0x0

    :goto_1
    if-ge p5, p8, :cond_1

    aget p6, p7, p1

    const/16 p10, 0x3fb

    invoke-static {p6, v1, p10}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p6

    aget v0, p7, p1

    add-int/lit8 v0, v0, 0x2

    shr-int/lit8 v0, v0, 0x2

    invoke-static {v0, p9, v2}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v0

    shl-int/lit8 v0, v0, 0x2

    sub-int/2addr p6, v0

    int-to-byte p6, p6

    aput-byte p6, p2, p3

    add-int/lit8 p6, p1, 0x1

    aget v0, p7, p6

    invoke-static {v0, v1, p10}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v0

    aget p6, p7, p6

    add-int/lit8 p6, p6, 0x2

    shr-int/lit8 p6, p6, 0x2

    invoke-static {p6, p9, v2}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p6

    add-int/lit8 v3, p3, 0x1

    shl-int/lit8 p6, p6, 0x2

    sub-int/2addr v0, p6

    int-to-byte p6, v0

    aput-byte p6, p2, v3

    add-int/2addr p3, p4

    add-int/lit8 p6, p1, 0x2

    aget v0, p7, p6

    invoke-static {v0, v1, p10}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v0

    aget p6, p7, p6

    add-int/lit8 p6, p6, 0x2

    shr-int/lit8 p6, p6, 0x2

    invoke-static {p6, p9, v2}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p6

    shl-int/lit8 p6, p6, 0x2

    sub-int/2addr v0, p6

    int-to-byte p6, v0

    aput-byte p6, p2, p3

    add-int/lit8 p6, p1, 0x3

    aget v0, p7, p6

    invoke-static {v0, v1, p10}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p10

    aget p6, p7, p6

    add-int/lit8 p6, p6, 0x2

    shr-int/lit8 p6, p6, 0x2

    invoke-static {p6, p9, v2}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p6

    add-int/lit8 v0, p3, 0x1

    shl-int/lit8 p6, p6, 0x2

    sub-int/2addr p10, p6

    int-to-byte p6, p10

    aput-byte p6, p2, v0

    rsub-int/lit8 p6, p4, 0x2

    add-int/2addr p3, p6

    add-int/2addr p1, v1

    add-int/lit8 p5, p5, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method


# virtual methods
.method public decodeFrameHiBD(Ljava/nio/ByteBuffer;[[B[[B)Lorg/jcodec/common/model/Picture;
    .locals 19

    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/prores/ProresToThumb;->readFrameHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;

    move-result-object v12

    iget v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->width:I

    add-int/lit8 v0, v0, 0xf

    and-int/lit8 v0, v0, -0x10

    shr-int/lit8 v13, v0, 0x3

    iget v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->height:I

    add-int/lit8 v0, v0, 0xf

    and-int/lit8 v0, v0, -0x10

    shr-int/lit8 v14, v0, 0x3

    mul-int v0, v13, v14

    shr-int/lit8 v1, v0, 0x1

    if-eqz p2, :cond_5

    const/4 v15, 0x0

    aget-object v2, p2, v15

    array-length v2, v2

    if-lt v2, v0, :cond_5

    const/4 v11, 0x1

    aget-object v0, p2, v11

    array-length v0, v0

    if-lt v0, v1, :cond_5

    const/4 v10, 0x2

    aget-object v0, p2, v10

    array-length v0, v0

    if-lt v0, v1, :cond_5

    iget v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->frameType:I

    if-nez v0, :cond_0

    shr-int/lit8 v6, v13, 0x1

    iget-object v7, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatLuma:[I

    iget-object v8, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatChroma:[I

    new-array v9, v11, [I

    aput v15, v9, v15

    const/4 v11, 0x0

    iget v5, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move v4, v13

    move/from16 v16, v5

    move v5, v14

    move v10, v11

    move/from16 v11, v16

    invoke-virtual/range {v0 .. v11}, Lorg/jcodec/codecs/prores/ProresToThumb;->decodePicture(Ljava/nio/ByteBuffer;[[B[[BIII[I[I[III)V

    goto :goto_2

    :cond_0
    shr-int/lit8 v16, v14, 0x1

    shr-int/lit8 v17, v13, 0x1

    iget-object v7, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatLuma:[I

    iget-object v8, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatChroma:[I

    new-array v9, v11, [I

    aput v15, v9, v15

    iget-boolean v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->topFieldFirst:Z

    if-eqz v0, :cond_1

    const/4 v10, 0x1

    goto :goto_0

    :cond_1
    const/4 v10, 0x2

    :goto_0
    iget v6, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move v4, v13

    move/from16 v5, v16

    move/from16 v18, v6

    move/from16 v6, v17

    const/4 v15, 0x1

    move/from16 v11, v18

    invoke-virtual/range {v0 .. v11}, Lorg/jcodec/codecs/prores/ProresToThumb;->decodePicture(Ljava/nio/ByteBuffer;[[B[[BIII[I[I[III)V

    iget-object v7, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatLuma:[I

    iget-object v8, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatChroma:[I

    new-array v9, v15, [I

    const/4 v0, 0x0

    aput v0, v9, v0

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

    move v4, v13

    move/from16 v5, v16

    move/from16 v6, v17

    invoke-virtual/range {v0 .. v11}, Lorg/jcodec/codecs/prores/ProresToThumb;->decodePicture(Ljava/nio/ByteBuffer;[[B[[BIII[I[I[III)V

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

    shr-int/lit8 v0, v0, 0x3

    invoke-virtual {v5}, Lorg/jcodec/common/model/ColorSpace;->getWidthMask()I

    move-result v1

    and-int/2addr v0, v1

    iget v1, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->height:I

    shr-int/lit8 v1, v1, 0x3

    invoke-virtual {v5}, Lorg/jcodec/common/model/ColorSpace;->getHeightMask()I

    move-result v2

    and-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-direct {v7, v2, v2, v0, v1}, Lorg/jcodec/common/model/Rect;-><init>(IIII)V

    move-object v0, v8

    move v1, v13

    move v2, v14

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/common/model/Picture;-><init>(II[[B[[BLorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    return-object v8

    :cond_5
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Provided output picture won\'t fit into provided buffer"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected decodeOnePlane(Lorg/jcodec/common/io/BitReader;I[I[I[IIII)V
    .locals 0

    const/4 p5, 0x1

    :try_start_0
    invoke-static {p1, p4, p3, p2, p5}, Lorg/jcodec/codecs/prores/ProresToThumb;->readDCCoeffs(Lorg/jcodec/common/io/BitReader;[I[III)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string p5, "Suppressing slice error at ["

    invoke-direct {p4, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p5, ", "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p5, "]."

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x0

    :goto_1
    if-ge p1, p2, :cond_0

    aget p4, p3, p1

    shr-int/lit8 p4, p4, 0x3

    aput p4, p3, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_0
    return-void
.end method

.method protected putSlice([[B[[BIII[I[I[IIIII)V
    .locals 16

    shr-int/lit8 v11, p3, 0x1

    const/4 v0, 0x0

    aget-object v1, p1, v0

    const/4 v12, 0x0

    if-eqz p2, :cond_0

    aget-object v0, p2, v0

    move-object v2, v0

    goto :goto_0

    :cond_0
    move-object v2, v12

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

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresToThumb;->_putLuma([B[BIIII[IIII)V

    const/4 v15, 0x2

    const/4 v0, 0x1

    move/from16 v1, p11

    if-ne v1, v15, :cond_3

    aget-object v1, p1, v0

    if-eqz p2, :cond_1

    aget-object v0, p2, v0

    move-object v2, v0

    goto :goto_1

    :cond_1
    move-object v2, v12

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

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresToThumb;->_putChroma([B[BIIII[IIII)V

    aget-object v1, p1, v15

    if-eqz p2, :cond_2

    aget-object v0, p2, v15

    move-object v2, v0

    goto :goto_2

    :cond_2
    move-object v2, v12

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

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresToThumb;->_putChroma([B[BIIII[IIII)V

    goto :goto_5

    :cond_3
    aget-object v1, p1, v0

    if-eqz p2, :cond_4

    aget-object v0, p2, v0

    move-object v2, v0

    goto :goto_3

    :cond_4
    move-object v2, v12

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

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresToThumb;->_putLuma([B[BIIII[IIII)V

    aget-object v1, p1, v15

    if-eqz p2, :cond_5

    aget-object v0, p2, v15

    move-object v2, v0

    goto :goto_4

    :cond_5
    move-object v2, v12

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

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresToThumb;->_putLuma([B[BIIII[IIII)V

    :goto_5
    return-void
.end method
