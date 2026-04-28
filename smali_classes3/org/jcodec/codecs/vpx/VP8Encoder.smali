.class public Lorg/jcodec/codecs/vpx/VP8Encoder;
.super Lorg/jcodec/common/VideoEncoder;
.source "VP8Encoder.java"


# instance fields
.field private bitstream:Lorg/jcodec/codecs/vpx/VPXBitstream;

.field private dataBuffer:Ljava/nio/ByteBuffer;

.field private headerBuffer:Ljava/nio/ByteBuffer;

.field private leftRow:[[B

.field private quantizer:Lorg/jcodec/codecs/vpx/VPXQuantizer;

.field private rc:Lorg/jcodec/codecs/vpx/RateControl;

.field private tmp:[I

.field private topLine:[[B


# direct methods
.method public constructor <init>(Lorg/jcodec/codecs/vpx/RateControl;)V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/common/VideoEncoder;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->rc:Lorg/jcodec/codecs/vpx/RateControl;

    const/16 p1, 0x10

    new-array p1, p1, [I

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->tmp:[I

    return-void
.end method

.method private calcSegmentProbs([I)[I
    .locals 7

    const/4 v0, 0x3

    new-array v1, v0, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    array-length v4, p1

    const/4 v5, 0x1

    if-ge v3, v4, :cond_3

    aget v4, p1, v3

    if-eqz v4, :cond_2

    if-eq v4, v5, :cond_1

    const/4 v6, 0x2

    if-eq v4, v6, :cond_0

    goto :goto_1

    :cond_0
    aget v4, v1, v6

    add-int/2addr v4, v5

    aput v4, v1, v6

    goto :goto_1

    :cond_1
    aget v4, v1, v2

    add-int/2addr v4, v5

    aput v4, v1, v2

    goto :goto_1

    :cond_2
    aget v4, v1, v2

    add-int/2addr v4, v5

    aput v4, v1, v2

    aget v4, v1, v5

    add-int/2addr v4, v5

    aput v4, v1, v5

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    if-ge v2, v0, :cond_4

    aget v3, v1, v2

    shl-int/lit8 v3, v3, 0x8

    array-length v4, p1

    div-int/2addr v3, v4

    const/16 v4, 0xff

    invoke-static {v3, v5, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_4
    return-object v1
.end method

.method private chroma(Lorg/jcodec/common/model/Picture;IILorg/jcodec/codecs/vpx/VPXBooleanEncoder;ILorg/jcodec/common/model/Picture;)V
    .locals 16

    move-object/from16 v8, p0

    move/from16 v9, p5

    shl-int/lit8 v10, p2, 0x3

    shl-int/lit8 v11, p3, 0x3

    const/4 v12, 0x1

    invoke-direct {v8, v12, v10, v11}, Lorg/jcodec/codecs/vpx/VP8Encoder;->chromaPredBlk(III)B

    move-result v13

    const/4 v14, 0x2

    invoke-direct {v8, v14, v10, v11}, Lorg/jcodec/codecs/vpx/VP8Encoder;->chromaPredBlk(III)B

    move-result v15

    const/4 v2, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p5

    move v4, v10

    move v5, v11

    move-object/from16 v6, p6

    move v7, v13

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/codecs/vpx/VP8Encoder;->transformChroma(Lorg/jcodec/common/model/Picture;IIIILorg/jcodec/common/model/Picture;I)[[I

    move-result-object v7

    const/4 v2, 0x2

    move-object/from16 p1, v7

    move v7, v15

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/codecs/vpx/VP8Encoder;->transformChroma(Lorg/jcodec/common/model/Picture;IIIILorg/jcodec/common/model/Picture;I)[[I

    move-result-object v7

    const/4 v1, 0x1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p1

    move/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/VP8Encoder;->writeChroma(IIILorg/jcodec/codecs/vpx/VPXBooleanEncoder;[[II)V

    const/4 v1, 0x2

    move-object v5, v7

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/VP8Encoder;->writeChroma(IIILorg/jcodec/codecs/vpx/VPXBooleanEncoder;[[II)V

    move-object/from16 v5, p1

    invoke-direct {v8, v5, v9}, Lorg/jcodec/codecs/vpx/VP8Encoder;->restorePlaneChroma([[II)V

    invoke-virtual/range {p6 .. p6}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v0

    aget-object v1, v0, v12

    const/4 v2, 0x1

    move-object/from16 v0, p0

    move v3, v10

    move v4, v11

    move v6, v13

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/VP8Encoder;->putChroma([BIII[[II)V

    invoke-direct {v8, v7, v9}, Lorg/jcodec/codecs/vpx/VP8Encoder;->restorePlaneChroma([[II)V

    invoke-virtual/range {p6 .. p6}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v0

    aget-object v1, v0, v14

    const/4 v2, 0x2

    move-object/from16 v0, p0

    move-object v5, v7

    move v6, v15

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/VP8Encoder;->putChroma([BIII[[II)V

    return-void
.end method

.method private chromaPredBlk(III)B
    .locals 2

    and-int/lit8 v0, p3, 0x7

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    iget-object p3, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->leftRow:[[B

    aget-object p3, p3, p1

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->topLine:[[B

    aget-object p1, v1, p1

    invoke-direct {p0, p3, p1, v0, p2}, Lorg/jcodec/codecs/vpx/VP8Encoder;->chromaPredTwo([B[BII)B

    move-result p1

    return p1

    :cond_0
    if-eqz p2, :cond_1

    iget-object p2, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->leftRow:[[B

    aget-object p1, p2, p1

    invoke-direct {p0, p1, v0}, Lorg/jcodec/codecs/vpx/VP8Encoder;->chromaPredOne([BI)B

    move-result p1

    return p1

    :cond_1
    if-eqz p3, :cond_2

    iget-object p3, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->topLine:[[B

    aget-object p1, p3, p1

    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/vpx/VP8Encoder;->chromaPredOne([BI)B

    move-result p1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method private final chromaPredOne([BI)B
    .locals 2

    aget-byte v0, p1, p2

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    add-int/2addr v0, v1

    add-int/lit8 v1, p2, 0x2

    aget-byte v1, p1, v1

    add-int/2addr v0, v1

    add-int/lit8 v1, p2, 0x3

    aget-byte v1, p1, v1

    add-int/2addr v0, v1

    add-int/lit8 v1, p2, 0x4

    aget-byte v1, p1, v1

    add-int/2addr v0, v1

    add-int/lit8 v1, p2, 0x5

    aget-byte v1, p1, v1

    add-int/2addr v0, v1

    add-int/lit8 v1, p2, 0x6

    aget-byte v1, p1, v1

    add-int/2addr v0, v1

    add-int/lit8 p2, p2, 0x7

    aget-byte p1, p1, p2

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, 0x4

    shr-int/lit8 p1, v0, 0x3

    int-to-byte p1, p1

    return p1
.end method

.method private final chromaPredTwo([B[BII)B
    .locals 2

    aget-byte v0, p1, p3

    add-int/lit8 v1, p3, 0x1

    aget-byte v1, p1, v1

    add-int/2addr v0, v1

    add-int/lit8 v1, p3, 0x2

    aget-byte v1, p1, v1

    add-int/2addr v0, v1

    add-int/lit8 v1, p3, 0x3

    aget-byte v1, p1, v1

    add-int/2addr v0, v1

    add-int/lit8 v1, p3, 0x4

    aget-byte v1, p1, v1

    add-int/2addr v0, v1

    add-int/lit8 v1, p3, 0x5

    aget-byte v1, p1, v1

    add-int/2addr v0, v1

    add-int/lit8 v1, p3, 0x6

    aget-byte v1, p1, v1

    add-int/2addr v0, v1

    add-int/lit8 p3, p3, 0x7

    aget-byte p1, p1, p3

    add-int/2addr v0, p1

    aget-byte p1, p2, p4

    add-int/2addr v0, p1

    add-int/lit8 p1, p4, 0x1

    aget-byte p1, p2, p1

    add-int/2addr v0, p1

    add-int/lit8 p1, p4, 0x2

    aget-byte p1, p2, p1

    add-int/2addr v0, p1

    add-int/lit8 p1, p4, 0x3

    aget-byte p1, p2, p1

    add-int/2addr v0, p1

    add-int/lit8 p1, p4, 0x4

    aget-byte p1, p2, p1

    add-int/2addr v0, p1

    add-int/lit8 p1, p4, 0x5

    aget-byte p1, p2, p1

    add-int/2addr v0, p1

    add-int/lit8 p1, p4, 0x6

    aget-byte p1, p2, p1

    add-int/2addr v0, p1

    add-int/lit8 p4, p4, 0x7

    aget-byte p1, p2, p4

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, 0x8

    shr-int/lit8 p1, v0, 0x4

    int-to-byte p1, p1

    return p1
.end method

.method private collectPredictors(Lorg/jcodec/common/model/Picture;I)V
    .locals 8

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    iget-object v2, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->topLine:[[B

    aget-object v2, v2, v0

    shl-int/lit8 v3, p2, 0x4

    const/16 v4, 0xf0

    const/16 v5, 0x10

    invoke-static {v1, v4, v2, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v2

    iget-object v3, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->topLine:[[B

    aget-object v3, v3, v1

    shl-int/lit8 p2, p2, 0x3

    const/16 v4, 0x38

    const/16 v6, 0x8

    invoke-static {v2, v4, v3, p2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    iget-object v7, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->topLine:[[B

    aget-object v7, v7, v2

    invoke-static {v3, v4, v7, p2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object p2

    iget-object v3, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->leftRow:[[B

    aget-object v0, v3, v0

    const/16 v3, 0xf

    invoke-direct {p0, p2, v3, v5, v0}, Lorg/jcodec/codecs/vpx/VP8Encoder;->copyCol([BII[B)V

    invoke-virtual {p1, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object p2

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->leftRow:[[B

    aget-object v0, v0, v1

    const/4 v1, 0x7

    invoke-direct {p0, p2, v1, v6, v0}, Lorg/jcodec/codecs/vpx/VP8Encoder;->copyCol([BII[B)V

    invoke-virtual {p1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object p1

    iget-object p2, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->leftRow:[[B

    aget-object p2, p2, v2

    invoke-direct {p0, p1, v1, v6, p2}, Lorg/jcodec/codecs/vpx/VP8Encoder;->copyCol([BII[B)V

    return-void
.end method

.method private copyCol([BII[B)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    array-length v1, p4

    if-ge v0, v1, :cond_0

    aget-byte v1, p1, p2

    aput-byte v1, p4, v0

    add-int/2addr p2, p3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static createVP8Encoder(I)Lorg/jcodec/codecs/vpx/VP8Encoder;
    .locals 2

    new-instance v0, Lorg/jcodec/codecs/vpx/VP8Encoder;

    new-instance v1, Lorg/jcodec/codecs/vpx/NopRateControl;

    invoke-direct {v1, p0}, Lorg/jcodec/codecs/vpx/NopRateControl;-><init>(I)V

    invoke-direct {v0, v1}, Lorg/jcodec/codecs/vpx/VP8Encoder;-><init>(Lorg/jcodec/codecs/vpx/RateControl;)V

    return-object v0
.end method

.method private extractDC([[I)[I
    .locals 4

    array-length v0, p1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_0

    aget-object v3, p1, v2

    aget v3, v3, v1

    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private initValue([[BB)V
    .locals 1

    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-static {v0, p2}, Ljava/util/Arrays;->fill([BB)V

    const/4 v0, 0x1

    aget-object v0, p1, v0

    invoke-static {v0, p2}, Ljava/util/Arrays;->fill([BB)V

    const/4 v0, 0x2

    aget-object p1, p1, v0

    invoke-static {p1, p2}, Ljava/util/Arrays;->fill([BB)V

    return-void
.end method

.method private luma(Lorg/jcodec/common/model/Picture;IILorg/jcodec/codecs/vpx/VPXBooleanEncoder;ILorg/jcodec/common/model/Picture;)V
    .locals 11

    move-object v6, p0

    shl-int/lit8 v7, p2, 0x4

    shl-int/lit8 v8, p3, 0x4

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move/from16 v3, p5

    move v4, v7

    move v5, v8

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/VP8Encoder;->transform(Lorg/jcodec/common/model/Picture;IIII)[[I

    move-result-object v9

    invoke-direct {p0, v9}, Lorg/jcodec/codecs/vpx/VP8Encoder;->extractDC([[I)[I

    move-result-object v10

    move v1, p2

    move v2, p3

    move-object v3, p4

    move/from16 v4, p5

    move-object v5, v10

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/VP8Encoder;->writeLumaDC(IILorg/jcodec/codecs/vpx/VPXBooleanEncoder;I[I)V

    move-object v4, v9

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/VP8Encoder;->writeLumaAC(IILorg/jcodec/codecs/vpx/VPXBooleanEncoder;[[II)V

    move/from16 v0, p5

    invoke-direct {p0, v10, v9, v0}, Lorg/jcodec/codecs/vpx/VP8Encoder;->restorePlaneLuma([I[[II)V

    const/4 v0, 0x0

    move-object/from16 v1, p6

    invoke-virtual {v1, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v0

    invoke-direct {p0, v7, v8}, Lorg/jcodec/codecs/vpx/VP8Encoder;->lumaDCPred(II)B

    move-result v1

    const/4 v2, 0x4

    invoke-direct {p0, v0, v1, v9, v2}, Lorg/jcodec/codecs/vpx/VP8Encoder;->putLuma([BI[[II)V

    return-void
.end method

.method private lumaDCPred(II)B
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    return v0

    :cond_0
    if-nez p2, :cond_1

    iget-object p1, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->leftRow:[[B

    aget-object p1, p1, v0

    invoke-static {p1}, Lorg/jcodec/common/ArrayUtil;->sumByte([B)I

    move-result p1

    :goto_0
    add-int/lit8 p1, p1, 0x8

    shr-int/lit8 p1, p1, 0x4

    :goto_1
    int-to-byte p1, p1

    return p1

    :cond_1
    const/16 p2, 0x10

    if-nez p1, :cond_2

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->topLine:[[B

    aget-object v0, v1, v0

    invoke-static {v0, p1, p2}, Lorg/jcodec/common/ArrayUtil;->sumByte3([BII)I

    move-result p1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->leftRow:[[B

    aget-object v1, v1, v0

    invoke-static {v1}, Lorg/jcodec/common/ArrayUtil;->sumByte([B)I

    move-result v1

    iget-object v2, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->topLine:[[B

    aget-object v0, v2, v0

    invoke-static {v0, p1, p2}, Lorg/jcodec/common/ArrayUtil;->sumByte3([BII)I

    move-result p1

    add-int/2addr v1, p1

    add-int/2addr v1, p2

    shr-int/lit8 p1, v1, 0x5

    goto :goto_1
.end method

.method private prepareBuffers(II)V
    .locals 1

    mul-int v0, p2, p2

    shl-int/lit8 v0, v0, 0xa

    mul-int p1, p1, p2

    add-int/lit16 p1, p1, 0x100

    iget-object p2, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->headerBuffer:Ljava/nio/ByteBuffer;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result p2

    if-ge p2, p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->headerBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_1

    :cond_1
    :goto_0
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->headerBuffer:Ljava/nio/ByteBuffer;

    :goto_1
    iget-object p1, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->dataBuffer:Ljava/nio/ByteBuffer;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result p1

    if-ge p1, v0, :cond_2

    goto :goto_2

    :cond_2
    iget-object p1, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->dataBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_3

    :cond_3
    :goto_2
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->dataBuffer:Ljava/nio/ByteBuffer;

    :goto_3
    return-void
.end method

.method private putBlk([BI[IIII)V
    .locals 6

    const/4 v0, 0x1

    shl-int/2addr v0, p4

    shl-int p4, p6, p4

    add-int/2addr p4, p5

    const/4 p5, 0x0

    const/4 p6, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge p5, v1, :cond_0

    aget v2, p3, p6

    add-int/2addr v2, p2

    const/16 v3, -0x80

    const/16 v4, 0x7f

    invoke-static {v2, v3, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, p1, p4

    add-int/lit8 v2, p4, 0x1

    add-int/lit8 v5, p6, 0x1

    aget v5, p3, v5

    add-int/2addr v5, p2

    invoke-static {v5, v3, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, p1, v2

    add-int/lit8 v2, p4, 0x2

    add-int/lit8 v5, p6, 0x2

    aget v5, p3, v5

    add-int/2addr v5, p2

    invoke-static {v5, v3, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, p1, v2

    add-int/lit8 v2, p4, 0x3

    add-int/lit8 v5, p6, 0x3

    aget v5, p3, v5

    add-int/2addr v5, p2

    invoke-static {v5, v3, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, p1, v2

    add-int/2addr p6, v1

    add-int/2addr p4, v0

    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private putChroma([BIII[[II)V
    .locals 7

    const/4 p2, 0x0

    :goto_0
    const/4 p3, 0x4

    if-ge p2, p3, :cond_0

    aget-object v3, p5, p2

    const/4 v4, 0x3

    and-int/lit8 p3, p2, 0x1

    shl-int/lit8 v5, p3, 0x2

    shr-int/lit8 p3, p2, 0x1

    shl-int/lit8 v6, p3, 0x2

    move-object v0, p0

    move-object v1, p1

    move v2, p6

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/VP8Encoder;->putBlk([BI[IIII)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private putLuma([BI[[II)V
    .locals 9

    const/4 v0, 0x0

    :goto_0
    array-length v1, p3

    if-ge v0, v1, :cond_0

    and-int/lit8 v1, v0, 0x3

    shl-int/lit8 v7, v1, 0x2

    and-int/lit8 v8, v0, -0x4

    aget-object v5, p3, v0

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v6, p4

    invoke-direct/range {v2 .. v8}, Lorg/jcodec/codecs/vpx/VP8Encoder;->putBlk([BI[IIII)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private restorePlaneChroma([[II)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->quantizer:Lorg/jcodec/codecs/vpx/VPXQuantizer;

    aget-object v2, p1, v0

    invoke-virtual {v1, v2, p2}, Lorg/jcodec/codecs/vpx/VPXQuantizer;->dequantizeUV([II)V

    aget-object v1, p1, v0

    invoke-static {v1}, Lorg/jcodec/codecs/vpx/VPXDCT;->idct4x4([I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private restorePlaneLuma([I[[II)V
    .locals 4

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->quantizer:Lorg/jcodec/codecs/vpx/VPXQuantizer;

    invoke-virtual {v0, p1, p3}, Lorg/jcodec/codecs/vpx/VPXQuantizer;->dequantizeY2([II)V

    invoke-static {p1}, Lorg/jcodec/codecs/vpx/VPXDCT;->iwalsh4x4([I)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x10

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->quantizer:Lorg/jcodec/codecs/vpx/VPXQuantizer;

    aget-object v3, p2, v1

    invoke-virtual {v2, v3, p3}, Lorg/jcodec/codecs/vpx/VPXQuantizer;->dequantizeY([II)V

    aget-object v2, p2, v1

    aget v3, p1, v1

    aput v3, v2, v0

    invoke-static {v2}, Lorg/jcodec/codecs/vpx/VPXDCT;->idct4x4([I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private final takeSubtract([BIIII[II)V
    .locals 1

    add-int/lit8 v0, p4, 0x4

    if-ge v0, p2, :cond_0

    add-int/lit8 v0, p5, 0x4

    if-ge v0, p3, :cond_0

    invoke-direct/range {p0 .. p7}, Lorg/jcodec/codecs/vpx/VP8Encoder;->takeSubtractSafe([BIIII[II)V

    goto :goto_0

    :cond_0
    invoke-direct/range {p0 .. p7}, Lorg/jcodec/codecs/vpx/VP8Encoder;->takeSubtractUnsafe([BIIII[II)V

    :goto_0
    return-void
.end method

.method private final takeSubtractSafe([BIIII[II)V
    .locals 3

    mul-int p5, p5, p2

    add-int/2addr p5, p4

    const/4 p3, 0x0

    const/4 p4, 0x0

    :goto_0
    const/4 v0, 0x4

    if-ge p3, v0, :cond_0

    aget-byte v1, p1, p5

    sub-int/2addr v1, p7

    aput v1, p6, p4

    add-int/lit8 v1, p4, 0x1

    add-int/lit8 v2, p5, 0x1

    aget-byte v2, p1, v2

    sub-int/2addr v2, p7

    aput v2, p6, v1

    add-int/lit8 v1, p4, 0x2

    add-int/lit8 v2, p5, 0x2

    aget-byte v2, p1, v2

    sub-int/2addr v2, p7

    aput v2, p6, v1

    add-int/lit8 v1, p4, 0x3

    add-int/lit8 v2, p5, 0x3

    aget-byte v2, p1, v2

    sub-int/2addr v2, p7

    aput v2, p6, v1

    add-int/lit8 p3, p3, 0x1

    add-int/2addr p5, p2

    add-int/2addr p4, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method private final takeSubtractUnsafe([BIIII[II)V
    .locals 7

    const/4 v0, 0x0

    move v1, p5

    :goto_0
    add-int/lit8 v2, p5, 0x4

    invoke-static {v2, p3}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-ge v1, v3, :cond_2

    mul-int v2, v1, p2

    invoke-static {p4, p2}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int/2addr v2, v3

    move v3, p4

    :goto_1
    add-int/lit8 v4, p4, 0x4

    invoke-static {v4, p2}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-ge v3, v5, :cond_0

    add-int/lit8 v4, v0, 0x1

    add-int/lit8 v5, v2, 0x1

    aget-byte v2, p1, v2

    sub-int/2addr v2, p7

    aput v2, p6, v0

    add-int/lit8 v3, v3, 0x1

    move v0, v4

    move v2, v5

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, -0x1

    :goto_2
    if-ge v3, v4, :cond_1

    add-int/lit8 v5, v0, 0x1

    aget-byte v6, p1, v2

    sub-int/2addr v6, p7

    aput v6, p6, v0

    add-int/lit8 v3, v3, 0x1

    move v0, v5

    goto :goto_2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_3
    if-ge v1, v2, :cond_5

    mul-int p5, p3, p2

    sub-int/2addr p5, p2

    invoke-static {p4, p2}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int/2addr p5, v3

    move v3, p4

    :goto_4
    add-int/lit8 v4, p4, 0x4

    invoke-static {v4, p2}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-ge v3, v5, :cond_3

    add-int/lit8 v4, v0, 0x1

    add-int/lit8 v5, p5, 0x1

    aget-byte p5, p1, p5

    sub-int/2addr p5, p7

    aput p5, p6, v0

    add-int/lit8 v3, v3, 0x1

    move v0, v4

    move p5, v5

    goto :goto_4

    :cond_3
    add-int/lit8 p5, p5, -0x1

    :goto_5
    if-ge v3, v4, :cond_4

    add-int/lit8 v5, v0, 0x1

    aget-byte v6, p1, p5

    sub-int/2addr v6, p7

    aput v6, p6, v0

    add-int/lit8 v3, v3, 0x1

    move v0, v5

    goto :goto_5

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_5
    return-void
.end method

.method private transform(Lorg/jcodec/common/model/Picture;IIII)[[I
    .locals 16

    move/from16 v0, p4

    move-object/from16 v9, p0

    move/from16 v10, p5

    invoke-direct {v9, v0, v10}, Lorg/jcodec/codecs/vpx/VP8Encoder;->lumaDCPred(II)B

    move-result v11

    const/4 v12, 0x2

    new-array v1, v12, [I

    fill-array-data v1, :array_0

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    move-object v13, v1

    check-cast v13, [[I

    const/4 v1, 0x0

    const/4 v14, 0x0

    :goto_0
    array-length v1, v13

    if-ge v14, v1, :cond_0

    aget-object v15, v13, v14

    and-int/lit8 v1, v14, 0x3

    shl-int/2addr v1, v12

    and-int/lit8 v2, v14, -0x4

    invoke-virtual/range {p1 .. p2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    invoke-virtual/range {p1 .. p2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    invoke-virtual/range {p1 .. p2}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    add-int v6, v0, v1

    add-int v7, v10, v2

    move-object/from16 v1, p0

    move-object v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move-object v7, v15

    move v8, v11

    invoke-direct/range {v1 .. v8}, Lorg/jcodec/codecs/vpx/VP8Encoder;->takeSubtract([BIIII[II)V

    invoke-static {v15}, Lorg/jcodec/codecs/vpx/VPXDCT;->fdct4x4([I)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    :cond_0
    return-object v13

    :array_0
    .array-data 4
        0x10
        0x10
    .end array-data
.end method

.method private transformChroma(Lorg/jcodec/common/model/Picture;IIIILorg/jcodec/common/model/Picture;I)[[I
    .locals 13

    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    const/4 v2, 0x0

    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    and-int/lit8 v3, v2, 0x1

    shl-int/2addr v3, v0

    shr-int/lit8 v4, v2, 0x1

    shl-int/2addr v4, v0

    invoke-virtual {p1, p2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v6

    invoke-virtual {p1, p2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v7

    invoke-virtual {p1, p2}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v8

    add-int v9, p4, v3

    add-int v10, p5, v4

    aget-object v11, v1, v2

    move-object v5, p0

    move/from16 v12, p7

    invoke-direct/range {v5 .. v12}, Lorg/jcodec/codecs/vpx/VP8Encoder;->takeSubtract([BIIII[II)V

    aget-object v3, v1, v2

    invoke-static {v3}, Lorg/jcodec/codecs/vpx/VPXDCT;->fdct4x4([I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1

    nop

    :array_0
    .array-data 4
        0x4
        0x10
    .end array-data
.end method

.method private writeChroma(IIILorg/jcodec/codecs/vpx/VPXBooleanEncoder;[[II)V
    .locals 9

    const/4 p3, 0x0

    :goto_0
    const/4 v0, 0x4

    if-ge p3, v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->quantizer:Lorg/jcodec/codecs/vpx/VPXQuantizer;

    aget-object v1, p5, p3

    invoke-virtual {v0, v1, p6}, Lorg/jcodec/codecs/vpx/VPXQuantizer;->quantizeUV([II)V

    iget-object v2, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->bitstream:Lorg/jcodec/codecs/vpx/VPXBitstream;

    aget-object v0, p5, p3

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->tmp:[I

    invoke-direct {p0, v0, v1}, Lorg/jcodec/codecs/vpx/VP8Encoder;->zigzag([I[I)[I

    move-result-object v4

    and-int/lit8 v7, p3, 0x1

    shr-int/lit8 v8, p3, 0x1

    move-object v3, p4

    move v5, p1

    move v6, p2

    invoke-virtual/range {v2 .. v8}, Lorg/jcodec/codecs/vpx/VPXBitstream;->encodeCoeffsDCTUV(Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;[IIIII)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeHeader(Ljava/nio/ByteBuffer;III)V
    .locals 1

    shl-int/lit8 p4, p4, 0x5

    or-int/lit8 p4, p4, 0x10

    or-int/lit8 p4, p4, 0x0

    or-int/lit8 p4, p4, 0x0

    and-int/lit16 v0, p4, 0xff

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    shr-int/lit8 v0, p4, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    shr-int/lit8 p4, p4, 0x10

    and-int/lit16 p4, p4, 0xff

    int-to-byte p4, p4

    invoke-virtual {p1, p4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 p4, -0x63

    invoke-virtual {p1, p4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 p4, 0x1

    invoke-virtual {p1, p4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 p4, 0x2a

    invoke-virtual {p1, p4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    int-to-short p2, p2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    int-to-short p2, p3

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private writeHeader2(Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;[I[I)V
    .locals 7

    const/16 v0, 0x80

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    const/4 v2, 0x1

    invoke-virtual {p1, v0, v2}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    invoke-virtual {p1, v0, v2}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    invoke-virtual {p1, v0, v2}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    invoke-virtual {p1, v0, v2}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    const/4 v3, 0x0

    :goto_0
    array-length v4, p2

    const/4 v5, 0x7

    if-ge v3, v4, :cond_0

    invoke-virtual {p1, v0, v2}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    aget v4, p2, v3

    invoke-virtual {p0, p1, v4, v5}, Lorg/jcodec/codecs/vpx/VP8Encoder;->writeInt(Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;II)V

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    array-length v3, p2

    :goto_1
    const/4 v4, 0x4

    if-ge v3, v4, :cond_1

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p1, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    const/4 v3, 0x0

    :goto_2
    const/4 v4, 0x3

    if-ge v3, v4, :cond_2

    invoke-virtual {p1, v0, v2}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    aget v4, p3, v3

    const/16 v6, 0x8

    invoke-virtual {p0, p1, v4, v6}, Lorg/jcodec/codecs/vpx/VP8Encoder;->writeInt(Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    invoke-virtual {p1, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    const/4 p3, 0x6

    invoke-virtual {p0, p1, v2, p3}, Lorg/jcodec/codecs/vpx/VP8Encoder;->writeInt(Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;II)V

    invoke-virtual {p0, p1, v1, v4}, Lorg/jcodec/codecs/vpx/VP8Encoder;->writeInt(Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;II)V

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    const/4 p3, 0x2

    invoke-virtual {p0, p1, v1, p3}, Lorg/jcodec/codecs/vpx/VP8Encoder;->writeInt(Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;II)V

    aget p2, p2, v1

    invoke-virtual {p0, p1, p2, v5}, Lorg/jcodec/codecs/vpx/VP8Encoder;->writeInt(Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;II)V

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    sget-object p2, Lorg/jcodec/codecs/vpx/VPXConst;->tokenProbUpdateFlagProbs:[[[[I

    const/4 p3, 0x0

    :goto_3
    array-length v2, p2

    if-ge p3, v2, :cond_6

    const/4 v2, 0x0

    :goto_4
    aget-object v3, p2, p3

    array-length v3, v3

    if-ge v2, v3, :cond_5

    const/4 v3, 0x0

    :goto_5
    aget-object v4, p2, p3

    aget-object v4, v4, v2

    array-length v4, v4

    if-ge v3, v4, :cond_4

    const/4 v4, 0x0

    :goto_6
    aget-object v5, p2, p3

    aget-object v5, v5, v2

    aget-object v5, v5, v3

    array-length v6, v5

    if-ge v4, v6, :cond_3

    aget v5, v5, v4

    invoke-virtual {p1, v5, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_5
    add-int/lit8 p3, p3, 0x1

    goto :goto_3

    :cond_6
    invoke-virtual {p1, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    return-void
.end method

.method private writeLumaAC(IILorg/jcodec/codecs/vpx/VPXBooleanEncoder;[[II)V
    .locals 8

    const/4 p2, 0x0

    :goto_0
    const/16 v0, 0x10

    if-ge p2, v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->quantizer:Lorg/jcodec/codecs/vpx/VPXQuantizer;

    aget-object v1, p4, p2

    invoke-virtual {v0, v1, p5}, Lorg/jcodec/codecs/vpx/VPXQuantizer;->quantizeY([II)V

    iget-object v2, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->bitstream:Lorg/jcodec/codecs/vpx/VPXBitstream;

    aget-object v0, p4, p2

    iget-object v1, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->tmp:[I

    invoke-direct {p0, v0, v1}, Lorg/jcodec/codecs/vpx/VP8Encoder;->zigzag([I[I)[I

    move-result-object v4

    and-int/lit8 v6, p2, 0x3

    shr-int/lit8 v7, p2, 0x2

    move-object v3, p3

    move v5, p1

    invoke-virtual/range {v2 .. v7}, Lorg/jcodec/codecs/vpx/VPXBitstream;->encodeCoeffsDCT15(Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;[IIII)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeLumaDC(IILorg/jcodec/codecs/vpx/VPXBooleanEncoder;I[I)V
    .locals 0

    invoke-static {p5}, Lorg/jcodec/codecs/vpx/VPXDCT;->walsh4x4([I)V

    iget-object p2, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->quantizer:Lorg/jcodec/codecs/vpx/VPXQuantizer;

    invoke-virtual {p2, p5, p4}, Lorg/jcodec/codecs/vpx/VPXQuantizer;->quantizeY2([II)V

    iget-object p2, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->bitstream:Lorg/jcodec/codecs/vpx/VPXBitstream;

    iget-object p4, p0, Lorg/jcodec/codecs/vpx/VP8Encoder;->tmp:[I

    invoke-direct {p0, p5, p4}, Lorg/jcodec/codecs/vpx/VP8Encoder;->zigzag([I[I)[I

    move-result-object p4

    invoke-virtual {p2, p3, p4, p1}, Lorg/jcodec/codecs/vpx/VPXBitstream;->encodeCoeffsWHT(Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;[II)V

    return-void
.end method

.method private writeSegmetId(Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;I[I)V
    .locals 2

    shr-int/lit8 v0, p2, 0x1

    and-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    aget v1, p3, v1

    invoke-virtual {p1, v1, v0}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    add-int/lit8 v0, v0, 0x1

    aget p3, p3, v0

    and-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p3, p2}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    return-void
.end method

.method private zigzag([I[I)[I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    sget-object v1, Lorg/jcodec/codecs/vpx/VPXConst;->zigzag:[I

    aget v1, v1, v0

    aget v1, p1, v1

    aput v1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p2
.end method


# virtual methods
.method public encodeFrame(Lorg/jcodec/common/model/Picture;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoEncoder$EncodedFrame;
    .locals 21

    move-object/from16 v7, p0

    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, 0xf

    shr-int/lit8 v9, v0, 0x4

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v0

    add-int/lit8 v0, v0, 0xf

    shr-int/lit8 v10, v0, 0x4

    invoke-direct {v7, v9, v10}, Lorg/jcodec/codecs/vpx/VP8Encoder;->prepareBuffers(II)V

    new-instance v0, Lorg/jcodec/codecs/vpx/VPXBitstream;

    sget-object v1, Lorg/jcodec/codecs/vpx/VPXConst;->tokenDefaultBinProbs:[[[[I

    invoke-direct {v0, v1, v9}, Lorg/jcodec/codecs/vpx/VPXBitstream;-><init>([[[[II)V

    iput-object v0, v7, Lorg/jcodec/codecs/vpx/VP8Encoder;->bitstream:Lorg/jcodec/codecs/vpx/VPXBitstream;

    const/4 v0, 0x3

    new-array v1, v0, [[B

    const/16 v2, 0x10

    new-array v3, v2, [B

    const/4 v11, 0x0

    aput-object v3, v1, v11

    const/16 v3, 0x8

    new-array v4, v3, [B

    const/4 v12, 0x1

    aput-object v4, v1, v12

    new-array v3, v3, [B

    const/4 v4, 0x2

    aput-object v3, v1, v4

    iput-object v1, v7, Lorg/jcodec/codecs/vpx/VP8Encoder;->leftRow:[[B

    new-array v0, v0, [[B

    shl-int/lit8 v3, v9, 0x4

    new-array v3, v3, [B

    aput-object v3, v0, v11

    shl-int/lit8 v3, v9, 0x3

    new-array v5, v3, [B

    aput-object v5, v0, v12

    new-array v3, v3, [B

    aput-object v3, v0, v4

    iput-object v0, v7, Lorg/jcodec/codecs/vpx/VP8Encoder;->topLine:[[B

    invoke-direct {v7, v1, v12}, Lorg/jcodec/codecs/vpx/VP8Encoder;->initValue([[BB)V

    iget-object v0, v7, Lorg/jcodec/codecs/vpx/VP8Encoder;->topLine:[[B

    const/4 v1, -0x1

    invoke-direct {v7, v0, v1}, Lorg/jcodec/codecs/vpx/VP8Encoder;->initValue([[BB)V

    new-instance v0, Lorg/jcodec/codecs/vpx/VPXQuantizer;

    invoke-direct {v0}, Lorg/jcodec/codecs/vpx/VPXQuantizer;-><init>()V

    iput-object v0, v7, Lorg/jcodec/codecs/vpx/VP8Encoder;->quantizer:Lorg/jcodec/codecs/vpx/VPXQuantizer;

    sget-object v0, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v2, v2, v0}, Lorg/jcodec/common/model/Picture;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v13

    iget-object v0, v7, Lorg/jcodec/codecs/vpx/VP8Encoder;->rc:Lorg/jcodec/codecs/vpx/RateControl;

    invoke-interface {v0}, Lorg/jcodec/codecs/vpx/RateControl;->getSegmentQps()[I

    move-result-object v14

    new-instance v15, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;

    iget-object v0, v7, Lorg/jcodec/codecs/vpx/VP8Encoder;->dataBuffer:Ljava/nio/ByteBuffer;

    invoke-direct {v15, v0}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;-><init>(Ljava/nio/ByteBuffer;)V

    mul-int v0, v9, v10

    new-array v6, v0, [I

    const/4 v0, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v10, :cond_1

    iget-object v1, v7, Lorg/jcodec/codecs/vpx/VP8Encoder;->leftRow:[[B

    invoke-direct {v7, v1, v12}, Lorg/jcodec/codecs/vpx/VP8Encoder;->initValue([[BB)V

    move/from16 v16, v0

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v9, :cond_0

    invoke-virtual {v15}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->position()I

    move-result v17

    iget-object v0, v7, Lorg/jcodec/codecs/vpx/VP8Encoder;->rc:Lorg/jcodec/codecs/vpx/RateControl;

    invoke-interface {v0}, Lorg/jcodec/codecs/vpx/RateControl;->getSegment()I

    move-result v18

    aput v18, v6, v16

    aget v19, v14, v18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v4

    move v3, v5

    move/from16 p2, v4

    move-object v4, v15

    move/from16 v20, v5

    move/from16 v5, v19

    move-object v11, v6

    move-object v6, v13

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/VP8Encoder;->luma(Lorg/jcodec/common/model/Picture;IILorg/jcodec/codecs/vpx/VPXBooleanEncoder;ILorg/jcodec/common/model/Picture;)V

    aget v5, v14, v18

    move/from16 v2, p2

    move/from16 v3, v20

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/VP8Encoder;->chroma(Lorg/jcodec/common/model/Picture;IILorg/jcodec/codecs/vpx/VPXBooleanEncoder;ILorg/jcodec/common/model/Picture;)V

    iget-object v0, v7, Lorg/jcodec/codecs/vpx/VP8Encoder;->rc:Lorg/jcodec/codecs/vpx/RateControl;

    invoke-virtual {v15}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->position()I

    move-result v1

    sub-int v1, v1, v17

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/vpx/RateControl;->report(I)V

    move/from16 v0, p2

    invoke-direct {v7, v13, v0}, Lorg/jcodec/codecs/vpx/VP8Encoder;->collectPredictors(Lorg/jcodec/common/model/Picture;I)V

    add-int/lit8 v4, v0, 0x1

    add-int/lit8 v16, v16, 0x1

    move-object v6, v11

    move/from16 v5, v20

    const/4 v11, 0x0

    goto :goto_1

    :cond_0
    move/from16 v20, v5

    move-object v11, v6

    add-int/lit8 v5, v20, 0x1

    move/from16 v0, v16

    const/4 v11, 0x0

    goto :goto_0

    :cond_1
    move-object v11, v6

    invoke-virtual {v15}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->stop()V

    iget-object v0, v7, Lorg/jcodec/codecs/vpx/VP8Encoder;->dataBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    new-instance v0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;

    iget-object v1, v7, Lorg/jcodec/codecs/vpx/VP8Encoder;->headerBuffer:Ljava/nio/ByteBuffer;

    invoke-direct {v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;-><init>(Ljava/nio/ByteBuffer;)V

    invoke-direct {v7, v11}, Lorg/jcodec/codecs/vpx/VP8Encoder;->calcSegmentProbs([I)[I

    move-result-object v1

    invoke-direct {v7, v0, v14, v1}, Lorg/jcodec/codecs/vpx/VP8Encoder;->writeHeader2(Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;[I[I)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_2
    if-ge v2, v10, :cond_3

    const/4 v4, 0x0

    :goto_3
    if-ge v4, v9, :cond_2

    aget v5, v11, v3

    invoke-direct {v7, v0, v5, v1}, Lorg/jcodec/codecs/vpx/VP8Encoder;->writeSegmetId(Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;I[I)V

    const/16 v5, 0x91

    invoke-virtual {v0, v5, v12}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    const/16 v5, 0x9c

    const/4 v6, 0x0

    invoke-virtual {v0, v5, v6}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    const/16 v5, 0xa3

    invoke-virtual {v0, v5, v6}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    const/16 v5, 0x8e

    invoke-virtual {v0, v5, v6}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_2
    const/4 v6, 0x0

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    invoke-virtual {v0}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->stop()V

    iget-object v0, v7, Lorg/jcodec/codecs/vpx/VP8Encoder;->headerBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v8, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v1

    iget-object v2, v7, Lorg/jcodec/codecs/vpx/VP8Encoder;->headerBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    invoke-direct {v7, v8, v0, v1, v2}, Lorg/jcodec/codecs/vpx/VP8Encoder;->writeHeader(Ljava/nio/ByteBuffer;III)V

    iget-object v0, v7, Lorg/jcodec/codecs/vpx/VP8Encoder;->headerBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v8, v0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    iget-object v0, v7, Lorg/jcodec/codecs/vpx/VP8Encoder;->dataBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v8, v0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    new-instance v0, Lorg/jcodec/common/VideoEncoder$EncodedFrame;

    invoke-direct {v0, v8, v12}, Lorg/jcodec/common/VideoEncoder$EncodedFrame;-><init>(Ljava/nio/ByteBuffer;Z)V

    return-object v0
.end method

.method public estimateBufferSize(Lorg/jcodec/common/model/Picture;)I
    .locals 1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v0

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

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->YUV420J:Lorg/jcodec/common/model/ColorSpace;

    aput-object v2, v0, v1

    return-object v0
.end method

.method writeInt(Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;II)V
    .locals 2

    add-int/lit8 p3, p3, -0x1

    :goto_0
    if-ltz p3, :cond_0

    shr-int v0, p2, p3

    and-int/lit8 v0, v0, 0x1

    const/16 v1, 0x80

    invoke-virtual {p1, v1, v0}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    add-int/lit8 p3, p3, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method
