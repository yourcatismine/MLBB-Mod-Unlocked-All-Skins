.class public Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;
.super Ljava/lang/Object;
.source "MPEG4Interpolator.java"


# static fields
.field private static qpi:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x110

    new-array v0, v0, [B

    sput-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final fulpel16x16([B[BIIIII)V
    .locals 7

    const/16 v0, 0x10

    const/4 v1, 0x0

    if-ltz p2, :cond_2

    if-ltz p3, :cond_2

    add-int/lit8 v2, p4, -0x10

    if-gt p2, v2, :cond_2

    add-int/lit8 v2, p5, -0x10

    if-le p3, v2, :cond_0

    goto :goto_2

    :cond_0
    mul-int p3, p3, p6

    add-int/2addr p3, p2

    const/4 p2, 0x0

    :goto_0
    if-ge p2, v0, :cond_4

    const/4 p4, 0x0

    :goto_1
    if-ge p4, v0, :cond_1

    shl-int/lit8 p5, p2, 0x4

    add-int/2addr p5, p4

    mul-int v2, p2, p6

    add-int/2addr v2, p4

    add-int/2addr v2, p3

    aget-byte v2, p1, v2

    aput-byte v2, p0, p5

    add-int/lit8 p4, p4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    const/4 v2, 0x0

    :goto_3
    if-ge v2, v0, :cond_4

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v0, :cond_3

    add-int v4, p3, v2

    add-int/lit8 v5, p5, -0x1

    invoke-static {v4, v1, v5}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v4

    add-int v5, p2, v3

    add-int/lit8 v6, p4, -0x1

    invoke-static {v5, v1, v6}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v5

    shl-int/lit8 v6, v2, 0x4

    add-int/2addr v6, v3

    mul-int v4, v4, p6

    add-int/2addr v4, v5

    aget-byte v4, p1, v4

    aput-byte v4, p0, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_4
    return-void
.end method

.method public static final fulpel8x8([BII[BIIIII)V
    .locals 7

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-ltz p4, :cond_2

    if-ltz p5, :cond_2

    add-int/lit8 v2, p6, -0x8

    if-gt p4, v2, :cond_2

    add-int/lit8 v2, p7, -0x8

    if-le p5, v2, :cond_0

    goto :goto_2

    :cond_0
    mul-int p5, p5, p8

    add-int/2addr p5, p4

    const/4 p4, 0x0

    :goto_0
    if-ge p4, v0, :cond_4

    const/4 p6, 0x0

    :goto_1
    if-ge p6, v0, :cond_1

    add-int p7, p1, p6

    add-int v2, p5, p6

    aget-byte v2, p3, v2

    aput-byte v2, p0, p7

    add-int/lit8 p6, p6, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 p4, p4, 0x1

    add-int/2addr p1, p2

    add-int/2addr p5, p8

    goto :goto_0

    :cond_2
    :goto_2
    const/4 v2, 0x0

    :goto_3
    if-ge v2, v0, :cond_4

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v0, :cond_3

    add-int v4, p5, v2

    add-int/lit8 v5, p7, -0x1

    invoke-static {v4, v1, v5}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v4

    add-int v5, p4, v3

    add-int/lit8 v6, p6, -0x1

    invoke-static {v5, v1, v6}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v5

    add-int v6, p1, v3

    mul-int v4, v4, p8

    add-int/2addr v4, v5

    aget-byte v4, p3, v4

    aput-byte v4, p0, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 v2, v2, 0x1

    add-int/2addr p1, p2

    goto :goto_3

    :cond_4
    return-void
.end method

.method private static final horzMiddle16([B[BIIIIIII)V
    .locals 17

    move/from16 v0, p2

    move/from16 v1, p3

    move/from16 v2, p6

    const/4 v3, 0x3

    const/16 v4, 0x8

    const/4 v5, 0x4

    const/16 v6, 0x7f

    const/16 v7, -0x80

    const/4 v8, 0x0

    if-ltz v0, :cond_5

    if-ltz v1, :cond_5

    add-int/lit8 v9, p4, -0x11

    if-gt v0, v9, :cond_5

    sub-int v9, p5, v2

    if-le v1, v9, :cond_0

    goto/16 :goto_5

    :cond_0
    mul-int v1, v1, p7

    add-int/2addr v1, v0

    const/4 v0, 0x0

    const/4 v9, 0x0

    :goto_0
    if-ge v0, v2, :cond_a

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v5, :cond_2

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_2
    add-int/lit8 v14, v10, 0x5

    if-ge v11, v14, :cond_1

    sget-object v14, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    aget-object v14, v14, v10

    aget v14, v14, v11

    add-int v15, v1, v11

    aget-byte v15, p1, v15

    mul-int v14, v14, v15

    add-int/2addr v12, v14

    sget-object v14, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    aget-object v14, v14, v10

    aget v14, v14, v11

    add-int/lit8 v15, v1, 0x10

    sub-int/2addr v15, v11

    aget-byte v15, p1, v15

    mul-int v14, v14, v15

    add-int/2addr v13, v14

    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_1
    add-int v11, v9, v10

    add-int/lit8 v12, v12, 0x10

    sub-int v12, v12, p8

    shr-int/lit8 v12, v12, 0x5

    invoke-static {v12, v7, v6}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v12

    int-to-byte v12, v12

    aput-byte v12, p0, v11

    add-int/lit8 v11, v9, 0xf

    sub-int/2addr v11, v10

    add-int/lit8 v13, v13, 0x10

    sub-int v13, v13, p8

    shr-int/lit8 v12, v13, 0x5

    invoke-static {v12, v7, v6}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v12

    int-to-byte v12, v12

    aput-byte v12, p0, v11

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_2
    const/4 v10, 0x0

    :goto_3
    if-ge v10, v4, :cond_4

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_4
    if-ge v11, v4, :cond_3

    sget-object v13, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    aget-object v13, v13, v3

    aget v13, v13, v11

    add-int v14, v1, v11

    add-int/2addr v14, v10

    add-int/lit8 v14, v14, 0x1

    aget-byte v14, p1, v14

    mul-int v13, v13, v14

    add-int/2addr v12, v13

    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    :cond_3
    add-int v11, v9, v10

    add-int/2addr v11, v5

    add-int/lit8 v12, v12, 0x10

    sub-int v12, v12, p8

    shr-int/lit8 v12, v12, 0x5

    invoke-static {v12, v7, v6}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v12

    int-to-byte v12, v12

    aput-byte v12, p0, v11

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_4
    add-int v1, v1, p7

    add-int/lit8 v9, v9, 0x10

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    :goto_5
    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_6
    if-ge v9, v2, :cond_a

    add-int v11, v1, v9

    add-int/lit8 v12, p5, -0x1

    invoke-static {v11, v8, v12}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v11

    mul-int v11, v11, p7

    const/4 v12, 0x0

    :goto_7
    if-ge v12, v5, :cond_7

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_8
    add-int/lit8 v5, v12, 0x5

    if-ge v13, v5, :cond_6

    add-int v5, v0, v13

    add-int/lit8 v3, p4, -0x1

    invoke-static {v5, v8, v3}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v5

    add-int/2addr v5, v11

    add-int/lit8 v16, v0, 0x10

    sub-int v4, v16, v13

    invoke-static {v4, v8, v3}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v3

    add-int/2addr v3, v11

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    aget-object v4, v4, v12

    aget v4, v4, v13

    aget-byte v5, p1, v5

    mul-int v4, v4, v5

    add-int/2addr v14, v4

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    aget-object v4, v4, v12

    aget v4, v4, v13

    aget-byte v3, p1, v3

    mul-int v4, v4, v3

    add-int/2addr v15, v4

    add-int/lit8 v13, v13, 0x1

    const/4 v3, 0x3

    const/16 v4, 0x8

    const/4 v5, 0x4

    goto :goto_8

    :cond_6
    add-int v3, v10, v12

    add-int/lit8 v14, v14, 0x10

    sub-int v14, v14, p8

    shr-int/lit8 v4, v14, 0x5

    invoke-static {v4, v7, v6}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, p0, v3

    add-int/lit8 v3, v10, 0xf

    sub-int/2addr v3, v12

    add-int/lit8 v15, v15, 0x10

    sub-int v15, v15, p8

    shr-int/lit8 v4, v15, 0x5

    invoke-static {v4, v7, v6}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, p0, v3

    add-int/lit8 v12, v12, 0x1

    const/4 v3, 0x3

    const/16 v4, 0x8

    const/4 v5, 0x4

    goto :goto_7

    :cond_7
    const/4 v3, 0x0

    :goto_9
    if-ge v3, v4, :cond_9

    const/4 v5, 0x0

    const/4 v12, 0x0

    :goto_a
    if-ge v5, v4, :cond_8

    add-int v13, v0, v5

    add-int/2addr v13, v3

    add-int/lit8 v13, v13, 0x1

    add-int/lit8 v14, p4, -0x1

    invoke-static {v13, v8, v14}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v13

    add-int/2addr v13, v11

    sget-object v14, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    const/4 v15, 0x3

    aget-object v14, v14, v15

    aget v14, v14, v5

    aget-byte v13, p1, v13

    mul-int v14, v14, v13

    add-int/2addr v12, v14

    add-int/lit8 v5, v5, 0x1

    goto :goto_a

    :cond_8
    const/4 v15, 0x3

    add-int v5, v10, v3

    const/4 v13, 0x4

    add-int/2addr v5, v13

    add-int/lit8 v12, v12, 0x10

    sub-int v12, v12, p8

    shr-int/lit8 v12, v12, 0x5

    invoke-static {v12, v7, v6}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v12

    int-to-byte v12, v12

    aput-byte v12, p0, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_9
    const/4 v13, 0x4

    const/4 v15, 0x3

    add-int/lit8 v10, v10, 0x10

    add-int/lit8 v9, v9, 0x1

    const/4 v3, 0x3

    const/4 v5, 0x4

    goto/16 :goto_6

    :cond_a
    return-void
.end method

.method private static final horzMiddle8([BI[BIIIIIII)V
    .locals 17

    move/from16 v0, p3

    move/from16 v1, p4

    move/from16 v2, p7

    const/4 v3, 0x4

    const/16 v4, 0x7f

    const/16 v5, -0x80

    const/4 v6, 0x0

    if-ltz v0, :cond_3

    if-ltz v1, :cond_3

    add-int/lit8 v7, p5, -0x9

    if-gt v0, v7, :cond_3

    sub-int v7, p6, v2

    if-le v1, v7, :cond_0

    goto :goto_3

    :cond_0
    mul-int v1, v1, p8

    add-int/2addr v1, v0

    move/from16 v0, p1

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v2, :cond_6

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v3, :cond_2

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_2
    add-int/lit8 v12, v8, 0x5

    if-ge v9, v12, :cond_1

    sget-object v12, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    aget-object v12, v12, v8

    aget v12, v12, v9

    add-int v13, v1, v9

    aget-byte v13, p2, v13

    mul-int v12, v12, v13

    add-int/2addr v10, v12

    sget-object v12, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    aget-object v12, v12, v8

    aget v12, v12, v9

    add-int/lit8 v13, v1, 0x8

    sub-int/2addr v13, v9

    aget-byte v13, p2, v13

    mul-int v12, v12, v13

    add-int/2addr v11, v12

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_1
    add-int v9, v0, v8

    add-int/lit8 v10, v10, 0x10

    sub-int v10, v10, p9

    shr-int/lit8 v10, v10, 0x5

    invoke-static {v10, v5, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v10

    int-to-byte v10, v10

    aput-byte v10, p0, v9

    add-int/lit8 v9, v0, 0x7

    sub-int/2addr v9, v8

    add-int/lit8 v11, v11, 0x10

    sub-int v11, v11, p9

    shr-int/lit8 v10, v11, 0x5

    invoke-static {v10, v5, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v10

    int-to-byte v10, v10

    aput-byte v10, p0, v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_2
    add-int v1, v1, p8

    add-int/lit8 v0, v0, 0x10

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_3
    :goto_3
    move/from16 v7, p1

    const/4 v8, 0x0

    :goto_4
    if-ge v8, v2, :cond_6

    const/4 v9, 0x0

    :goto_5
    if-ge v9, v3, :cond_5

    add-int v10, v1, v8

    add-int/lit8 v11, p6, -0x1

    invoke-static {v10, v6, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v10

    mul-int v10, v10, p8

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_6
    add-int/lit8 v14, v9, 0x5

    if-ge v11, v14, :cond_4

    add-int v14, v0, v11

    add-int/lit8 v15, p5, -0x1

    invoke-static {v14, v6, v15}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v14

    add-int/lit8 v16, v0, 0x8

    sub-int v3, v16, v11

    invoke-static {v3, v6, v15}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v3

    sget-object v15, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    aget-object v15, v15, v9

    aget v15, v15, v11

    add-int/2addr v14, v10

    aget-byte v14, p2, v14

    mul-int v15, v15, v14

    add-int/2addr v12, v15

    sget-object v14, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    aget-object v14, v14, v9

    aget v14, v14, v11

    add-int/2addr v3, v10

    aget-byte v3, p2, v3

    mul-int v14, v14, v3

    add-int/2addr v13, v14

    add-int/lit8 v11, v11, 0x1

    const/4 v3, 0x4

    goto :goto_6

    :cond_4
    add-int v3, v7, v9

    add-int/lit8 v12, v12, 0x10

    sub-int v12, v12, p9

    shr-int/lit8 v10, v12, 0x5

    invoke-static {v10, v5, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v10

    int-to-byte v10, v10

    aput-byte v10, p0, v3

    add-int/lit8 v3, v7, 0x7

    sub-int/2addr v3, v9

    add-int/lit8 v13, v13, 0x10

    sub-int v13, v13, p9

    shr-int/lit8 v10, v13, 0x5

    invoke-static {v10, v5, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v10

    int-to-byte v10, v10

    aput-byte v10, p0, v3

    add-int/lit8 v9, v9, 0x1

    const/4 v3, 0x4

    goto :goto_5

    :cond_5
    add-int/lit8 v7, v7, 0x10

    add-int/lit8 v8, v8, 0x1

    const/4 v3, 0x4

    goto :goto_4

    :cond_6
    return-void
.end method

.method public static final interpolate16x16Planar([B[BIIIIIIIZ)V
    .locals 18

    const/4 v1, 0x0

    const/16 v2, 0x10

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    invoke-static/range {v0 .. v11}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8Planar([BII[BIIIIIIIZ)V

    const/16 v4, 0x8

    const/16 v5, 0x10

    add-int/lit8 v0, p2, 0x8

    move-object/from16 v3, p0

    move-object/from16 v6, p1

    move v7, v0

    move/from16 v8, p3

    move/from16 v9, p4

    move/from16 v10, p5

    move/from16 v11, p6

    move/from16 v12, p7

    move/from16 v13, p8

    move/from16 v14, p9

    invoke-static/range {v3 .. v14}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8Planar([BII[BIIIIIIIZ)V

    const/16 v7, 0x80

    const/16 v8, 0x10

    add-int/lit8 v1, p3, 0x8

    move-object/from16 v6, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move v11, v1

    move/from16 v12, p4

    move/from16 v13, p5

    move/from16 v14, p6

    move/from16 v15, p7

    move/from16 v16, p8

    move/from16 v17, p9

    invoke-static/range {v6 .. v17}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8Planar([BII[BIIIIIIIZ)V

    const/16 v7, 0x88

    move v10, v0

    invoke-static/range {v6 .. v17}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8Planar([BII[BIIIIIIIZ)V

    return-void
.end method

.method public static final interpolate16x16QP([B[BIIIIIIIZ)V
    .locals 13

    mul-int/lit8 v0, p2, 0x4

    add-int v0, v0, p6

    mul-int/lit8 v1, p3, 0x4

    add-int v1, v1, p7

    and-int/lit8 v2, p6, 0x3

    and-int/lit8 v3, p7, 0x3

    shl-int/lit8 v3, v3, 0x2

    or-int/2addr v2, v3

    div-int/lit8 v3, v0, 0x4

    if-gez v0, :cond_0

    and-int/lit8 v0, v0, 0x3

    if-eqz v0, :cond_0

    add-int/lit8 v3, v3, -0x1

    :cond_0
    div-int/lit8 v0, v1, 0x4

    if-gez v1, :cond_1

    and-int/lit8 v1, v1, 0x3

    if-eqz v1, :cond_1

    add-int/lit8 v0, v0, -0x1

    :cond_1
    packed-switch v2, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v10, 0x11

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle16([B[BIIIIIII)V

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    add-int/lit8 v6, v3, 0x1

    const/16 v10, 0x11

    move-object v5, p1

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff([B[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x10

    const/16 v3, 0x10

    move-object p1, p0

    move-object p2, v0

    move/from16 p3, v1

    move/from16 p4, v2

    move/from16 p5, v3

    move/from16 p6, p9

    invoke-static/range {p1 .. p6}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle16Safe([B[BIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v1, 0x10

    const/16 v2, 0x10

    const/16 v3, 0x10

    move-object p1, v0

    move p2, v1

    move/from16 p3, v2

    move/from16 p4, v3

    move/from16 p5, p9

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOffSafe([B[BIIII)V

    goto/16 :goto_0

    :pswitch_1
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v10, 0x11

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle16([B[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x10

    const/16 v3, 0x10

    move-object p1, p0

    move-object p2, v0

    move/from16 p3, v1

    move/from16 p4, v2

    move/from16 p5, v3

    move/from16 p6, p9

    invoke-static/range {p1 .. p6}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle16Safe([B[BIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v1, 0x10

    const/16 v2, 0x10

    const/16 v3, 0x10

    move-object p1, v0

    move p2, v1

    move/from16 p3, v2

    move/from16 p4, v3

    move/from16 p5, p9

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOffSafe([B[BIIII)V

    goto/16 :goto_0

    :pswitch_2
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v10, 0x11

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle16([B[BIIIIIII)V

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v10, 0x11

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff([B[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x10

    const/16 v3, 0x10

    move-object p1, p0

    move-object p2, v0

    move/from16 p3, v1

    move/from16 p4, v2

    move/from16 p5, v3

    move/from16 p6, p9

    invoke-static/range {p1 .. p6}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle16Safe([B[BIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v1, 0x10

    const/16 v2, 0x10

    const/16 v3, 0x10

    move-object p1, v0

    move p2, v1

    move/from16 p3, v2

    move/from16 p4, v3

    move/from16 p5, p9

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOffSafe([B[BIIII)V

    goto/16 :goto_0

    :pswitch_3
    const/16 v10, 0x10

    move-object v4, p0

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle16([B[BIIIIIII)V

    add-int/lit8 v7, v0, 0x1

    const/16 v10, 0x10

    move-object v4, p0

    move-object v5, p1

    move v6, v3

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff([B[BIIIIIII)V

    goto/16 :goto_0

    :pswitch_4
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v10, 0x11

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle16([B[BIIIIIII)V

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    add-int/lit8 v6, v3, 0x1

    const/16 v10, 0x11

    move-object v5, p1

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff([B[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x10

    const/16 v3, 0x10

    move-object p1, v0

    move p2, v1

    move/from16 p3, v2

    move/from16 p4, v3

    move/from16 p5, p9

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle16Safe([B[BIIII)V

    goto/16 :goto_0

    :pswitch_5
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v10, 0x11

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle16([B[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x10

    const/16 v3, 0x10

    move-object p1, v0

    move p2, v1

    move/from16 p3, v2

    move/from16 p4, v3

    move/from16 p5, p9

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle16Safe([B[BIIII)V

    goto/16 :goto_0

    :pswitch_6
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v10, 0x11

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle16([B[BIIIIIII)V

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v10, 0x11

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff([B[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x10

    const/16 v3, 0x10

    move-object p1, v0

    move p2, v1

    move/from16 p3, v2

    move/from16 p4, v3

    move/from16 p5, p9

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle16Safe([B[BIIII)V

    goto/16 :goto_0

    :pswitch_7
    const/16 v10, 0x10

    move-object v4, p0

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle16([B[BIIIIIII)V

    goto/16 :goto_0

    :pswitch_8
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v10, 0x11

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle16([B[BIIIIIII)V

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    add-int/lit8 v6, v3, 0x1

    const/16 v10, 0x11

    move-object v5, p1

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff([B[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x10

    const/16 v3, 0x10

    move-object p1, p0

    move-object p2, v0

    move/from16 p3, v1

    move/from16 p4, v2

    move/from16 p5, v3

    move/from16 p6, p9

    invoke-static/range {p1 .. p6}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle16Safe([B[BIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x10

    const/16 v3, 0x10

    move-object p1, v0

    move p2, v1

    move/from16 p3, v2

    move/from16 p4, v3

    move/from16 p5, p9

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOffSafe([B[BIIII)V

    goto/16 :goto_0

    :pswitch_9
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v10, 0x11

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle16([B[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x10

    const/16 v3, 0x10

    move-object p1, p0

    move-object p2, v0

    move/from16 p3, v1

    move/from16 p4, v2

    move/from16 p5, v3

    move/from16 p6, p9

    invoke-static/range {p1 .. p6}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle16Safe([B[BIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x10

    const/16 v3, 0x10

    move-object p1, v0

    move p2, v1

    move/from16 p3, v2

    move/from16 p4, v3

    move/from16 p5, p9

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOffSafe([B[BIIII)V

    goto/16 :goto_0

    :pswitch_a
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v10, 0x11

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle16([B[BIIIIIII)V

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v10, 0x11

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff([B[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x10

    const/16 v3, 0x10

    move-object p1, p0

    move-object p2, v0

    move/from16 p3, v1

    move/from16 p4, v2

    move/from16 p5, v3

    move/from16 p6, p9

    invoke-static/range {p1 .. p6}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle16Safe([B[BIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x10

    const/16 v3, 0x10

    move-object p1, v0

    move p2, v1

    move/from16 p3, v2

    move/from16 p4, v3

    move/from16 p5, p9

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOffSafe([B[BIIII)V

    goto/16 :goto_0

    :pswitch_b
    const/16 v10, 0x10

    move-object v4, p0

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle16([B[BIIIIIII)V

    const/16 v10, 0x10

    move-object v4, p0

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff([B[BIIIIIII)V

    goto/16 :goto_0

    :pswitch_c
    const/16 v10, 0x10

    move-object v4, p0

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle16([B[BIIIIIII)V

    add-int/lit8 v6, v3, 0x1

    const/16 v10, 0x10

    move-object v4, p0

    move-object v5, p1

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff([B[BIIIIIII)V

    goto :goto_0

    :pswitch_d
    const/16 v10, 0x10

    move-object v4, p0

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle16([B[BIIIIIII)V

    goto :goto_0

    :pswitch_e
    const/16 v10, 0x10

    move-object v4, p0

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle16([B[BIIIIIII)V

    const/16 v10, 0x10

    move-object v4, p0

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff([B[BIIIIIII)V

    goto :goto_0

    :pswitch_f
    move-object v4, p0

    move-object v5, p1

    move v6, v3

    move v7, v0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p8

    invoke-static/range {v4 .. v10}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->fulpel16x16([B[BIIIII)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static final interpolate8PlanarVer([BII[BIIIIIZ)V
    .locals 14

    move/from16 v0, p4

    move/from16 v1, p5

    xor-int/lit8 v2, p9, 0x1

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-ltz v0, :cond_2

    if-ltz v1, :cond_2

    add-int/lit8 v5, p6, -0x8

    if-gt v0, v5, :cond_2

    add-int/lit8 v5, p7, -0x9

    if-le v1, v5, :cond_0

    goto :goto_2

    :cond_0
    mul-int v1, v1, p8

    add-int/2addr v1, v0

    move v0, p1

    const/4 v5, 0x0

    :goto_0
    mul-int/lit8 v6, p8, 0x8

    if-ge v5, v6, :cond_4

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v3, :cond_1

    add-int v7, v0, v6

    add-int v8, v1, v5

    add-int v9, v8, v6

    aget-byte v9, p3, v9

    add-int v8, v8, p8

    add-int/2addr v8, v6

    aget-byte v8, p3, v8

    add-int/2addr v9, v8

    add-int/2addr v9, v2

    shr-int/lit8 v8, v9, 0x1

    int-to-byte v8, v8

    aput-byte v8, p0, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    add-int v5, v5, p8

    add-int v0, v0, p2

    goto :goto_0

    :cond_2
    :goto_2
    move v5, p1

    const/4 v6, 0x0

    :goto_3
    if-ge v6, v3, :cond_4

    const/4 v7, 0x0

    :goto_4
    if-ge v7, v3, :cond_3

    add-int v8, v1, v6

    add-int/lit8 v9, p7, -0x1

    invoke-static {v8, v4, v9}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v10

    mul-int v10, v10, p8

    add-int v11, v0, v7

    add-int/lit8 v12, p6, -0x1

    invoke-static {v11, v4, v12}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v13

    add-int/2addr v10, v13

    add-int/lit8 v8, v8, 0x1

    invoke-static {v8, v4, v9}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v8

    mul-int v8, v8, p8

    invoke-static {v11, v4, v12}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v9

    add-int/2addr v8, v9

    add-int v9, v5, v7

    aget-byte v10, p3, v10

    aget-byte v8, p3, v8

    add-int/2addr v10, v8

    add-int/2addr v10, v2

    shr-int/lit8 v8, v10, 0x1

    int-to-byte v8, v8

    aput-byte v8, p0, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 v6, v6, 0x1

    add-int v5, v5, p2

    goto :goto_3

    :cond_4
    return-void
.end method

.method public static final interpolate8x8Planar([BII[BIIIIIIIZ)V
    .locals 11

    shr-int/lit8 v0, p8, 0x1

    add-int v5, p4, v0

    shr-int/lit8 v0, p9, 0x1

    add-int v6, p5, v0

    const/4 v0, 0x1

    and-int/lit8 v1, p8, 0x1

    shl-int/2addr v1, v0

    and-int/lit8 v2, p9, 0x1

    add-int/2addr v1, v2

    if-eqz v1, :cond_2

    if-eq v1, v0, :cond_1

    const/4 v0, 0x2

    if-eq v1, v0, :cond_0

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p10

    move/from16 v10, p11

    invoke-static/range {v1 .. v10}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8PlanarBoth([BII[BIIIIIZ)V

    goto :goto_0

    :cond_0
    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p10

    move/from16 v10, p11

    invoke-static/range {v1 .. v10}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8x8PlanarHor([BII[BIIIIIZ)V

    goto :goto_0

    :cond_1
    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p10

    move/from16 v10, p11

    invoke-static/range {v1 .. v10}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->interpolate8PlanarVer([BII[BIIIIIZ)V

    goto :goto_0

    :cond_2
    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p10

    invoke-static/range {v1 .. v9}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->fulpel8x8([BII[BIIIII)V

    :goto_0
    return-void
.end method

.method private static final interpolate8x8PlanarBoth([BII[BIIIIIZ)V
    .locals 17

    move/from16 v0, p4

    move/from16 v1, p5

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz p9, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    :goto_0
    const/16 v5, 0x8

    const/4 v6, 0x0

    if-ltz v0, :cond_3

    if-ltz v1, :cond_3

    add-int/lit8 v7, p6, -0x9

    if-gt v0, v7, :cond_3

    add-int/lit8 v7, p7, -0x9

    if-le v1, v7, :cond_1

    goto :goto_3

    :cond_1
    mul-int v1, v1, p8

    add-int/2addr v1, v0

    move/from16 v0, p1

    const/4 v7, 0x0

    :goto_1
    mul-int/lit8 v8, p8, 0x8

    if-ge v7, v8, :cond_5

    const/4 v8, 0x0

    :goto_2
    if-ge v8, v5, :cond_2

    add-int v9, v0, v8

    add-int v10, v1, v7

    add-int v11, v10, v8

    aget-byte v12, p3, v11

    add-int/2addr v11, v3

    aget-byte v11, p3, v11

    add-int/2addr v12, v11

    add-int v10, v10, p8

    add-int/2addr v10, v8

    aget-byte v11, p3, v10

    add-int/2addr v12, v11

    add-int/2addr v10, v3

    aget-byte v10, p3, v10

    add-int/2addr v12, v10

    add-int/2addr v12, v4

    shr-int/lit8 v10, v12, 0x2

    int-to-byte v10, v10

    aput-byte v10, p0, v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_2
    add-int v7, v7, p8

    add-int v0, v0, p2

    goto :goto_1

    :cond_3
    :goto_3
    move/from16 v7, p1

    const/4 v8, 0x0

    :goto_4
    if-ge v8, v5, :cond_5

    const/4 v9, 0x0

    :goto_5
    if-ge v9, v5, :cond_4

    add-int v10, v1, v8

    add-int/lit8 v11, p7, -0x1

    invoke-static {v10, v6, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v12

    mul-int v12, v12, p8

    add-int v13, v0, v9

    add-int/lit8 v14, p6, -0x1

    invoke-static {v13, v6, v14}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v15

    add-int/2addr v12, v15

    invoke-static {v10, v6, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v15

    mul-int v15, v15, p8

    add-int/lit8 v5, v13, 0x1

    invoke-static {v5, v6, v14}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v16

    add-int v15, v15, v16

    add-int/2addr v10, v3

    invoke-static {v10, v6, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v16

    mul-int v16, v16, p8

    invoke-static {v13, v6, v14}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v13

    add-int v16, v16, v13

    invoke-static {v10, v6, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v10

    mul-int v10, v10, p8

    invoke-static {v5, v6, v14}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v5

    add-int/2addr v10, v5

    add-int v5, v7, v9

    aget-byte v11, p3, v12

    aget-byte v12, p3, v15

    add-int/2addr v11, v12

    aget-byte v12, p3, v16

    add-int/2addr v11, v12

    aget-byte v10, p3, v10

    add-int/2addr v11, v10

    add-int/2addr v11, v4

    shr-int/lit8 v10, v11, 0x2

    int-to-byte v10, v10

    aput-byte v10, p0, v5

    add-int/lit8 v9, v9, 0x1

    const/16 v5, 0x8

    goto :goto_5

    :cond_4
    add-int/lit8 v8, v8, 0x1

    add-int v7, v7, p2

    const/16 v5, 0x8

    goto :goto_4

    :cond_5
    return-void
.end method

.method private static final interpolate8x8PlanarHor([BII[BIIIIIZ)V
    .locals 14

    move/from16 v0, p4

    move/from16 v1, p5

    xor-int/lit8 v2, p9, 0x1

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-ltz v0, :cond_2

    if-ltz v1, :cond_2

    add-int/lit8 v5, p6, -0x9

    if-gt v0, v5, :cond_2

    add-int/lit8 v5, p7, -0x8

    if-le v1, v5, :cond_0

    goto :goto_2

    :cond_0
    mul-int v1, v1, p8

    add-int/2addr v1, v0

    move v0, p1

    const/4 v5, 0x0

    :goto_0
    mul-int/lit8 v6, p8, 0x8

    if-ge v5, v6, :cond_4

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v3, :cond_1

    add-int v7, v0, v6

    add-int v8, v1, v5

    add-int/2addr v8, v6

    aget-byte v9, p3, v8

    add-int/lit8 v8, v8, 0x1

    aget-byte v8, p3, v8

    add-int/2addr v9, v8

    add-int/2addr v9, v2

    shr-int/lit8 v8, v9, 0x1

    int-to-byte v8, v8

    aput-byte v8, p0, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    add-int v5, v5, p8

    add-int v0, v0, p2

    goto :goto_0

    :cond_2
    :goto_2
    move v5, p1

    const/4 v6, 0x0

    :goto_3
    if-ge v6, v3, :cond_4

    const/4 v7, 0x0

    :goto_4
    if-ge v7, v3, :cond_3

    add-int v8, v1, v6

    add-int/lit8 v9, p7, -0x1

    invoke-static {v8, v4, v9}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v10

    mul-int v10, v10, p8

    add-int v11, v0, v7

    add-int/lit8 v12, p6, -0x1

    invoke-static {v11, v4, v12}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v13

    add-int/2addr v10, v13

    invoke-static {v8, v4, v9}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v8

    mul-int v8, v8, p8

    add-int/lit8 v11, v11, 0x1

    invoke-static {v11, v4, v12}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v9

    add-int/2addr v8, v9

    add-int v9, v5, v7

    aget-byte v10, p3, v10

    aget-byte v8, p3, v8

    add-int/2addr v10, v8

    add-int/2addr v10, v2

    shr-int/lit8 v8, v10, 0x1

    int-to-byte v8, v8

    aput-byte v8, p0, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 v6, v6, 0x1

    add-int v5, v5, p2

    goto :goto_3

    :cond_4
    return-void
.end method

.method public static final interpolate8x8QP([BI[BIIIIIIIZ)V
    .locals 14

    mul-int/lit8 v0, p3, 0x4

    add-int v0, v0, p7

    mul-int/lit8 v1, p4, 0x4

    add-int v1, v1, p8

    and-int/lit8 v2, p7, 0x3

    and-int/lit8 v3, p8, 0x3

    shl-int/lit8 v3, v3, 0x2

    or-int/2addr v2, v3

    div-int/lit8 v3, v0, 0x4

    if-gez v0, :cond_0

    rem-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_0

    add-int/lit8 v3, v3, -0x1

    :cond_0
    div-int/lit8 v0, v1, 0x4

    if-gez v1, :cond_1

    rem-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_1

    add-int/lit8 v0, v0, -0x1

    :cond_1
    packed-switch v2, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v5, 0x0

    const/16 v11, 0x9

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle8([BI[BIIIIIII)V

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v5, 0x0

    add-int/lit8 v7, v3, 0x1

    const/16 v11, 0x9

    move-object/from16 v6, p2

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff8x8([BI[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/16 v3, 0x10

    move-object/from16 p2, p0

    move/from16 p3, p1

    move-object/from16 p4, v0

    move/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    move/from16 p8, p10

    invoke-static/range {p2 .. p8}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle8Safe([BI[BIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v1, 0x10

    const/16 v2, 0x8

    const/16 v3, 0x10

    move-object/from16 p2, p0

    move/from16 p3, p1

    move-object/from16 p4, v0

    move/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    move/from16 p8, p10

    invoke-static/range {p2 .. p8}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff8x8Safe([BI[BIIII)V

    goto/16 :goto_0

    :pswitch_1
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v5, 0x0

    const/16 v11, 0x9

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle8([BI[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/16 v3, 0x10

    move-object/from16 p2, p0

    move/from16 p3, p1

    move-object/from16 p4, v0

    move/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    move/from16 p8, p10

    invoke-static/range {p2 .. p8}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle8Safe([BI[BIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v1, 0x10

    const/16 v2, 0x8

    const/16 v3, 0x10

    move-object/from16 p2, p0

    move/from16 p3, p1

    move-object/from16 p4, v0

    move/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    move/from16 p8, p10

    invoke-static/range {p2 .. p8}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff8x8Safe([BI[BIIII)V

    goto/16 :goto_0

    :pswitch_2
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v5, 0x0

    const/16 v11, 0x9

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle8([BI[BIIIIIII)V

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v5, 0x0

    const/16 v11, 0x9

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff8x8([BI[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/16 v3, 0x10

    move-object/from16 p2, p0

    move/from16 p3, p1

    move-object/from16 p4, v0

    move/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    move/from16 p8, p10

    invoke-static/range {p2 .. p8}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle8Safe([BI[BIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/16 v1, 0x10

    const/16 v2, 0x8

    const/16 v3, 0x10

    move-object/from16 p2, p0

    move/from16 p3, p1

    move-object/from16 p4, v0

    move/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    move/from16 p8, p10

    invoke-static/range {p2 .. p8}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff8x8Safe([BI[BIIII)V

    goto/16 :goto_0

    :pswitch_3
    const/16 v11, 0x8

    move-object v4, p0

    move v5, p1

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle8([BI[BIIIIIII)V

    add-int/lit8 v8, v0, 0x1

    const/16 v11, 0x8

    move-object v4, p0

    move v5, p1

    move-object/from16 v6, p2

    move v7, v3

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff8x8([BI[BIIIIIII)V

    goto/16 :goto_0

    :pswitch_4
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v5, 0x0

    const/16 v11, 0x9

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle8([BI[BIIIIIII)V

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v5, 0x0

    add-int/lit8 v7, v3, 0x1

    const/16 v11, 0x9

    move-object/from16 v6, p2

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff8x8([BI[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/16 v3, 0x10

    move-object/from16 p2, p0

    move/from16 p3, p1

    move-object/from16 p4, v0

    move/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    move/from16 p8, p10

    invoke-static/range {p2 .. p8}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle8Safe([BI[BIIII)V

    goto/16 :goto_0

    :pswitch_5
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v5, 0x0

    const/16 v11, 0x9

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle8([BI[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/16 v3, 0x10

    move-object/from16 p2, p0

    move/from16 p3, p1

    move-object/from16 p4, v0

    move/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    move/from16 p8, p10

    invoke-static/range {p2 .. p8}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle8Safe([BI[BIIII)V

    goto/16 :goto_0

    :pswitch_6
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v5, 0x0

    const/16 v11, 0x9

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle8([BI[BIIIIIII)V

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v5, 0x0

    const/16 v11, 0x9

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff8x8([BI[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/16 v3, 0x10

    move-object/from16 p2, p0

    move/from16 p3, p1

    move-object/from16 p4, v0

    move/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    move/from16 p8, p10

    invoke-static/range {p2 .. p8}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle8Safe([BI[BIIII)V

    goto/16 :goto_0

    :pswitch_7
    const/16 v11, 0x8

    move-object v4, p0

    move v5, p1

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle8([BI[BIIIIIII)V

    goto/16 :goto_0

    :pswitch_8
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v5, 0x0

    const/16 v11, 0x9

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle8([BI[BIIIIIII)V

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v5, 0x0

    add-int/lit8 v7, v3, 0x1

    const/16 v11, 0x9

    move-object/from16 v6, p2

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff8x8([BI[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/16 v3, 0x10

    move-object/from16 p2, p0

    move/from16 p3, p1

    move-object/from16 p4, v0

    move/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    move/from16 p8, p10

    invoke-static/range {p2 .. p8}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle8Safe([BI[BIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/16 v3, 0x10

    move-object/from16 p2, p0

    move/from16 p3, p1

    move-object/from16 p4, v0

    move/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    move/from16 p8, p10

    invoke-static/range {p2 .. p8}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff8x8Safe([BI[BIIII)V

    goto/16 :goto_0

    :pswitch_9
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v5, 0x0

    const/16 v11, 0x9

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle8([BI[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/16 v3, 0x10

    move-object/from16 p2, p0

    move/from16 p3, p1

    move-object/from16 p4, v0

    move/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    move/from16 p8, p10

    invoke-static/range {p2 .. p8}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle8Safe([BI[BIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/16 v3, 0x10

    move-object/from16 p2, p0

    move/from16 p3, p1

    move-object/from16 p4, v0

    move/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    move/from16 p8, p10

    invoke-static/range {p2 .. p8}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff8x8Safe([BI[BIIII)V

    goto/16 :goto_0

    :pswitch_a
    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v5, 0x0

    const/16 v11, 0x9

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle8([BI[BIIIIIII)V

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v5, 0x0

    const/16 v11, 0x9

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff8x8([BI[BIIIIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/16 v3, 0x10

    move-object/from16 p2, p0

    move/from16 p3, p1

    move-object/from16 p4, v0

    move/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    move/from16 p8, p10

    invoke-static/range {p2 .. p8}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle8Safe([BI[BIIII)V

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qpi:[B

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/16 v3, 0x10

    move-object/from16 p2, p0

    move/from16 p3, p1

    move-object/from16 p4, v0

    move/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    move/from16 p8, p10

    invoke-static/range {p2 .. p8}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff8x8Safe([BI[BIIII)V

    goto/16 :goto_0

    :pswitch_b
    const/16 v11, 0x8

    move-object v4, p0

    move v5, p1

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle8([BI[BIIIIIII)V

    const/16 v11, 0x8

    move-object v4, p0

    move v5, p1

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff8x8([BI[BIIIIIII)V

    goto/16 :goto_0

    :pswitch_c
    const/16 v11, 0x8

    move-object v4, p0

    move v5, p1

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle8([BI[BIIIIIII)V

    add-int/lit8 v7, v3, 0x1

    const/16 v11, 0x8

    move-object v4, p0

    move v5, p1

    move-object/from16 v6, p2

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff8x8([BI[BIIIIIII)V

    goto/16 :goto_0

    :pswitch_d
    const/16 v11, 0x8

    move-object v4, p0

    move v5, p1

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle8([BI[BIIIIIII)V

    goto :goto_0

    :pswitch_e
    const/16 v11, 0x8

    move-object v4, p0

    move v5, p1

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->horzMiddle8([BI[BIIIIIII)V

    const/16 v11, 0x8

    move-object v4, p0

    move v5, p1

    move-object/from16 v6, p2

    move v7, v3

    move v8, v0

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v4 .. v13}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff8x8([BI[BIIIIIII)V

    goto :goto_0

    :pswitch_f
    const/16 v6, 0x10

    move-object v4, p0

    move v5, p1

    move-object/from16 v7, p2

    move v8, v3

    move v9, v0

    move/from16 v10, p5

    move/from16 v11, p6

    move/from16 v12, p9

    invoke-static/range {v4 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->fulpel8x8([BII[BIIIII)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static qOff([B[BIIIIIII)V
    .locals 6

    if-ltz p2, :cond_1

    if-ltz p3, :cond_1

    add-int/lit8 v0, p4, -0x10

    if-gt p2, v0, :cond_1

    sub-int v0, p5, p6

    if-le p3, v0, :cond_0

    goto :goto_0

    :cond_0
    mul-int p3, p3, p7

    add-int v2, p3, p2

    move-object v0, p0

    move-object v1, p1

    move v3, p6

    move v4, p7

    move v5, p8

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOffSafe([B[BIIII)V

    goto :goto_3

    :cond_1
    :goto_0
    const/4 p8, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_1
    if-ge v0, p6, :cond_3

    add-int v2, p3, v0

    add-int/lit8 v3, p5, -0x1

    invoke-static {v2, p8, v3}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v2

    mul-int v2, v2, p7

    const/4 v3, 0x0

    :goto_2
    const/16 v4, 0x10

    if-ge v3, v4, :cond_2

    add-int v4, p2, v3

    add-int/lit8 v5, p4, -0x1

    invoke-static {v4, p8, v5}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v4

    add-int/2addr v4, v2

    aget-byte v5, p0, v1

    aget-byte v4, p1, v4

    add-int/2addr v5, v4

    add-int/lit8 v5, v5, 0x1

    shr-int/lit8 v4, v5, 0x1

    int-to-byte v4, v4

    aput-byte v4, p0, v1

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    :goto_3
    return-void
.end method

.method private static qOff8x8([BI[BIIIIIII)V
    .locals 10

    move v0, p3

    move v1, p4

    move/from16 v4, p7

    if-ltz v0, :cond_1

    if-ltz v1, :cond_1

    add-int/lit8 v2, p5, -0x8

    if-gt v0, v2, :cond_1

    sub-int v2, p6, v4

    if-le v1, v2, :cond_0

    goto :goto_0

    :cond_0
    mul-int v1, v1, p8

    add-int v3, v1, v0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move/from16 v4, p7

    move/from16 v5, p8

    move/from16 v6, p9

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->qOff8x8Safe([BI[BIIII)V

    goto :goto_3

    :cond_1
    :goto_0
    const/4 v2, 0x0

    move v3, p1

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v4, :cond_3

    add-int v6, v1, v5

    add-int/lit8 v7, p6, -0x1

    invoke-static {v6, v2, v7}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v6

    mul-int v6, v6, p8

    const/4 v7, 0x0

    :goto_2
    const/16 v8, 0x8

    if-ge v7, v8, :cond_2

    add-int v8, v0, v7

    add-int/lit8 v9, p5, -0x1

    invoke-static {v8, v2, v9}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v8

    add-int/2addr v8, v6

    aget-byte v9, p0, v3

    aget-byte v8, p2, v8

    add-int/2addr v9, v8

    add-int/lit8 v9, v9, 0x1

    shr-int/lit8 v8, v9, 0x1

    int-to-byte v8, v8

    aput-byte v8, p0, v3

    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v3, v3, 0x8

    goto :goto_1

    :cond_3
    :goto_3
    return-void
.end method

.method private static qOff8x8Safe([BI[BIIII)V
    .locals 4

    const/4 p6, 0x0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p4, :cond_1

    const/4 v1, 0x0

    :goto_1
    const/16 v2, 0x8

    if-ge v1, v2, :cond_0

    aget-byte v2, p0, p1

    add-int v3, p3, v1

    aget-byte v3, p2, v3

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x1

    shr-int/lit8 v2, v2, 0x1

    int-to-byte v2, v2

    aput-byte v2, p0, p1

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    add-int/2addr p3, p5

    add-int/lit8 p1, p1, 0x8

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static qOffSafe([B[BIIII)V
    .locals 5

    const/4 p5, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v0, p3, :cond_1

    const/4 v2, 0x0

    :goto_1
    const/16 v3, 0x10

    if-ge v2, v3, :cond_0

    aget-byte v3, p0, v1

    add-int v4, p2, v2

    aget-byte v4, p1, v4

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x1

    shr-int/lit8 v3, v3, 0x1

    int-to-byte v3, v3

    aput-byte v3, p0, v1

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    add-int/2addr p2, p4

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static final vertMiddle16([B[BIIIIIII)V
    .locals 17

    move/from16 v0, p2

    move/from16 v1, p3

    move/from16 v3, p6

    if-ltz v0, :cond_1

    if-ltz v1, :cond_1

    sub-int v2, p4, v3

    if-gt v0, v2, :cond_1

    add-int/lit8 v2, p5, -0x11

    if-le v1, v2, :cond_0

    goto :goto_0

    :cond_0
    mul-int v1, v1, p7

    add-int v2, v1, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p6

    move/from16 v4, p7

    move/from16 v5, p8

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle16Safe([B[BIIII)V

    goto/16 :goto_6

    :cond_1
    :goto_0
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1
    if-ge v4, v3, :cond_6

    add-int/lit16 v6, v5, 0xf0

    move v8, v5

    const/4 v7, 0x0

    :goto_2
    const/4 v9, 0x4

    if-ge v7, v9, :cond_3

    const/4 v9, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_3
    add-int/lit8 v14, v7, 0x5

    if-ge v9, v14, :cond_2

    add-int v14, v1, v9

    add-int/lit8 v15, p5, -0x1

    invoke-static {v14, v2, v15}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v14

    mul-int v14, v14, p7

    add-int v10, v0, v4

    add-int/lit8 v11, p4, -0x1

    invoke-static {v10, v2, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v16

    add-int v14, v14, v16

    sub-int v16, v1, v9

    add-int/lit8 v3, v16, 0x10

    invoke-static {v3, v2, v15}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v3

    mul-int v3, v3, p7

    invoke-static {v10, v2, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v10

    add-int/2addr v3, v10

    sget-object v10, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    aget-object v10, v10, v7

    aget v10, v10, v9

    aget-byte v11, p1, v14

    mul-int v10, v10, v11

    add-int/2addr v12, v10

    sget-object v10, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    aget-object v10, v10, v7

    aget v10, v10, v9

    aget-byte v3, p1, v3

    mul-int v10, v10, v3

    add-int/2addr v13, v10

    add-int/lit8 v9, v9, 0x1

    move/from16 v3, p6

    goto :goto_3

    :cond_2
    add-int/lit8 v12, v12, 0x10

    sub-int v12, v12, p8

    shr-int/lit8 v3, v12, 0x5

    const/16 v9, 0x7f

    const/16 v10, -0x80

    invoke-static {v3, v10, v9}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, p0, v8

    add-int/lit8 v13, v13, 0x10

    sub-int v13, v13, p8

    shr-int/lit8 v3, v13, 0x5

    invoke-static {v3, v10, v9}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, p0, v6

    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v8, v8, 0x10

    add-int/lit8 v6, v6, -0x10

    move/from16 v3, p6

    goto :goto_2

    :cond_3
    add-int/lit8 v3, v5, 0x40

    const/4 v6, 0x0

    :goto_4
    const/16 v7, 0x8

    if-ge v6, v7, :cond_5

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_5
    if-ge v8, v7, :cond_4

    add-int v10, v1, v6

    add-int/2addr v10, v8

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v11, p5, -0x1

    invoke-static {v10, v2, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v10

    mul-int v10, v10, p7

    add-int v11, v0, v4

    add-int/lit8 v12, p4, -0x1

    invoke-static {v11, v2, v12}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v11

    add-int/2addr v10, v11

    sget-object v11, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    const/4 v12, 0x3

    aget-object v11, v11, v12

    aget v11, v11, v8

    aget-byte v10, p1, v10

    mul-int v11, v11, v10

    add-int/2addr v9, v11

    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    :cond_4
    add-int/lit8 v9, v9, 0x10

    sub-int v9, v9, p8

    shr-int/lit8 v7, v9, 0x5

    const/16 v8, 0x7f

    const/16 v9, -0x80

    invoke-static {v7, v9, v8}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v7

    int-to-byte v7, v7

    aput-byte v7, p0, v3

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v3, v3, 0x10

    goto :goto_4

    :cond_5
    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v4, v4, 0x1

    move/from16 v3, p6

    goto/16 :goto_1

    :cond_6
    :goto_6
    return-void
.end method

.method private static final vertMiddle16Safe([B[BIIII)V
    .locals 17

    const/4 v0, 0x0

    move/from16 v1, p2

    move/from16 v2, p3

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v3, v2, :cond_4

    add-int/lit16 v5, v4, 0xf0

    move v7, v4

    const/4 v6, 0x0

    :goto_1
    const/4 v8, 0x4

    const/16 v9, 0x7f

    const/16 v10, -0x80

    if-ge v6, v8, :cond_1

    shl-int/lit8 v8, p4, 0x4

    add-int/2addr v8, v1

    move v14, v1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_2
    add-int/lit8 v15, v6, 0x5

    if-ge v11, v15, :cond_0

    sget-object v15, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    aget-object v15, v15, v6

    aget v15, v15, v11

    aget-byte v16, p1, v14

    mul-int v15, v15, v16

    add-int/2addr v12, v15

    sget-object v15, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    aget-object v15, v15, v6

    aget v15, v15, v11

    aget-byte v16, p1, v8

    mul-int v15, v15, v16

    add-int/2addr v13, v15

    add-int v14, v14, p4

    sub-int v8, v8, p4

    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_0
    add-int/lit8 v12, v12, 0x10

    sub-int v12, v12, p5

    shr-int/lit8 v8, v12, 0x5

    invoke-static {v8, v10, v9}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, p0, v7

    add-int/lit8 v13, v13, 0x10

    sub-int v13, v13, p5

    shr-int/lit8 v8, v13, 0x5

    invoke-static {v8, v10, v9}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, p0, v5

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v7, v7, 0x10

    add-int/lit8 v5, v5, -0x10

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v4, 0x40

    add-int v6, v1, p4

    const/4 v7, 0x0

    :goto_3
    const/16 v8, 0x8

    if-ge v7, v8, :cond_3

    move v13, v6

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_4
    if-ge v11, v8, :cond_2

    sget-object v14, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    const/4 v15, 0x3

    aget-object v14, v14, v15

    aget v14, v14, v11

    aget-byte v15, p1, v13

    mul-int v14, v14, v15

    add-int/2addr v12, v14

    add-int/lit8 v11, v11, 0x1

    add-int v13, v13, p4

    goto :goto_4

    :cond_2
    add-int/lit8 v12, v12, 0x10

    sub-int v12, v12, p5

    shr-int/lit8 v8, v12, 0x5

    invoke-static {v8, v10, v9}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, p0, v5

    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v5, v5, 0x10

    add-int v6, v6, p4

    goto :goto_3

    :cond_3
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method private static final vertMiddle8([BI[BIIIIIII)V
    .locals 15

    move/from16 v0, p3

    move/from16 v1, p4

    move/from16 v4, p7

    if-ltz v0, :cond_1

    if-ltz v1, :cond_1

    sub-int v2, p5, v4

    if-gt v0, v2, :cond_1

    add-int/lit8 v2, p6, -0x9

    if-le v1, v2, :cond_0

    goto :goto_0

    :cond_0
    mul-int v1, v1, p8

    add-int v3, v1, v0

    move-object v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p7

    move/from16 v5, p8

    move/from16 v6, p9

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/mpeg4/MPEG4Interpolator;->vertMiddle8Safe([BI[BIIII)V

    goto/16 :goto_4

    :cond_1
    :goto_0
    const/4 v2, 0x0

    move/from16 v3, p1

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v4, :cond_4

    const/4 v6, 0x0

    :goto_2
    const/4 v7, 0x4

    if-ge v6, v7, :cond_3

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_3
    add-int/lit8 v10, v6, 0x5

    if-ge v7, v10, :cond_2

    add-int v10, v1, v7

    add-int/lit8 v11, p6, -0x1

    invoke-static {v10, v2, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v10

    mul-int v10, v10, p8

    add-int v12, v0, v5

    add-int/lit8 v13, p5, -0x1

    invoke-static {v12, v2, v13}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v14

    add-int/2addr v10, v14

    add-int/lit8 v14, v1, 0x8

    sub-int/2addr v14, v7

    invoke-static {v14, v2, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v11

    mul-int v11, v11, p8

    invoke-static {v12, v2, v13}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v12

    add-int/2addr v11, v12

    sget-object v12, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    aget-object v12, v12, v6

    aget v12, v12, v7

    aget-byte v10, p2, v10

    mul-int v12, v12, v10

    add-int/2addr v8, v12

    sget-object v10, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    aget-object v10, v10, v6

    aget v10, v10, v7

    aget-byte v11, p2, v11

    mul-int v10, v10, v11

    add-int/2addr v9, v10

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_2
    mul-int/lit8 v7, v6, 0x10

    add-int/2addr v7, v3

    add-int/lit8 v8, v8, 0x10

    sub-int v8, v8, p9

    shr-int/lit8 v8, v8, 0x5

    const/16 v10, -0x80

    const/16 v11, 0x7f

    invoke-static {v8, v10, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, p0, v7

    rsub-int/lit8 v7, v6, 0x7

    mul-int/lit8 v7, v7, 0x10

    add-int/2addr v7, v3

    add-int/lit8 v9, v9, 0x10

    sub-int v9, v9, p9

    shr-int/lit8 v8, v9, 0x5

    invoke-static {v8, v10, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, p0, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    :goto_4
    return-void
.end method

.method private static final vertMiddle8Safe([BI[BIIII)V
    .locals 13

    const/4 v0, 0x0

    move v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    const/4 v5, 0x0

    :goto_1
    const/4 v6, 0x4

    if-ge v5, v6, :cond_1

    shl-int/lit8 v6, p5, 0x3

    add-int/2addr v6, v2

    move v10, v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_2
    add-int/lit8 v11, v5, 0x5

    if-ge v7, v11, :cond_0

    sget-object v11, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    aget-object v11, v11, v5

    aget v11, v11, v7

    aget-byte v12, p2, v10

    mul-int v11, v11, v12

    add-int/2addr v8, v11

    sget-object v11, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->FILTER_TAB:[[I

    aget-object v11, v11, v5

    aget v11, v11, v7

    aget-byte v12, p2, v6

    mul-int v11, v11, v12

    add-int/2addr v9, v11

    add-int v10, v10, p5

    sub-int v6, v6, p5

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_0
    mul-int/lit8 v6, v5, 0x10

    add-int/2addr v6, v1

    add-int/lit8 v8, v8, 0x10

    sub-int v8, v8, p6

    shr-int/lit8 v7, v8, 0x5

    const/16 v8, -0x80

    const/16 v10, 0x7f

    invoke-static {v7, v8, v10}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v7

    int-to-byte v7, v7

    aput-byte v7, p0, v6

    rsub-int/lit8 v6, v5, 0x7

    mul-int/lit8 v6, v6, 0x10

    add-int/2addr v6, v1

    add-int/lit8 v9, v9, 0x10

    sub-int v9, v9, p6

    shr-int/lit8 v7, v9, 0x5

    invoke-static {v7, v8, v10}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v7

    int-to-byte v7, v7

    aput-byte v7, p0, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method
