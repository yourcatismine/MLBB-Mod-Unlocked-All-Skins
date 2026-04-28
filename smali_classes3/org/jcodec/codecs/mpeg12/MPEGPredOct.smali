.class public Lorg/jcodec/codecs/mpeg12/MPEGPredOct;
.super Lorg/jcodec/codecs/mpeg12/MPEGPred;
.source "MPEGPredOct.java"


# static fields
.field private static final COEFF:[[I


# instance fields
.field private tmp:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x8

    new-array v0, v0, [[I

    const/4 v1, 0x6

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_1

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_2

    const/4 v3, 0x2

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_3

    const/4 v3, 0x3

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_4

    const/4 v3, 0x4

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_5

    const/4 v3, 0x5

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_6

    aput-object v2, v0, v1

    new-array v1, v1, [I

    fill-array-data v1, :array_7

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sput-object v0, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->COEFF:[[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x80
        0x0
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        -0x6
        0x7b
        0xc
        -0x1
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x2
        -0xb
        0x6c
        0x24
        -0x8
        0x1
    .end array-data

    :array_3
    .array-data 4
        0x0
        -0x9
        0x5d
        0x32
        -0x6
        0x0
    .end array-data

    :array_4
    .array-data 4
        0x3
        -0x10
        0x4d
        0x4d
        -0x10
        0x3
    .end array-data

    :array_5
    .array-data 4
        0x0
        -0x6
        0x32
        0x5d
        -0x9
        0x0
    .end array-data

    :array_6
    .array-data 4
        0x1
        -0x8
        0x24
        0x6c
        -0xb
        0x2
    .end array-data

    :array_7
    .array-data 4
        0x0
        -0x1
        0xc
        0x7b
        -0x6
        0x0
    .end array-data
.end method

.method public constructor <init>(Lorg/jcodec/codecs/mpeg12/MPEGPred;)V
    .locals 2

    iget-object v0, p1, Lorg/jcodec/codecs/mpeg12/MPEGPred;->fCode:[[I

    iget v1, p1, Lorg/jcodec/codecs/mpeg12/MPEGPred;->chromaFormat:I

    iget-boolean p1, p1, Lorg/jcodec/codecs/mpeg12/MPEGPred;->topFieldFirst:Z

    invoke-direct {p0, v0, v1, p1}, Lorg/jcodec/codecs/mpeg12/MPEGPred;-><init>([[IIZ)V

    const/16 p1, 0x150

    new-array p1, p1, [I

    iput-object p1, p0, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->tmp:[I

    return-void
.end method

.method private predictFullXSubYSafe([BIIIIIII[IIIII)V
    .locals 17

    move/from16 v0, p11

    sget-object v1, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->COEFF:[[I

    aget-object v1, v1, p4

    mul-int v2, v0, p10

    shl-int v3, p3, p7

    add-int v3, v3, p8

    mul-int v3, v3, p5

    add-int v3, v3, p2

    shl-int v4, p5, p7

    const/4 v5, 0x1

    add-int/lit8 v6, p7, 0x1

    shl-int v6, p5, v6

    add-int v7, v6, v4

    mul-int v8, p13, v0

    sub-int v9, v4, v0

    const/4 v10, 0x0

    move/from16 v11, p12

    const/4 v12, 0x0

    :goto_0
    if-ge v12, v11, :cond_1

    const/4 v13, 0x0

    :goto_1
    if-ge v13, v0, :cond_0

    sub-int v14, v3, v6

    aget-byte v14, p1, v14

    aget v15, v1, v10

    mul-int v14, v14, v15

    sub-int v15, v3, v4

    aget-byte v15, p1, v15

    aget v16, v1, v5

    mul-int v15, v15, v16

    add-int/2addr v14, v15

    aget-byte v15, p1, v3

    const/16 v16, 0x2

    aget v16, v1, v16

    mul-int v15, v15, v16

    add-int/2addr v14, v15

    add-int v15, v3, v4

    aget-byte v15, p1, v15

    const/16 v16, 0x3

    aget v16, v1, v16

    mul-int v15, v15, v16

    add-int/2addr v14, v15

    add-int v15, v3, v6

    aget-byte v15, p1, v15

    const/16 v16, 0x4

    aget v16, v1, v16

    mul-int v15, v15, v16

    add-int/2addr v14, v15

    add-int v15, v3, v7

    aget-byte v15, p1, v15

    const/16 v16, 0x5

    aget v16, v1, v16

    mul-int v15, v15, v16

    add-int/2addr v14, v15

    add-int/lit8 v14, v14, 0x40

    shr-int/lit8 v14, v14, 0x7

    add-int/lit16 v14, v14, 0x80

    aput v14, p9, v2

    add-int/lit8 v13, v13, 0x1

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/2addr v3, v9

    add-int/2addr v2, v8

    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private predictFullXSubYUnSafe([BIIIIIII[IIIII)V
    .locals 19

    move/from16 v0, p11

    sget-object v1, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->COEFF:[[I

    aget-object v1, v1, p4

    mul-int v2, v0, p10

    mul-int v11, p13, v0

    const/4 v12, 0x0

    move/from16 v13, p12

    const/4 v14, 0x0

    :goto_0
    if-ge v14, v13, :cond_1

    add-int v3, v14, p3

    shl-int v3, v3, p7

    add-int v15, v3, p8

    move/from16 v16, v2

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v0, :cond_0

    add-int/lit8 v17, v16, 0x1

    add-int v6, v10, p2

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v4, p5

    move/from16 v5, p6

    move v7, v15

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v18, v10

    move-object v10, v1

    invoke-virtual/range {v2 .. v10}, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->getPix6Vert([BIIIIII[I)I

    move-result v2

    add-int/lit8 v2, v2, 0x40

    shr-int/lit8 v2, v2, 0x7

    aput v2, p9, v16

    add-int/lit8 v10, v18, 0x1

    move/from16 v16, v17

    goto :goto_1

    :cond_0
    add-int v2, v16, v11

    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private predictSubXFullYSafe([BIIIIIII[IIIII)V
    .locals 15

    move/from16 v0, p11

    sget-object v1, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->COEFF:[[I

    aget-object v1, v1, p3

    shl-int v2, p4, p7

    add-int v2, v2, p8

    mul-int v2, v2, p5

    add-int v2, v2, p2

    mul-int v3, v0, p10

    shl-int v4, p5, p7

    sub-int/2addr v4, v0

    mul-int v5, p13, v0

    const/4 v6, 0x0

    move/from16 v7, p12

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v7, :cond_1

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v0, :cond_0

    add-int/lit8 v10, v3, 0x1

    add-int/lit8 v11, v2, -0x2

    aget-byte v11, p1, v11

    aget v12, v1, v6

    mul-int v11, v11, v12

    add-int/lit8 v12, v2, -0x1

    aget-byte v12, p1, v12

    const/4 v13, 0x1

    aget v13, v1, v13

    mul-int v12, v12, v13

    add-int/2addr v11, v12

    aget-byte v12, p1, v2

    const/4 v13, 0x2

    aget v13, v1, v13

    mul-int v12, v12, v13

    add-int/2addr v11, v12

    add-int/lit8 v12, v2, 0x1

    aget-byte v13, p1, v12

    const/4 v14, 0x3

    aget v14, v1, v14

    mul-int v13, v13, v14

    add-int/2addr v11, v13

    add-int/lit8 v13, v2, 0x2

    aget-byte v13, p1, v13

    const/4 v14, 0x4

    aget v14, v1, v14

    mul-int v13, v13, v14

    add-int/2addr v11, v13

    add-int/lit8 v2, v2, 0x3

    aget-byte v2, p1, v2

    const/4 v13, 0x5

    aget v13, v1, v13

    mul-int v2, v2, v13

    add-int/2addr v11, v2

    add-int/lit8 v11, v11, 0x40

    shr-int/lit8 v2, v11, 0x7

    add-int/lit16 v2, v2, 0x80

    aput v2, p9, v3

    add-int/lit8 v9, v9, 0x1

    move v3, v10

    move v2, v12

    goto :goto_1

    :cond_0
    add-int/2addr v2, v4

    add-int/2addr v3, v5

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private predictSubXFullYUnSafe([BIIIIIII[IIIII)V
    .locals 19

    move/from16 v0, p11

    sget-object v1, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->COEFF:[[I

    aget-object v1, v1, p3

    mul-int v2, v0, p10

    mul-int v11, p13, v0

    const/4 v12, 0x0

    move/from16 v13, p12

    const/4 v14, 0x0

    :goto_0
    if-ge v14, v13, :cond_1

    add-int v3, v14, p4

    shl-int v3, v3, p7

    add-int v15, v3, p8

    move/from16 v16, v2

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v0, :cond_0

    add-int/lit8 v17, v16, 0x1

    add-int v6, v10, p2

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v4, p5

    move/from16 v5, p6

    move v7, v15

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v18, v10

    move-object v10, v1

    invoke-virtual/range {v2 .. v10}, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->getPix6([BIIIIII[I)I

    move-result v2

    add-int/lit8 v2, v2, 0x40

    shr-int/lit8 v2, v2, 0x7

    aput v2, p9, v16

    add-int/lit8 v10, v18, 0x1

    move/from16 v16, v17

    goto :goto_1

    :cond_0
    add-int v2, v16, v11

    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private predictSubXSubYSafe([BIIIIIIII[IIIII)V
    .locals 24

    move-object/from16 v0, p0

    move/from16 v1, p12

    move/from16 v2, p13

    sget-object v3, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->COEFF:[[I

    aget-object v3, v3, p3

    const/4 v4, 0x2

    add-int/lit8 v5, p4, -0x2

    shl-int v5, v5, p8

    add-int v5, v5, p9

    mul-int v5, v5, p6

    add-int v5, v5, p2

    mul-int v6, v1, p11

    shl-int v7, p6, p8

    sub-int/2addr v7, v1

    mul-int v8, p14, v1

    shl-int/lit8 v9, v1, 0x1

    add-int v10, v9, v1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_0
    add-int/lit8 v14, v2, 0x5

    const/16 v16, 0x3

    const/16 v17, 0x5

    const/16 v18, 0x1

    if-ge v12, v14, :cond_1

    const/4 v14, 0x0

    :goto_1
    if-ge v14, v1, :cond_0

    iget-object v15, v0, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->tmp:[I

    add-int/lit8 v19, v5, -0x2

    aget-byte v19, p1, v19

    aget v20, v3, v11

    mul-int v19, v19, v20

    add-int/lit8 v20, v5, -0x1

    aget-byte v20, p1, v20

    aget v21, v3, v18

    mul-int v20, v20, v21

    add-int v19, v19, v20

    aget-byte v20, p1, v5

    aget v21, v3, v4

    mul-int v20, v20, v21

    add-int v19, v19, v20

    add-int/lit8 v20, v5, 0x1

    aget-byte v21, p1, v20

    aget v22, v3, v16

    mul-int v21, v21, v22

    add-int v19, v19, v21

    add-int/lit8 v21, v5, 0x2

    aget-byte v21, p1, v21

    const/16 v22, 0x4

    aget v23, v3, v22

    mul-int v21, v21, v23

    add-int v19, v19, v21

    add-int/lit8 v5, v5, 0x3

    aget-byte v5, p1, v5

    aget v21, v3, v17

    mul-int v5, v5, v21

    add-int v19, v19, v5

    aput v19, v15, v13

    add-int/lit8 v14, v14, 0x1

    add-int/lit8 v13, v13, 0x1

    move/from16 v5, v20

    goto :goto_1

    :cond_0
    add-int/2addr v5, v7

    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    :cond_1
    sget-object v3, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->COEFF:[[I

    aget-object v3, v3, p5

    move v7, v9

    const/4 v5, 0x0

    :goto_2
    if-ge v5, v2, :cond_3

    const/4 v12, 0x0

    :goto_3
    if-ge v12, v1, :cond_2

    iget-object v13, v0, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->tmp:[I

    sub-int v14, v7, v9

    aget v14, v13, v14

    aget v15, v3, v11

    mul-int v14, v14, v15

    sub-int v15, v7, v1

    aget v15, v13, v15

    aget v19, v3, v18

    mul-int v15, v15, v19

    add-int/2addr v14, v15

    aget v15, v13, v7

    aget v19, v3, v4

    mul-int v15, v15, v19

    add-int/2addr v14, v15

    add-int v15, v7, v1

    aget v15, v13, v15

    aget v19, v3, v16

    mul-int v15, v15, v19

    add-int/2addr v14, v15

    add-int v15, v7, v9

    aget v15, v13, v15

    const/16 v19, 0x4

    aget v20, v3, v19

    mul-int v15, v15, v20

    add-int/2addr v14, v15

    add-int v15, v7, v10

    aget v13, v13, v15

    aget v15, v3, v17

    mul-int v13, v13, v15

    add-int/2addr v14, v13

    add-int/lit16 v14, v14, 0x2000

    shr-int/lit8 v13, v14, 0xe

    add-int/lit16 v13, v13, 0x80

    aput v13, p10, v6

    add-int/lit8 v12, v12, 0x1

    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_2
    const/16 v19, 0x4

    add-int/2addr v6, v8

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_3
    return-void
.end method

.method private predictSubXSubYUnSafe([BIIIIIIII[IIIII)V
    .locals 23

    move-object/from16 v9, p0

    move/from16 v10, p12

    move/from16 v11, p13

    mul-int v12, v10, p11

    shl-int/lit8 v13, v10, 0x1

    add-int v14, v13, v10

    mul-int v15, p14, v10

    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->COEFF:[[I

    aget-object v16, v0, p3

    const/4 v0, -0x2

    const/16 v17, 0x0

    const/4 v0, 0x0

    const/4 v8, -0x2

    :goto_0
    add-int/lit8 v1, v11, 0x3

    if-ge v8, v1, :cond_1

    add-int v1, v8, p4

    shl-int v1, v1, p8

    add-int v18, v1, p9

    move/from16 v19, v0

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v10, :cond_0

    iget-object v6, v9, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->tmp:[I

    add-int v4, v7, p2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p6

    move/from16 v3, p7

    move/from16 v5, v18

    move-object/from16 v20, v6

    move/from16 v6, p8

    move/from16 v21, v7

    move/from16 v7, p9

    move/from16 v22, v8

    move-object/from16 v8, v16

    invoke-virtual/range {v0 .. v8}, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->getPix6([BIIIIII[I)I

    move-result v0

    aput v0, v20, v19

    add-int/lit8 v7, v21, 0x1

    add-int/lit8 v19, v19, 0x1

    move/from16 v8, v22

    goto :goto_1

    :cond_0
    move/from16 v22, v8

    add-int/lit8 v8, v22, 0x1

    move/from16 v0, v19

    goto :goto_0

    :cond_1
    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->COEFF:[[I

    aget-object v0, v0, p5

    move v2, v13

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v11, :cond_3

    const/4 v3, 0x0

    :goto_3
    if-ge v3, v10, :cond_2

    iget-object v4, v9, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->tmp:[I

    sub-int v5, v2, v13

    aget v5, v4, v5

    aget v6, v0, v17

    mul-int v5, v5, v6

    sub-int v6, v2, v10

    aget v6, v4, v6

    const/4 v7, 0x1

    aget v7, v0, v7

    mul-int v6, v6, v7

    add-int/2addr v5, v6

    aget v6, v4, v2

    const/4 v7, 0x2

    aget v7, v0, v7

    mul-int v6, v6, v7

    add-int/2addr v5, v6

    add-int v6, v2, v10

    aget v6, v4, v6

    const/4 v7, 0x3

    aget v7, v0, v7

    mul-int v6, v6, v7

    add-int/2addr v5, v6

    add-int v6, v2, v13

    aget v6, v4, v6

    const/4 v7, 0x4

    aget v7, v0, v7

    mul-int v6, v6, v7

    add-int/2addr v5, v6

    add-int v6, v2, v14

    aget v4, v4, v6

    const/4 v6, 0x5

    aget v6, v0, v6

    mul-int v4, v4, v6

    add-int/2addr v5, v4

    add-int/lit16 v5, v5, 0x2000

    shr-int/lit8 v4, v5, 0xe

    aput v4, p10, v12

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_2
    add-int/2addr v12, v15

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    return-void
.end method


# virtual methods
.method protected getPix6([BIIIIII[I)I
    .locals 12

    move/from16 v0, p4

    move/from16 v1, p7

    const/4 v2, 0x1

    shl-int v3, v2, p6

    sub-int v3, p3, v3

    add-int/2addr v3, v1

    add-int/lit8 v4, v0, -0x2

    add-int/lit8 v5, p2, -0x1

    const/4 v6, 0x0

    invoke-static {v4, v6, v5}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v4

    add-int/lit8 v7, v0, -0x1

    invoke-static {v7, v6, v5}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v7

    invoke-static {v0, v6, v5}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v8

    add-int/lit8 v9, v0, 0x1

    invoke-static {v9, v6, v5}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v9

    add-int/lit8 v10, v0, 0x2

    invoke-static {v10, v6, v5}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v10

    const/4 v11, 0x3

    add-int/2addr v0, v11

    invoke-static {v0, v6, v5}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v0

    move/from16 v5, p5

    invoke-static {v5, v1, v3}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v1

    mul-int v1, v1, p2

    add-int/2addr v4, v1

    aget-byte v3, p1, v4

    aget v4, p8, v6

    mul-int v3, v3, v4

    add-int/2addr v7, v1

    aget-byte v4, p1, v7

    aget v2, p8, v2

    mul-int v4, v4, v2

    add-int/2addr v3, v4

    add-int/2addr v8, v1

    aget-byte v2, p1, v8

    const/4 v4, 0x2

    aget v4, p8, v4

    mul-int v2, v2, v4

    add-int/2addr v3, v2

    add-int/2addr v9, v1

    aget-byte v2, p1, v9

    aget v4, p8, v11

    mul-int v2, v2, v4

    add-int/2addr v3, v2

    add-int/2addr v10, v1

    aget-byte v2, p1, v10

    const/4 v4, 0x4

    aget v4, p8, v4

    mul-int v2, v2, v4

    add-int/2addr v3, v2

    add-int/2addr v1, v0

    aget-byte v0, p1, v1

    const/4 v1, 0x5

    aget v1, p8, v1

    mul-int v0, v0, v1

    add-int/2addr v3, v0

    add-int/lit16 v3, v3, 0x4000

    return v3
.end method

.method protected getPix6Vert([BIIIIII[I)I
    .locals 13

    move/from16 v0, p5

    move/from16 v1, p7

    const/4 v2, 0x1

    shl-int v3, v2, p6

    sub-int v4, p3, v3

    add-int/2addr v4, v1

    const/4 v5, 0x2

    shl-int v6, v5, p6

    sub-int v7, v0, v6

    invoke-static {v7, v1, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v7

    sub-int v8, v0, v3

    invoke-static {v8, v1, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v8

    const/4 v9, 0x0

    invoke-static {v0, v9, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v10

    add-int/2addr v3, v0

    invoke-static {v3, v1, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v3

    add-int/2addr v6, v0

    invoke-static {v6, v1, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v6

    const/4 v11, 0x3

    shl-int v12, v11, p6

    add-int/2addr v0, v12

    invoke-static {v0, v1, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v0

    add-int/lit8 v1, p2, -0x1

    move/from16 v4, p4

    invoke-static {v4, v9, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v1

    mul-int v7, v7, p2

    add-int/2addr v7, v1

    aget-byte v4, p1, v7

    aget v7, p8, v9

    mul-int v4, v4, v7

    mul-int v8, v8, p2

    add-int/2addr v8, v1

    aget-byte v7, p1, v8

    aget v2, p8, v2

    mul-int v7, v7, v2

    add-int/2addr v4, v7

    mul-int v10, v10, p2

    add-int/2addr v10, v1

    aget-byte v2, p1, v10

    aget v5, p8, v5

    mul-int v2, v2, v5

    add-int/2addr v4, v2

    mul-int v3, v3, p2

    add-int/2addr v3, v1

    aget-byte v2, p1, v3

    aget v3, p8, v11

    mul-int v2, v2, v3

    add-int/2addr v4, v2

    mul-int v6, v6, p2

    add-int/2addr v6, v1

    aget-byte v2, p1, v6

    const/4 v3, 0x4

    aget v3, p8, v3

    mul-int v2, v2, v3

    add-int/2addr v4, v2

    mul-int v0, v0, p2

    add-int/2addr v0, v1

    aget-byte v0, p1, v0

    const/4 v1, 0x5

    aget v1, p8, v1

    mul-int v0, v0, v1

    add-int/2addr v4, v0

    add-int/lit16 v4, v4, 0x4000

    return v4
.end method

.method public predictPlane([BIIIIII[IIIII)V
    .locals 15

    shr-int/lit8 v2, p2, 0x3

    shr-int/lit8 v4, p3, 0x3

    shr-int/lit8 v12, p10, 0x3

    shr-int/lit8 v13, p11, 0x3

    const/4 v0, 0x2

    if-lt v2, v0, :cond_0

    if-lt v4, v0, :cond_0

    add-int v0, v2, v12

    add-int/lit8 v0, v0, 0x3

    move/from16 v6, p4

    if-ge v0, v6, :cond_1

    add-int v0, v4, v13

    add-int/lit8 v0, v0, 0x3

    shl-int v0, v0, p6

    move/from16 v7, p5

    if-ge v0, v7, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move/from16 v6, p4

    :cond_1
    move/from16 v7, p5

    :cond_2
    const/4 v0, 0x0

    :goto_0
    and-int/lit8 v3, p2, 0x7

    if-nez v3, :cond_6

    and-int/lit8 v5, p3, 0x7

    if-nez v5, :cond_4

    if-eqz v0, :cond_3

    move-object v0, p0

    move-object/from16 v1, p1

    move v3, v4

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move v10, v12

    move v11, v13

    move/from16 v12, p12

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->predictFullXFullYSafe([BIIIIII[IIIII)V

    goto/16 :goto_1

    :cond_3
    move-object v0, p0

    move-object/from16 v1, p1

    move v3, v4

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move v10, v12

    move v11, v13

    move/from16 v12, p12

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->predictFullXFullYUnSafe([BIIIIII[IIIII)V

    goto/16 :goto_1

    :cond_4
    if-eqz v0, :cond_5

    move-object v0, p0

    move-object/from16 v1, p1

    move v3, v4

    move v4, v5

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    move v11, v12

    move v12, v13

    move/from16 v13, p12

    invoke-direct/range {v0 .. v13}, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->predictFullXSubYSafe([BIIIIIII[IIIII)V

    goto/16 :goto_1

    :cond_5
    move-object v0, p0

    move-object/from16 v1, p1

    move v3, v4

    move v4, v5

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    move v11, v12

    move v12, v13

    move/from16 v13, p12

    invoke-direct/range {v0 .. v13}, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->predictFullXSubYUnSafe([BIIIIIII[IIIII)V

    goto/16 :goto_1

    :cond_6
    and-int/lit8 v5, p3, 0x7

    if-nez v5, :cond_8

    if-eqz v0, :cond_7

    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    move v11, v12

    move v12, v13

    move/from16 v13, p12

    invoke-direct/range {v0 .. v13}, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->predictSubXFullYSafe([BIIIIIII[IIIII)V

    goto :goto_1

    :cond_7
    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    move v11, v12

    move v12, v13

    move/from16 v13, p12

    invoke-direct/range {v0 .. v13}, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->predictSubXFullYUnSafe([BIIIIIII[IIIII)V

    goto :goto_1

    :cond_8
    if-eqz v0, :cond_9

    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move/from16 v14, p12

    invoke-direct/range {v0 .. v14}, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->predictSubXSubYSafe([BIIIIIIII[IIIII)V

    goto :goto_1

    :cond_9
    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move/from16 v14, p12

    invoke-direct/range {v0 .. v14}, Lorg/jcodec/codecs/mpeg12/MPEGPredOct;->predictSubXSubYUnSafe([BIIIIIIII[IIIII)V

    :goto_1
    return-void
.end method
