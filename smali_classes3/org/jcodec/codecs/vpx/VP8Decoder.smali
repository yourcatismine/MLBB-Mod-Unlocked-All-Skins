.class public Lorg/jcodec/codecs/vpx/VP8Decoder;
.super Lorg/jcodec/common/VideoDecoder;
.source "VP8Decoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;
    }
.end annotation


# instance fields
.field private modeLoopFilterDeltas:[I

.field private refLoopFilterDeltas:[I

.field private segmentationMap:[[B


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/jcodec/common/VideoDecoder;-><init>()V

    sget v0, Lorg/jcodec/codecs/vpx/VP8Util;->MAX_REF_LF_DELTAS:I

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jcodec/codecs/vpx/VP8Decoder;->refLoopFilterDeltas:[I

    sget v0, Lorg/jcodec/codecs/vpx/VP8Util;->MAX_MODE_LF_DELTAS:I

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jcodec/codecs/vpx/VP8Decoder;->modeLoopFilterDeltas:[I

    return-void
.end method

.method private edgeEmu(III)I
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    return p1

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lorg/jcodec/codecs/vpx/VP8Decoder;->edgeEmuTm(III)I

    move-result p1

    return p1

    :cond_1
    if-nez p2, :cond_2

    const/4 p1, 0x0

    :cond_2
    return p1

    :cond_3
    if-nez p3, :cond_4

    const/4 p1, 0x0

    :cond_4
    return p1
.end method

.method private edgeEmuTm(III)I
    .locals 0

    if-nez p2, :cond_1

    if-eqz p3, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1

    :cond_1
    if-eqz p3, :cond_2

    goto :goto_1

    :cond_2
    const/4 p1, 0x2

    :goto_1
    return p1
.end method

.method public static printHexByte(B)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    and-int/lit16 p0, p0, 0xff

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static probe(Ljava/nio/ByteBuffer;)I
    .locals 2

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x9d

    if-ne v0, v1, :cond_0

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    const/16 v0, 0x2a

    if-ne p0, v0, :cond_0

    const/16 p0, 0x64

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private updateSegmentation(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;
    .locals 8

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v0

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    const/4 v1, 0x4

    new-array v3, v1, [I

    new-array v4, v1, [I

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v5

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v1, :cond_2

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v7

    if-eqz v7, :cond_1

    const/4 v7, 0x7

    invoke-virtual {p1, v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    move-result v7

    aput v7, v3, v6

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v7

    if-eqz v7, :cond_0

    aget v7, v3, v6

    neg-int v7, v7

    goto :goto_1

    :cond_0
    aget v7, v3, v6

    :goto_1
    aput v7, v3, v6

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    const/4 v6, 0x0

    :goto_2
    if-ge v6, v1, :cond_6

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v7

    if-eqz v7, :cond_4

    const/4 v7, 0x6

    invoke-virtual {p1, v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    move-result v7

    aput v7, v4, v6

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v7

    if-eqz v7, :cond_3

    aget v7, v4, v6

    neg-int v7, v7

    goto :goto_3

    :cond_3
    aget v7, v4, v6

    :goto_3
    aput v7, v4, v6

    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_5
    const/4 v3, 0x0

    move-object v4, v3

    const/4 v5, 0x0

    :cond_6
    const/4 v1, 0x3

    new-array v6, v1, [I

    if-eqz v0, :cond_8

    :goto_4
    if-ge v2, v1, :cond_8

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    move-result v0

    aput v0, v6, v2

    goto :goto_5

    :cond_7
    const/16 v0, 0xff

    aput v0, v6, v2

    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_8
    new-instance p1, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;

    invoke-direct {p1, v6, v3, v4, v5}, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;-><init>([I[I[II)V

    return-object p1
.end method


# virtual methods
.method public decodeFrame(Ljava/nio/ByteBuffer;[[B)Lorg/jcodec/common/model/Picture;
    .locals 39

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x3

    new-array v3, v2, [B

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lorg/jcodec/codecs/vpx/VP8Util;->getBitInBytes([BI)I

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    const/4 v7, 0x0

    if-nez v5, :cond_1

    return-object v7

    :cond_1
    invoke-static {v3, v6, v2}, Lorg/jcodec/codecs/vpx/VP8Util;->getBitsInBytes([BII)I

    const/4 v8, 0x4

    invoke-static {v3, v8}, Lorg/jcodec/codecs/vpx/VP8Util;->getBitInBytes([BI)I

    const/4 v9, 0x5

    const/16 v10, 0x13

    invoke-static {v3, v9, v10}, Lorg/jcodec/codecs/vpx/VP8Util;->getBitsInBytes([BII)I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v9

    invoke-static {v9}, Lorg/jcodec/codecs/vpx/VP8Decoder;->printHexByte(B)Ljava/lang/String;

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v9

    invoke-static {v9}, Lorg/jcodec/codecs/vpx/VP8Decoder;->printHexByte(B)Ljava/lang/String;

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v9

    invoke-static {v9}, Lorg/jcodec/codecs/vpx/VP8Decoder;->printHexByte(B)Ljava/lang/String;

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v9

    and-int/lit16 v9, v9, 0xff

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v10

    and-int/lit16 v10, v10, 0xff

    const/16 v11, 0x8

    shl-int/2addr v10, v11

    or-int/2addr v9, v10

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v10

    and-int/lit16 v10, v10, 0xff

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v12

    and-int/lit16 v12, v12, 0xff

    shl-int/2addr v12, v11

    or-int/2addr v10, v12

    and-int/lit16 v9, v9, 0x3fff

    and-int/lit16 v10, v10, 0x3fff

    invoke-static {v10}, Lorg/jcodec/codecs/vpx/VP8Util;->getMacroblockCount(I)I

    move-result v12

    invoke-static {v9}, Lorg/jcodec/codecs/vpx/VP8Util;->getMacroblockCount(I)I

    move-result v13

    iget-object v14, v0, Lorg/jcodec/codecs/vpx/VP8Decoder;->segmentationMap:[[B

    const/4 v15, 0x2

    if-nez v14, :cond_2

    new-array v14, v15, [I

    aput v13, v14, v6

    aput v12, v14, v4

    sget-object v7, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v14}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [[B

    iput-object v7, v0, Lorg/jcodec/codecs/vpx/VP8Decoder;->segmentationMap:[[B

    :cond_2
    add-int/lit8 v7, v12, 0x2

    add-int/lit8 v14, v13, 0x2

    new-array v8, v15, [I

    aput v14, v8, v6

    aput v7, v8, v4

    const-class v11, Lorg/jcodec/codecs/vpx/Macroblock;

    invoke-static {v11, v8}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [[Lorg/jcodec/codecs/vpx/Macroblock;

    const/4 v11, 0x0

    :goto_1
    if-ge v11, v7, :cond_4

    const/4 v15, 0x0

    :goto_2
    if-ge v15, v14, :cond_3

    aget-object v18, v8, v11

    new-instance v6, Lorg/jcodec/codecs/vpx/Macroblock;

    invoke-direct {v6, v11, v15}, Lorg/jcodec/codecs/vpx/Macroblock;-><init>(II)V

    aput-object v6, v18, v15

    add-int/lit8 v15, v15, 0x1

    const/4 v6, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v11, v11, 0x1

    const/4 v6, 0x1

    const/4 v15, 0x2

    goto :goto_1

    :cond_4
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    new-instance v7, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;

    invoke-direct {v7, v1, v4}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;-><init>(Ljava/nio/ByteBuffer;I)V

    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v11

    if-eqz v11, :cond_6

    invoke-direct {v0, v7}, Lorg/jcodec/codecs/vpx/VP8Decoder;->updateSegmentation(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;

    move-result-object v14

    const/4 v15, 0x0

    :goto_3
    if-ge v15, v12, :cond_7

    :goto_4
    if-ge v4, v13, :cond_5

    add-int/lit8 v16, v15, 0x1

    aget-object v16, v8, v16

    add-int/lit8 v20, v4, 0x1

    aget-object v2, v16, v20

    iget-object v1, v0, Lorg/jcodec/codecs/vpx/VP8Decoder;->segmentationMap:[[B

    aget-object v1, v1, v15

    aget-byte v1, v1, v4

    iput v1, v2, Lorg/jcodec/codecs/vpx/Macroblock;->segment:I

    move-object/from16 v1, p1

    move/from16 v4, v20

    const/4 v2, 0x3

    goto :goto_4

    :cond_5
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v1, p1

    const/4 v2, 0x3

    const/4 v4, 0x0

    goto :goto_3

    :cond_6
    const/4 v14, 0x0

    :cond_7
    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v1

    const/4 v2, 0x6

    invoke-virtual {v7, v2}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    move-result v4

    if-nez v4, :cond_8

    const/4 v1, 0x0

    :goto_5
    const/4 v15, 0x3

    goto :goto_6

    :cond_8
    if-lez v1, :cond_9

    const/4 v1, 0x1

    goto :goto_5

    :cond_9
    const/4 v1, 0x2

    goto :goto_5

    :goto_6
    invoke-virtual {v7, v15}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    move-result v2

    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v15

    move/from16 v20, v9

    const/4 v9, 0x1

    if-ne v15, v9, :cond_10

    move/from16 v21, v10

    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v10

    if-ne v10, v9, :cond_f

    const/4 v9, 0x0

    :goto_7
    sget v10, Lorg/jcodec/codecs/vpx/VP8Util;->MAX_REF_LF_DELTAS:I

    if-ge v9, v10, :cond_c

    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v10

    if-lez v10, :cond_a

    iget-object v10, v0, Lorg/jcodec/codecs/vpx/VP8Decoder;->refLoopFilterDeltas:[I

    move/from16 v22, v2

    const/4 v2, 0x6

    invoke-virtual {v7, v2}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    move-result v23

    aput v23, v10, v9

    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v2

    if-lez v2, :cond_b

    iget-object v2, v0, Lorg/jcodec/codecs/vpx/VP8Decoder;->refLoopFilterDeltas:[I

    aget v10, v2, v9

    mul-int/lit8 v10, v10, -0x1

    aput v10, v2, v9

    goto :goto_8

    :cond_a
    move/from16 v22, v2

    :cond_b
    :goto_8
    add-int/lit8 v9, v9, 0x1

    move/from16 v2, v22

    goto :goto_7

    :cond_c
    move/from16 v22, v2

    const/4 v2, 0x0

    :goto_9
    sget v9, Lorg/jcodec/codecs/vpx/VP8Util;->MAX_MODE_LF_DELTAS:I

    if-ge v2, v9, :cond_11

    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v9

    if-lez v9, :cond_d

    iget-object v9, v0, Lorg/jcodec/codecs/vpx/VP8Decoder;->modeLoopFilterDeltas:[I

    const/4 v10, 0x6

    invoke-virtual {v7, v10}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    move-result v16

    aput v16, v9, v2

    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v9

    if-lez v9, :cond_e

    iget-object v9, v0, Lorg/jcodec/codecs/vpx/VP8Decoder;->modeLoopFilterDeltas:[I

    aget v16, v9, v2

    mul-int/lit8 v16, v16, -0x1

    aput v16, v9, v2

    goto :goto_a

    :cond_d
    const/4 v10, 0x6

    :cond_e
    :goto_a
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_f
    move/from16 v22, v2

    goto :goto_b

    :cond_10
    move/from16 v22, v2

    move/from16 v21, v10

    :cond_11
    :goto_b
    const/4 v2, 0x2

    invoke-virtual {v7, v2}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    move-result v9

    const/4 v2, 0x0

    invoke-static {v2, v9}, Lorg/jcodec/common/Assert;->assertEquals(II)V

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->limit()I

    add-int/2addr v3, v6

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    new-instance v3, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;

    invoke-direct {v3, v6, v2}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;-><init>(Ljava/nio/ByteBuffer;I)V

    const/4 v2, 0x7

    invoke-virtual {v7, v2}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    move-result v2

    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v6

    if-lez v6, :cond_12

    invoke-static {v7}, Lorg/jcodec/codecs/vpx/VP8Util;->delta(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)I

    move-result v6

    goto :goto_c

    :cond_12
    const/4 v6, 0x0

    :goto_c
    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v9

    if-lez v9, :cond_13

    invoke-static {v7}, Lorg/jcodec/codecs/vpx/VP8Util;->delta(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)I

    move-result v9

    goto :goto_d

    :cond_13
    const/4 v9, 0x0

    :goto_d
    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v10

    if-lez v10, :cond_14

    invoke-static {v7}, Lorg/jcodec/codecs/vpx/VP8Util;->delta(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)I

    move-result v10

    goto :goto_e

    :cond_14
    const/4 v10, 0x0

    :goto_e
    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v16

    if-lez v16, :cond_15

    invoke-static {v7}, Lorg/jcodec/codecs/vpx/VP8Util;->delta(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)I

    move-result v16

    goto :goto_f

    :cond_15
    const/16 v16, 0x0

    :goto_f
    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v23

    if-lez v23, :cond_16

    invoke-static {v7}, Lorg/jcodec/codecs/vpx/VP8Util;->delta(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;)I

    move-result v23

    move/from16 v30, v23

    goto :goto_10

    :cond_16
    const/16 v30, 0x0

    :goto_10
    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    new-instance v31, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;

    move-object/from16 v23, v31

    move/from16 v24, v2

    move/from16 v25, v6

    move/from16 v26, v9

    move/from16 v27, v10

    move/from16 v28, v16

    move/from16 v29, v30

    invoke-direct/range {v23 .. v29}, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;-><init>(IIIIII)V

    move/from16 v32, v5

    invoke-static {}, Lorg/jcodec/codecs/vpx/VP8Util;->getDefaultCoefProbs()[[[[I

    move-result-object v5

    move/from16 v33, v1

    move-object/from16 p1, v3

    const/4 v1, 0x0

    :goto_11
    sget v3, Lorg/jcodec/codecs/vpx/VP8Util;->BLOCK_TYPES:I

    if-ge v1, v3, :cond_1b

    move/from16 v34, v4

    const/4 v3, 0x0

    :goto_12
    sget v4, Lorg/jcodec/codecs/vpx/VP8Util;->COEF_BANDS:I

    if-ge v3, v4, :cond_1a

    move/from16 v35, v15

    const/4 v4, 0x0

    :goto_13
    sget v15, Lorg/jcodec/codecs/vpx/VP8Util;->PREV_COEF_CONTEXTS:I

    if-ge v4, v15, :cond_19

    const/4 v15, 0x0

    :goto_14
    sget v23, Lorg/jcodec/codecs/vpx/VP8Util;->MAX_ENTROPY_TOKENS:I

    move/from16 v36, v10

    const/16 v19, 0x1

    add-int/lit8 v10, v23, -0x1

    if-ge v15, v10, :cond_18

    sget-object v10, Lorg/jcodec/codecs/vpx/VP8Util;->vp8CoefUpdateProbs:[[[[I

    aget-object v10, v10, v1

    aget-object v10, v10, v3

    aget-object v10, v10, v4

    aget v10, v10, v15

    invoke-virtual {v7, v10}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result v10

    if-lez v10, :cond_17

    const/16 v10, 0x8

    invoke-virtual {v7, v10}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    move-result v23

    aget-object v10, v5, v1

    aget-object v10, v10, v3

    aget-object v10, v10, v4

    aput v23, v10, v15

    :cond_17
    add-int/lit8 v15, v15, 0x1

    move/from16 v10, v36

    goto :goto_14

    :cond_18
    add-int/lit8 v4, v4, 0x1

    move/from16 v10, v36

    goto :goto_13

    :cond_19
    move/from16 v36, v10

    add-int/lit8 v3, v3, 0x1

    move/from16 v15, v35

    goto :goto_12

    :cond_1a
    move/from16 v36, v10

    move/from16 v35, v15

    add-int/lit8 v1, v1, 0x1

    move/from16 v4, v34

    goto :goto_11

    :cond_1b
    move/from16 v34, v4

    move/from16 v36, v10

    move/from16 v35, v15

    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v1

    const/4 v3, 0x1

    invoke-static {v3, v1}, Lorg/jcodec/common/Assert;->assertEquals(II)V

    const/16 v3, 0x8

    invoke-virtual {v7, v3}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->decodeInt(I)I

    move-result v3

    const/4 v4, 0x0

    :goto_15
    if-ge v4, v12, :cond_2d

    const/4 v10, 0x0

    :goto_16
    if-ge v10, v13, :cond_2c

    add-int/lit8 v15, v4, 0x1

    aget-object v15, v8, v15

    add-int/lit8 v17, v10, 0x1

    aget-object v15, v15, v17

    if-eqz v11, :cond_1c

    if-eqz v14, :cond_1c

    invoke-static {v14}, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->access$000(Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;)[I

    move-result-object v23

    if-eqz v23, :cond_1c

    move-object/from16 v37, v5

    sget-object v5, Lorg/jcodec/codecs/vpx/VP8Util;->segmentTree:[I

    move/from16 v38, v13

    invoke-static {v14}, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->access$000(Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;)[I

    move-result-object v13

    invoke-virtual {v7, v5, v13}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result v5

    iput v5, v15, Lorg/jcodec/codecs/vpx/Macroblock;->segment:I

    iget-object v5, v0, Lorg/jcodec/codecs/vpx/VP8Decoder;->segmentationMap:[[B

    aget-object v5, v5, v4

    iget v13, v15, Lorg/jcodec/codecs/vpx/Macroblock;->segment:I

    int-to-byte v13, v13

    aput-byte v13, v5, v10

    goto :goto_17

    :cond_1c
    move-object/from16 v37, v5

    move/from16 v38, v13

    :goto_17
    if-eqz v11, :cond_1e

    if-eqz v14, :cond_1e

    invoke-static {v14}, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->access$100(Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;)[I

    move-result-object v5

    if-eqz v5, :cond_1e

    invoke-static {v14}, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->access$200(Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;)I

    move-result v5

    if-eqz v5, :cond_1d

    invoke-static {v14}, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->access$100(Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;)[I

    move-result-object v5

    iget v13, v15, Lorg/jcodec/codecs/vpx/Macroblock;->segment:I

    aget v5, v5, v13

    goto :goto_18

    :cond_1d
    invoke-static {v14}, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->access$100(Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;)[I

    move-result-object v5

    iget v13, v15, Lorg/jcodec/codecs/vpx/Macroblock;->segment:I

    aget v5, v5, v13

    add-int/2addr v5, v2

    :goto_18
    move/from16 v24, v5

    new-instance v31, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;

    move-object/from16 v23, v31

    move/from16 v25, v6

    move/from16 v26, v9

    move/from16 v27, v36

    move/from16 v28, v16

    move/from16 v29, v30

    invoke-direct/range {v23 .. v29}, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;-><init>(IIIIII)V

    :cond_1e
    move-object/from16 v5, v31

    iput-object v5, v15, Lorg/jcodec/codecs/vpx/Macroblock;->quants:Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;

    if-eqz v35, :cond_1f

    iget-object v13, v0, Lorg/jcodec/codecs/vpx/VP8Decoder;->refLoopFilterDeltas:[I

    move/from16 v24, v2

    const/4 v2, 0x0

    aget v13, v13, v2

    add-int v13, v34, v13

    move-object/from16 v25, v5

    const/16 v5, 0x3f

    invoke-static {v13, v2, v5}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v13

    iput v13, v15, Lorg/jcodec/codecs/vpx/Macroblock;->filterLevel:I

    move/from16 v2, v34

    goto :goto_19

    :cond_1f
    move/from16 v24, v2

    move-object/from16 v25, v5

    move/from16 v2, v34

    iput v2, v15, Lorg/jcodec/codecs/vpx/Macroblock;->filterLevel:I

    :goto_19
    if-eqz v11, :cond_21

    if-eqz v14, :cond_21

    invoke-static {v14}, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->access$300(Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;)[I

    move-result-object v5

    if-eqz v5, :cond_21

    invoke-static {v14}, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->access$200(Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;)I

    move-result v5

    if-eqz v5, :cond_20

    invoke-static {v14}, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->access$300(Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;)[I

    move-result-object v5

    iget v13, v15, Lorg/jcodec/codecs/vpx/Macroblock;->segment:I

    aget v5, v5, v13

    iput v5, v15, Lorg/jcodec/codecs/vpx/Macroblock;->filterLevel:I

    goto :goto_1a

    :cond_20
    iget v5, v15, Lorg/jcodec/codecs/vpx/Macroblock;->filterLevel:I

    invoke-static {v14}, Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;->access$300(Lorg/jcodec/codecs/vpx/VP8Decoder$SegmentBasedAdjustments;)[I

    move-result-object v13

    move/from16 v26, v6

    iget v6, v15, Lorg/jcodec/codecs/vpx/Macroblock;->segment:I

    aget v6, v13, v6

    add-int/2addr v5, v6

    iput v5, v15, Lorg/jcodec/codecs/vpx/Macroblock;->filterLevel:I

    iget v5, v15, Lorg/jcodec/codecs/vpx/Macroblock;->filterLevel:I

    const/4 v6, 0x0

    const/16 v13, 0x3f

    invoke-static {v5, v6, v13}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v5

    iput v5, v15, Lorg/jcodec/codecs/vpx/Macroblock;->filterLevel:I

    goto :goto_1b

    :cond_21
    :goto_1a
    move/from16 v26, v6

    const/4 v6, 0x0

    :goto_1b
    if-lez v1, :cond_22

    invoke-virtual {v7, v3}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result v5

    iput v5, v15, Lorg/jcodec/codecs/vpx/Macroblock;->skipCoeff:I

    :cond_22
    sget-object v5, Lorg/jcodec/codecs/vpx/VP8Util;->keyFrameYModeTree:[I

    sget-object v13, Lorg/jcodec/codecs/vpx/VP8Util;->keyFrameYModeProb:[I

    invoke-virtual {v7, v5, v13}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result v5

    iput v5, v15, Lorg/jcodec/codecs/vpx/Macroblock;->lumaMode:I

    iget v5, v15, Lorg/jcodec/codecs/vpx/Macroblock;->lumaMode:I

    const/4 v13, 0x4

    if-ne v5, v13, :cond_25

    const/4 v5, 0x0

    :goto_1c
    if-ge v5, v13, :cond_24

    const/4 v10, 0x0

    :goto_1d
    if-ge v10, v13, :cond_23

    iget-object v13, v15, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v13, v13, v5

    aget-object v13, v13, v10

    sget-object v6, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->Y1:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-virtual {v13, v6, v8}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->getAbove(Lorg/jcodec/codecs/vpx/VP8Util$PLANE;[[Lorg/jcodec/codecs/vpx/Macroblock;)Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    move-result-object v6

    move/from16 v23, v1

    sget-object v1, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->Y1:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-virtual {v13, v1, v8}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->getLeft(Lorg/jcodec/codecs/vpx/VP8Util$PLANE;[[Lorg/jcodec/codecs/vpx/Macroblock;)Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    move-result-object v1

    move/from16 v27, v3

    sget-object v3, Lorg/jcodec/codecs/vpx/VP8Util$SubblockConstants;->subblockModeTree:[I

    sget-object v28, Lorg/jcodec/codecs/vpx/VP8Util$SubblockConstants;->keyFrameSubblockModeProb:[[[I

    iget v6, v6, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->mode:I

    aget-object v6, v28, v6

    iget v1, v1, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->mode:I

    aget-object v1, v6, v1

    invoke-virtual {v7, v3, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result v1

    iput v1, v13, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->mode:I

    add-int/lit8 v10, v10, 0x1

    move/from16 v1, v23

    move/from16 v3, v27

    const/4 v6, 0x0

    const/4 v13, 0x4

    goto :goto_1d

    :cond_23
    move/from16 v23, v1

    move/from16 v27, v3

    add-int/lit8 v5, v5, 0x1

    const/4 v6, 0x0

    const/4 v13, 0x4

    goto :goto_1c

    :cond_24
    move/from16 v23, v1

    move/from16 v27, v3

    const/4 v5, 0x3

    const/4 v10, 0x4

    goto :goto_22

    :cond_25
    move/from16 v23, v1

    move/from16 v27, v3

    iget v1, v15, Lorg/jcodec/codecs/vpx/Macroblock;->lumaMode:I

    if-eqz v1, :cond_29

    const/4 v3, 0x1

    if-eq v1, v3, :cond_28

    const/4 v5, 0x2

    if-eq v1, v5, :cond_27

    const/4 v5, 0x3

    if-eq v1, v5, :cond_26

    goto :goto_1e

    :cond_26
    const/4 v1, 0x1

    goto :goto_1f

    :cond_27
    const/4 v5, 0x3

    const/4 v1, 0x3

    goto :goto_1f

    :cond_28
    const/4 v5, 0x3

    const/4 v1, 0x2

    goto :goto_1f

    :cond_29
    const/4 v3, 0x1

    const/4 v5, 0x3

    :goto_1e
    const/4 v1, 0x0

    :goto_1f
    iget v6, v15, Lorg/jcodec/codecs/vpx/Macroblock;->lumaMode:I

    invoke-direct {v0, v6, v10, v4}, Lorg/jcodec/codecs/vpx/VP8Decoder;->edgeEmu(III)I

    move-result v6

    iput v6, v15, Lorg/jcodec/codecs/vpx/Macroblock;->lumaMode:I

    const/4 v6, 0x0

    const/4 v10, 0x4

    :goto_20
    if-ge v6, v10, :cond_2b

    const/4 v13, 0x0

    :goto_21
    if-ge v13, v10, :cond_2a

    iget-object v3, v15, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v3, v3, v13

    aget-object v3, v3, v6

    iput v1, v3, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->mode:I

    add-int/lit8 v13, v13, 0x1

    const/4 v3, 0x1

    goto :goto_21

    :cond_2a
    add-int/lit8 v6, v6, 0x1

    const/4 v3, 0x1

    goto :goto_20

    :cond_2b
    :goto_22
    sget-object v1, Lorg/jcodec/codecs/vpx/VP8Util;->vp8UVModeTree:[I

    sget-object v3, Lorg/jcodec/codecs/vpx/VP8Util;->vp8KeyFrameUVModeProb:[I

    invoke-virtual {v7, v1, v3}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result v1

    iput v1, v15, Lorg/jcodec/codecs/vpx/Macroblock;->chromaMode:I

    move/from16 v34, v2

    move/from16 v10, v17

    move/from16 v1, v23

    move/from16 v2, v24

    move-object/from16 v31, v25

    move/from16 v6, v26

    move/from16 v3, v27

    move-object/from16 v5, v37

    move/from16 v13, v38

    goto/16 :goto_16

    :cond_2c
    move/from16 v23, v1

    move/from16 v24, v2

    move/from16 v27, v3

    move-object/from16 v37, v5

    move/from16 v26, v6

    move/from16 v38, v13

    move/from16 v2, v34

    const/4 v5, 0x3

    const/4 v10, 0x4

    add-int/lit8 v4, v4, 0x1

    move/from16 v2, v24

    move-object/from16 v5, v37

    goto/16 :goto_15

    :cond_2d
    move-object/from16 v37, v5

    move/from16 v38, v13

    move/from16 v2, v34

    const/4 v1, 0x0

    :goto_23
    if-ge v1, v12, :cond_2f

    move/from16 v4, v38

    const/4 v3, 0x0

    :goto_24
    if-ge v3, v4, :cond_2e

    add-int/lit8 v5, v1, 0x1

    aget-object v5, v8, v5

    add-int/lit8 v3, v3, 0x1

    aget-object v5, v5, v3

    move-object/from16 v6, p1

    move-object/from16 v7, v37

    invoke-virtual {v5, v8, v6, v7}, Lorg/jcodec/codecs/vpx/Macroblock;->decodeMacroBlock([[Lorg/jcodec/codecs/vpx/Macroblock;Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[[[[I)V

    invoke-virtual {v5, v8}, Lorg/jcodec/codecs/vpx/Macroblock;->dequantMacroBlock([[Lorg/jcodec/codecs/vpx/Macroblock;)V

    goto :goto_24

    :cond_2e
    move-object/from16 v6, p1

    move-object/from16 v7, v37

    add-int/lit8 v1, v1, 0x1

    move/from16 v38, v4

    goto :goto_23

    :cond_2f
    if-lez v33, :cond_30

    if-eqz v2, :cond_30

    move/from16 v1, v33

    const/4 v2, 0x2

    if-ne v1, v2, :cond_30

    move/from16 v1, v22

    move/from16 v4, v32

    invoke-static {v8, v1, v4}, Lorg/jcodec/codecs/vpx/FilterUtil;->loopFilterUV([[Lorg/jcodec/codecs/vpx/Macroblock;IZ)V

    invoke-static {v8, v1, v4}, Lorg/jcodec/codecs/vpx/FilterUtil;->loopFilterY([[Lorg/jcodec/codecs/vpx/Macroblock;IZ)V

    :cond_30
    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    move-object/from16 v2, p2

    move/from16 v3, v20

    move/from16 v4, v21

    invoke-static {v3, v4, v2, v1}, Lorg/jcodec/common/model/Picture;->createPicture(II[[BLorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v1

    invoke-static {v3}, Lorg/jcodec/codecs/vpx/VP8Util;->getMacroblockCount(I)I

    move-result v2

    invoke-static {v4}, Lorg/jcodec/codecs/vpx/VP8Util;->getMacroblockCount(I)I

    move-result v3

    const/4 v4, 0x0

    :goto_25
    if-ge v4, v3, :cond_32

    const/4 v5, 0x0

    :goto_26
    if-ge v5, v2, :cond_31

    add-int/lit8 v6, v4, 0x1

    aget-object v6, v8, v6

    add-int/lit8 v7, v5, 0x1

    aget-object v6, v6, v7

    invoke-virtual {v6, v4, v5, v1}, Lorg/jcodec/codecs/vpx/Macroblock;->put(IILorg/jcodec/common/model/Picture;)V

    move v5, v7

    goto :goto_26

    :cond_31
    add-int/lit8 v4, v4, 0x1

    goto :goto_25

    :cond_32
    return-object v1
.end method

.method public getCodecMeta(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoCodecMeta;
    .locals 2

    const/4 v0, 0x6

    invoke-static {p1, v0}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p1, v1

    and-int/lit16 v0, v0, 0x3fff

    and-int/lit16 p1, p1, 0x3fff

    new-instance v1, Lorg/jcodec/common/model/Size;

    invoke-direct {v1, v0, p1}, Lorg/jcodec/common/model/Size;-><init>(II)V

    sget-object p1, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v1, p1}, Lorg/jcodec/common/VideoCodecMeta;->createSimpleVideoCodecMeta(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/VideoCodecMeta;

    move-result-object p1

    return-object p1
.end method
