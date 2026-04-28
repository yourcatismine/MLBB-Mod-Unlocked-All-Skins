.class public Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;
.super Ljava/lang/Object;
.source "Yuv420jToRgbHiBD.java"

# interfaces
.implements Lorg/jcodec/scale/highbd/TransformHiBD;


# static fields
.field private static final FIX_0_71414:I

.field private static final FIX_1_402:I

.field private static final FIX_1_772:I

.field private static final ONE_HALF:I = 0x200

.field private static final SCALEBITS:I = 0xa

.field private static final _FIX_0_34414:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x3fe6da3c21187e7cL    # 0.71414

    invoke-static {v0, v1}, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->FIX(D)I

    move-result v0

    sput v0, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->FIX_0_71414:I

    const-wide v0, 0x3ffc5a1cac083127L    # 1.772

    invoke-static {v0, v1}, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->FIX(D)I

    move-result v0

    sput v0, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->FIX_1_772:I

    const-wide v0, 0x3fd60663c74fb54aL    # 0.34414

    invoke-static {v0, v1}, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->FIX(D)I

    move-result v0

    neg-int v0, v0

    sput v0, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->_FIX_0_34414:I

    const-wide v0, 0x3ff66e978d4fdf3bL    # 1.402

    invoke-static {v0, v1}, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->FIX(D)I

    move-result v0

    sput v0, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->FIX_1_402:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final FIX(D)I
    .locals 2

    const-wide/high16 v0, 0x4090000000000000L    # 1024.0

    mul-double p0, p0, v0

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    add-double/2addr p0, v0

    double-to-int p0, p0

    return p0
.end method

.method public static final YUVJtoRGB(III[II)V
    .locals 3

    shl-int/lit8 p0, p0, 0xa

    add-int/lit8 p1, p1, -0x80

    add-int/lit8 p2, p2, -0x80

    sget v0, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->FIX_1_402:I

    mul-int v0, v0, p2

    add-int/lit16 v0, v0, 0x200

    sget v1, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->_FIX_0_34414:I

    mul-int v1, v1, p1

    sget v2, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->FIX_0_71414:I

    mul-int v2, v2, p2

    sub-int/2addr v1, v2

    add-int/lit16 v1, v1, 0x200

    sget p2, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->FIX_1_772:I

    mul-int p2, p2, p1

    add-int/lit16 p2, p2, 0x200

    add-int/2addr v0, p0

    shr-int/lit8 p1, v0, 0xa

    add-int/2addr v1, p0

    shr-int/lit8 v0, v1, 0xa

    add-int/2addr p0, p2

    shr-int/lit8 p0, p0, 0xa

    const/4 p2, 0x0

    const/16 v1, 0xff

    invoke-static {p1, p2, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p1

    aput p1, p3, p4

    add-int/lit8 p1, p4, 0x1

    invoke-static {v0, p2, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v0

    aput v0, p3, p1

    add-int/lit8 p4, p4, 0x2

    invoke-static {p0, p2, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p0

    aput p0, p3, p4

    return-void
.end method


# virtual methods
.method public final transform(Lorg/jcodec/common/model/PictureHiBD;Lorg/jcodec/common/model/PictureHiBD;)V
    .locals 16

    move-object/from16 v0, p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v4

    const/4 v5, 0x2

    invoke-virtual {v0, v5}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v0

    move-object/from16 v5, p2

    invoke-virtual {v5, v1}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v6

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getHeight()I

    move-result v11

    shr-int/2addr v11, v3

    if-ge v8, v11, :cond_2

    const/4 v11, 0x0

    :goto_1
    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v12

    shr-int/2addr v12, v3

    if-ge v11, v12, :cond_0

    shl-int/lit8 v12, v11, 0x1

    add-int/2addr v12, v9

    aget v13, v2, v12

    aget v14, v4, v10

    aget v15, v0, v10

    mul-int/lit8 v1, v12, 0x3

    invoke-static {v13, v14, v15, v6, v1}, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->YUVJtoRGB(III[II)V

    add-int/lit8 v1, v12, 0x1

    aget v13, v2, v1

    aget v14, v4, v10

    aget v15, v0, v10

    mul-int/lit8 v1, v1, 0x3

    invoke-static {v13, v14, v15, v6, v1}, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->YUVJtoRGB(III[II)V

    add-int/2addr v12, v7

    aget v1, v2, v12

    aget v13, v4, v10

    aget v14, v0, v10

    mul-int/lit8 v15, v12, 0x3

    invoke-static {v1, v13, v14, v6, v15}, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->YUVJtoRGB(III[II)V

    add-int/2addr v12, v3

    aget v1, v2, v12

    aget v13, v4, v10

    aget v14, v0, v10

    mul-int/lit8 v12, v12, 0x3

    invoke-static {v1, v13, v14, v6, v12}, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->YUVJtoRGB(III[II)V

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v11, v11, 0x1

    const/4 v1, 0x0

    goto :goto_1

    :cond_0
    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v1

    and-int/2addr v1, v3

    if-eqz v1, :cond_1

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v1

    sub-int/2addr v1, v3

    add-int/2addr v1, v9

    aget v11, v2, v1

    aget v12, v4, v10

    aget v13, v0, v10

    mul-int/lit8 v14, v1, 0x3

    invoke-static {v11, v12, v13, v6, v14}, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->YUVJtoRGB(III[II)V

    add-int/2addr v1, v7

    aget v11, v2, v1

    aget v12, v4, v10

    aget v13, v0, v10

    mul-int/lit8 v1, v1, 0x3

    invoke-static {v11, v12, v13, v6, v1}, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->YUVJtoRGB(III[II)V

    add-int/lit8 v10, v10, 0x1

    :cond_1
    mul-int/lit8 v1, v7, 0x2

    add-int/2addr v9, v1

    add-int/lit8 v8, v8, 0x1

    const/4 v1, 0x0

    goto :goto_0

    :cond_2
    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getHeight()I

    move-result v1

    and-int/2addr v1, v3

    if-eqz v1, :cond_4

    const/4 v1, 0x0

    :goto_2
    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v7

    shr-int/2addr v7, v3

    if-ge v1, v7, :cond_3

    shl-int/lit8 v7, v1, 0x1

    add-int/2addr v7, v9

    aget v8, v2, v7

    aget v11, v4, v10

    aget v12, v0, v10

    mul-int/lit8 v13, v7, 0x3

    invoke-static {v8, v11, v12, v6, v13}, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->YUVJtoRGB(III[II)V

    add-int/2addr v7, v3

    aget v8, v2, v7

    aget v11, v4, v10

    aget v12, v0, v10

    mul-int/lit8 v7, v7, 0x3

    invoke-static {v8, v11, v12, v6, v7}, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->YUVJtoRGB(III[II)V

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v1

    and-int/2addr v1, v3

    if-eqz v1, :cond_4

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v1

    sub-int/2addr v1, v3

    add-int/2addr v9, v1

    aget v1, v2, v9

    aget v2, v4, v10

    aget v0, v0, v10

    mul-int/lit8 v9, v9, 0x3

    invoke-static {v1, v2, v0, v6, v9}, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;->YUVJtoRGB(III[II)V

    :cond_4
    return-void
.end method
