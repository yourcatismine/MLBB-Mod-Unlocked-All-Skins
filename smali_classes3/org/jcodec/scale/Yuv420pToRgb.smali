.class public Lorg/jcodec/scale/Yuv420pToRgb;
.super Ljava/lang/Object;
.source "Yuv420pToRgb.java"

# interfaces
.implements Lorg/jcodec/scale/Transform;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static YUV420pToRGBH2H(BBBBBBI[B[BII)V
    .locals 3

    const/4 v0, 0x1

    shl-int v1, v0, p9

    shl-int/lit8 v2, v1, 0x8

    sub-int/2addr v2, v0

    shr-int/lit8 v0, v1, 0x1

    add-int/lit16 p0, p0, 0x80

    shl-int/2addr p0, p6

    add-int/2addr p0, p1

    add-int/lit8 p0, p0, -0x40

    add-int/lit16 p2, p2, 0x80

    shl-int p1, p2, p6

    add-int/2addr p1, p3

    add-int/lit16 p1, p1, -0x200

    add-int/lit16 p4, p4, 0x80

    shl-int p2, p4, p6

    add-int/2addr p2, p5

    add-int/lit16 p2, p2, -0x200

    mul-int/lit16 p0, p0, 0x12a

    mul-int/lit16 p3, p2, 0x199

    add-int/2addr p3, p0

    add-int/lit16 p3, p3, 0x80

    shr-int/lit8 p3, p3, 0x8

    const/4 p4, 0x0

    invoke-static {p3, p4, v2}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p3

    mul-int/lit8 p5, p1, 0x64

    sub-int p5, p0, p5

    mul-int/lit16 p2, p2, 0xd0

    sub-int/2addr p5, p2

    add-int/lit16 p5, p5, 0x80

    shr-int/lit8 p2, p5, 0x8

    invoke-static {p2, p4, v2}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p2

    mul-int/lit16 p1, p1, 0x204

    add-int/2addr p0, p1

    add-int/lit16 p0, p0, 0x80

    shr-int/lit8 p0, p0, 0x8

    invoke-static {p0, p4, v2}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p0

    add-int p1, p3, v0

    shr-int/2addr p1, p9

    const/16 p5, 0xff

    invoke-static {p1, p4, p5}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p1

    add-int/lit8 p6, p1, -0x80

    int-to-byte p6, p6

    aput-byte p6, p7, p10

    shl-int/2addr p1, p9

    sub-int/2addr p3, p1

    int-to-byte p1, p3

    aput-byte p1, p8, p10

    add-int p1, p2, v0

    shr-int/2addr p1, p9

    invoke-static {p1, p4, p5}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p1

    add-int/lit8 p3, p10, 0x1

    add-int/lit8 p6, p1, -0x80

    int-to-byte p6, p6

    aput-byte p6, p7, p3

    shl-int/2addr p1, p9

    sub-int/2addr p2, p1

    int-to-byte p1, p2

    aput-byte p1, p8, p3

    add-int/2addr v0, p0

    shr-int p1, v0, p9

    invoke-static {p1, p4, p5}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p1

    add-int/lit8 p10, p10, 0x2

    add-int/lit8 p2, p1, -0x80

    int-to-byte p2, p2

    aput-byte p2, p7, p10

    shl-int/2addr p1, p9

    sub-int/2addr p0, p1

    int-to-byte p0, p0

    aput-byte p0, p8, p10

    return-void
.end method

.method public static YUV420pToRGBN2N(BBB[BI)V
    .locals 2

    add-int/lit8 p0, p0, 0x70

    mul-int/lit16 p0, p0, 0x12a

    mul-int/lit16 v0, p2, 0x199

    add-int/2addr v0, p0

    add-int/lit16 v0, v0, 0x80

    shr-int/lit8 v0, v0, 0x8

    mul-int/lit8 v1, p1, 0x64

    sub-int v1, p0, v1

    mul-int/lit16 p2, p2, 0xd0

    sub-int/2addr v1, p2

    add-int/lit16 v1, v1, 0x80

    shr-int/lit8 p2, v1, 0x8

    mul-int/lit16 p1, p1, 0x204

    add-int/2addr p0, p1

    add-int/lit16 p0, p0, 0x80

    shr-int/lit8 p0, p0, 0x8

    const/4 p1, 0x0

    const/16 v1, 0xff

    invoke-static {v0, p1, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v0

    add-int/lit8 v0, v0, -0x80

    int-to-byte v0, v0

    aput-byte v0, p3, p4

    add-int/lit8 v0, p4, 0x1

    invoke-static {p2, p1, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p2

    add-int/lit8 p2, p2, -0x80

    int-to-byte p2, p2

    aput-byte p2, p3, v0

    add-int/lit8 p4, p4, 0x2

    invoke-static {p0, p1, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p0

    add-int/lit8 p0, p0, -0x80

    int-to-byte p0, p0

    aput-byte p0, p3, p4

    return-void
.end method


# virtual methods
.method public final transform(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;)V
    .locals 30

    move-object/from16 v0, p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v4

    const/4 v5, 0x2

    invoke-virtual {v0, v5}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v6

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getLowBits()[[B

    move-result-object v7

    const/4 v8, 0x0

    if-eqz v7, :cond_0

    aget-object v9, v7, v1

    aget-object v10, v7, v3

    aget-object v5, v7, v5

    move-object/from16 v7, p2

    goto :goto_0

    :cond_0
    move-object/from16 v7, p2

    move-object v5, v8

    move-object v9, v5

    move-object v10, v9

    :goto_0
    invoke-virtual {v7, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v15

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getLowBits()[[B

    move-result-object v11

    if-nez v11, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getLowBits()[[B

    move-result-object v8

    aget-object v8, v8, v1

    :goto_1
    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->isHiBD()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->isHiBD()Z

    move-result v11

    if-eqz v11, :cond_2

    const/16 v22, 0x1

    goto :goto_2

    :cond_2
    const/16 v22, 0x0

    :goto_2
    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getLowBitsNum()I

    move-result v0

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getLowBitsNum()I

    move-result v23

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v24

    const/4 v11, 0x0

    const/4 v14, 0x0

    const/16 v25, 0x0

    :goto_3
    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v12

    shr-int/2addr v12, v3

    if-ge v14, v12, :cond_6

    move/from16 v26, v11

    const/4 v13, 0x0

    :goto_4
    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v11

    shr-int/2addr v11, v3

    if-ge v13, v11, :cond_4

    shl-int/lit8 v11, v13, 0x1

    if-eqz v22, :cond_3

    add-int v27, v25, v11

    aget-byte v11, v2, v27

    aget-byte v12, v9, v27

    aget-byte v16, v4, v26

    aget-byte v17, v10, v26

    aget-byte v18, v6, v26

    aget-byte v19, v5, v26

    mul-int/lit8 v21, v27, 0x3

    move/from16 v28, v13

    move/from16 v13, v16

    move/from16 v29, v14

    move/from16 v14, v17

    move-object/from16 p1, v15

    move/from16 v15, v18

    move/from16 v16, v19

    move/from16 v17, v0

    move-object/from16 v18, p1

    move-object/from16 v19, v8

    move/from16 v20, v23

    invoke-static/range {v11 .. v21}, Lorg/jcodec/scale/Yuv420pToRgb;->YUV420pToRGBH2H(BBBBBBI[B[BII)V

    add-int/lit8 v11, v27, 0x1

    aget-byte v12, v2, v11

    aget-byte v13, v9, v11

    aget-byte v14, v4, v26

    aget-byte v15, v10, v26

    aget-byte v16, v6, v26

    aget-byte v17, v5, v26

    mul-int/lit8 v21, v11, 0x3

    move v11, v12

    move v12, v13

    move v13, v14

    move v14, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v0

    invoke-static/range {v11 .. v21}, Lorg/jcodec/scale/Yuv420pToRgb;->YUV420pToRGBH2H(BBBBBBI[B[BII)V

    add-int v27, v27, v24

    aget-byte v11, v2, v27

    aget-byte v12, v9, v27

    aget-byte v13, v4, v26

    aget-byte v14, v10, v26

    aget-byte v15, v6, v26

    aget-byte v16, v5, v26

    mul-int/lit8 v21, v27, 0x3

    invoke-static/range {v11 .. v21}, Lorg/jcodec/scale/Yuv420pToRgb;->YUV420pToRGBH2H(BBBBBBI[B[BII)V

    add-int/lit8 v27, v27, 0x1

    aget-byte v11, v2, v27

    aget-byte v12, v9, v27

    aget-byte v13, v4, v26

    aget-byte v14, v10, v26

    aget-byte v15, v6, v26

    aget-byte v16, v5, v26

    mul-int/lit8 v21, v27, 0x3

    invoke-static/range {v11 .. v21}, Lorg/jcodec/scale/Yuv420pToRgb;->YUV420pToRGBH2H(BBBBBBI[B[BII)V

    move-object/from16 v1, p1

    goto :goto_5

    :cond_3
    move/from16 v28, v13

    move/from16 v29, v14

    move-object/from16 p1, v15

    add-int v11, v25, v11

    aget-byte v12, v2, v11

    aget-byte v13, v4, v26

    aget-byte v14, v6, v26

    mul-int/lit8 v15, v11, 0x3

    move-object/from16 v1, p1

    invoke-static {v12, v13, v14, v1, v15}, Lorg/jcodec/scale/Yuv420pToRgb;->YUV420pToRGBN2N(BBB[BI)V

    add-int/lit8 v12, v11, 0x1

    aget-byte v13, v2, v12

    aget-byte v14, v4, v26

    aget-byte v15, v6, v26

    mul-int/lit8 v12, v12, 0x3

    invoke-static {v13, v14, v15, v1, v12}, Lorg/jcodec/scale/Yuv420pToRgb;->YUV420pToRGBN2N(BBB[BI)V

    add-int v11, v11, v24

    aget-byte v12, v2, v11

    aget-byte v13, v4, v26

    aget-byte v14, v6, v26

    mul-int/lit8 v15, v11, 0x3

    invoke-static {v12, v13, v14, v1, v15}, Lorg/jcodec/scale/Yuv420pToRgb;->YUV420pToRGBN2N(BBB[BI)V

    add-int/2addr v11, v3

    aget-byte v12, v2, v11

    aget-byte v13, v4, v26

    aget-byte v14, v6, v26

    mul-int/lit8 v11, v11, 0x3

    invoke-static {v12, v13, v14, v1, v11}, Lorg/jcodec/scale/Yuv420pToRgb;->YUV420pToRGBN2N(BBB[BI)V

    :goto_5
    add-int/lit8 v26, v26, 0x1

    add-int/lit8 v13, v28, 0x1

    move-object v15, v1

    move/from16 v14, v29

    const/4 v1, 0x0

    goto/16 :goto_4

    :cond_4
    move/from16 v29, v14

    move-object v1, v15

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v11

    and-int/2addr v11, v3

    if-eqz v11, :cond_5

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v11

    sub-int/2addr v11, v3

    add-int v11, v25, v11

    aget-byte v12, v2, v11

    aget-byte v13, v4, v26

    aget-byte v14, v6, v26

    mul-int/lit8 v15, v11, 0x3

    invoke-static {v12, v13, v14, v1, v15}, Lorg/jcodec/scale/Yuv420pToRgb;->YUV420pToRGBN2N(BBB[BI)V

    add-int v11, v11, v24

    aget-byte v12, v2, v11

    aget-byte v13, v4, v26

    aget-byte v14, v6, v26

    mul-int/lit8 v11, v11, 0x3

    invoke-static {v12, v13, v14, v1, v11}, Lorg/jcodec/scale/Yuv420pToRgb;->YUV420pToRGBN2N(BBB[BI)V

    add-int/lit8 v26, v26, 0x1

    :cond_5
    move/from16 v11, v26

    mul-int/lit8 v12, v24, 0x2

    add-int v25, v25, v12

    add-int/lit8 v14, v29, 0x1

    move-object v15, v1

    const/4 v1, 0x0

    goto/16 :goto_3

    :cond_6
    move-object v1, v15

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v0

    and-int/2addr v0, v3

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    :goto_6
    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v5

    shr-int/2addr v5, v3

    if-ge v0, v5, :cond_7

    shl-int/lit8 v5, v0, 0x1

    add-int v5, v25, v5

    aget-byte v8, v2, v5

    aget-byte v9, v4, v11

    aget-byte v10, v6, v11

    mul-int/lit8 v12, v5, 0x3

    invoke-static {v8, v9, v10, v1, v12}, Lorg/jcodec/scale/Yuv420pToRgb;->YUV420pToRGBN2N(BBB[BI)V

    add-int/2addr v5, v3

    aget-byte v8, v2, v5

    aget-byte v9, v4, v11

    aget-byte v10, v6, v11

    mul-int/lit8 v5, v5, 0x3

    invoke-static {v8, v9, v10, v1, v5}, Lorg/jcodec/scale/Yuv420pToRgb;->YUV420pToRGBN2N(BBB[BI)V

    add-int/lit8 v11, v11, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_7
    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v0

    and-int/2addr v0, v3

    if-eqz v0, :cond_8

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v0

    sub-int/2addr v0, v3

    add-int v25, v25, v0

    aget-byte v0, v2, v25

    aget-byte v2, v4, v11

    aget-byte v3, v6, v11

    mul-int/lit8 v4, v25, 0x3

    invoke-static {v0, v2, v3, v1, v4}, Lorg/jcodec/scale/Yuv420pToRgb;->YUV420pToRGBN2N(BBB[BI)V

    :cond_8
    return-void
.end method
