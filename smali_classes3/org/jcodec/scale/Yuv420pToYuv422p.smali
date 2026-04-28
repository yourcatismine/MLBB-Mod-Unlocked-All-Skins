.class public Lorg/jcodec/scale/Yuv420pToYuv422p;
.super Ljava/lang/Object;
.source "Yuv420pToYuv422p.java"

# interfaces
.implements Lorg/jcodec/scale/Transform;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final _copy([B[BIIIIIIII)V
    .locals 5

    mul-int p3, p3, p7

    add-int/2addr p2, p3

    const/4 p3, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v0, p8, :cond_2

    const/4 v2, 0x0

    :goto_1
    if-ge v2, p6, :cond_0

    add-int/lit8 v3, v1, 0x1

    aget-byte v1, p0, v1

    aput-byte v1, p1, p2

    add-int/2addr p2, p4

    add-int/lit8 v2, v2, 0x1

    move v1, v3

    goto :goto_1

    :cond_0
    sub-int v2, p2, p4

    mul-int v3, p6, p4

    :goto_2
    if-ge v3, p7, :cond_1

    aget-byte v4, p1, v2

    aput-byte v4, p1, p2

    add-int/2addr p2, p4

    add-int/2addr v3, p4

    goto :goto_2

    :cond_1
    add-int/lit8 v2, p5, -0x1

    mul-int v2, v2, p7

    add-int/2addr p2, v2

    add-int/lit8 v0, v0, 0x1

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

    add-int v0, p0, p6

    aget-byte v0, p1, v0

    aput-byte v0, p1, p2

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

.method private static copy([B[BIII)V
    .locals 8

    array-length v0, p0

    div-int/2addr v0, p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    const/4 v5, 0x0

    :goto_1
    if-ge v5, p2, :cond_0

    add-int/lit8 v6, v3, 0x1

    add-int/lit8 v7, v4, 0x1

    aget-byte v4, p0, v4

    aput-byte v4, p1, v3

    add-int/lit8 v5, v5, 0x1

    move v3, v6

    move v4, v7

    goto :goto_1

    :cond_0
    move v5, p2

    :goto_2
    if-ge v5, p3, :cond_1

    add-int/lit8 v6, v3, 0x1

    add-int/lit8 v7, p2, -0x1

    aget-byte v7, p1, v7

    aput-byte v7, p1, v3

    add-int/lit8 v5, v5, 0x1

    move v3, v6

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    add-int/lit8 p0, v0, -0x1

    mul-int p0, p0, p3

    :goto_3
    if-ge v0, p4, :cond_4

    const/4 p2, 0x0

    :goto_4
    if-ge p2, p3, :cond_3

    add-int/lit8 v2, v3, 0x1

    add-int v4, p0, p2

    aget-byte v4, p1, v4

    aput-byte v4, p1, v3

    add-int/lit8 p2, p2, 0x1

    move v3, v2

    goto :goto_4

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_4
    return-void
.end method


# virtual methods
.method public transform(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;)V
    .locals 24

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v4

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v6

    invoke-static {v3, v2, v4, v5, v6}, Lorg/jcodec/scale/Yuv420pToYuv422p;->copy([B[BIII)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x2

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v9

    shr-int/2addr v9, v2

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v10

    shr-int/2addr v10, v2

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v11

    shr-int/2addr v11, v2

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v12

    invoke-static/range {v3 .. v12}, Lorg/jcodec/scale/Yuv420pToYuv422p;->_copy([B[BIIIIIIII)V

    invoke-virtual {v0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v13

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v14

    const/4 v15, 0x0

    const/16 v16, 0x1

    const/16 v17, 0x1

    const/16 v18, 0x2

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v3

    shr-int/lit8 v19, v3, 0x1

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v3

    shr-int/lit8 v20, v3, 0x1

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v3

    shr-int/lit8 v21, v3, 0x1

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v22

    invoke-static/range {v13 .. v22}, Lorg/jcodec/scale/Yuv420pToYuv422p;->_copy([B[BIIIIIIII)V

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v4

    invoke-virtual {v1, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v5

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x2

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v10

    shr-int/2addr v10, v2

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v11

    shr-int/2addr v11, v2

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v12

    shr-int/2addr v12, v2

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v13

    invoke-static/range {v4 .. v13}, Lorg/jcodec/scale/Yuv420pToYuv422p;->_copy([B[BIIIIIIII)V

    invoke-virtual {v0, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v14

    invoke-virtual {v1, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v15

    const/16 v16, 0x0

    const/16 v18, 0x1

    const/16 v19, 0x2

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v3

    shr-int/lit8 v20, v3, 0x1

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v3

    shr-int/lit8 v21, v3, 0x1

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v0

    shr-int/lit8 v22, v0, 0x1

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v23

    invoke-static/range {v14 .. v23}, Lorg/jcodec/scale/Yuv420pToYuv422p;->_copy([B[BIIIIIIII)V

    return-void
.end method
