.class public Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;
.super Ljava/lang/Object;
.source "Yuv420pToYuv422pHiBD.java"

# interfaces
.implements Lorg/jcodec/scale/highbd/TransformHiBD;


# instance fields
.field private shiftDown:I

.field private shiftUp:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;->shiftUp:I

    iput p2, p0, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;->shiftDown:I

    return-void
.end method

.method private static final _copy([I[IIIIIIIIIII)V
    .locals 3

    mul-int p3, p3, p7

    add-int/2addr p2, p3

    const/4 p3, 0x0

    const/4 p10, 0x0

    const/4 p11, 0x0

    :goto_0
    if-ge p10, p8, :cond_2

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p6, :cond_0

    add-int/lit8 v1, p11, 0x1

    aget p11, p0, p11

    and-int/lit16 p11, p11, 0xff

    shl-int/lit8 p11, p11, 0x2

    aput p11, p1, p2

    add-int/2addr p2, p4

    add-int/lit8 v0, v0, 0x1

    move p11, v1

    goto :goto_1

    :cond_0
    sub-int v0, p2, p4

    mul-int v1, p6, p4

    :goto_2
    if-ge v1, p7, :cond_1

    aget v2, p1, v0

    aput v2, p1, p2

    add-int/2addr p2, p4

    add-int/2addr v1, p4

    goto :goto_2

    :cond_1
    add-int/lit8 v0, p5, -0x1

    mul-int v0, v0, p7

    add-int/2addr p2, v0

    add-int/lit8 p10, p10, 0x1

    goto :goto_0

    :cond_2
    mul-int p0, p5, p7

    sub-int p0, p2, p0

    mul-int p8, p8, p5

    :goto_3
    if-ge p8, p9, :cond_4

    const/4 p6, 0x0

    :goto_4
    if-ge p6, p7, :cond_3

    add-int p10, p0, p6

    aget p10, p1, p10

    aput p10, p1, p2

    add-int/2addr p2, p4

    add-int/2addr p6, p4

    goto :goto_4

    :cond_3
    add-int/lit8 p6, p5, -0x1

    mul-int p6, p6, p7

    add-int/2addr p2, p6

    add-int/2addr p8, p5

    goto :goto_3

    :cond_4
    return-void
.end method

.method private static copy([I[IIIIII)V
    .locals 6

    array-length p5, p0

    div-int/2addr p5, p2

    const/4 p6, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v0, p5, :cond_2

    const/4 v3, 0x0

    :goto_1
    if-ge v3, p2, :cond_0

    add-int/lit8 v4, v1, 0x1

    add-int/lit8 v5, v2, 0x1

    aget v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x2

    aput v2, p1, v1

    add-int/lit8 v3, v3, 0x1

    move v1, v4

    move v2, v5

    goto :goto_1

    :cond_0
    move v3, p2

    :goto_2
    if-ge v3, p3, :cond_1

    add-int/lit8 v4, v1, 0x1

    add-int/lit8 v5, p2, -0x1

    aget v5, p1, v5

    aput v5, p1, v1

    add-int/lit8 v3, v3, 0x1

    move v1, v4

    goto :goto_2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    add-int/lit8 p0, p5, -0x1

    mul-int p0, p0, p3

    :goto_3
    if-ge p5, p4, :cond_4

    const/4 p2, 0x0

    :goto_4
    if-ge p2, p3, :cond_3

    add-int/lit8 v0, v1, 0x1

    add-int v2, p0, p2

    aget v2, p1, v2

    aput v2, p1, v1

    add-int/lit8 p2, p2, 0x1

    move v1, v0

    goto :goto_4

    :cond_3
    add-int/lit8 p5, p5, 0x1

    goto :goto_3

    :cond_4
    return-void
.end method


# virtual methods
.method public transform(Lorg/jcodec/common/model/PictureHiBD;Lorg/jcodec/common/model/PictureHiBD;)V
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v4

    invoke-virtual {v2, v3}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v6

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v7

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getHeight()I

    move-result v8

    iget v9, v0, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;->shiftUp:I

    iget v10, v0, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;->shiftDown:I

    invoke-static/range {v4 .. v10}, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;->copy([I[IIIIII)V

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v4

    invoke-virtual {v2, v3}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x2

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v10

    shr-int/2addr v10, v3

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v11

    shr-int/2addr v11, v3

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/PictureHiBD;->getHeight()I

    move-result v12

    shr-int/2addr v12, v3

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getHeight()I

    move-result v13

    iget v14, v0, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;->shiftUp:I

    iget v15, v0, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;->shiftDown:I

    invoke-static/range {v4 .. v15}, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;->_copy([I[IIIIIIIIIII)V

    invoke-virtual {v1, v3}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v16

    invoke-virtual {v2, v3}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v17

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x1

    const/16 v21, 0x2

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v4

    shr-int/lit8 v22, v4, 0x1

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v4

    shr-int/lit8 v23, v4, 0x1

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/PictureHiBD;->getHeight()I

    move-result v4

    shr-int/lit8 v24, v4, 0x1

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getHeight()I

    move-result v25

    iget v4, v0, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;->shiftUp:I

    iget v5, v0, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;->shiftDown:I

    move/from16 v26, v4

    move/from16 v27, v5

    invoke-static/range {v16 .. v27}, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;->_copy([I[IIIIIIIIIII)V

    const/4 v4, 0x2

    invoke-virtual {v1, v4}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v5

    invoke-virtual {v2, v4}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v6

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x2

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v11

    shr-int/2addr v11, v3

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v12

    shr-int/2addr v12, v3

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/PictureHiBD;->getHeight()I

    move-result v13

    shr-int/2addr v13, v3

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getHeight()I

    move-result v14

    iget v15, v0, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;->shiftUp:I

    iget v3, v0, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;->shiftDown:I

    move/from16 v16, v3

    invoke-static/range {v5 .. v16}, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;->_copy([I[IIIIIIIIIII)V

    invoke-virtual {v1, v4}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v18

    invoke-virtual {v2, v4}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v19

    const/16 v20, 0x0

    const/16 v21, 0x1

    const/16 v22, 0x1

    const/16 v23, 0x2

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v3

    const/4 v4, 0x1

    shr-int/lit8 v24, v3, 0x1

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v3

    shr-int/lit8 v25, v3, 0x1

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/PictureHiBD;->getHeight()I

    move-result v1

    shr-int/lit8 v26, v1, 0x1

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getHeight()I

    move-result v27

    iget v1, v0, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;->shiftUp:I

    iget v2, v0, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;->shiftDown:I

    move/from16 v28, v1

    move/from16 v29, v2

    invoke-static/range {v18 .. v29}, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;->_copy([I[IIIIIIIIIII)V

    return-void
.end method
