.class public Lorg/jcodec/codecs/vpx/vp9/ModeInfo;
.super Ljava/lang/Object;
.source "ModeInfo.java"


# instance fields
.field private segmentId:I

.field private skip:Z

.field private subModes:I

.field private txSize:I

.field private uvMode:I

.field private yMode:I


# direct methods
.method public constructor <init>(IZIIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->segmentId:I

    iput-boolean p2, p0, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->skip:Z

    iput p3, p0, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->txSize:I

    iput p4, p0, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->yMode:I

    iput p5, p0, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->subModes:I

    iput p6, p0, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->uvMode:I

    return-void
.end method

.method public static read(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Lorg/jcodec/codecs/vpx/vp9/ModeInfo;
    .locals 12

    move-object/from16 v7, p5

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isSegmentationEnabled()Z

    move-result v0

    const/4 v8, 0x0

    if-eqz v0, :cond_0

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isUpdateSegmentMap()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static/range {p3 .. p4}, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->readSegmentId(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;)I

    move-result v0

    move v9, v0

    goto :goto_0

    :cond_0
    const/4 v9, 0x0

    :goto_0
    const/4 v10, 0x3

    invoke-virtual {v7, v9, v10}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isSegmentFeatureActive(II)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->readSkipFlag(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Z

    move-result v0

    move v11, v0

    goto :goto_1

    :cond_1
    const/4 v0, 0x1

    const/4 v11, 0x1

    :goto_1
    const/4 v3, 0x1

    move v0, p0

    move v1, p1

    move v2, p2

    move-object v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->readTxSize(IIIZLorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v4

    move v0, p2

    if-lt v0, v10, :cond_2

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->readDefaultIntraMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v0

    move-object/from16 v1, p4

    move v5, v0

    const/4 v6, 0x0

    goto :goto_2

    :cond_2
    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->readDefaultIntraModeSub(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v8

    and-int/lit16 v0, v8, 0xff

    move-object/from16 v1, p4

    move v5, v0

    move v6, v8

    :goto_2
    move-object v0, p3

    invoke-static {v5, p3, v1, v7}, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->readDefaultUVMode(ILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v7

    new-instance v0, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;

    move-object v1, v0

    move v2, v9

    move v3, v11

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;-><init>(IZIIII)V

    return-object v0
.end method

.method private static readDefaultIntraMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 3

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-lez p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileStart()I

    move-result v2

    if-le p0, v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAboveIntraModes()[I

    move-result-object v2

    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getLeftIntraModes()[I

    move-result-object p5

    if-eqz v1, :cond_2

    aget v1, v2, p0

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    if-eqz p2, :cond_3

    rem-int/lit8 p2, p1, 0x8

    aget v0, p5, p2

    :cond_3
    invoke-virtual {p4}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getKfYModeProbs()[[[I

    move-result-object p2

    sget-object p4, Lorg/jcodec/codecs/vpx/vp9/Consts;->TREE_INTRA_MODE:[I

    aget-object p2, p2, v1

    aget-object p2, p2, v0

    invoke-virtual {p3, p4, p2}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result p2

    aput p2, v2, p0

    rem-int/lit8 p1, p1, 0x8

    aput p2, p5, p1

    return p2
.end method

.method private static readDefaultIntraModeSub(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 8

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-lez p1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileStart()I

    move-result v3

    if-le p0, v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAboveIntraModes()[I

    move-result-object v4

    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getLeftIntraModes()[I

    move-result-object p5

    invoke-virtual {p4}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getKfYModeProbs()[[[I

    move-result-object p4

    if-eqz v2, :cond_2

    mul-int/lit8 v2, p0, 0x2

    add-int/2addr v2, v0

    aget v2, v4, v2

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :goto_2
    const/4 v5, 0x2

    if-eqz v3, :cond_3

    rem-int/lit8 v3, p1, 0x8

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v0

    aget v3, p5, v3

    goto :goto_3

    :cond_3
    const/4 v3, 0x0

    :goto_3
    sget-object v6, Lorg/jcodec/codecs/vpx/vp9/Consts;->TREE_INTRA_MODE:[I

    aget-object v7, p4, v2

    aget-object v7, v7, v3

    invoke-virtual {p3, v6, v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result v6

    if-nez p2, :cond_4

    sget-object p2, Lorg/jcodec/codecs/vpx/vp9/Consts;->TREE_INTRA_MODE:[I

    aget-object v0, p4, v2

    aget-object v0, v0, v6

    invoke-virtual {p3, p2, v0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result p2

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->TREE_INTRA_MODE:[I

    aget-object v1, p4, v6

    aget-object v1, v1, v3

    invoke-virtual {p3, v0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result v0

    sget-object v1, Lorg/jcodec/codecs/vpx/vp9/Consts;->TREE_INTRA_MODE:[I

    aget-object p4, p4, p2

    aget-object p4, p4, v0

    invoke-virtual {p3, v1, p4}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result p3

    aput v0, v4, p0

    rem-int/lit8 p1, p1, 0x8

    aput p2, p5, p1

    shl-int/lit8 p0, v6, 0x18

    shl-int/lit8 p1, p2, 0x10

    or-int/2addr p0, p1

    shl-int/lit8 p1, v0, 0x8

    or-int/2addr p0, p1

    or-int/2addr p0, p3

    return p0

    :cond_4
    if-ne p2, v0, :cond_5

    sget-object p2, Lorg/jcodec/codecs/vpx/vp9/Consts;->TREE_INTRA_MODE:[I

    aget-object p4, p4, v2

    aget-object p4, p4, v6

    invoke-virtual {p3, p2, p4}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result p2

    aput v6, v4, p0

    rem-int/lit8 p1, p1, 0x8

    aput p2, p5, p1

    shl-int/lit8 p0, v6, 0x8

    or-int/2addr p0, p2

    return p0

    :cond_5
    if-ne p2, v5, :cond_6

    sget-object p2, Lorg/jcodec/codecs/vpx/vp9/Consts;->TREE_INTRA_MODE:[I

    aget-object p4, p4, v6

    aget-object p4, p4, v3

    invoke-virtual {p3, p2, p4}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result p2

    aput p2, v4, p0

    rem-int/lit8 p1, p1, 0x8

    aput v6, p5, p1

    shl-int/lit8 p0, v6, 0x8

    or-int/2addr p0, p2

    return p0

    :cond_6
    return v1
.end method

.method private static readDefaultUVMode(ILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 0

    invoke-virtual {p2}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getKfUVModeProbs()[[I

    move-result-object p2

    sget-object p3, Lorg/jcodec/codecs/vpx/vp9/Consts;->TREE_INTRA_MODE:[I

    aget-object p0, p2, p0

    invoke-virtual {p1, p3, p0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result p0

    return p0
.end method

.method public static readSegmentId(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;)I
    .locals 1

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getSegmentationTreeProbs()[I

    move-result-object p1

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->TREE_SEGMENT_ID:[I

    invoke-virtual {p0, v0, p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result p0

    return p0
.end method

.method public static readSkipFlag(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Z
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-lez p1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileStart()I

    move-result v3

    if-le p0, v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getSkippedBlockes()[[Z

    move-result-object p5

    if-eqz v2, :cond_2

    add-int/lit8 v2, p1, -0x1

    aget-object v2, p5, v2

    aget-boolean v2, v2, p0

    add-int/2addr v2, v1

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :goto_2
    if-eqz v3, :cond_3

    aget-object v3, p5, p1

    add-int/lit8 v4, p0, -0x1

    aget-boolean v3, v3, v4

    add-int/2addr v2, v3

    :cond_3
    invoke-virtual {p4}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getSkipProbs()[I

    move-result-object p4

    aget p4, p4, v2

    invoke-virtual {p3, p4}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result p3

    if-ne p3, v0, :cond_4

    goto :goto_3

    :cond_4
    const/4 v0, 0x0

    :goto_3
    const/4 p3, 0x0

    :goto_4
    sget-object p4, Lorg/jcodec/codecs/vpx/vp9/Consts;->blH:[I

    aget p4, p4, p2

    if-ge p3, p4, :cond_6

    const/4 p4, 0x0

    :goto_5
    sget-object v2, Lorg/jcodec/codecs/vpx/vp9/Consts;->blW:[I

    aget v2, v2, p2

    if-ge p4, v2, :cond_5

    add-int v2, p3, p1

    aget-object v2, p5, v2

    add-int v3, p4, p0

    aput-boolean v0, v2, v3

    add-int/lit8 p4, p4, 0x1

    goto :goto_5

    :cond_5
    add-int/lit8 p3, p3, 0x1

    goto :goto_4

    :cond_6
    return v0
.end method

.method public static readTxSize(IIIZLorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 7

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->maxTxLookup:[I

    aget v0, v0, p2

    invoke-virtual {p6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTxMode()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {p6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTxSizes()[[I

    move-result-object v2

    invoke-virtual {p6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getSkippedBlockes()[[Z

    move-result-object v3

    const/4 v4, 0x0

    if-eqz p3, :cond_7

    invoke-virtual {p6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTxMode()I

    move-result p3

    const/4 v5, 0x4

    if-ne p3, v5, :cond_7

    const/4 p3, 0x3

    if-lt p2, p3, :cond_7

    const/4 p3, 0x1

    if-lez p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileStart()I

    move-result p6

    if-le p0, p6, :cond_1

    const/4 p6, 0x1

    goto :goto_1

    :cond_1
    const/4 p6, 0x0

    :goto_1
    if-eqz v1, :cond_2

    add-int/lit8 v5, p1, -0x1

    aget-object v6, v3, v5

    aget-boolean v6, v6, p0

    if-nez v6, :cond_2

    aget-object v5, v2, v5

    aget v5, v5, p0

    goto :goto_2

    :cond_2
    move v5, v0

    :goto_2
    if-eqz p6, :cond_3

    aget-object v3, v3, p1

    add-int/lit8 v6, p0, -0x1

    aget-boolean v3, v3, v6

    if-nez v3, :cond_3

    aget-object v3, v2, p1

    aget v3, v3, v6

    goto :goto_3

    :cond_3
    move v3, v0

    :goto_3
    if-nez p6, :cond_4

    move v3, v5

    :cond_4
    if-nez v1, :cond_5

    move v5, v3

    :cond_5
    add-int/2addr v5, v3

    if-le v5, v0, :cond_6

    goto :goto_4

    :cond_6
    const/4 p3, 0x0

    :goto_4
    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getTxProbs()[[[I

    move-result-object p5

    sget-object p6, Lorg/jcodec/codecs/vpx/vp9/Consts;->TREE_TX_SIZE:[[I

    aget-object p6, p6, v0

    aget-object p5, p5, v0

    aget-object p3, p5, p3

    invoke-virtual {p4, p6, p3}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result v1

    :cond_7
    const/4 p3, 0x0

    :goto_5
    sget-object p4, Lorg/jcodec/codecs/vpx/vp9/Consts;->blH:[I

    aget p4, p4, p2

    if-ge p3, p4, :cond_9

    const/4 p4, 0x0

    :goto_6
    sget-object p5, Lorg/jcodec/codecs/vpx/vp9/Consts;->blW:[I

    aget p5, p5, p2

    if-ge p4, p5, :cond_8

    add-int p5, p3, p1

    aget-object p5, v2, p5

    add-int p6, p4, p0

    aput v1, p5, p6

    add-int/lit8 p4, p4, 0x1

    goto :goto_6

    :cond_8
    add-int/lit8 p3, p3, 0x1

    goto :goto_5

    :cond_9
    return v4
.end method


# virtual methods
.method public getSegmentId()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->segmentId:I

    return v0
.end method

.method public getSubModes()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->subModes:I

    return v0
.end method

.method public getTxSize()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->txSize:I

    return v0
.end method

.method public getUvMode()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->uvMode:I

    return v0
.end method

.method public getyMode()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->yMode:I

    return v0
.end method

.method public isInter()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isSkip()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->skip:Z

    return v0
.end method
