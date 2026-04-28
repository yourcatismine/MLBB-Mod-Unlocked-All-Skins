.class public Lorg/jcodec/codecs/h264/encode/MotionEstimator;
.super Ljava/lang/Object;
.source "MotionEstimator.java"


# instance fields
.field private maxSearchRange:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/codecs/h264/encode/MotionEstimator;->maxSearchRange:I

    return-void
.end method

.method private sad([BI[BII)I
    .locals 7

    mul-int p5, p5, p2

    add-int/2addr p5, p4

    const/4 p4, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x10

    if-ge v0, v3, :cond_1

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_0

    aget-byte v5, p1, p5

    aget-byte v6, p3, v2

    sub-int/2addr v5, v6

    invoke-static {v5}, Lorg/jcodec/common/tools/MathUtil;->abs(I)I

    move-result v5

    add-int/2addr v1, v5

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 p5, p5, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, p2, -0x10

    add-int/2addr p5, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method


# virtual methods
.method public estimate(Lorg/jcodec/common/model/Picture;[BIIII)[I
    .locals 21

    move-object/from16 v6, p0

    move-object/from16 v0, p1

    iget v1, v6, Lorg/jcodec/codecs/h264/encode/MotionEstimator;->maxSearchRange:I

    mul-int/lit8 v2, v1, 0x2

    add-int/lit8 v2, v2, 0x10

    mul-int/lit8 v3, v1, 0x2

    add-int/lit8 v3, v3, 0x10

    mul-int v2, v2, v3

    new-array v15, v2, [B

    shl-int/lit8 v2, p3, 0x4

    shl-int/lit8 v3, p4, 0x4

    sub-int v1, v2, v1

    const/4 v5, 0x0

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v10

    iget v1, v6, Lorg/jcodec/codecs/h264/encode/MotionEstimator;->maxSearchRange:I

    sub-int v1, v3, v1

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v11

    iget v1, v6, Lorg/jcodec/codecs/h264/encode/MotionEstimator;->maxSearchRange:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x10

    invoke-virtual {v0, v5}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget v4, v6, Lorg/jcodec/codecs/h264/encode/MotionEstimator;->maxSearchRange:I

    add-int/2addr v4, v3

    add-int/lit8 v4, v4, 0x10

    invoke-virtual {v0, v5}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->min(II)I

    move-result v4

    sub-int v16, v2, v10

    sub-int v17, v3, v11

    sub-int v18, v1, v10

    sub-int v19, v4, v11

    invoke-virtual {v0, v5}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v7

    invoke-virtual {v0, v5}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v8

    invoke-virtual {v0, v5}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v9

    move-object v12, v15

    move/from16 v13, v18

    move/from16 v14, v19

    invoke-static/range {v7 .. v14}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->takeSafe([BIIII[BII)V

    move-object/from16 v0, p0

    move-object v1, v15

    move/from16 v2, v18

    move-object/from16 v3, p2

    move/from16 v4, v16

    const/4 v7, 0x0

    move/from16 v5, v17

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/h264/encode/MotionEstimator;->sad([BI[BII)I

    move-result v0

    move v8, v0

    move/from16 v10, v16

    move/from16 v11, v17

    const/4 v9, 0x0

    :goto_0
    iget v0, v6, Lorg/jcodec/codecs/h264/encode/MotionEstimator;->maxSearchRange:I

    const/4 v12, 0x1

    if-ge v9, v0, :cond_8

    if-lez v10, :cond_0

    add-int/lit8 v4, v10, -0x1

    move-object/from16 v0, p0

    move-object v1, v15

    move/from16 v2, v18

    move-object/from16 v3, p2

    move v5, v11

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/h264/encode/MotionEstimator;->sad([BI[BII)I

    move-result v0

    move v14, v0

    goto :goto_1

    :cond_0
    const v14, 0x7fffffff

    :goto_1
    add-int/lit8 v0, v18, -0x1

    if-ge v10, v0, :cond_1

    add-int/lit8 v4, v10, 0x1

    move-object/from16 v0, p0

    move-object v1, v15

    move/from16 v2, v18

    move-object/from16 v3, p2

    move v5, v11

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/h264/encode/MotionEstimator;->sad([BI[BII)I

    move-result v0

    move v5, v0

    goto :goto_2

    :cond_1
    const v5, 0x7fffffff

    :goto_2
    if-lez v11, :cond_2

    add-int/lit8 v20, v11, -0x1

    move-object/from16 v0, p0

    move-object v1, v15

    move/from16 v2, v18

    move-object/from16 v3, p2

    move v4, v10

    move v13, v5

    move/from16 v5, v20

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/h264/encode/MotionEstimator;->sad([BI[BII)I

    move-result v0

    move v5, v0

    goto :goto_3

    :cond_2
    move v13, v5

    const v5, 0x7fffffff

    :goto_3
    add-int/lit8 v0, v19, -0x1

    if-ge v11, v0, :cond_3

    add-int/lit8 v20, v11, 0x1

    move-object/from16 v0, p0

    move-object v1, v15

    move/from16 v2, v18

    move-object/from16 v3, p2

    move v4, v10

    move v12, v5

    move/from16 v5, v20

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/h264/encode/MotionEstimator;->sad([BI[BII)I

    move-result v0

    goto :goto_4

    :cond_3
    move v12, v5

    const v0, 0x7fffffff

    :goto_4
    invoke-static {v14, v13}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v1, v12}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-le v0, v8, :cond_4

    goto :goto_6

    :cond_4
    if-ne v14, v0, :cond_5

    add-int/lit8 v10, v10, -0x1

    goto :goto_5

    :cond_5
    if-ne v13, v0, :cond_6

    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    :cond_6
    if-ne v12, v0, :cond_7

    add-int/lit8 v11, v11, -0x1

    goto :goto_5

    :cond_7
    add-int/lit8 v11, v11, 0x1

    :goto_5
    add-int/lit8 v9, v9, 0x1

    move v8, v0

    goto/16 :goto_0

    :cond_8
    :goto_6
    const/4 v0, 0x2

    new-array v1, v0, [I

    sub-int v10, v10, v16

    shl-int/lit8 v2, v10, 0x2

    aput v2, v1, v7

    sub-int v11, v11, v17

    shl-int/lit8 v0, v11, 0x2

    const/4 v2, 0x1

    aput v0, v1, v2

    return-object v1
.end method
