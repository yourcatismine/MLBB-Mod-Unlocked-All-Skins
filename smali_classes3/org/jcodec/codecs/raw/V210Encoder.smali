.class public Lorg/jcodec/codecs/raw/V210Encoder;
.super Ljava/lang/Object;
.source "V210Encoder.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static final clip(B)I
    .locals 2

    add-int/lit16 p0, p0, 0x80

    shl-int/lit8 p0, p0, 0x2

    const/16 v0, 0x8

    const/16 v1, 0x3fb

    invoke-static {p0, v0, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p0

    return p0
.end method


# virtual methods
.method public encodeFrame(Ljava/nio/ByteBuffer;Lorg/jcodec/common/model/Picture;)Ljava/nio/ByteBuffer;
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p2

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x2f

    div-int/lit8 v3, v3, 0x30

    mul-int/lit8 v3, v3, 0x30

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v4

    new-array v5, v3, [B

    shr-int/lit8 v6, v3, 0x1

    new-array v7, v6, [B

    new-array v6, v6, [B

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_0
    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v12

    if-ge v8, v12, :cond_1

    aget-object v12, v4, v2

    invoke-virtual {v0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v13

    invoke-static {v12, v9, v5, v2, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v12, 0x1

    aget-object v13, v4, v12

    invoke-virtual {v0, v12}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v14

    invoke-static {v13, v10, v7, v2, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v13, 0x2

    aget-object v14, v4, v13

    invoke-virtual {v0, v13}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v15

    invoke-static {v14, v11, v6, v2, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_1
    if-ge v14, v3, :cond_0

    add-int/lit8 v17, v15, 0x1

    aget-byte v15, v6, v15

    invoke-static {v15}, Lorg/jcodec/codecs/raw/V210Encoder;->clip(B)I

    move-result v15

    shl-int/lit8 v15, v15, 0x14

    or-int/2addr v15, v2

    add-int/lit8 v18, v14, 0x1

    aget-byte v14, v5, v14

    invoke-static {v14}, Lorg/jcodec/codecs/raw/V210Encoder;->clip(B)I

    move-result v14

    shl-int/lit8 v14, v14, 0xa

    or-int/2addr v14, v15

    add-int/lit8 v15, v16, 0x1

    aget-byte v16, v7, v16

    invoke-static/range {v16 .. v16}, Lorg/jcodec/codecs/raw/V210Encoder;->clip(B)I

    move-result v16

    or-int v14, v14, v16

    invoke-virtual {v1, v14}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v14, v18, 0x1

    aget-byte v16, v5, v18

    invoke-static/range {v16 .. v16}, Lorg/jcodec/codecs/raw/V210Encoder;->clip(B)I

    move-result v16

    or-int/lit8 v16, v16, 0x0

    add-int/lit8 v18, v14, 0x1

    aget-byte v14, v5, v14

    invoke-static {v14}, Lorg/jcodec/codecs/raw/V210Encoder;->clip(B)I

    move-result v14

    shl-int/lit8 v14, v14, 0x14

    or-int v14, v16, v14

    add-int/lit8 v16, v15, 0x1

    aget-byte v15, v7, v15

    invoke-static {v15}, Lorg/jcodec/codecs/raw/V210Encoder;->clip(B)I

    move-result v15

    shl-int/lit8 v15, v15, 0xa

    or-int/2addr v14, v15

    invoke-virtual {v1, v14}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v14, v16, 0x1

    aget-byte v15, v7, v16

    invoke-static {v15}, Lorg/jcodec/codecs/raw/V210Encoder;->clip(B)I

    move-result v15

    shl-int/lit8 v15, v15, 0x14

    or-int/2addr v15, v2

    add-int/lit8 v16, v18, 0x1

    aget-byte v18, v5, v18

    invoke-static/range {v18 .. v18}, Lorg/jcodec/codecs/raw/V210Encoder;->clip(B)I

    move-result v18

    shl-int/lit8 v18, v18, 0xa

    or-int v15, v15, v18

    add-int/lit8 v18, v17, 0x1

    aget-byte v17, v6, v17

    invoke-static/range {v17 .. v17}, Lorg/jcodec/codecs/raw/V210Encoder;->clip(B)I

    move-result v17

    or-int v15, v15, v17

    invoke-virtual {v1, v15}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v15, v16, 0x1

    aget-byte v16, v5, v16

    invoke-static/range {v16 .. v16}, Lorg/jcodec/codecs/raw/V210Encoder;->clip(B)I

    move-result v16

    or-int/lit8 v16, v16, 0x0

    add-int/lit8 v17, v15, 0x1

    aget-byte v15, v5, v15

    invoke-static {v15}, Lorg/jcodec/codecs/raw/V210Encoder;->clip(B)I

    move-result v15

    shl-int/lit8 v15, v15, 0x14

    or-int v15, v16, v15

    add-int/lit8 v16, v18, 0x1

    aget-byte v18, v6, v18

    invoke-static/range {v18 .. v18}, Lorg/jcodec/codecs/raw/V210Encoder;->clip(B)I

    move-result v18

    shl-int/lit8 v18, v18, 0xa

    or-int v15, v15, v18

    invoke-virtual {v1, v15}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move/from16 v15, v16

    move/from16 v16, v14

    move/from16 v14, v17

    goto/16 :goto_1

    :cond_0
    invoke-virtual {v0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v14

    add-int/2addr v9, v14

    invoke-virtual {v0, v12}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v12

    add-int/2addr v10, v12

    invoke-virtual {v0, v13}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v12

    add-int/2addr v11, v12

    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-object v1
.end method
