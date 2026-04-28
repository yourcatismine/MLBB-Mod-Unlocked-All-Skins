.class public Lorg/jcodec/codecs/vpx/vp9/Residual;
.super Ljava/lang/Object;
.source "Residual.java"


# static fields
.field public static blk_size_lookup:[[I


# instance fields
.field private coefs:[[[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x5

    new-array v0, v0, [[I

    const/4 v1, 0x3

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_1

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_2

    const/4 v3, 0x2

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_3

    aput-object v2, v0, v1

    new-array v1, v1, [I

    fill-array-data v1, :array_4

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sput-object v0, Lorg/jcodec/codecs/vpx/vp9/Residual;->blk_size_lookup:[[I

    return-void

    :array_0
    .array-data 4
        -0x1
        0x0
        0x2
    .end array-data

    :array_1
    .array-data 4
        0x1
        0x3
        0x5
    .end array-data

    :array_2
    .array-data 4
        0x4
        0x6
        0x8
    .end array-data

    :array_3
    .array-data 4
        0x7
        0x9
        0xb
    .end array-data

    :array_4
    .array-data 4
        0xa
        0xc
        -0x1
    .end array-data
.end method

.method public constructor <init>([[[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/vp9/Residual;->coefs:[[[I

    return-void
.end method

.method private static calcTokenContext(IIIIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 6

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_5

    invoke-virtual {p6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAboveNonzeroContext()[[I

    move-result-object p1

    invoke-virtual {p6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getLeftNonzeroContext()[[I

    move-result-object p5

    if-lez p0, :cond_0

    invoke-virtual {p6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getSubX()I

    move-result v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-lez p0, :cond_1

    invoke-virtual {p6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getSubY()I

    move-result v4

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    invoke-virtual {p6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getMiFrameWidth()I

    move-result v5

    shl-int/2addr v5, v2

    shr-int v3, v5, v3

    invoke-virtual {p6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getMiFrameHeight()I

    move-result p6

    shl-int/2addr p6, v2

    shr-int/2addr p6, v4

    shl-int p2, v2, p2

    shr-int/2addr p3, v0

    shr-int/2addr p4, v0

    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_2
    if-ge v1, p2, :cond_4

    add-int v4, p3, v1

    if-ge v4, v3, :cond_2

    aget-object v5, p1, p0

    aget v4, v5, v4

    or-int/2addr v0, v4

    :cond_2
    add-int v4, p4, v1

    if-ge v4, p6, :cond_3

    aget-object v5, p5, p0

    aget v4, v5, v4

    or-int/2addr v2, v4

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    add-int/2addr v0, v2

    return v0

    :cond_5
    if-eqz p1, :cond_9

    add-int/2addr p2, v0

    shr-int p0, p1, p2

    rsub-int/lit8 p3, p2, 0x6

    const/16 p4, 0x3f

    shr-int p3, p4, p3

    and-int/2addr p1, p3

    add-int/lit8 p3, p0, -0x1

    shl-int/2addr p3, p2

    add-int v1, p3, p1

    shl-int p2, p0, p2

    add-int/2addr p2, p1

    sub-int/2addr p2, v2

    if-eq p5, v0, :cond_6

    if-nez p1, :cond_7

    :cond_6
    move p2, v1

    :cond_7
    if-eq p5, v2, :cond_8

    if-nez p0, :cond_a

    :cond_8
    move v1, p2

    goto :goto_3

    :cond_9
    const/4 p2, 0x0

    :cond_a
    :goto_3
    invoke-virtual {p6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTokenCache()[I

    move-result-object p0

    aget p1, p0, v1

    add-int/2addr p1, v2

    aget p0, p0, p2

    add-int/2addr p1, p0

    shr-int/lit8 p0, p1, 0x1

    return p0
.end method

.method private static msb(I)I
    .locals 1

    and-int/lit16 p0, p0, 0xff

    and-int/lit16 v0, p0, 0xf0

    if-eqz v0, :cond_1

    and-int/lit16 v0, p0, 0xc0

    if-eqz v0, :cond_0

    shr-int/lit8 p0, p0, 0x7

    or-int/lit8 p0, p0, 0x6

    return p0

    :cond_0
    shr-int/lit8 p0, p0, 0x5

    or-int/lit8 p0, p0, 0x4

    return p0

    :cond_1
    and-int/lit8 v0, p0, 0xc

    if-eqz v0, :cond_2

    shr-int/lit8 p0, p0, 0x3

    or-int/lit8 p0, p0, 0x2

    return p0

    :cond_2
    shr-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static pareto(II)I
    .locals 2

    const/4 v0, 0x2

    if-ge p0, v0, :cond_0

    return p1

    :cond_0
    add-int/lit8 v1, p1, -0x1

    div-int/2addr v1, v0

    and-int/lit8 p1, p1, 0x1

    if-eqz p1, :cond_1

    sget-object p1, Lorg/jcodec/codecs/vpx/vp9/Consts;->PARETO_TABLE:[[I

    aget-object p1, p1, v1

    sub-int/2addr p0, v0

    aget p0, p1, p0

    return p0

    :cond_1
    sget-object p1, Lorg/jcodec/codecs/vpx/vp9/Consts;->PARETO_TABLE:[[I

    aget-object p1, p1, v1

    sub-int/2addr p0, v0

    aget p1, p1, p0

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->PARETO_TABLE:[[I

    add-int/lit8 v1, v1, 0x1

    aget-object v0, v0, v1

    aget p0, v0, p0

    add-int/2addr p1, p0

    shr-int/lit8 p0, p1, 0x1

    return p0
.end method

.method public static read(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;Lorg/jcodec/codecs/vpx/vp9/ModeInfo;)Lorg/jcodec/codecs/vpx/vp9/Residual;
    .locals 26

    move/from16 v0, p2

    const/4 v1, 0x3

    new-array v2, v1, [[[I

    const/4 v3, 0x0

    const/4 v13, 0x0

    :goto_0
    if-ge v13, v1, :cond_5

    sget-object v4, Lorg/jcodec/codecs/vpx/vp9/Consts;->blW:[I

    aget v4, v4, v0

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getSubX()I

    move-result v5

    div-int/2addr v4, v5

    invoke-static {v4}, Lorg/jcodec/codecs/vpx/vp9/Residual;->msb(I)I

    move-result v4

    add-int/lit8 v4, v4, -0x2

    sget-object v5, Lorg/jcodec/codecs/vpx/vp9/Consts;->blH:[I

    aget v5, v5, v0

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getSubY()I

    move-result v6

    div-int/2addr v5, v6

    invoke-static {v5}, Lorg/jcodec/codecs/vpx/vp9/Residual;->msb(I)I

    move-result v5

    add-int/lit8 v5, v5, -0x2

    sget-object v6, Lorg/jcodec/codecs/vpx/vp9/Residual;->blk_size_lookup:[[I

    aget-object v6, v6, v5

    sub-int/2addr v4, v5

    const/4 v5, 0x1

    add-int/2addr v4, v5

    aget v4, v6, v4

    invoke-virtual/range {p6 .. p6}, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->getTxSize()I

    move-result v6

    move-object/from16 v14, p5

    if-nez v13, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {v14, v6, v0, v4}, Lorg/jcodec/codecs/vpx/vp9/Residual;->uvTxSize(Lorg/jcodec/codecs/vpx/vp9/DecodingContext;III)I

    move-result v6

    :goto_1
    move v15, v6

    shl-int v16, v5, v15

    if-nez v13, :cond_1

    move/from16 v17, v0

    goto :goto_2

    :cond_1
    move/from16 v17, v4

    :goto_2
    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getMiFrameWidth()I

    move-result v4

    shl-int/2addr v4, v1

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getSubX()I

    move-result v5

    shr-int v12, v4, v5

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getMiFrameHeight()I

    move-result v4

    shl-int/2addr v4, v1

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getSubY()I

    move-result v5

    shr-int v11, v4, v5

    shl-int/lit8 v4, p0, 0x3

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getSubX()I

    move-result v5

    shr-int v18, v4, v5

    shl-int/lit8 v4, p1, 0x3

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getSubY()I

    move-result v5

    shr-int v19, v4, v5

    sget-object v4, Lorg/jcodec/codecs/vpx/vp9/Consts;->blH:[I

    aget v4, v4, v17

    sget-object v5, Lorg/jcodec/codecs/vpx/vp9/Consts;->blW:[I

    aget v5, v5, v17

    mul-int v4, v4, v5

    new-array v4, v4, [[I

    aput-object v4, v2, v13

    const/4 v4, 0x0

    const/4 v10, 0x0

    :goto_3
    sget-object v5, Lorg/jcodec/codecs/vpx/vp9/Consts;->blH:[I

    aget v5, v5, v17

    if-ge v10, v5, :cond_4

    move/from16 v20, v4

    const/4 v9, 0x0

    :goto_4
    sget-object v4, Lorg/jcodec/codecs/vpx/vp9/Consts;->blW:[I

    aget v4, v4, v17

    if-ge v9, v4, :cond_3

    shl-int/lit8 v4, v9, 0x2

    add-int v5, v18, v4

    shl-int/lit8 v4, v10, 0x2

    add-int v6, v19, v4

    invoke-virtual/range {p6 .. p6}, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->isSkip()Z

    move-result v4

    if-nez v4, :cond_2

    if-ge v5, v12, :cond_2

    if-ge v6, v11, :cond_2

    aget-object v21, v2, v13

    invoke-virtual/range {p6 .. p6}, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->isInter()Z

    move-result v22

    move v4, v13

    move v7, v15

    move/from16 v8, v20

    move/from16 v23, v9

    move/from16 v9, v22

    move/from16 v22, v10

    move-object/from16 v10, p3

    move/from16 v24, v11

    move-object/from16 v11, p4

    move/from16 v25, v12

    move-object/from16 v12, p5

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/vpx/vp9/Residual;->tokens(IIIIIZLorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)[I

    move-result-object v4

    aput-object v4, v21, v20

    goto :goto_5

    :cond_2
    move/from16 v23, v9

    move/from16 v22, v10

    move/from16 v24, v11

    move/from16 v25, v12

    :goto_5
    add-int v9, v23, v16

    add-int/lit8 v20, v20, 0x1

    move/from16 v10, v22

    move/from16 v11, v24

    move/from16 v12, v25

    goto :goto_4

    :cond_3
    move/from16 v22, v10

    move/from16 v24, v11

    move/from16 v25, v12

    add-int v10, v22, v16

    move/from16 v4, v20

    goto :goto_3

    :cond_4
    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_0

    :cond_5
    new-instance v0, Lorg/jcodec/codecs/vpx/vp9/Residual;

    invoke-direct {v0, v2}, Lorg/jcodec/codecs/vpx/vp9/Residual;-><init>([[[I)V

    return-object v0
.end method

.method private static readCoef(ILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 6

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->extra_bits:[[I

    aget-object v0, v0, p0

    const/4 v1, 0x0

    aget v0, v0, v1

    sget-object v2, Lorg/jcodec/codecs/vpx/vp9/Consts;->extra_bits:[[I

    aget-object v2, v2, p0

    const/4 v3, 0x1

    aget v2, v2, v3

    sget-object v3, Lorg/jcodec/codecs/vpx/vp9/Consts;->extra_bits:[[I

    aget-object v3, v3, p0

    const/4 v4, 0x2

    aget v3, v3, v4

    const/16 v4, 0xa

    if-ne p0, v4, :cond_0

    const/4 p0, 0x0

    :goto_0
    invoke-virtual {p2}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getBitDepth()I

    move-result v4

    add-int/lit8 v4, v4, -0x8

    if-ge p0, v4, :cond_0

    const/16 v4, 0xff

    invoke-virtual {p1, v4}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result v4

    invoke-virtual {p2}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getBitDepth()I

    move-result v5

    add-int/lit8 v5, v5, 0x5

    sub-int/2addr v5, p0

    shl-int/2addr v4, v5

    add-int/2addr v3, v4

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge v1, v2, :cond_1

    sget-object p0, Lorg/jcodec/codecs/vpx/vp9/Consts;->cat_probs:[[I

    aget-object p0, p0, v0

    aget p0, p0, v1

    invoke-virtual {p1, p0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result p0

    add-int/lit8 p2, v2, -0x1

    sub-int/2addr p2, v1

    shl-int/2addr p0, p2

    add-int/2addr v3, p0

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return v3
.end method

.method private static readMoreCoefs(IIIIIIIZLorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Z
    .locals 7

    move v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object/from16 v6, p10

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/Residual;->calcTokenContext(IIIIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v0

    invoke-virtual/range {p9 .. p9}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getCoefProbs()[[[[[[I

    move-result-object v1

    aget-object v1, v1, p2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez p0, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    aget-object v1, v1, v4

    aget-object v1, v1, p7

    aget-object v1, v1, p6

    aget-object v0, v1, v0

    aget v0, v0, v3

    move-object v1, p8

    invoke-virtual {p8, v0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result v0

    if-ne v0, v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    return v2
.end method

.method private static readToken(IIIIIIIZLorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 7

    move v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object/from16 v6, p10

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/Residual;->calcTokenContext(IIIIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v0

    invoke-virtual/range {p9 .. p9}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getCoefProbs()[[[[[[I

    move-result-object v1

    aget-object v2, v1, p2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez p0, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    aget-object v2, v2, v5

    aget-object v2, v2, p7

    aget-object v2, v2, p6

    aget-object v2, v2, v0

    aget v2, v2, v3

    invoke-static {v4, v2}, Lorg/jcodec/codecs/vpx/vp9/Residual;->pareto(II)I

    move-result v2

    aget-object v1, v1, p2

    if-lez p0, :cond_1

    const/4 v4, 0x1

    :cond_1
    aget-object v1, v1, v4

    aget-object v1, v1, p7

    aget-object v1, v1, p6

    aget-object v0, v1, v0

    const/4 v1, 0x2

    aget v0, v0, v1

    invoke-static {v3, v0}, Lorg/jcodec/codecs/vpx/vp9/Residual;->pareto(II)I

    move-result v0

    sget-object v1, Lorg/jcodec/codecs/vpx/vp9/Consts;->TOKEN_TREE:[I

    move-object v3, p8

    invoke-virtual {p8, v1, v2, v0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([III)I

    move-result v0

    return v0
.end method

.method public static tokens(IIIIIZLorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)[I
    .locals 22

    move/from16 v11, p0

    move/from16 v12, p3

    move/from16 v0, p4

    move-object/from16 v13, p8

    shl-int/lit8 v1, v12, 0x1

    const/16 v2, 0x10

    shl-int v14, v2, v1

    invoke-virtual {v13, v11, v12, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getScan(III)[I

    move-result-object v15

    invoke-virtual {v13, v11, v12, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTxType(III)I

    move-result v16

    new-array v10, v14, [I

    const/4 v9, 0x1

    const/16 v17, 0x0

    const/4 v0, 0x1

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v14, :cond_5

    if-nez v12, :cond_0

    sget-object v1, Lorg/jcodec/codecs/vpx/vp9/Consts;->coefband_4x4:[I

    aget v1, v1, v8

    goto :goto_1

    :cond_0
    sget-object v1, Lorg/jcodec/codecs/vpx/vp9/Consts;->coefband_8x8plus:[I

    aget v1, v1, v8

    :goto_1
    move/from16 v18, v1

    aget v19, v15, v8

    if-nez v0, :cond_1

    move/from16 v0, p0

    move/from16 v1, v19

    move/from16 v2, p3

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, v16

    move/from16 v6, v18

    move/from16 v7, p5

    move/from16 v20, v8

    move-object/from16 v8, p6

    const/4 v11, 0x1

    move-object/from16 v9, p7

    move-object/from16 v21, v10

    move-object/from16 v10, p8

    invoke-static/range {v0 .. v10}, Lorg/jcodec/codecs/vpx/vp9/Residual;->readMoreCoefs(IIIIIIIZLorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_3

    :cond_1
    move/from16 v20, v8

    move-object/from16 v21, v10

    const/4 v11, 0x1

    :cond_2
    move/from16 v0, p0

    move/from16 v1, v19

    move/from16 v2, p3

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, v16

    move/from16 v6, v18

    move/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    invoke-static/range {v0 .. v10}, Lorg/jcodec/codecs/vpx/vp9/Residual;->readToken(IIIIIIIZLorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v0

    if-nez v0, :cond_3

    aput v17, v21, v19

    move-object/from16 v1, p6

    const/4 v0, 0x1

    goto :goto_2

    :cond_3
    move-object/from16 v1, p6

    invoke-static {v0, v1, v13}, Lorg/jcodec/codecs/vpx/vp9/Residual;->readCoef(ILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v0

    invoke-virtual/range {p6 .. p6}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v2

    if-ne v2, v11, :cond_4

    neg-int v0, v0

    :cond_4
    aput v0, v21, v19

    const/4 v0, 0x0

    :goto_2
    add-int/lit8 v8, v20, 0x1

    move/from16 v11, p0

    move-object/from16 v10, v21

    const/4 v9, 0x1

    goto :goto_0

    :cond_5
    move-object/from16 v21, v10

    :goto_3
    return-object v21
.end method

.method private static uvTxSize(Lorg/jcodec/codecs/vpx/vp9/DecodingContext;III)I
    .locals 0

    const/4 p0, 0x3

    if-ge p2, p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    sget-object p0, Lorg/jcodec/codecs/vpx/vp9/Consts;->maxTxLookup:[I

    aget p0, p0, p3

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method
