.class public Lorg/jcodec/codecs/prores/ProresEncoder;
.super Lorg/jcodec/common/VideoEncoder;
.source "ProresEncoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/prores/ProresEncoder$Profile;
    }
.end annotation


# static fields
.field private static final DEFAULT_SLICE_MB_WIDTH:I = 0x8

.field private static final LOG_DEFAULT_SLICE_MB_WIDTH:I = 0x3


# instance fields
.field private interlaced:Z

.field protected profile:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

.field private scaledChroma:[[I

.field private scaledLuma:[[I


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    if-nez p1, :cond_0

    sget-object p1, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->HQ:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->valueOf(Ljava/lang/String;)Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    move-result-object p1

    :goto_0
    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/prores/ProresEncoder;-><init>(Lorg/jcodec/codecs/prores/ProresEncoder$Profile;Z)V

    return-void
.end method

.method public constructor <init>(Lorg/jcodec/codecs/prores/ProresEncoder$Profile;Z)V
    .locals 3

    invoke-direct {p0}, Lorg/jcodec/common/VideoEncoder;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/prores/ProresEncoder;->profile:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    iget-object v0, p1, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->qmatLuma:[I

    const/4 v1, 0x1

    const/16 v2, 0x10

    invoke-direct {p0, v0, v1, v2}, Lorg/jcodec/codecs/prores/ProresEncoder;->scaleQMat([III)[[I

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/codecs/prores/ProresEncoder;->scaledLuma:[[I

    iget-object p1, p1, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->qmatChroma:[I

    invoke-direct {p0, p1, v1, v2}, Lorg/jcodec/codecs/prores/ProresEncoder;->scaleQMat([III)[[I

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/prores/ProresEncoder;->scaledChroma:[[I

    iput-boolean p2, p0, Lorg/jcodec/codecs/prores/ProresEncoder;->interlaced:Z

    return-void
.end method

.method static final bits([I)I
    .locals 2

    const/4 v0, 0x0

    aget v0, p0, v0

    const/4 v1, 0x1

    aget v1, p0, v1

    add-int/2addr v0, v1

    const/4 v1, 0x2

    aget p0, p0, v1

    add-int/2addr v0, p0

    shl-int/lit8 p0, v0, 0x3

    return p0
.end method

.method private calcNSlices(II)I
    .locals 3

    shr-int/lit8 v0, p1, 0x3

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    shr-int v2, p1, v1

    and-int/lit8 v2, v2, 0x1

    add-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    mul-int v0, v0, p2

    return v0
.end method

.method private dctOnePlane(I[B[B[I)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_0

    aget-byte v2, p2, v1

    add-int/lit16 v2, v2, 0x80

    shl-int/lit8 v2, v2, 0x2

    aput v2, p4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_1

    const/4 v1, 0x0

    :goto_1
    array-length v2, p2

    if-ge v1, v2, :cond_1

    aget v2, p4, v1

    aget-byte v3, p3, v1

    add-int/2addr v2, v3

    aput v2, p4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    if-ge v0, p1, :cond_2

    shl-int/lit8 p2, v0, 0x6

    invoke-static {p4, p2}, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->fdctProres10([II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    return-void
.end method

.method private static final diffSign(II)I
    .locals 0

    shr-int/lit8 p0, p0, 0x1f

    xor-int/2addr p0, p1

    return p0
.end method

.method private doSplit([B[BIIIIIII)V
    .locals 6

    shl-int/lit8 p5, p5, 0x4

    shl-int p8, p3, p8

    mul-int p5, p5, p8

    rsub-int/lit8 v0, p7, 0x4

    shl-int/2addr p4, v0

    add-int/2addr p5, p4

    mul-int p3, p3, p9

    add-int/2addr p5, p3

    const/4 p3, 0x0

    const/4 p4, 0x0

    :goto_0
    if-ge p3, p6, :cond_1

    move-object v0, p0

    move-object v1, p1

    move v2, p8

    move v3, p5

    move-object v4, p2

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/prores/ProresEncoder;->splitBlock([BII[BI)V

    shl-int/lit8 p9, p8, 0x3

    add-int/2addr p9, p5

    const/16 v0, 0x80

    shr-int/2addr v0, p7

    add-int v5, p4, v0

    move-object v0, p0

    move v3, p9

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/prores/ProresEncoder;->splitBlock([BII[BI)V

    if-nez p7, :cond_0

    add-int/lit8 v3, p5, 0x8

    add-int/lit8 v5, p4, 0x40

    move-object v0, p0

    move-object v1, p1

    move v2, p8

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/prores/ProresEncoder;->splitBlock([BII[BI)V

    add-int/lit8 v3, p9, 0x8

    add-int/lit16 v5, p4, 0xc0

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/prores/ProresEncoder;->splitBlock([BII[BI)V

    :cond_0
    const/16 p9, 0x100

    shr-int/2addr p9, p7

    add-int/2addr p4, p9

    const/16 p9, 0x10

    shr-int/2addr p9, p7

    add-int/2addr p5, p9

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method static final encodeOnePlane(Lorg/jcodec/common/io/BitWriter;I[I[I[I)V
    .locals 6

    invoke-static {p0, p2, p4, p1}, Lorg/jcodec/codecs/prores/ProresEncoder;->writeDCCoeffs(Lorg/jcodec/common/io/BitWriter;[I[II)V

    const/16 v5, 0x40

    move-object v0, p0

    move-object v1, p2

    move-object v2, p4

    move v3, p1

    move-object v4, p3

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/prores/ProresEncoder;->writeACCoeffs(Lorg/jcodec/common/io/BitWriter;[I[II[II)V

    return-void
.end method

.method protected static final encodeSliceData(Ljava/nio/ByteBuffer;[I[I[II[[II[I)V
    .locals 2

    shl-int/lit8 p6, p4, 0x2

    const/4 v0, 0x0

    aget-object v1, p5, v0

    invoke-static {p0, p6, p1, p3, v1}, Lorg/jcodec/codecs/prores/ProresEncoder;->onePlane(Ljava/nio/ByteBuffer;I[I[I[I)I

    move-result p1

    aput p1, p7, v0

    const/4 p1, 0x1

    shl-int/2addr p4, p1

    aget-object p6, p5, p1

    invoke-static {p0, p4, p2, p3, p6}, Lorg/jcodec/codecs/prores/ProresEncoder;->onePlane(Ljava/nio/ByteBuffer;I[I[I[I)I

    move-result p6

    aput p6, p7, p1

    const/4 p1, 0x2

    aget-object p5, p5, p1

    invoke-static {p0, p4, p2, p3, p5}, Lorg/jcodec/codecs/prores/ProresEncoder;->onePlane(Ljava/nio/ByteBuffer;I[I[I[I)I

    move-result p0

    aput p0, p7, p1

    return-void
.end method

.method public static final getLevel(I)I
    .locals 1

    shr-int/lit8 v0, p0, 0x1f

    xor-int/2addr p0, v0

    sub-int/2addr p0, v0

    return p0
.end method

.method static final onePlane(Ljava/nio/ByteBuffer;I[I[I[I)I
    .locals 2

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    new-instance v1, Lorg/jcodec/common/io/BitWriter;

    invoke-direct {v1, p0}, Lorg/jcodec/common/io/BitWriter;-><init>(Ljava/nio/ByteBuffer;)V

    invoke-static {v1, p1, p2, p3, p4}, Lorg/jcodec/codecs/prores/ProresEncoder;->encodeOnePlane(Lorg/jcodec/common/io/BitWriter;I[I[I[I)V

    invoke-virtual {v1}, Lorg/jcodec/common/io/BitWriter;->flush()V

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result p0

    sub-int/2addr p0, v0

    return p0
.end method

.method private static final qScale([III)I
    .locals 0

    aget p0, p0, p1

    div-int/2addr p2, p0

    return p2
.end method

.method private scaleQMat([III)[[I
    .locals 7

    new-array v0, p3, [[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p3, :cond_1

    array-length v3, p1

    new-array v3, v3, [I

    aput-object v3, v0, v2

    const/4 v3, 0x0

    :goto_1
    array-length v4, p1

    if-ge v3, v4, :cond_0

    aget-object v4, v0, v2

    aget v5, p1, v3

    add-int v6, v2, p2

    mul-int v5, v5, v6

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private split(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V
    .locals 34

    move-object/from16 v0, p1

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getLowBits()[[B

    move-result-object v2

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v3

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getLowBits()[[B

    move-result-object v4

    const/4 v5, 0x0

    aget-object v7, v1, v5

    aget-object v8, v3, v5

    invoke-virtual {v0, v5}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v9

    const/4 v13, 0x0

    move-object/from16 v6, p0

    move/from16 v10, p3

    move/from16 v11, p4

    move/from16 v12, p5

    move/from16 v14, p6

    move/from16 v15, p7

    invoke-direct/range {v6 .. v15}, Lorg/jcodec/codecs/prores/ProresEncoder;->doSplit([B[BIIIIIII)V

    const/4 v6, 0x1

    aget-object v8, v1, v6

    aget-object v9, v3, v6

    invoke-virtual {v0, v6}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v10

    const/4 v14, 0x1

    move-object/from16 v7, p0

    move/from16 v11, p3

    move/from16 v12, p4

    move/from16 v13, p5

    move/from16 v15, p6

    move/from16 v16, p7

    invoke-direct/range {v7 .. v16}, Lorg/jcodec/codecs/prores/ProresEncoder;->doSplit([B[BIIIIIII)V

    const/4 v7, 0x2

    aget-object v9, v1, v7

    aget-object v10, v3, v7

    invoke-virtual {v0, v7}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v11

    const/4 v15, 0x1

    move-object/from16 v8, p0

    move/from16 v12, p3

    move/from16 v13, p4

    move/from16 v14, p5

    move/from16 v16, p6

    move/from16 v17, p7

    invoke-direct/range {v8 .. v17}, Lorg/jcodec/codecs/prores/ProresEncoder;->doSplit([B[BIIIIIII)V

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getLowBits()[[B

    move-result-object v1

    if-eqz v1, :cond_0

    aget-object v9, v2, v5

    aget-object v10, v4, v5

    invoke-virtual {v0, v5}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v11

    const/4 v15, 0x0

    move-object/from16 v8, p0

    move/from16 v12, p3

    move/from16 v13, p4

    move/from16 v14, p5

    move/from16 v16, p6

    move/from16 v17, p7

    invoke-direct/range {v8 .. v17}, Lorg/jcodec/codecs/prores/ProresEncoder;->doSplit([B[BIIIIIII)V

    aget-object v17, v2, v6

    aget-object v18, v4, v6

    invoke-virtual {v0, v6}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v19

    const/16 v23, 0x1

    move-object/from16 v16, p0

    move/from16 v20, p3

    move/from16 v21, p4

    move/from16 v22, p5

    move/from16 v24, p6

    move/from16 v25, p7

    invoke-direct/range {v16 .. v25}, Lorg/jcodec/codecs/prores/ProresEncoder;->doSplit([B[BIIIIIII)V

    aget-object v25, v2, v7

    aget-object v26, v4, v7

    invoke-virtual {v0, v7}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v27

    const/16 v31, 0x1

    move-object/from16 v24, p0

    move/from16 v28, p3

    move/from16 v29, p4

    move/from16 v30, p5

    move/from16 v32, p6

    move/from16 v33, p7

    invoke-direct/range {v24 .. v33}, Lorg/jcodec/codecs/prores/ProresEncoder;->doSplit([B[BIIIIIII)V

    :cond_0
    return-void
.end method

.method private splitBlock([BII[BI)V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x8

    if-ge v1, v2, :cond_1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_0

    add-int/lit8 v4, p5, 0x1

    add-int/lit8 v5, p3, 0x1

    aget-byte p3, p1, p3

    aput-byte p3, p4, p5

    add-int/lit8 v3, v3, 0x1

    move p5, v4

    move p3, v5

    goto :goto_1

    :cond_0
    add-int/lit8 v2, p2, -0x8

    add-int/2addr p3, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private splitSlice(Lorg/jcodec/common/model/Picture;IIIZII)Lorg/jcodec/common/model/Picture;
    .locals 9

    shl-int/lit8 v0, p4, 0x4

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getLowBitsNum()I

    move-result v1

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->YUV422:Lorg/jcodec/common/model/ColorSpace;

    const/4 v3, 0x0

    const/16 v4, 0x10

    invoke-static {v0, v4, v1, v2, v3}, Lorg/jcodec/common/model/Picture;->createCroppedHiBD(IIILorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/Rect;)Lorg/jcodec/common/model/Picture;

    move-result-object v8

    if-eqz p5, :cond_0

    shl-int v1, v4, p6

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->YUV422:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v0, v1, v2}, Lorg/jcodec/common/model/Picture;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v2

    new-instance v3, Lorg/jcodec/common/model/Rect;

    shl-int/lit8 v4, p2, 0x4

    add-int/lit8 v5, p6, 0x4

    shl-int v5, p3, v5

    invoke-direct {v3, v4, v5, v0, v1}, Lorg/jcodec/common/model/Rect;-><init>(IIII)V

    move-object v1, p1

    invoke-static {p1, v2, v3}, Lorg/jcodec/common/tools/ImageOP;->subImageWithFillPic8(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Rect;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, v2

    move-object v2, v8

    move v5, p4

    move v6, p6

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/codecs/prores/ProresEncoder;->split(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    goto :goto_0

    :cond_0
    move-object v1, p1

    move-object v0, p0

    move-object v2, v8

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p6

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/codecs/prores/ProresEncoder;->split(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;IIIII)V

    :goto_0
    return-object v8
.end method

.method private static final toGolumb(I)I
    .locals 1

    shl-int/lit8 v0, p0, 0x1

    shr-int/lit8 p0, p0, 0x1f

    xor-int/2addr p0, v0

    return p0
.end method

.method private static final toGolumbSign(II)I
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    shl-int/lit8 p0, p0, 0x1

    add-int/2addr p0, p1

    return p0
.end method

.method static final writeACCoeffs(Lorg/jcodec/common/io/BitWriter;[I[II[II)V
    .locals 10

    const/4 v0, 0x4

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    :goto_0
    if-ge v3, p5, :cond_2

    aget v5, p4, v3

    const/4 v6, 0x0

    :goto_1
    if-ge v6, p3, :cond_1

    shl-int/lit8 v7, v6, 0x6

    add-int/2addr v7, v5

    aget v7, p2, v7

    invoke-static {p1, v5, v7}, Lorg/jcodec/codecs/prores/ProresEncoder;->qScale([III)I

    move-result v7

    if-nez v7, :cond_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_0
    sget-object v8, Lorg/jcodec/codecs/prores/ProresConsts;->runCodebooks:[Lorg/jcodec/codecs/prores/Codebook;

    const/16 v9, 0xf

    invoke-static {v0, v9}, Ljava/lang/Math;->min(II)I

    move-result v0

    aget-object v0, v8, v0

    invoke-static {p0, v0, v4}, Lorg/jcodec/codecs/prores/ProresEncoder;->writeCodeword(Lorg/jcodec/common/io/BitWriter;Lorg/jcodec/codecs/prores/Codebook;I)V

    invoke-static {v7}, Lorg/jcodec/codecs/prores/ProresEncoder;->getLevel(I)I

    move-result v0

    sget-object v8, Lorg/jcodec/codecs/prores/ProresConsts;->levCodebooks:[Lorg/jcodec/codecs/prores/Codebook;

    const/16 v9, 0x9

    invoke-static {v1, v9}, Ljava/lang/Math;->min(II)I

    move-result v1

    aget-object v1, v8, v1

    add-int/lit8 v8, v0, -0x1

    invoke-static {p0, v1, v8}, Lorg/jcodec/codecs/prores/ProresEncoder;->writeCodeword(Lorg/jcodec/common/io/BitWriter;Lorg/jcodec/codecs/prores/Codebook;I)V

    invoke-static {v7}, Lorg/jcodec/common/tools/MathUtil;->sign(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    move v1, v0

    move v0, v4

    const/4 v4, 0x0

    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static final writeCodeword(Lorg/jcodec/common/io/BitWriter;Lorg/jcodec/codecs/prores/Codebook;I)V
    .locals 4

    iget v0, p1, Lorg/jcodec/codecs/prores/Codebook;->switchBits:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget v2, p1, Lorg/jcodec/codecs/prores/Codebook;->riceOrder:I

    shl-int/2addr v0, v2

    const/4 v2, 0x0

    if-lt p2, v0, :cond_1

    sub-int/2addr p2, v0

    iget v0, p1, Lorg/jcodec/codecs/prores/Codebook;->expOrder:I

    shl-int v0, v1, v0

    add-int/2addr p2, v0

    invoke-static {p2}, Lorg/jcodec/common/tools/MathUtil;->log2(I)I

    move-result v0

    iget v3, p1, Lorg/jcodec/codecs/prores/Codebook;->expOrder:I

    sub-int v3, v0, v3

    iget p1, p1, Lorg/jcodec/codecs/prores/Codebook;->switchBits:I

    add-int/2addr v3, p1

    add-int/2addr v3, v1

    const/4 p1, 0x0

    :goto_0
    if-ge p1, v3, :cond_0

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    invoke-virtual {p0, p2, v0}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    goto :goto_3

    :cond_1
    iget v0, p1, Lorg/jcodec/codecs/prores/Codebook;->riceOrder:I

    if-lez v0, :cond_3

    const/4 v0, 0x0

    :goto_1
    iget v3, p1, Lorg/jcodec/codecs/prores/Codebook;->riceOrder:I

    shr-int v3, p2, v3

    if-ge v0, v3, :cond_2

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget v0, p1, Lorg/jcodec/codecs/prores/Codebook;->riceOrder:I

    shl-int v0, v1, v0

    sub-int/2addr v0, v1

    and-int/2addr p2, v0

    iget p1, p1, Lorg/jcodec/codecs/prores/Codebook;->riceOrder:I

    invoke-virtual {p0, p2, p1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    goto :goto_3

    :cond_3
    const/4 p1, 0x0

    :goto_2
    if-ge p1, p2, :cond_4

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_4
    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    :goto_3
    return-void
.end method

.method static final writeDCCoeffs(Lorg/jcodec/common/io/BitWriter;[I[II)V
    .locals 10

    const/4 v0, 0x0

    aget v1, p2, v0

    add-int/lit16 v1, v1, -0x4000

    invoke-static {p1, v0, v1}, Lorg/jcodec/codecs/prores/ProresEncoder;->qScale([III)I

    move-result v1

    sget-object v2, Lorg/jcodec/codecs/prores/ProresConsts;->firstDCCodebook:Lorg/jcodec/codecs/prores/Codebook;

    invoke-static {v1}, Lorg/jcodec/codecs/prores/ProresEncoder;->toGolumb(I)I

    move-result v3

    invoke-static {p0, v2, v3}, Lorg/jcodec/codecs/prores/ProresEncoder;->writeCodeword(Lorg/jcodec/common/io/BitWriter;Lorg/jcodec/codecs/prores/Codebook;I)V

    const/4 v2, 0x5

    const/16 v3, 0x40

    const/4 v4, 0x1

    const/16 v5, 0x40

    const/4 v6, 0x0

    :goto_0
    if-ge v4, p3, :cond_0

    aget v7, p2, v5

    add-int/lit16 v7, v7, -0x4000

    invoke-static {p1, v0, v7}, Lorg/jcodec/codecs/prores/ProresEncoder;->qScale([III)I

    move-result v7

    sub-int v1, v7, v1

    invoke-static {v1}, Lorg/jcodec/codecs/prores/ProresEncoder;->getLevel(I)I

    move-result v8

    invoke-static {v1, v6}, Lorg/jcodec/codecs/prores/ProresEncoder;->diffSign(II)I

    move-result v6

    invoke-static {v8, v6}, Lorg/jcodec/codecs/prores/ProresEncoder;->toGolumbSign(II)I

    move-result v6

    sget-object v8, Lorg/jcodec/codecs/prores/ProresConsts;->dcCodebooks:[Lorg/jcodec/codecs/prores/Codebook;

    const/4 v9, 0x6

    invoke-static {v2, v9}, Ljava/lang/Math;->min(II)I

    move-result v2

    aget-object v2, v8, v2

    invoke-static {p0, v2, v6}, Lorg/jcodec/codecs/prores/ProresEncoder;->writeCodeword(Lorg/jcodec/common/io/BitWriter;Lorg/jcodec/codecs/prores/Codebook;I)V

    shr-int/lit8 v1, v1, 0x1f

    add-int/lit8 v4, v4, 0x1

    add-int/2addr v5, v3

    move v2, v6

    move v6, v1

    move v1, v7

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static writeFrameHeader(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;)V
    .locals 2

    const/16 v0, 0x9c

    iget v1, p1, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->payloadSize:I

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v0, 0x4

    new-array v1, v0, [B

    fill-array-data v1, :array_0

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/16 v1, 0x94

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    new-array v0, v0, [B

    fill-array-data v0, :array_1

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iget v0, p1, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->width:I

    int-to-short v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v0, p1, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->height:I

    int-to-short v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v0, p1, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->frameType:I

    if-nez v0, :cond_0

    const/16 v0, 0x83

    goto :goto_0

    :cond_0
    const/16 v0, 0x87

    :goto_0
    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v0, 0x6

    new-array v0, v0, [B

    fill-array-data v0, :array_2

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    iget-object v0, p1, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatLuma:[I

    invoke-static {p0, v0}, Lorg/jcodec/codecs/prores/ProresEncoder;->writeQMat(Ljava/nio/ByteBuffer;[I)V

    iget-object p1, p1, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatChroma:[I

    invoke-static {p0, p1}, Lorg/jcodec/codecs/prores/ProresEncoder;->writeQMat(Ljava/nio/ByteBuffer;[I)V

    return-void

    nop

    :array_0
    .array-data 1
        0x69t
        0x63t
        0x70t
        0x66t
    .end array-data

    :array_1
    .array-data 1
        0x61t
        0x70t
        0x6ct
        0x30t
    .end array-data

    :array_2
    .array-data 1
        0x0t
        0x2t
        0x2t
        0x6t
        0x20t
        0x0t
    .end array-data
.end method

.method public static writePictureHeader(IILjava/nio/ByteBuffer;)V
    .locals 1

    const/16 v0, 0x40

    int-to-byte v0, v0

    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    int-to-short p1, p1

    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    shl-int/lit8 p0, p0, 0x4

    int-to-byte p0, p0

    invoke-virtual {p2, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-void
.end method

.method static final writeQMat(Ljava/nio/ByteBuffer;[I)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x40

    if-ge v0, v1, :cond_0

    aget v1, p1, v0

    int-to-byte v1, v1

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public encodeFrame(Lorg/jcodec/common/model/Picture;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoEncoder$EncodedFrame;
    .locals 22

    move-object/from16 v8, p0

    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v10

    iget-boolean v0, v8, Lorg/jcodec/codecs/prores/ProresEncoder;->interlaced:Z

    if-eqz v0, :cond_0

    sget-object v0, Lorg/jcodec/codecs/prores/ProresConsts;->interlaced_scan:[I

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/prores/ProresConsts;->progressive_scan:[I

    :goto_0
    move-object/from16 v21, v0

    new-instance v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;

    const/4 v12, 0x0

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getCroppedWidth()I

    move-result v13

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getCroppedHeight()I

    move-result v14

    iget-boolean v15, v8, Lorg/jcodec/codecs/prores/ProresEncoder;->interlaced:Z

    const/16 v16, 0x1

    iget-object v1, v8, Lorg/jcodec/codecs/prores/ProresEncoder;->profile:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    iget-object v1, v1, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->qmatLuma:[I

    iget-object v2, v8, Lorg/jcodec/codecs/prores/ProresEncoder;->profile:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    iget-object v2, v2, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->qmatChroma:[I

    const/16 v20, 0x2

    move-object v11, v0

    move-object/from16 v17, v21

    move-object/from16 v18, v1

    move-object/from16 v19, v2

    invoke-direct/range {v11 .. v20}, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;-><init>(IIIIZ[I[I[II)V

    invoke-static {v9, v0}, Lorg/jcodec/codecs/prores/ProresEncoder;->writeFrameHeader(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;)V

    iget-object v2, v8, Lorg/jcodec/codecs/prores/ProresEncoder;->scaledLuma:[[I

    iget-object v3, v8, Lorg/jcodec/codecs/prores/ProresEncoder;->scaledChroma:[[I

    iget-boolean v6, v8, Lorg/jcodec/codecs/prores/ProresEncoder;->interlaced:Z

    const/4 v7, 0x0

    move-object/from16 v0, p0

    move-object v1, v9

    move-object/from16 v4, v21

    move-object/from16 v5, p1

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/prores/ProresEncoder;->encodePicture(Ljava/nio/ByteBuffer;[[I[[I[ILorg/jcodec/common/model/Picture;II)V

    iget-boolean v6, v8, Lorg/jcodec/codecs/prores/ProresEncoder;->interlaced:Z

    if-eqz v6, :cond_1

    iget-object v2, v8, Lorg/jcodec/codecs/prores/ProresEncoder;->scaledLuma:[[I

    iget-object v3, v8, Lorg/jcodec/codecs/prores/ProresEncoder;->scaledChroma:[[I

    const/4 v7, 0x1

    move-object/from16 v0, p0

    move-object v1, v9

    move-object/from16 v4, v21

    move-object/from16 v5, p1

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/prores/ProresEncoder;->encodePicture(Ljava/nio/ByteBuffer;[[I[[I[ILorg/jcodec/common/model/Picture;II)V

    :cond_1
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-virtual {v10, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    new-instance v0, Lorg/jcodec/common/VideoEncoder$EncodedFrame;

    const/4 v1, 0x1

    invoke-direct {v0, v9, v1}, Lorg/jcodec/common/VideoEncoder$EncodedFrame;-><init>(Ljava/nio/ByteBuffer;Z)V

    return-object v0
.end method

.method protected encodePicture(Ljava/nio/ByteBuffer;[[I[[I[ILorg/jcodec/common/model/Picture;II)V
    .locals 27

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, 0xf

    shr-int/lit8 v13, v0, 0x4

    add-int/lit8 v0, p6, 0x4

    const/16 v16, 0x1

    shl-int v1, v16, v0

    add-int/lit8 v1, v1, -0x1

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v2

    add-int/2addr v2, v1

    shr-int v12, v2, v0

    iget-object v0, v15, Lorg/jcodec/codecs/prores/ProresEncoder;->profile:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    iget v0, v0, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->firstQp:I

    invoke-direct {v15, v13, v12}, Lorg/jcodec/codecs/prores/ProresEncoder;->calcNSlices(II)I

    move-result v1

    const/4 v2, 0x3

    invoke-static {v2, v1, v14}, Lorg/jcodec/codecs/prores/ProresEncoder;->writePictureHeader(IILjava/nio/ByteBuffer;)V

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v11

    shl-int/lit8 v2, v1, 0x1

    invoke-static {v14, v2}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    new-array v10, v1, [I

    const/16 v17, 0x0

    const/4 v1, 0x0

    const/4 v9, 0x0

    :goto_0
    if-ge v9, v12, :cond_6

    const/16 v2, 0x8

    move/from16 v18, v0

    move/from16 v19, v1

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v13, :cond_5

    move v7, v2

    :goto_2
    sub-int v0, v13, v8

    if-ge v0, v7, :cond_0

    shr-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v20

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v0

    rem-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_1

    add-int/lit8 v0, v12, -0x1

    if-ne v9, v0, :cond_1

    const/4 v0, 0x1

    goto :goto_3

    :cond_1
    const/4 v0, 0x0

    :goto_3
    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v1

    rem-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_2

    add-int v1, v8, v7

    if-ne v1, v13, :cond_2

    const/4 v1, 0x1

    goto :goto_4

    :cond_2
    const/4 v1, 0x0

    :goto_4
    if-nez v0, :cond_4

    if-eqz v1, :cond_3

    goto :goto_5

    :cond_3
    const/16 v21, 0x0

    goto :goto_6

    :cond_4
    :goto_5
    const/16 v21, 0x1

    :goto_6
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move v5, v7

    move v6, v8

    move/from16 v22, v7

    move v7, v9

    move/from16 v23, v8

    move-object/from16 v8, p5

    move/from16 v24, v9

    move/from16 v9, v18

    move-object/from16 v25, v10

    move v10, v13

    move-object v15, v11

    move v11, v12

    move/from16 v26, v12

    move/from16 v12, v21

    move/from16 v21, v13

    move/from16 v13, p6

    move/from16 v14, p7

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/prores/ProresEncoder;->encodeSlice(Ljava/nio/ByteBuffer;[[I[[I[IIIILorg/jcodec/common/model/Picture;IIIZII)I

    move-result v18

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    sub-int v0, v0, v20

    int-to-short v0, v0

    invoke-virtual {v15, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v19, 0x1

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    sub-int v0, v0, v20

    int-to-short v0, v0

    aput v0, v25, v19

    add-int v8, v23, v22

    move-object/from16 v14, p1

    move/from16 v19, v1

    move-object v11, v15

    move/from16 v13, v21

    move/from16 v2, v22

    move/from16 v9, v24

    move-object/from16 v10, v25

    move/from16 v12, v26

    move-object/from16 v15, p0

    goto/16 :goto_1

    :cond_5
    move/from16 v24, v9

    move-object/from16 v25, v10

    move-object v15, v11

    move/from16 v26, v12

    move/from16 v21, v13

    add-int/lit8 v9, v24, 0x1

    move-object/from16 v14, p1

    move/from16 v0, v18

    move/from16 v1, v19

    move-object/from16 v15, p0

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method protected encodeSlice(Ljava/nio/ByteBuffer;[[I[[I[IIIILorg/jcodec/common/model/Picture;IIIZII)I
    .locals 18

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p9

    move-object/from16 v0, p0

    move-object/from16 v1, p8

    move/from16 v2, p6

    move/from16 v3, p7

    move/from16 v4, p5

    move/from16 v5, p12

    move/from16 v6, p13

    move/from16 v7, p14

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/codecs/prores/ProresEncoder;->splitSlice(Lorg/jcodec/common/model/Picture;IIIZII)Lorg/jcodec/common/model/Picture;

    move-result-object v0

    const/4 v1, 0x3

    new-array v11, v1, [[I

    shl-int/lit8 v2, p5, 0x8

    new-array v2, v2, [I

    const/4 v12, 0x0

    aput-object v2, v11, v12

    shl-int/lit8 v2, p5, 0x7

    new-array v3, v2, [I

    const/4 v13, 0x1

    aput-object v3, v11, v13

    new-array v2, v2, [I

    const/4 v3, 0x2

    aput-object v2, v11, v3

    invoke-virtual {v0}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v2

    invoke-virtual {v0}, Lorg/jcodec/common/model/Picture;->getLowBits()[[B

    move-result-object v0

    shl-int/lit8 v4, p5, 0x2

    aget-object v5, v2, v12

    const/4 v6, 0x0

    if-nez v0, :cond_0

    move-object v7, v6

    goto :goto_0

    :cond_0
    aget-object v7, v0, v12

    :goto_0
    aget-object v14, v11, v12

    invoke-direct {v8, v4, v5, v7, v14}, Lorg/jcodec/codecs/prores/ProresEncoder;->dctOnePlane(I[B[B[I)V

    shl-int/lit8 v4, p5, 0x1

    aget-object v5, v2, v13

    if-nez v0, :cond_1

    move-object v7, v6

    goto :goto_1

    :cond_1
    aget-object v7, v0, v13

    :goto_1
    aget-object v14, v11, v13

    invoke-direct {v8, v4, v5, v7, v14}, Lorg/jcodec/codecs/prores/ProresEncoder;->dctOnePlane(I[B[B[I)V

    aget-object v2, v2, v3

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    aget-object v6, v0, v3

    :goto_2
    aget-object v0, v11, v3

    invoke-direct {v8, v4, v2, v6, v0}, Lorg/jcodec/codecs/prores/ProresEncoder;->dctOnePlane(I[B[B[I)V

    shr-int/lit8 v0, p5, 0x2

    iget-object v2, v8, Lorg/jcodec/codecs/prores/ProresEncoder;->profile:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    iget v2, v2, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->bitrate:I

    mul-int v0, v0, v2

    shr-int/lit8 v2, v0, 0x3

    sub-int v14, v0, v2

    add-int v15, v0, v2

    const/16 v0, 0x30

    invoke-virtual {v9, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v7

    const/4 v0, 0x5

    invoke-static {v9, v0}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    new-array v5, v1, [I

    add-int/lit8 v0, v10, -0x1

    aget-object v1, p2, v0

    aget-object v2, p3, v0

    move-object/from16 v0, p1

    move-object/from16 v3, p4

    move/from16 v4, p5

    move-object/from16 v16, v5

    move-object v5, v11

    move v12, v6

    move/from16 v6, p9

    move-object/from16 v17, v7

    move-object/from16 v7, v16

    invoke-static/range {v0 .. v7}, Lorg/jcodec/codecs/prores/ProresEncoder;->encodeSliceData(Ljava/nio/ByteBuffer;[I[I[II[[II[I)V

    invoke-static/range {v16 .. v16}, Lorg/jcodec/codecs/prores/ProresEncoder;->bits([I)I

    move-result v0

    if-le v0, v15, :cond_4

    iget-object v0, v8, Lorg/jcodec/codecs/prores/ProresEncoder;->profile:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    iget v0, v0, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->lastQp:I

    if-ge v10, v0, :cond_4

    :cond_3
    add-int/2addr v10, v13

    invoke-virtual {v9, v12}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    add-int/lit8 v0, v10, -0x1

    aget-object v1, p2, v0

    aget-object v0, p3, v0

    move-object/from16 p6, p1

    move-object/from16 p7, v1

    move-object/from16 p8, v0

    move-object/from16 p9, p4

    move/from16 p10, p5

    move-object/from16 p11, v11

    move/from16 p12, v10

    move-object/from16 p13, v16

    invoke-static/range {p6 .. p13}, Lorg/jcodec/codecs/prores/ProresEncoder;->encodeSliceData(Ljava/nio/ByteBuffer;[I[I[II[[II[I)V

    invoke-static/range {v16 .. v16}, Lorg/jcodec/codecs/prores/ProresEncoder;->bits([I)I

    move-result v0

    if-le v0, v15, :cond_6

    iget-object v0, v8, Lorg/jcodec/codecs/prores/ProresEncoder;->profile:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    iget v0, v0, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->lastQp:I

    if-lt v10, v0, :cond_3

    goto :goto_3

    :cond_4
    invoke-static/range {v16 .. v16}, Lorg/jcodec/codecs/prores/ProresEncoder;->bits([I)I

    move-result v0

    if-ge v0, v14, :cond_6

    iget-object v0, v8, Lorg/jcodec/codecs/prores/ProresEncoder;->profile:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    iget v0, v0, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->firstQp:I

    if-le v10, v0, :cond_6

    :cond_5
    add-int/lit8 v10, v10, -0x1

    invoke-virtual {v9, v12}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    add-int/lit8 v0, v10, -0x1

    aget-object v1, p2, v0

    aget-object v0, p3, v0

    move-object/from16 p6, p1

    move-object/from16 p7, v1

    move-object/from16 p8, v0

    move-object/from16 p9, p4

    move/from16 p10, p5

    move-object/from16 p11, v11

    move/from16 p12, v10

    move-object/from16 p13, v16

    invoke-static/range {p6 .. p13}, Lorg/jcodec/codecs/prores/ProresEncoder;->encodeSliceData(Ljava/nio/ByteBuffer;[I[I[II[[II[I)V

    invoke-static/range {v16 .. v16}, Lorg/jcodec/codecs/prores/ProresEncoder;->bits([I)I

    move-result v0

    if-ge v0, v14, :cond_6

    iget-object v0, v8, Lorg/jcodec/codecs/prores/ProresEncoder;->profile:Lorg/jcodec/codecs/prores/ProresEncoder$Profile;

    iget v0, v0, Lorg/jcodec/codecs/prores/ProresEncoder$Profile;->firstQp:I

    if-gt v10, v0, :cond_5

    :cond_6
    :goto_3
    int-to-byte v0, v10

    move-object/from16 v1, v17

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    aget v0, v16, v0

    int-to-short v0, v0

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    aget v0, v16, v13

    int-to-short v0, v0

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    return v10
.end method

.method public estimateBufferSize(Lorg/jcodec/common/model/Picture;)I
    .locals 1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result p1

    mul-int v0, v0, p1

    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public getSupportedColorSpaces()[Lorg/jcodec/common/model/ColorSpace;
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Lorg/jcodec/common/model/ColorSpace;

    const/4 v1, 0x0

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->YUV422:Lorg/jcodec/common/model/ColorSpace;

    aput-object v2, v0, v1

    return-object v0
.end method
