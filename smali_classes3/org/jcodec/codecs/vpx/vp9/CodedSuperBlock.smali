.class public Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;
.super Ljava/lang/Object;
.source "CodedSuperBlock.java"


# instance fields
.field private codedBlocks:[Lorg/jcodec/codecs/vpx/vp9/CodedBlock;


# direct methods
.method public constructor <init>([Lorg/jcodec/codecs/vpx/vp9/CodedBlock;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->codedBlocks:[Lorg/jcodec/codecs/vpx/vp9/CodedBlock;

    return-void
.end method

.method private static calcPartitionContext(IIILorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 7

    const/4 v0, 0x1

    shl-int v1, v0, p2

    invoke-virtual {p3}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAbovePartitionSizes()[I

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v4, v1, :cond_1

    add-int v6, p0, v4

    aget v6, v2, v6

    if-gt v6, p2, :cond_0

    const/4 v6, 0x1

    goto :goto_1

    :cond_0
    const/4 v6, 0x0

    :goto_1
    or-int/2addr v5, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p3}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getLeftPartitionSizes()[I

    move-result-object p0

    const/4 p3, 0x0

    const/4 v2, 0x0

    :goto_2
    if-ge p3, v1, :cond_3

    rem-int/lit8 v4, p1, 0x8

    add-int/2addr v4, p3

    aget v4, p0, v4

    if-gt v4, p2, :cond_2

    const/4 v4, 0x1

    goto :goto_3

    :cond_2
    const/4 v4, 0x0

    :goto_3
    or-int/2addr v2, v4

    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    :cond_3
    mul-int/lit8 p2, p2, 0x4

    if-eqz v5, :cond_4

    const/4 v3, 0x2

    :cond_4
    add-int/2addr p2, v3

    add-int/2addr p2, v2

    return p2
.end method

.method public static read(IILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;
    .locals 8

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x3

    move v0, p0

    move v1, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, v7

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->readCodedBlocks(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;Ljava/util/List;)V

    new-instance p0, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;

    sget-object p1, Lorg/jcodec/codecs/vpx/vp9/CodedBlock;->EMPTY_ARR:[Lorg/jcodec/codecs/vpx/vp9/CodedBlock;

    invoke-interface {v7, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/jcodec/codecs/vpx/vp9/CodedBlock;

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;-><init>([Lorg/jcodec/codecs/vpx/vp9/CodedBlock;)V

    return-object p0
.end method

.method private static readCodedBlocks(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;Ljava/util/List;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;",
            "Lorg/jcodec/codecs/vpx/vp9/Probabilities;",
            "Lorg/jcodec/codecs/vpx/vp9/DecodingContext;",
            "Ljava/util/List<",
            "Lorg/jcodec/codecs/vpx/vp9/CodedBlock;",
            ">;)V"
        }
    .end annotation

    move v7, p0

    move v8, p1

    move/from16 v6, p2

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->readPartition(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v0

    const/4 v1, 0x1

    shl-int v2, v1, v6

    shr-int/lit8 v11, v2, 0x1

    if-nez v0, :cond_0

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->blSizeLookup:[[I

    aget-object v0, v0, v6

    aget v2, v0, v6

    move v0, p0

    move v1, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/vp9/CodedBlock;->read(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Lorg/jcodec/codecs/vpx/vp9/CodedBlock;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {p0, v6, v9}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->saveAboveSizes(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;)V

    invoke-static {p1, v6, v9}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->saveLeftSizes(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;)V

    goto/16 :goto_0

    :cond_0
    if-ne v0, v1, :cond_2

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->blSizeLookup:[[I

    aget-object v0, v0, v6

    aget v2, v0, v6

    move v0, p0

    move v1, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/vp9/CodedBlock;->read(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Lorg/jcodec/codecs/vpx/vp9/CodedBlock;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {p0, v11, v9}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->saveAboveSizes(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;)V

    add-int/2addr v7, v11

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileWidth()I

    move-result v0

    if-ge v7, v0, :cond_1

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->blSizeLookup:[[I

    aget-object v0, v0, v6

    aget v2, v0, v6

    move v0, v7

    move v1, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/vp9/CodedBlock;->read(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Lorg/jcodec/codecs/vpx/vp9/CodedBlock;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v7, v11, v9}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->saveAboveSizes(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;)V

    :cond_1
    invoke-static {p1, v6, v9}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->saveLeftSizes(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;)V

    goto/16 :goto_0

    :cond_2
    const/4 v2, 0x2

    if-ne v0, v2, :cond_4

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->blSizeLookup:[[I

    aget-object v0, v0, v6

    aget v2, v0, v6

    move v0, p0

    move v1, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/vp9/CodedBlock;->read(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Lorg/jcodec/codecs/vpx/vp9/CodedBlock;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {p1, v11, v9}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->saveLeftSizes(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;)V

    add-int/2addr v8, v11

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileHeight()I

    move-result v0

    if-ge v8, v0, :cond_3

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->blSizeLookup:[[I

    aget-object v0, v0, v6

    aget v2, v0, v6

    move v0, p0

    move v1, v8

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/vp9/CodedBlock;->read(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Lorg/jcodec/codecs/vpx/vp9/CodedBlock;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {p0, v6, v9}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->saveAboveSizes(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;)V

    :cond_3
    invoke-static {v8, v11, v9}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->saveLeftSizes(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;)V

    goto/16 :goto_0

    :cond_4
    if-lez v11, :cond_7

    add-int/lit8 v12, v6, -0x1

    move v0, p0

    move v1, p1

    move v2, v12

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->readCodedBlocks(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;Ljava/util/List;)V

    add-int v13, v7, v11

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileWidth()I

    move-result v0

    if-ge v13, v0, :cond_5

    move v0, v13

    move v1, p1

    move v2, v12

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->readCodedBlocks(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;Ljava/util/List;)V

    :cond_5
    add-int/2addr v8, v11

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileHeight()I

    move-result v0

    if-ge v8, v0, :cond_6

    move v0, p0

    move v1, v8

    move v2, v12

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->readCodedBlocks(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;Ljava/util/List;)V

    :cond_6
    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileWidth()I

    move-result v0

    if-ge v13, v0, :cond_a

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileHeight()I

    move-result v0

    if-ge v8, v0, :cond_a

    move v0, v13

    move v1, v8

    move v2, v12

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->readCodedBlocks(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;Ljava/util/List;)V

    goto/16 :goto_0

    :cond_7
    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->blSizeLookup:[[I

    aget-object v0, v0, v6

    aget v2, v0, v6

    move v0, p0

    move v1, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/vp9/CodedBlock;->read(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Lorg/jcodec/codecs/vpx/vp9/CodedBlock;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {p0, v11, v9}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->saveAboveSizes(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;)V

    invoke-static {p1, v11, v9}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->saveLeftSizes(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;)V

    add-int v12, v7, v11

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileWidth()I

    move-result v0

    if-ge v12, v0, :cond_8

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->blSizeLookup:[[I

    aget-object v0, v0, v6

    aget v2, v0, v6

    move v0, v12

    move v1, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/vp9/CodedBlock;->read(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Lorg/jcodec/codecs/vpx/vp9/CodedBlock;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v12, v11, v9}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->saveAboveSizes(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;)V

    :cond_8
    add-int/2addr v8, v11

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileHeight()I

    move-result v0

    if-ge v8, v0, :cond_9

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->blSizeLookup:[[I

    aget-object v0, v0, v6

    aget v2, v0, v6

    move v0, p0

    move v1, v8

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/vp9/CodedBlock;->read(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Lorg/jcodec/codecs/vpx/vp9/CodedBlock;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v8, v11, v9}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->saveLeftSizes(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;)V

    :cond_9
    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileWidth()I

    move-result v0

    if-ge v12, v0, :cond_a

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileHeight()I

    move-result v0

    if-ge v8, v0, :cond_a

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->blSizeLookup:[[I

    aget-object v0, v0, v6

    aget v2, v0, v6

    move v0, v12

    move v1, v8

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/vp9/CodedBlock;->read(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Lorg/jcodec/codecs/vpx/vp9/CodedBlock;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    :goto_0
    return-void
.end method

.method private static readPartition(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 3

    invoke-static {p0, p1, p2, p5}, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->calcPartitionContext(IIILorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v0

    invoke-virtual {p4, v0}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getPartitionProbs(I)[I

    move-result-object p4

    const/4 v0, 0x1

    shl-int p2, v0, p2

    shr-int/2addr p2, v0

    add-int/2addr p0, p2

    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileWidth()I

    move-result v1

    const/4 v2, 0x0

    if-ge p0, v1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    add-int/2addr p1, p2

    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileHeight()I

    move-result p2

    if-ge p1, p2, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    const/4 p0, 0x3

    return p0

    :cond_2
    if-eqz p0, :cond_4

    aget p0, p4, v2

    invoke-virtual {p3, p0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result p0

    if-ne p0, v0, :cond_3

    const/4 v2, 0x2

    :cond_3
    return v2

    :cond_4
    if-eqz p1, :cond_6

    aget p0, p4, v0

    invoke-virtual {p3, p0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result p0

    if-ne p0, v0, :cond_5

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    :goto_2
    return v0

    :cond_6
    sget-object p0, Lorg/jcodec/codecs/vpx/vp9/Consts;->TREE_PARTITION:[I

    invoke-virtual {p3, p0, p4}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result p0

    return p0
.end method

.method private static saveAboveSizes(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;)V
    .locals 3

    const/4 v0, 0x1

    shl-int/2addr v0, p1

    invoke-virtual {p2}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAbovePartitionSizes()[I

    move-result-object p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    add-int v2, p0, v1

    aput p1, p2, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static saveLeftSizes(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;)V
    .locals 3

    const/4 v0, 0x1

    shl-int/2addr v0, p1

    invoke-virtual {p2}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getLeftPartitionSizes()[I

    move-result-object p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    rem-int/lit8 v2, p0, 0x8

    add-int/2addr v2, v1

    aput p1, p2, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public getCodedBlocks()[Lorg/jcodec/codecs/vpx/vp9/CodedBlock;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/CodedSuperBlock;->codedBlocks:[Lorg/jcodec/codecs/vpx/vp9/CodedBlock;

    return-object v0
.end method
