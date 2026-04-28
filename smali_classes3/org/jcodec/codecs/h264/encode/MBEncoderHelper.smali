.class public Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;
.super Ljava/lang/Object;
.source "MBEncoderHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static pubBlkOnePlane([BI[BIIII)V
    .locals 4

    mul-int p6, p6, p1

    add-int/2addr p6, p5

    const/4 p5, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v0, p4, :cond_1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, p3, :cond_0

    aget-byte v3, p2, v1

    aput-byte v3, p0, p6

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 p6, p6, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_0
    sub-int v2, p1, p3

    add-int/2addr p6, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static final putBlk([B[I[BIIIII)V
    .locals 14

    const/4 v0, 0x1

    shl-int v0, v0, p3

    shl-int v1, p5, p3

    add-int v1, v1, p4

    const/4 v2, 0x0

    move/from16 v3, p7

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    move/from16 v6, p6

    move v8, v1

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_0

    aget v9, p1, v5

    aget-byte v10, p2, v5

    add-int/2addr v9, v10

    const/16 v10, -0x80

    const/16 v11, 0x7f

    invoke-static {v9, v10, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v9

    int-to-byte v9, v9

    aput-byte v9, p0, v8

    add-int/lit8 v9, v8, 0x1

    add-int/lit8 v12, v5, 0x1

    aget v13, p1, v12

    aget-byte v12, p2, v12

    add-int/2addr v13, v12

    invoke-static {v13, v10, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v12

    int-to-byte v12, v12

    aput-byte v12, p0, v9

    add-int/lit8 v9, v8, 0x2

    add-int/lit8 v12, v5, 0x2

    aget v13, p1, v12

    aget-byte v12, p2, v12

    add-int/2addr v13, v12

    invoke-static {v13, v10, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v12

    int-to-byte v12, v12

    aput-byte v12, p0, v9

    add-int/lit8 v9, v8, 0x3

    add-int/lit8 v12, v5, 0x3

    aget v13, p1, v12

    aget-byte v12, p2, v12

    add-int/2addr v13, v12

    invoke-static {v13, v10, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v10

    int-to-byte v10, v10

    aput-byte v10, p0, v9

    add-int/lit8 v5, v5, 0x4

    add-int/lit8 v8, v8, 0x4

    add-int/lit8 v7, v7, 0x4

    goto :goto_1

    :cond_0
    add-int/2addr v1, v0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static final putBlkPic(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;II)V
    .locals 9

    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v1

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v1

    iget v1, v1, Lorg/jcodec/common/model/ColorSpace;->nComp:I

    if-ge v0, v1, :cond_0

    invoke-virtual {p0, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v2

    invoke-virtual {p0, v0}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v3

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v4

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v5

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v6

    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v1

    iget-object v1, v1, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v1, v1, v0

    shr-int v7, p2, v1

    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v1

    iget-object v1, v1, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v1, v1, v0

    shr-int v8, p3, v1

    invoke-static/range {v2 .. v8}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->pubBlkOnePlane([BI[BIIII)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Incompatible color"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static final take([BIIII[BII)V
    .locals 1

    add-int v0, p3, p6

    if-ge v0, p1, :cond_0

    add-int v0, p4, p7

    if-ge v0, p2, :cond_0

    invoke-static/range {p0 .. p7}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->takeSafe([BIIII[BII)V

    goto :goto_0

    :cond_0
    invoke-static/range {p0 .. p7}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->takeExtendBorder([BIIII[BII)V

    :goto_0
    return-void
.end method

.method public static final takeExtendBorder([BIIII[BII)V
    .locals 6

    const/4 v0, 0x0

    move v1, p4

    :goto_0
    add-int v2, p4, p7

    invoke-static {v2, p2}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-ge v1, v3, :cond_2

    mul-int v2, v1, p1

    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int/2addr v2, v3

    move v3, p3

    :goto_1
    add-int v4, p3, p6

    invoke-static {v4, p1}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-ge v3, v5, :cond_0

    aget-byte v4, p0, v2

    aput-byte v4, p5, v0

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, -0x1

    :goto_2
    if-ge v3, v4, :cond_1

    aget-byte v5, p0, v2

    aput-byte v5, p5, v0

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_3
    if-ge v1, v2, :cond_5

    mul-int p4, p2, p1

    sub-int/2addr p4, p1

    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result p7

    add-int/2addr p4, p7

    move p7, p3

    :goto_4
    add-int v3, p3, p6

    invoke-static {v3, p1}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ge p7, v4, :cond_3

    aget-byte v3, p0, p4

    aput-byte v3, p5, v0

    add-int/lit8 p7, p7, 0x1

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 p4, p4, -0x1

    :goto_5
    if-ge p7, v3, :cond_4

    aget-byte v4, p0, p4

    aput-byte v4, p5, v0

    add-int/lit8 p7, p7, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_5
    return-void
.end method

.method public static final takeSafe([BIIII[BII)V
    .locals 4

    mul-int p4, p4, p1

    add-int/2addr p4, p3

    const/4 p2, 0x0

    const/4 p3, 0x0

    const/4 v0, 0x0

    :goto_0
    if-ge p3, p7, :cond_1

    move v2, p4

    const/4 v1, 0x0

    :goto_1
    if-ge v1, p6, :cond_0

    aget-byte v3, p0, v2

    aput-byte v3, p5, v0

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 p3, p3, 0x1

    add-int/2addr p4, p1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static final takeSafe2([BIIII[III)V
    .locals 4

    mul-int p4, p4, p1

    add-int/2addr p4, p3

    const/4 p2, 0x0

    const/4 p3, 0x0

    const/4 v0, 0x0

    :goto_0
    if-ge p3, p7, :cond_1

    move v2, p4

    const/4 v1, 0x0

    :goto_1
    if-ge v1, p6, :cond_0

    aget-byte v3, p0, v2

    aput v3, p5, v0

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 p3, p3, 0x1

    add-int/2addr p4, p1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static final takeSubtract([BIIII[I[BII)V
    .locals 1

    add-int v0, p3, p7

    if-ge v0, p1, :cond_0

    add-int v0, p4, p8

    if-ge v0, p2, :cond_0

    invoke-static/range {p0 .. p8}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->takeSubtractSafe([BIIII[I[BII)V

    goto :goto_0

    :cond_0
    invoke-static/range {p0 .. p8}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->takeSubtractUnsafe([BIIII[I[BII)V

    :goto_0
    return-void
.end method

.method public static final takeSubtractSafe([BIIII[I[BII)V
    .locals 6

    mul-int p4, p4, p1

    add-int/2addr p4, p3

    const/4 p2, 0x0

    const/4 p3, 0x0

    const/4 v0, 0x0

    :goto_0
    if-ge p3, p8, :cond_1

    move v2, p4

    const/4 v1, 0x0

    :goto_1
    if-ge v1, p7, :cond_0

    aget-byte v3, p0, v2

    aget-byte v4, p6, v0

    sub-int/2addr v3, v4

    aput v3, p5, v0

    add-int/lit8 v3, v0, 0x1

    add-int/lit8 v4, v2, 0x1

    aget-byte v4, p0, v4

    aget-byte v5, p6, v3

    sub-int/2addr v4, v5

    aput v4, p5, v3

    add-int/lit8 v3, v0, 0x2

    add-int/lit8 v4, v2, 0x2

    aget-byte v4, p0, v4

    aget-byte v5, p6, v3

    sub-int/2addr v4, v5

    aput v4, p5, v3

    add-int/lit8 v3, v0, 0x3

    add-int/lit8 v4, v2, 0x3

    aget-byte v4, p0, v4

    aget-byte v5, p6, v3

    sub-int/2addr v4, v5

    aput v4, p5, v3

    add-int/lit8 v1, v1, 0x4

    add-int/lit8 v0, v0, 0x4

    add-int/lit8 v2, v2, 0x4

    goto :goto_1

    :cond_0
    add-int/lit8 p3, p3, 0x1

    add-int/2addr p4, p1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static final takeSubtractUnsafe([BIIII[I[BII)V
    .locals 7

    const/4 v0, 0x0

    move v1, p4

    :goto_0
    add-int v2, p4, p8

    invoke-static {v2, p2}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-ge v1, v3, :cond_2

    mul-int v2, v1, p1

    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int/2addr v2, v3

    move v3, p3

    :goto_1
    add-int v4, p3, p7

    invoke-static {v4, p1}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-ge v3, v5, :cond_0

    aget-byte v4, p0, v2

    aget-byte v5, p6, v0

    sub-int/2addr v4, v5

    aput v4, p5, v0

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, -0x1

    :goto_2
    if-ge v3, v4, :cond_1

    aget-byte v5, p0, v2

    aget-byte v6, p6, v0

    sub-int/2addr v5, v6

    aput v5, p5, v0

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_3
    if-ge v1, v2, :cond_5

    mul-int p4, p2, p1

    sub-int/2addr p4, p1

    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result p8

    add-int/2addr p4, p8

    move p8, p3

    :goto_4
    add-int v3, p3, p7

    invoke-static {v3, p1}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ge p8, v4, :cond_3

    aget-byte v3, p0, p4

    aget-byte v4, p6, v0

    sub-int/2addr v3, v4

    aput v3, p5, v0

    add-int/lit8 p8, p8, 0x1

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 p4, p4, -0x1

    :goto_5
    if-ge p8, v3, :cond_4

    aget-byte v4, p0, p4

    aget-byte v5, p6, v0

    sub-int/2addr v4, v5

    aput v4, p5, v0

    add-int/lit8 p8, p8, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_5
    return-void
.end method
