.class public Lorg/jcodec/common/dct/SimpleIDCT10Bit;
.super Ljava/lang/Object;
.source "SimpleIDCT10Bit.java"


# static fields
.field public static COL_SHIFT:I = 0x14

.field public static ROW_SHIFT:I = 0xf

.field public static W1:I = 0x16315

.field public static W2:I = 0x14e7b

.field public static W3:I = 0x12d06

.field public static W4:I = 0xffff

.field public static W5:I = 0xc923

.field public static W6:I = 0x8a8c

.field public static W7:I = 0x46a1

.field static coefficients:[D


# direct methods
.method static constructor <clinit>()V
    .locals 11

    const/16 v0, 0x40

    new-array v1, v0, [D

    sput-object v1, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->coefficients:[D

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x8

    if-ge v1, v2, :cond_1

    sget-object v3, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->coefficients:[D

    const-wide/high16 v4, 0x3fc0000000000000L    # 0.125

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    aput-wide v4, v3, v1

    :goto_1
    if-ge v2, v0, :cond_0

    sget-object v3, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->coefficients:[D

    add-int v4, v2, v1

    int-to-double v5, v2

    int-to-double v7, v1

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v7, v9

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v7

    const-wide v7, 0x400921fb54442d18L    # Math.PI

    mul-double v5, v5, v7

    const-wide/high16 v7, 0x4050000000000000L    # 64.0

    div-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double v5, v5, v9

    aput-wide v5, v3, v4

    add-int/lit8 v2, v2, 0x8

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fdctProres10([II)V
    .locals 16

    const/16 v0, 0x40

    new-array v1, v0, [D

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const-wide/16 v4, 0x0

    const/16 v6, 0x8

    if-ge v3, v0, :cond_2

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_1

    move-wide v9, v4

    const/4 v8, 0x0

    :goto_2
    if-ge v8, v6, :cond_0

    mul-int/lit8 v11, v8, 0x8

    add-int/2addr v11, v7

    add-int v11, v11, p1

    sget-object v12, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->coefficients:[D

    add-int v13, v3, v8

    aget-wide v13, v12, v13

    aget v11, p0, v11

    int-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v13, v13, v11

    add-double/2addr v9, v13

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_0
    add-int v8, v3, v7

    const-wide/high16 v11, 0x4010000000000000L    # 4.0

    mul-double v9, v9, v11

    aput-wide v9, v1, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x8

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_3
    if-ge v3, v6, :cond_5

    const/4 v7, 0x0

    :goto_4
    if-ge v7, v0, :cond_4

    move-wide v9, v4

    const/4 v8, 0x0

    :goto_5
    if-ge v8, v6, :cond_3

    add-int v11, v7, v8

    aget-wide v11, v1, v11

    sget-object v13, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->coefficients:[D

    mul-int/lit8 v14, v3, 0x8

    add-int/2addr v14, v8

    aget-wide v14, v13, v14

    mul-double v11, v11, v14

    add-double/2addr v9, v11

    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    :cond_3
    add-int v8, v7, v3

    add-int v8, v8, p1

    const-wide v11, 0x3fdfffffffffb9a2L    # 0.499999999999

    add-double/2addr v9, v11

    double-to-int v9, v9

    aput v9, p0, v8

    add-int/lit8 v7, v7, 0x8

    goto :goto_4

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_5
    return-void
.end method

.method public static final idct10([II)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x8

    if-ge v1, v2, :cond_0

    shl-int/lit8 v2, v1, 0x3

    add-int/2addr v2, p1

    invoke-static {p0, v2}, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->idctRow([II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge v0, v2, :cond_1

    add-int v1, p1, v0

    invoke-static {p0, v1}, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->idctCol([II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method private static final idctCol([II)V
    .locals 23

    sget v0, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->W4:I

    add-int/lit8 v1, p1, 0x0

    aget v1, p0, v1

    sget v2, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->COL_SHIFT:I

    add-int/lit8 v3, v2, -0x1

    const/4 v4, 0x1

    shl-int v3, v4, v3

    div-int/2addr v3, v0

    add-int/2addr v1, v3

    mul-int v1, v1, v0

    sget v3, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->W2:I

    add-int/lit8 v4, p1, 0x10

    aget v5, p0, v4

    mul-int v6, v3, v5

    add-int/2addr v6, v1

    sget v7, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->W6:I

    mul-int v8, v7, v5

    add-int/2addr v8, v1

    neg-int v9, v7

    mul-int v9, v9, v5

    add-int/2addr v9, v1

    neg-int v10, v3

    mul-int v10, v10, v5

    add-int/2addr v1, v10

    sget v5, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->W1:I

    add-int/lit8 v10, p1, 0x8

    aget v11, p0, v10

    mul-int v12, v5, v11

    sget v13, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->W3:I

    mul-int v14, v13, v11

    sget v15, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->W5:I

    mul-int v16, v15, v11

    move/from16 v17, v4

    sget v4, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->W7:I

    mul-int v11, v11, v4

    add-int/lit8 v18, p1, 0x18

    aget v19, p0, v18

    mul-int v20, v13, v19

    add-int v12, v12, v20

    move/from16 v20, v10

    neg-int v10, v4

    mul-int v10, v10, v19

    add-int/2addr v14, v10

    neg-int v10, v5

    mul-int v10, v10, v19

    add-int v16, v16, v10

    neg-int v10, v15

    mul-int v10, v10, v19

    add-int/2addr v11, v10

    add-int/lit8 v10, p1, 0x20

    aget v19, p0, v10

    if-eqz v19, :cond_0

    mul-int v21, v0, v19

    add-int v6, v6, v21

    move/from16 v21, v6

    neg-int v6, v0

    mul-int v6, v6, v19

    add-int/2addr v8, v6

    neg-int v6, v0

    mul-int v6, v6, v19

    add-int/2addr v9, v6

    mul-int v0, v0, v19

    add-int/2addr v1, v0

    move/from16 v6, v21

    :cond_0
    add-int/lit8 v0, p1, 0x28

    aget v19, p0, v0

    if-eqz v19, :cond_1

    mul-int v21, v15, v19

    add-int v12, v12, v21

    move/from16 v21, v12

    neg-int v12, v5

    mul-int v12, v12, v19

    add-int/2addr v14, v12

    mul-int v12, v4, v19

    add-int v16, v16, v12

    mul-int v19, v19, v13

    add-int v11, v11, v19

    move/from16 v12, v21

    :cond_1
    add-int/lit8 v19, p1, 0x30

    aget v21, p0, v19

    if-eqz v21, :cond_2

    mul-int v22, v7, v21

    add-int v6, v6, v22

    move/from16 v22, v6

    neg-int v6, v3

    mul-int v6, v6, v21

    add-int/2addr v8, v6

    mul-int v3, v3, v21

    add-int/2addr v9, v3

    neg-int v3, v7

    mul-int v3, v3, v21

    add-int/2addr v1, v3

    move/from16 v6, v22

    :cond_2
    add-int/lit8 v3, p1, 0x38

    aget v7, p0, v3

    if-eqz v7, :cond_3

    mul-int v4, v4, v7

    add-int/2addr v12, v4

    neg-int v4, v15

    mul-int v4, v4, v7

    add-int/2addr v14, v4

    mul-int v13, v13, v7

    add-int v16, v16, v13

    neg-int v4, v5

    mul-int v4, v4, v7

    add-int/2addr v11, v4

    :cond_3
    add-int v4, v6, v12

    shr-int/2addr v4, v2

    aput v4, p0, p1

    add-int v4, v8, v14

    shr-int/2addr v4, v2

    aput v4, p0, v20

    add-int v4, v9, v16

    shr-int/2addr v4, v2

    aput v4, p0, v17

    add-int v4, v1, v11

    shr-int/2addr v4, v2

    aput v4, p0, v18

    sub-int/2addr v1, v11

    shr-int/2addr v1, v2

    aput v1, p0, v10

    sub-int v9, v9, v16

    shr-int v1, v9, v2

    aput v1, p0, v0

    sub-int/2addr v8, v14

    shr-int v0, v8, v2

    aput v0, p0, v19

    sub-int/2addr v6, v12

    shr-int v0, v6, v2

    aput v0, p0, v3

    return-void
.end method

.method private static final idctRow([II)V
    .locals 24

    sget v0, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->W4:I

    aget v1, p0, p1

    mul-int v1, v1, v0

    sget v2, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->ROW_SHIFT:I

    add-int/lit8 v3, v2, -0x1

    const/4 v4, 0x1

    shl-int v3, v4, v3

    add-int/2addr v1, v3

    sget v3, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->W2:I

    add-int/lit8 v4, p1, 0x2

    aget v5, p0, v4

    mul-int v6, v3, v5

    add-int/2addr v6, v1

    sget v7, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->W6:I

    mul-int v8, v7, v5

    add-int/2addr v8, v1

    mul-int v9, v7, v5

    sub-int v9, v1, v9

    mul-int v5, v5, v3

    sub-int/2addr v1, v5

    sget v5, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->W1:I

    add-int/lit8 v10, p1, 0x1

    aget v11, p0, v10

    mul-int v12, v5, v11

    sget v13, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->W3:I

    add-int/lit8 v14, p1, 0x3

    aget v15, p0, v14

    mul-int v16, v13, v15

    add-int v12, v12, v16

    mul-int v16, v13, v11

    move/from16 v17, v14

    sget v14, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->W7:I

    move/from16 v18, v4

    neg-int v4, v14

    mul-int v4, v4, v15

    add-int v16, v16, v4

    sget v4, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->W5:I

    mul-int v19, v4, v11

    move/from16 v20, v10

    neg-int v10, v5

    mul-int v10, v10, v15

    add-int v19, v19, v10

    mul-int v11, v11, v14

    neg-int v10, v4

    mul-int v10, v10, v15

    add-int/2addr v11, v10

    add-int/lit8 v10, p1, 0x4

    aget v15, p0, v10

    if-nez v15, :cond_0

    add-int/lit8 v21, p1, 0x5

    aget v21, p0, v21

    if-nez v21, :cond_0

    add-int/lit8 v21, p1, 0x6

    aget v21, p0, v21

    if-nez v21, :cond_0

    add-int/lit8 v21, p1, 0x7

    aget v21, p0, v21

    if-eqz v21, :cond_1

    :cond_0
    mul-int v21, v0, v15

    add-int/lit8 v22, p1, 0x6

    aget v22, p0, v22

    mul-int v23, v7, v22

    add-int v21, v21, v23

    add-int v6, v6, v21

    move/from16 v21, v6

    neg-int v6, v0

    mul-int v6, v6, v15

    mul-int v23, v3, v22

    sub-int v6, v6, v23

    add-int/2addr v8, v6

    neg-int v6, v0

    mul-int v6, v6, v15

    mul-int v3, v3, v22

    add-int/2addr v6, v3

    add-int/2addr v9, v6

    mul-int v0, v0, v15

    mul-int v7, v7, v22

    sub-int/2addr v0, v7

    add-int/2addr v1, v0

    add-int/lit8 v0, p1, 0x5

    aget v0, p0, v0

    mul-int v3, v4, v0

    add-int/2addr v12, v3

    add-int/lit8 v3, p1, 0x7

    aget v3, p0, v3

    mul-int v6, v14, v3

    add-int/2addr v12, v6

    neg-int v6, v5

    mul-int v6, v6, v0

    add-int v16, v16, v6

    neg-int v4, v4

    mul-int v4, v4, v3

    add-int v16, v16, v4

    mul-int v14, v14, v0

    add-int v19, v19, v14

    mul-int v4, v13, v3

    add-int v19, v19, v4

    mul-int v13, v13, v0

    add-int/2addr v11, v13

    neg-int v0, v5

    mul-int v0, v0, v3

    add-int/2addr v11, v0

    move/from16 v6, v21

    :cond_1
    add-int/lit8 v0, p1, 0x0

    add-int v3, v6, v12

    shr-int/2addr v3, v2

    aput v3, p0, v0

    add-int/lit8 v0, p1, 0x7

    sub-int/2addr v6, v12

    shr-int v3, v6, v2

    aput v3, p0, v0

    add-int v0, v8, v16

    shr-int/2addr v0, v2

    aput v0, p0, v20

    add-int/lit8 v0, p1, 0x6

    sub-int v8, v8, v16

    shr-int v3, v8, v2

    aput v3, p0, v0

    add-int v0, v9, v19

    shr-int/2addr v0, v2

    aput v0, p0, v18

    add-int/lit8 v0, p1, 0x5

    sub-int v9, v9, v19

    shr-int v3, v9, v2

    aput v3, p0, v0

    add-int v0, v1, v11

    shr-int/2addr v0, v2

    aput v0, p0, v17

    sub-int/2addr v1, v11

    shr-int v0, v1, v2

    aput v0, p0, v10

    return-void
.end method
