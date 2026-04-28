.class public Lorg/jcodec/codecs/prores/ProresToThumb4x4;
.super Lorg/jcodec/codecs/prores/ProresDecoder;
.source "ProresToThumb4x4.java"


# static fields
.field public static interlaced_scan_4x4:[I

.field public static progressive_scan_4x4:[I

.field private static final srcIncLuma:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x10

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->progressive_scan_4x4:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->interlaced_scan_4x4:[I

    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->srcIncLuma:[I

    return-void

    :array_0
    .array-data 4
        0x0
        0x1
        0x4
        0x5
        0x2
        0x3
        0x6
        0x7
        0x8
        0x9
        0xc
        0xd
        0xb
        0xc
        0xe
        0xf
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x4
        0x1
        0x5
        0x8
        0xc
        0x9
        0xd
        0x2
        0x6
        0x3
        0x7
        0xa
        0xe
        0xb
        0xf
    .end array-data

    :array_2
    .array-data 4
        0x4
        0x4
        0x4
        0x14
        0x4
        0x4
        0x4
        0x14
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/codecs/prores/ProresDecoder;-><init>()V

    return-void
.end method

.method private _putChroma([B[BIIII[IIII)V
    .locals 15

    move/from16 v0, p8

    shl-int/lit8 v1, p5, 0x2

    add-int v1, p3, v1

    shl-int/lit8 v2, p6, 0x3

    mul-int v2, v2, p4

    add-int/2addr v1, v2

    const/4 v2, 0x0

    move v4, v1

    const/4 v3, 0x0

    const/4 v5, 0x0

    :goto_0
    const/16 v6, 0xff

    const/16 v7, 0x8

    const/4 v8, 0x4

    const/4 v9, 0x1

    if-ge v3, v0, :cond_2

    move v11, v4

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v7, :cond_1

    const/4 v12, 0x0

    :goto_2
    if-ge v12, v8, :cond_0

    add-int v13, v5, v12

    aget v13, p7, v13

    add-int/lit8 v13, v13, 0x2

    shr-int/lit8 v13, v13, 0x2

    invoke-static {v13, v9, v6}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v13

    add-int v14, v11, v12

    add-int/lit8 v13, v13, -0x80

    int-to-byte v13, v13

    aput-byte v13, p1, v14

    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_0
    add-int/lit8 v5, v5, 0x4

    add-int v11, v11, p4

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v4, v4, 0x4

    goto :goto_0

    :cond_2
    if-eqz p2, :cond_5

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_3
    if-ge v3, v0, :cond_5

    move v10, v1

    const/4 v5, 0x0

    :goto_4
    if-ge v5, v7, :cond_4

    const/4 v11, 0x0

    :goto_5
    if-ge v11, v8, :cond_3

    add-int v12, v4, v11

    aget v13, p7, v12

    const/16 v14, 0x3fb

    invoke-static {v13, v8, v14}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v13

    aget v12, p7, v12

    add-int/lit8 v12, v12, 0x2

    shr-int/lit8 v12, v12, 0x2

    invoke-static {v12, v9, v6}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v12

    add-int v14, v10, v11

    shl-int/lit8 v12, v12, 0x2

    sub-int/2addr v13, v12

    int-to-byte v12, v13

    aput-byte v12, p2, v14

    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    :cond_3
    add-int/lit8 v4, v4, 0x4

    add-int v10, v10, p4

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_4
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v1, v1, 0x4

    goto :goto_3

    :cond_5
    return-void
.end method

.method private _putLuma([B[BIIII[IIII)V
    .locals 16

    move/from16 v0, p8

    shl-int/lit8 v1, p5, 0x3

    add-int v1, p3, v1

    shl-int/lit8 v2, p6, 0x3

    mul-int v2, v2, p4

    add-int/2addr v1, v2

    const/4 v2, 0x0

    move v4, v1

    const/4 v3, 0x0

    const/4 v5, 0x0

    :goto_0
    const/16 v6, 0xff

    const/16 v7, 0x8

    const/4 v8, 0x4

    const/4 v9, 0x1

    if-ge v3, v0, :cond_3

    move v11, v4

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v7, :cond_2

    const/4 v12, 0x0

    :goto_2
    if-ge v12, v8, :cond_0

    add-int v13, v5, v12

    aget v13, p7, v13

    add-int/lit8 v13, v13, 0x2

    shr-int/lit8 v13, v13, 0x2

    invoke-static {v13, v9, v6}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v13

    add-int v14, v11, v12

    add-int/lit8 v13, v13, -0x80

    int-to-byte v13, v13

    aput-byte v13, p1, v14

    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_0
    const/4 v12, 0x4

    :goto_3
    if-ge v12, v7, :cond_1

    add-int v13, v5, v12

    add-int/lit8 v13, v13, 0xc

    aget v13, p7, v13

    add-int/lit8 v13, v13, 0x2

    shr-int/lit8 v13, v13, 0x2

    invoke-static {v13, v9, v6}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v13

    add-int v14, v11, v12

    add-int/lit8 v13, v13, -0x80

    int-to-byte v13, v13

    aput-byte v13, p1, v14

    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_1
    sget-object v12, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->srcIncLuma:[I

    aget v12, v12, v10

    add-int/2addr v5, v12

    add-int v11, v11, p4

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v4, v4, 0x8

    goto :goto_0

    :cond_3
    if-eqz p2, :cond_7

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_4
    if-ge v3, v0, :cond_7

    move v10, v1

    const/4 v5, 0x0

    :goto_5
    if-ge v5, v8, :cond_6

    const/4 v11, 0x0

    :goto_6
    const/16 v12, 0x3fb

    if-ge v11, v8, :cond_4

    add-int v13, v4, v11

    aget v14, p7, v13

    invoke-static {v14, v8, v12}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v12

    aget v13, p7, v13

    add-int/lit8 v13, v13, 0x2

    shr-int/lit8 v13, v13, 0x2

    invoke-static {v13, v9, v6}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v13

    add-int v14, v10, v11

    shl-int/lit8 v13, v13, 0x2

    sub-int/2addr v12, v13

    int-to-byte v12, v12

    aput-byte v12, p2, v14

    add-int/lit8 v11, v11, 0x1

    goto :goto_6

    :cond_4
    const/4 v11, 0x4

    :goto_7
    if-ge v11, v7, :cond_5

    add-int v13, v4, v11

    add-int/lit8 v14, v13, 0xc

    aget v14, p7, v14

    invoke-static {v14, v8, v12}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v14

    aget v13, p7, v13

    add-int/lit8 v13, v13, 0x2

    shr-int/lit8 v13, v13, 0x2

    invoke-static {v13, v9, v6}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v13

    add-int v15, v10, v11

    shl-int/lit8 v13, v13, 0x2

    sub-int/2addr v14, v13

    int-to-byte v13, v14

    aput-byte v13, p2, v15

    add-int/lit8 v11, v11, 0x1

    goto :goto_7

    :cond_5
    sget-object v11, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->srcIncLuma:[I

    aget v11, v11, v5

    add-int/2addr v4, v11

    add-int v10, v10, p4

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_6
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v1, v1, 0x8

    goto :goto_4

    :cond_7
    return-void
.end method


# virtual methods
.method public decodeFrameHiBD(Ljava/nio/ByteBuffer;[[B[[B)Lorg/jcodec/common/model/Picture;
    .locals 18

    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->readFrameHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;

    move-result-object v12

    iget v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->width:I

    add-int/lit8 v0, v0, 0xf

    and-int/lit8 v0, v0, -0x10

    const/4 v13, 0x1

    shr-int/lit8 v14, v0, 0x1

    iget v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->height:I

    add-int/lit8 v0, v0, 0xf

    and-int/lit8 v0, v0, -0x10

    shr-int/lit8 v15, v0, 0x1

    mul-int v0, v14, v15

    shr-int/lit8 v1, v0, 0x1

    if-eqz p2, :cond_5

    const/4 v11, 0x0

    aget-object v2, p2, v11

    array-length v2, v2

    if-lt v2, v0, :cond_5

    aget-object v0, p2, v13

    array-length v0, v0

    if-lt v0, v1, :cond_5

    const/4 v10, 0x2

    aget-object v0, p2, v10

    array-length v0, v0

    if-lt v0, v1, :cond_5

    iget v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->frameType:I

    if-nez v0, :cond_0

    shr-int/lit8 v6, v14, 0x3

    iget-object v7, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatLuma:[I

    iget-object v8, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatChroma:[I

    sget-object v9, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->progressive_scan_4x4:[I

    const/16 v16, 0x0

    iget v5, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move v4, v14

    move/from16 v17, v5

    move v5, v15

    const/4 v13, 0x2

    move/from16 v10, v16

    move/from16 v11, v17

    invoke-virtual/range {v0 .. v11}, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->decodePicture(Ljava/nio/ByteBuffer;[[B[[BIII[I[I[III)V

    goto :goto_2

    :cond_0
    const/4 v13, 0x2

    shr-int/lit8 v16, v15, 0x1

    shr-int/lit8 v17, v14, 0x3

    iget-object v7, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatLuma:[I

    iget-object v8, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatChroma:[I

    sget-object v9, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->interlaced_scan_4x4:[I

    iget-boolean v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->topFieldFirst:Z

    if-eqz v0, :cond_1

    const/4 v10, 0x1

    goto :goto_0

    :cond_1
    const/4 v10, 0x2

    :goto_0
    iget v11, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move v4, v14

    move/from16 v5, v16

    move/from16 v6, v17

    invoke-virtual/range {v0 .. v11}, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->decodePicture(Ljava/nio/ByteBuffer;[[B[[BIII[I[I[III)V

    iget-object v7, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatLuma:[I

    iget-object v8, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatChroma:[I

    sget-object v9, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->interlaced_scan_4x4:[I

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

    move/from16 v5, v16

    move/from16 v6, v17

    invoke-virtual/range {v0 .. v11}, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->decodePicture(Ljava/nio/ByteBuffer;[[B[[BIII[I[I[III)V

    :goto_2
    iget v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    if-ne v0, v13, :cond_3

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

    const/4 v1, 0x1

    shr-int/2addr v0, v1

    invoke-virtual {v5}, Lorg/jcodec/common/model/ColorSpace;->getWidthMask()I

    move-result v2

    and-int/2addr v0, v2

    iget v2, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->height:I

    shr-int/lit8 v1, v2, 0x1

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
.end method

.method protected decodeOnePlane(Lorg/jcodec/common/io/BitReader;I[I[I[IIII)V
    .locals 7

    const/16 p6, 0x10

    invoke-static {p1, p4, p3, p2, p6}, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->readDCCoeffs(Lorg/jcodec/common/io/BitReader;[I[III)V

    const/16 v5, 0x10

    const/4 v6, 0x4

    move-object v0, p1

    move-object v1, p4

    move-object v2, p3

    move v3, p2

    move-object v4, p5

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->readACCoeffs(Lorg/jcodec/common/io/BitReader;[I[II[III)V

    const/4 p1, 0x0

    :goto_0
    if-ge p1, p2, :cond_0

    shl-int/lit8 p4, p1, 0x4

    invoke-static {p3, p4}, Lorg/jcodec/common/dct/IDCT4x4;->idct([II)V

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

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->_putLuma([B[BIIII[IIII)V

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

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->_putChroma([B[BIIII[IIII)V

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

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->_putChroma([B[BIIII[IIII)V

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

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->_putLuma([B[BIIII[IIII)V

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

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresToThumb4x4;->_putLuma([B[BIIII[IIII)V

    :goto_5
    return-void
.end method
