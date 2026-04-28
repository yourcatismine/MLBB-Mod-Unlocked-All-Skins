.class public Lorg/jcodec/common/dct/FfmpegIntDct;
.super Ljava/lang/Object;
.source "FfmpegIntDct.java"


# static fields
.field private static final CONST_BITS:I = 0xd

.field private static final D1:I = 0xb

.field private static final D2:I = 0x12

.field private static final DCTSIZE:I = 0x8

.field private static final DCTSIZE_0:I = 0x0

.field private static final DCTSIZE_1:I = 0x8

.field private static final DCTSIZE_2:I = 0x10

.field private static final DCTSIZE_3:I = 0x18

.field private static final DCTSIZE_4:I = 0x20

.field private static final DCTSIZE_5:I = 0x28

.field private static final DCTSIZE_6:I = 0x30

.field private static final DCTSIZE_7:I = 0x38

.field private static final FIX_0_211164243:S = 0x6c2s

.field private static final FIX_0_275899380:S = 0x8d4s

.field private static final FIX_0_298631336:S = 0x98es

.field private static final FIX_0_390180644:S = 0xc7cs

.field private static final FIX_0_509795579:S = 0x1050s

.field private static final FIX_0_541196100:S = 0x1151s

.field private static final FIX_0_601344887:S = 0x133es

.field private static final FIX_0_765366865:S = 0x187es

.field private static final FIX_0_785694958:S = 0x1924s

.field private static final FIX_0_899976223:S = 0x1ccds

.field private static final FIX_1_061594337:S = 0x21f9s

.field private static final FIX_1_111140466:S = 0x238es

.field private static final FIX_1_175875602:S = 0x25a1s

.field private static final FIX_1_306562965:S = 0x29cfs

.field private static final FIX_1_387039845:S = 0x2c63s

.field private static final FIX_1_451774981:S = 0x2e75s

.field private static final FIX_1_501321110:S = 0x300bs

.field private static final FIX_1_662939225:S = 0x3537s

.field private static final FIX_1_847759065:S = 0x3b21s

.field private static final FIX_1_961570560:S = 0x3ec5s

.field private static final FIX_2_053119869:S = 0x41b3s

.field private static final FIX_2_172734803:S = 0x4587s

.field private static final FIX_2_562915447:S = 0x5203s

.field private static final FIX_3_072711026:S = 0x6254s

.field private static final ONEHALF_11:I = 0x400

.field private static final ONEHALF_18:I = 0x20000

.field private static final PASS1_BITS:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final DESCALE(II)I
    .locals 2

    add-int/lit8 v0, p1, -0x1

    const/4 v1, 0x1

    shl-int v0, v1, v0

    add-int/2addr p0, v0

    shr-int/2addr p0, p1

    return p0
.end method

.method private static final DESCALE11(I)S
    .locals 0

    add-int/lit16 p0, p0, 0x400

    shr-int/lit8 p0, p0, 0xb

    int-to-short p0, p0

    return p0
.end method

.method private static final DESCALE18(I)S
    .locals 1

    const/high16 v0, 0x20000

    add-int/2addr p0, v0

    shr-int/lit8 p0, p0, 0x12

    int-to-short p0, p0

    return p0
.end method

.method private static MULTIPLY(IS)I
    .locals 0

    int-to-short p0, p0

    mul-int p1, p1, p0

    return p1
.end method

.method private static advance(Ljava/nio/ShortBuffer;I)Ljava/nio/ShortBuffer;
    .locals 1

    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->position()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Ljava/nio/ShortBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->slice()Ljava/nio/ShortBuffer;

    move-result-object p0

    return-object p0
.end method

.method private static final pass1(Ljava/nio/ShortBuffer;)V
    .locals 17

    invoke-virtual/range {p0 .. p0}, Ljava/nio/ShortBuffer;->duplicate()Ljava/nio/ShortBuffer;

    move-result-object v0

    const/4 v1, 0x7

    const/4 v2, 0x7

    :goto_0
    if-ltz v2, :cond_14

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v4

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v6

    const/4 v7, 0x2

    invoke-virtual {v0, v7}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v8

    const/4 v9, 0x3

    invoke-virtual {v0, v9}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v10

    const/4 v11, 0x4

    invoke-virtual {v0, v11}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v11

    const/4 v12, 0x5

    invoke-virtual {v0, v12}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v12

    const/4 v13, 0x6

    invoke-virtual {v0, v13}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v13

    invoke-virtual {v0, v1}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v14

    or-int v15, v11, v6

    or-int/2addr v15, v12

    or-int/2addr v15, v8

    or-int/2addr v15, v13

    or-int/2addr v15, v10

    or-int/2addr v15, v14

    const/16 v9, 0x8

    if-nez v15, :cond_1

    if-eqz v4, :cond_0

    shl-int/lit8 v4, v4, 0x2

    :goto_1
    if-ge v3, v9, :cond_0

    int-to-short v5, v4

    invoke-virtual {v0, v3, v5}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    invoke-static {v0, v9}, Lorg/jcodec/common/dct/FfmpegIntDct;->advance(Ljava/nio/ShortBuffer;I)Ljava/nio/ShortBuffer;

    move-result-object v0

    move/from16 v16, v2

    const/4 v2, 0x7

    goto/16 :goto_7

    :cond_1
    const/16 v15, 0x1151

    if-eqz v10, :cond_3

    if-eqz v6, :cond_2

    add-int v9, v6, v10

    invoke-static {v9, v15}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v9

    neg-int v10, v10

    const/16 v15, 0x3b21

    invoke-static {v10, v15}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    add-int/2addr v10, v9

    const/16 v15, 0x187e

    invoke-static {v6, v15}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v6

    add-int/2addr v9, v6

    add-int v6, v4, v8

    shl-int/lit8 v6, v6, 0xd

    sub-int/2addr v4, v8

    shl-int/lit8 v4, v4, 0xd

    add-int v8, v6, v9

    sub-int/2addr v6, v9

    add-int v9, v4, v10

    sub-int/2addr v4, v10

    goto :goto_3

    :cond_2
    neg-int v6, v10

    const/16 v9, 0x29cf

    invoke-static {v6, v9}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v6

    invoke-static {v10, v15}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v9

    add-int v10, v4, v8

    shl-int/lit8 v10, v10, 0xd

    sub-int/2addr v4, v8

    shl-int/lit8 v4, v4, 0xd

    add-int v8, v10, v9

    sub-int v9, v10, v9

    add-int v10, v4, v6

    sub-int/2addr v4, v6

    move v6, v9

    goto :goto_2

    :cond_3
    if-eqz v6, :cond_4

    invoke-static {v6, v15}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v9

    const/16 v10, 0x29cf

    invoke-static {v6, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v6

    add-int v10, v4, v8

    shl-int/lit8 v10, v10, 0xd

    sub-int/2addr v4, v8

    shl-int/lit8 v4, v4, 0xd

    add-int v8, v10, v6

    sub-int v6, v10, v6

    add-int v10, v4, v9

    sub-int/2addr v4, v9

    :goto_2
    move v9, v10

    goto :goto_3

    :cond_4
    add-int v6, v4, v8

    shl-int/lit8 v6, v6, 0xd

    sub-int/2addr v4, v8

    shl-int/lit8 v9, v4, 0xd

    move v8, v6

    move v4, v9

    :goto_3
    const/16 v3, 0x25a1

    if-eqz v14, :cond_c

    const/16 v15, 0x98e

    if-eqz v13, :cond_8

    if-eqz v12, :cond_6

    if-eqz v11, :cond_5

    add-int v10, v14, v11

    add-int v7, v13, v12

    add-int v5, v14, v12

    add-int v1, v13, v11

    move/from16 v16, v2

    add-int v2, v5, v1

    invoke-static {v2, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    invoke-static {v14, v15}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v3

    const/16 v14, 0x41b3

    invoke-static {v13, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v13

    const/16 v14, 0x6254

    invoke-static {v12, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v12

    const/16 v14, 0x300b

    invoke-static {v11, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v11

    neg-int v10, v10

    const/16 v14, 0x1ccd

    invoke-static {v10, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    neg-int v7, v7

    const/16 v14, 0x5203

    invoke-static {v7, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v7

    neg-int v5, v5

    const/16 v14, 0x3ec5

    invoke-static {v5, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    neg-int v1, v1

    const/16 v14, 0xc7c

    invoke-static {v1, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    add-int/2addr v5, v2

    add-int/2addr v1, v2

    add-int v2, v10, v5

    add-int/2addr v3, v2

    add-int v2, v7, v1

    add-int/2addr v13, v2

    add-int/2addr v7, v5

    add-int/2addr v12, v7

    add-int/2addr v10, v1

    add-int/2addr v11, v10

    goto/16 :goto_6

    :cond_5
    move/from16 v16, v2

    add-int v1, v13, v12

    add-int v2, v14, v12

    add-int v5, v2, v13

    invoke-static {v5, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v3

    invoke-static {v14, v15}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    const/16 v7, 0x41b3

    invoke-static {v13, v7}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v7

    const/16 v10, 0x6254

    invoke-static {v12, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    neg-int v11, v14

    const/16 v12, 0x1ccd

    invoke-static {v11, v12}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v11

    neg-int v1, v1

    const/16 v12, 0x5203

    invoke-static {v1, v12}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    neg-int v2, v2

    const/16 v12, 0x3ec5

    invoke-static {v2, v12}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    neg-int v12, v13

    const/16 v13, 0xc7c

    invoke-static {v12, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v12

    add-int/2addr v2, v3

    add-int/2addr v12, v3

    add-int v3, v11, v2

    add-int/2addr v3, v5

    add-int v5, v1, v12

    add-int v13, v7, v5

    add-int/2addr v1, v2

    add-int/2addr v1, v10

    add-int/2addr v11, v12

    move v12, v1

    goto/16 :goto_6

    :cond_6
    move/from16 v16, v2

    if-eqz v11, :cond_7

    add-int v1, v14, v11

    add-int v2, v13, v11

    add-int v5, v14, v2

    invoke-static {v5, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v3

    invoke-static {v14, v15}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    const/16 v7, 0x41b3

    invoke-static {v13, v7}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v7

    const/16 v10, 0x300b

    invoke-static {v11, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    neg-int v1, v1

    const/16 v11, 0x1ccd

    invoke-static {v1, v11}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    neg-int v11, v13

    const/16 v12, 0x5203

    invoke-static {v11, v12}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v11

    neg-int v12, v14

    const/16 v13, 0x3ec5

    invoke-static {v12, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v12

    neg-int v2, v2

    const/16 v13, 0xc7c

    invoke-static {v2, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    add-int/2addr v12, v3

    add-int/2addr v2, v3

    add-int v3, v1, v12

    add-int/2addr v3, v5

    add-int v5, v11, v2

    add-int v13, v7, v5

    add-int/2addr v12, v11

    add-int/2addr v1, v2

    goto/16 :goto_4

    :cond_7
    neg-int v1, v14

    const/16 v2, 0x133e

    invoke-static {v1, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    const/16 v5, 0x1ccd

    invoke-static {v1, v5}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    const/16 v7, 0x3ec5

    invoke-static {v1, v7}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    neg-int v7, v13

    const/16 v10, 0x1050

    invoke-static {v7, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    const/16 v11, 0x5203

    invoke-static {v7, v11}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v11

    const/16 v12, 0xc7c

    invoke-static {v7, v12}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v7

    add-int/2addr v13, v14

    invoke-static {v13, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v3

    add-int/2addr v1, v3

    add-int/2addr v7, v3

    add-int v3, v2, v1

    add-int v13, v10, v7

    add-int v12, v11, v1

    add-int v11, v5, v7

    goto/16 :goto_6

    :cond_8
    move/from16 v16, v2

    if-eqz v12, :cond_a

    if-eqz v11, :cond_9

    add-int v1, v14, v11

    add-int v2, v14, v12

    add-int v5, v2, v11

    invoke-static {v5, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v3

    invoke-static {v14, v15}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    const/16 v7, 0x6254

    invoke-static {v12, v7}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v7

    const/16 v10, 0x300b

    invoke-static {v11, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    neg-int v1, v1

    const/16 v13, 0x1ccd

    invoke-static {v1, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    neg-int v12, v12

    const/16 v13, 0x5203

    invoke-static {v12, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v12

    neg-int v2, v2

    const/16 v13, 0x3ec5

    invoke-static {v2, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    neg-int v11, v11

    const/16 v13, 0xc7c

    invoke-static {v11, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v11

    add-int/2addr v2, v3

    add-int/2addr v11, v3

    add-int v3, v1, v2

    add-int/2addr v3, v5

    add-int v13, v12, v11

    add-int/2addr v12, v2

    add-int/2addr v12, v7

    add-int/2addr v1, v11

    goto :goto_4

    :cond_9
    add-int v1, v14, v12

    neg-int v2, v14

    const/16 v5, 0x133e

    invoke-static {v2, v5}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    const/16 v7, 0x1ccd

    invoke-static {v2, v7}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    const/16 v7, 0x1050

    invoke-static {v12, v7}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v7

    neg-int v10, v12

    const/16 v11, 0x5203

    invoke-static {v10, v11}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    invoke-static {v1, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v3

    neg-int v1, v1

    const/16 v11, 0x1924

    invoke-static {v1, v11}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    add-int/2addr v5, v1

    add-int v13, v10, v3

    add-int v12, v7, v1

    add-int v11, v2, v3

    move v3, v5

    goto/16 :goto_6

    :cond_a
    if-eqz v11, :cond_b

    add-int v1, v14, v11

    invoke-static {v1, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    const/16 v3, 0x8d4

    invoke-static {v1, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    neg-int v3, v14

    const/16 v5, 0x3ec5

    invoke-static {v3, v5}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    const/16 v7, 0x3537

    invoke-static {v3, v7}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v3

    neg-int v7, v11

    const/16 v10, 0xc7c

    invoke-static {v7, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v7

    const/16 v10, 0x238e

    invoke-static {v11, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    add-int/2addr v3, v1

    add-int v13, v7, v2

    add-int v12, v5, v2

    :goto_4
    add-int v11, v10, v1

    goto/16 :goto_6

    :cond_b
    neg-int v1, v14

    const/16 v2, 0x2c63

    invoke-static {v1, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    invoke-static {v14, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v13

    const/16 v3, 0x1924

    invoke-static {v1, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v12

    const/16 v1, 0x8d4

    invoke-static {v14, v1}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v11

    goto/16 :goto_5

    :cond_c
    move/from16 v16, v2

    if-eqz v13, :cond_10

    if-eqz v12, :cond_e

    if-eqz v11, :cond_d

    add-int v1, v13, v12

    add-int v2, v13, v11

    add-int v5, v12, v2

    invoke-static {v5, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v3

    const/16 v5, 0x41b3

    invoke-static {v13, v5}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    const/16 v7, 0x6254

    invoke-static {v12, v7}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v7

    const/16 v10, 0x300b

    invoke-static {v11, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    neg-int v11, v11

    const/16 v13, 0x1ccd

    invoke-static {v11, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v11

    neg-int v1, v1

    const/16 v13, 0x5203

    invoke-static {v1, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    neg-int v12, v12

    const/16 v13, 0x3ec5

    invoke-static {v12, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v12

    neg-int v2, v2

    const/16 v13, 0xc7c

    invoke-static {v2, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    add-int/2addr v12, v3

    add-int/2addr v2, v3

    add-int v3, v11, v12

    add-int v13, v1, v2

    add-int/2addr v13, v5

    add-int/2addr v1, v12

    add-int v12, v7, v1

    add-int/2addr v11, v2

    add-int/2addr v11, v10

    goto/16 :goto_6

    :cond_d
    add-int v1, v13, v12

    invoke-static {v1, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    const/16 v3, 0x3537

    invoke-static {v13, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v3

    neg-int v5, v13

    const/16 v7, 0xc7c

    invoke-static {v5, v7}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    neg-int v1, v1

    const/16 v7, 0x2c63

    invoke-static {v1, v7}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    const/16 v7, 0x238e

    invoke-static {v12, v7}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v7

    neg-int v10, v12

    const/16 v11, 0x3ec5

    invoke-static {v10, v11}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    add-int/2addr v10, v2

    add-int v13, v3, v1

    add-int v12, v7, v1

    add-int v11, v5, v2

    move v3, v10

    goto/16 :goto_6

    :cond_e
    if-eqz v11, :cond_f

    add-int v1, v13, v11

    invoke-static {v1, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    neg-int v3, v11

    const/16 v5, 0x1ccd

    invoke-static {v3, v5}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v3

    const/16 v5, 0x133e

    invoke-static {v11, v5}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    neg-int v7, v13

    const/16 v10, 0x1050

    invoke-static {v7, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    const/16 v11, 0x5203

    invoke-static {v7, v11}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v7

    const/16 v11, 0x1924

    invoke-static {v1, v11}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    add-int/2addr v3, v2

    add-int v13, v10, v1

    add-int v12, v7, v2

    add-int v11, v5, v1

    goto/16 :goto_6

    :cond_f
    const/16 v11, 0x1924

    invoke-static {v13, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v3

    const/16 v1, 0x8d4

    invoke-static {v13, v1}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    neg-int v2, v13

    const/16 v5, 0x2c63

    invoke-static {v2, v5}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v12

    invoke-static {v13, v11}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v11

    move v13, v1

    goto :goto_6

    :cond_10
    if-eqz v12, :cond_12

    if-eqz v11, :cond_11

    add-int v1, v11, v12

    const/16 v2, 0x6c2

    invoke-static {v11, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    neg-int v5, v12

    const/16 v7, 0x2e75

    invoke-static {v5, v7}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v7

    const/16 v10, 0x21f9

    invoke-static {v11, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    const/16 v11, 0x4587

    invoke-static {v5, v11}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    const/16 v13, 0x1924

    invoke-static {v1, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v11

    invoke-static {v1, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    sub-int v3, v10, v11

    add-int v13, v5, v11

    add-int v12, v7, v1

    add-int v11, v2, v1

    goto :goto_6

    :cond_11
    const/16 v13, 0x1924

    neg-int v1, v12

    invoke-static {v1, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    const/16 v5, 0x2c63

    invoke-static {v1, v5}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v13

    const/16 v7, 0x8d4

    invoke-static {v1, v7}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    invoke-static {v12, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v11

    move v12, v1

    :goto_5
    move v3, v2

    goto :goto_6

    :cond_12
    const/16 v5, 0x2c63

    const/16 v7, 0x8d4

    const/16 v13, 0x1924

    if-eqz v11, :cond_13

    invoke-static {v11, v7}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    invoke-static {v11, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v13

    invoke-static {v11, v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v12

    invoke-static {v11, v5}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v11

    move v3, v1

    goto :goto_6

    :cond_13
    const/4 v3, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_6
    add-int v1, v8, v11

    invoke-static {v1}, Lorg/jcodec/common/dct/FfmpegIntDct;->DESCALE11(I)S

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    sub-int/2addr v8, v11

    invoke-static {v8}, Lorg/jcodec/common/dct/FfmpegIntDct;->DESCALE11(I)S

    move-result v1

    const/4 v2, 0x7

    invoke-virtual {v0, v2, v1}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    add-int v1, v9, v12

    invoke-static {v1}, Lorg/jcodec/common/dct/FfmpegIntDct;->DESCALE11(I)S

    move-result v1

    const/4 v5, 0x1

    invoke-virtual {v0, v5, v1}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    sub-int/2addr v9, v12

    invoke-static {v9}, Lorg/jcodec/common/dct/FfmpegIntDct;->DESCALE11(I)S

    move-result v1

    const/4 v5, 0x6

    invoke-virtual {v0, v5, v1}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    add-int v1, v4, v13

    invoke-static {v1}, Lorg/jcodec/common/dct/FfmpegIntDct;->DESCALE11(I)S

    move-result v1

    const/4 v5, 0x2

    invoke-virtual {v0, v5, v1}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    sub-int/2addr v4, v13

    invoke-static {v4}, Lorg/jcodec/common/dct/FfmpegIntDct;->DESCALE11(I)S

    move-result v1

    const/4 v4, 0x5

    invoke-virtual {v0, v4, v1}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    add-int v1, v6, v3

    invoke-static {v1}, Lorg/jcodec/common/dct/FfmpegIntDct;->DESCALE11(I)S

    move-result v1

    const/4 v4, 0x3

    invoke-virtual {v0, v4, v1}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    sub-int/2addr v6, v3

    invoke-static {v6}, Lorg/jcodec/common/dct/FfmpegIntDct;->DESCALE11(I)S

    move-result v1

    const/4 v3, 0x4

    invoke-virtual {v0, v3, v1}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lorg/jcodec/common/dct/FfmpegIntDct;->advance(Ljava/nio/ShortBuffer;I)Ljava/nio/ShortBuffer;

    move-result-object v0

    :goto_7
    add-int/lit8 v1, v16, -0x1

    move v2, v1

    const/4 v1, 0x7

    goto/16 :goto_0

    :cond_14
    return-void
.end method

.method private static final pass2(Ljava/nio/ShortBuffer;)V
    .locals 17

    invoke-virtual/range {p0 .. p0}, Ljava/nio/ShortBuffer;->duplicate()Ljava/nio/ShortBuffer;

    move-result-object v0

    const/4 v1, 0x7

    :goto_0
    if-ltz v1, :cond_12

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v3

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v5

    const/16 v6, 0x10

    invoke-virtual {v0, v6}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v7

    const/16 v8, 0x18

    invoke-virtual {v0, v8}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v9

    const/16 v10, 0x20

    invoke-virtual {v0, v10}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v11

    const/16 v12, 0x28

    invoke-virtual {v0, v12}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v13

    const/16 v14, 0x30

    invoke-virtual {v0, v14}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v14

    const/16 v15, 0x38

    invoke-virtual {v0, v15}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v15

    const/16 v10, 0x1151

    if-eqz v14, :cond_1

    if-eqz v7, :cond_0

    add-int v8, v7, v14

    invoke-static {v8, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v8

    neg-int v10, v14

    const/16 v14, 0x3b21

    invoke-static {v10, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    add-int/2addr v10, v8

    const/16 v14, 0x187e

    invoke-static {v7, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v7

    add-int/2addr v8, v7

    add-int v7, v3, v11

    shl-int/lit8 v7, v7, 0xd

    sub-int/2addr v3, v11

    shl-int/lit8 v3, v3, 0xd

    add-int v11, v7, v8

    sub-int/2addr v7, v8

    add-int v8, v3, v10

    sub-int/2addr v3, v10

    goto :goto_2

    :cond_0
    neg-int v7, v14

    const/16 v8, 0x29cf

    invoke-static {v7, v8}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v7

    invoke-static {v14, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v8

    add-int v10, v3, v11

    shl-int/lit8 v10, v10, 0xd

    sub-int/2addr v3, v11

    shl-int/lit8 v3, v3, 0xd

    add-int v11, v10, v8

    sub-int v8, v10, v8

    add-int v10, v3, v7

    sub-int/2addr v3, v7

    move v7, v8

    goto :goto_1

    :cond_1
    if-eqz v7, :cond_2

    invoke-static {v7, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v8

    const/16 v10, 0x29cf

    invoke-static {v7, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v7

    add-int v10, v3, v11

    shl-int/lit8 v10, v10, 0xd

    sub-int/2addr v3, v11

    shl-int/lit8 v3, v3, 0xd

    add-int v11, v10, v7

    sub-int v7, v10, v7

    add-int v10, v3, v8

    sub-int/2addr v3, v8

    :goto_1
    move v8, v10

    goto :goto_2

    :cond_2
    add-int v7, v3, v11

    shl-int/lit8 v7, v7, 0xd

    sub-int/2addr v3, v11

    shl-int/lit8 v8, v3, 0xd

    move v11, v7

    move v3, v8

    :goto_2
    const/16 v2, 0x25a1

    if-eqz v15, :cond_a

    const/16 v14, 0x98e

    if-eqz v13, :cond_6

    if-eqz v9, :cond_4

    if-eqz v5, :cond_3

    add-int v10, v15, v5

    add-int v12, v13, v9

    add-int v6, v15, v9

    add-int v4, v13, v5

    move/from16 v16, v1

    add-int v1, v6, v4

    invoke-static {v1, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    invoke-static {v15, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    const/16 v14, 0x41b3

    invoke-static {v13, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v13

    const/16 v14, 0x6254

    invoke-static {v9, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v9

    const/16 v14, 0x300b

    invoke-static {v5, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    neg-int v10, v10

    const/16 v14, 0x1ccd

    invoke-static {v10, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    neg-int v12, v12

    const/16 v14, 0x5203

    invoke-static {v12, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v12

    neg-int v6, v6

    const/16 v14, 0x3ec5

    invoke-static {v6, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v6

    neg-int v4, v4

    const/16 v14, 0xc7c

    invoke-static {v4, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v4

    add-int/2addr v6, v1

    add-int/2addr v4, v1

    add-int v1, v10, v6

    add-int/2addr v2, v1

    add-int v1, v12, v4

    add-int/2addr v13, v1

    add-int/2addr v12, v6

    add-int/2addr v9, v12

    add-int/2addr v10, v4

    add-int/2addr v5, v10

    goto/16 :goto_5

    :cond_3
    move/from16 v16, v1

    add-int v1, v13, v9

    add-int v4, v15, v9

    add-int v5, v4, v13

    invoke-static {v5, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    invoke-static {v15, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    const/16 v6, 0x41b3

    invoke-static {v13, v6}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v6

    const/16 v10, 0x6254

    invoke-static {v9, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v9

    neg-int v10, v15

    const/16 v12, 0x1ccd

    invoke-static {v10, v12}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    neg-int v1, v1

    const/16 v12, 0x5203

    invoke-static {v1, v12}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    neg-int v4, v4

    const/16 v12, 0x3ec5

    invoke-static {v4, v12}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v4

    neg-int v12, v13

    const/16 v13, 0xc7c

    invoke-static {v12, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v12

    add-int/2addr v4, v2

    add-int/2addr v12, v2

    add-int v2, v10, v4

    add-int/2addr v2, v5

    add-int v5, v1, v12

    add-int v13, v6, v5

    add-int/2addr v1, v4

    add-int/2addr v9, v1

    add-int v5, v10, v12

    goto/16 :goto_5

    :cond_4
    move/from16 v16, v1

    if-eqz v5, :cond_5

    add-int v1, v15, v5

    add-int v4, v13, v5

    add-int v6, v15, v4

    invoke-static {v6, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    invoke-static {v15, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v6

    const/16 v9, 0x41b3

    invoke-static {v13, v9}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v9

    const/16 v10, 0x300b

    invoke-static {v5, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    neg-int v1, v1

    const/16 v10, 0x1ccd

    invoke-static {v1, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    neg-int v10, v13

    const/16 v12, 0x5203

    invoke-static {v10, v12}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    neg-int v12, v15

    const/16 v13, 0x3ec5

    invoke-static {v12, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v12

    neg-int v4, v4

    const/16 v13, 0xc7c

    invoke-static {v4, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v4

    add-int/2addr v12, v2

    add-int/2addr v4, v2

    add-int v2, v1, v12

    add-int/2addr v2, v6

    add-int v6, v10, v4

    add-int v13, v9, v6

    add-int v9, v10, v12

    add-int/2addr v1, v4

    add-int/2addr v5, v1

    goto/16 :goto_5

    :cond_5
    neg-int v1, v15

    const/16 v4, 0x133e

    invoke-static {v1, v4}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v4

    const/16 v5, 0x1ccd

    invoke-static {v1, v5}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    const/16 v6, 0x3ec5

    invoke-static {v1, v6}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    neg-int v6, v13

    const/16 v9, 0x1050

    invoke-static {v6, v9}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v9

    const/16 v10, 0x5203

    invoke-static {v6, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    const/16 v12, 0xc7c

    invoke-static {v6, v12}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v6

    add-int/2addr v13, v15

    invoke-static {v13, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v6, v2

    add-int v2, v4, v1

    add-int v13, v9, v6

    add-int v9, v10, v1

    add-int/2addr v5, v6

    goto/16 :goto_5

    :cond_6
    move/from16 v16, v1

    if-eqz v9, :cond_8

    if-eqz v5, :cond_7

    add-int v1, v15, v5

    add-int v4, v15, v9

    add-int v6, v4, v5

    invoke-static {v6, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    invoke-static {v15, v14}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v6

    const/16 v10, 0x6254

    invoke-static {v9, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    const/16 v12, 0x300b

    invoke-static {v5, v12}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v12

    neg-int v1, v1

    const/16 v13, 0x1ccd

    invoke-static {v1, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    neg-int v9, v9

    const/16 v13, 0x5203

    invoke-static {v9, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v9

    neg-int v4, v4

    const/16 v13, 0x3ec5

    invoke-static {v4, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v4

    neg-int v5, v5

    const/16 v13, 0xc7c

    invoke-static {v5, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    add-int/2addr v4, v2

    add-int/2addr v5, v2

    add-int v2, v1, v4

    add-int/2addr v2, v6

    add-int v13, v9, v5

    add-int/2addr v9, v4

    add-int/2addr v9, v10

    add-int/2addr v1, v5

    add-int v5, v12, v1

    goto/16 :goto_5

    :cond_7
    add-int v1, v15, v9

    neg-int v4, v15

    const/16 v5, 0x133e

    invoke-static {v4, v5}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    const/16 v6, 0x1ccd

    invoke-static {v4, v6}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v4

    const/16 v6, 0x1050

    invoke-static {v9, v6}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v6

    neg-int v9, v9

    const/16 v10, 0x5203

    invoke-static {v9, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v9

    invoke-static {v1, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    neg-int v1, v1

    const/16 v10, 0x1924

    invoke-static {v1, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    add-int/2addr v5, v1

    add-int v13, v9, v2

    add-int v9, v6, v1

    add-int v1, v4, v2

    move v2, v5

    move v5, v1

    goto/16 :goto_5

    :cond_8
    if-eqz v5, :cond_9

    add-int v1, v15, v5

    invoke-static {v1, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    const/16 v4, 0x8d4

    invoke-static {v1, v4}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    neg-int v4, v15

    const/16 v6, 0x3ec5

    invoke-static {v4, v6}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v6

    const/16 v9, 0x3537

    invoke-static {v4, v9}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v4

    neg-int v9, v5

    const/16 v10, 0xc7c

    invoke-static {v9, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v9

    const/16 v10, 0x238e

    invoke-static {v5, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    add-int/2addr v4, v1

    add-int v13, v9, v2

    goto/16 :goto_3

    :cond_9
    neg-int v1, v15

    const/16 v4, 0x2c63

    invoke-static {v1, v4}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v4

    invoke-static {v15, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v13

    const/16 v2, 0x1924

    invoke-static {v1, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v9

    const/16 v1, 0x8d4

    invoke-static {v15, v1}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    goto/16 :goto_4

    :cond_a
    move/from16 v16, v1

    if-eqz v13, :cond_e

    if-eqz v9, :cond_c

    if-eqz v5, :cond_b

    add-int v1, v13, v9

    add-int v4, v13, v5

    add-int v6, v9, v4

    invoke-static {v6, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    const/16 v6, 0x41b3

    invoke-static {v13, v6}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v6

    const/16 v10, 0x6254

    invoke-static {v9, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    const/16 v12, 0x300b

    invoke-static {v5, v12}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v12

    neg-int v5, v5

    const/16 v13, 0x1ccd

    invoke-static {v5, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    neg-int v1, v1

    const/16 v13, 0x5203

    invoke-static {v1, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    neg-int v9, v9

    const/16 v13, 0x3ec5

    invoke-static {v9, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v9

    neg-int v4, v4

    const/16 v13, 0xc7c

    invoke-static {v4, v13}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v4

    add-int/2addr v9, v2

    add-int/2addr v4, v2

    add-int v2, v5, v9

    add-int v13, v1, v4

    add-int/2addr v13, v6

    add-int/2addr v1, v9

    add-int v9, v10, v1

    add-int/2addr v5, v4

    add-int/2addr v5, v12

    goto/16 :goto_5

    :cond_b
    add-int v1, v13, v9

    invoke-static {v1, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    const/16 v4, 0x3537

    invoke-static {v13, v4}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v4

    neg-int v5, v13

    const/16 v6, 0xc7c

    invoke-static {v5, v6}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    neg-int v1, v1

    const/16 v6, 0x2c63

    invoke-static {v1, v6}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    const/16 v6, 0x238e

    invoke-static {v9, v6}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v6

    neg-int v9, v9

    const/16 v10, 0x3ec5

    invoke-static {v9, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v9

    add-int/2addr v9, v2

    add-int v13, v4, v1

    add-int/2addr v1, v6

    add-int/2addr v5, v2

    move v2, v9

    move v9, v1

    goto/16 :goto_5

    :cond_c
    if-eqz v5, :cond_d

    add-int v1, v13, v5

    invoke-static {v1, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    neg-int v4, v5

    const/16 v6, 0x1ccd

    invoke-static {v4, v6}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v4

    const/16 v6, 0x133e

    invoke-static {v5, v6}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    neg-int v6, v13

    const/16 v9, 0x1050

    invoke-static {v6, v9}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v9

    const/16 v10, 0x5203

    invoke-static {v6, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v6

    const/16 v10, 0x1924

    invoke-static {v1, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    add-int/2addr v4, v2

    add-int v13, v9, v1

    :goto_3
    add-int v9, v6, v2

    add-int/2addr v5, v1

    goto :goto_4

    :cond_d
    const/16 v10, 0x1924

    invoke-static {v13, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v2

    const/16 v1, 0x8d4

    invoke-static {v13, v1}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    neg-int v4, v13

    const/16 v5, 0x2c63

    invoke-static {v4, v5}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v9

    invoke-static {v13, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    move v13, v1

    goto :goto_5

    :cond_e
    if-eqz v9, :cond_10

    if-eqz v5, :cond_f

    add-int v1, v5, v9

    const/16 v4, 0x6c2

    invoke-static {v5, v4}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v4

    neg-int v6, v9

    const/16 v9, 0x2e75

    invoke-static {v6, v9}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v9

    const/16 v10, 0x21f9

    invoke-static {v5, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    const/16 v10, 0x4587

    invoke-static {v6, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v6

    const/16 v10, 0x1924

    invoke-static {v1, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v10

    invoke-static {v1, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    sub-int v2, v5, v10

    add-int v13, v6, v10

    add-int/2addr v9, v1

    add-int v5, v4, v1

    goto :goto_5

    :cond_f
    const/16 v10, 0x1924

    neg-int v1, v9

    invoke-static {v1, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v4

    const/16 v6, 0x2c63

    invoke-static {v1, v6}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v13

    const/16 v12, 0x8d4

    invoke-static {v1, v12}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    invoke-static {v9, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    move v9, v1

    :goto_4
    move v2, v4

    goto :goto_5

    :cond_10
    const/16 v6, 0x2c63

    const/16 v10, 0x1924

    const/16 v12, 0x8d4

    if-eqz v5, :cond_11

    invoke-static {v5, v12}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v1

    invoke-static {v5, v10}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v13

    invoke-static {v5, v2}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v9

    invoke-static {v5, v6}, Lorg/jcodec/common/dct/FfmpegIntDct;->MULTIPLY(IS)I

    move-result v5

    move v2, v1

    goto :goto_5

    :cond_11
    const/4 v2, 0x0

    const/4 v5, 0x0

    const/4 v9, 0x0

    const/4 v13, 0x0

    :goto_5
    add-int v1, v11, v5

    invoke-static {v1}, Lorg/jcodec/common/dct/FfmpegIntDct;->DESCALE18(I)S

    move-result v1

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v1}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    sub-int/2addr v11, v5

    invoke-static {v11}, Lorg/jcodec/common/dct/FfmpegIntDct;->DESCALE18(I)S

    move-result v1

    const/16 v4, 0x38

    invoke-virtual {v0, v4, v1}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    add-int v1, v8, v9

    invoke-static {v1}, Lorg/jcodec/common/dct/FfmpegIntDct;->DESCALE18(I)S

    move-result v1

    const/16 v4, 0x8

    invoke-virtual {v0, v4, v1}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    sub-int/2addr v8, v9

    invoke-static {v8}, Lorg/jcodec/common/dct/FfmpegIntDct;->DESCALE18(I)S

    move-result v1

    const/16 v4, 0x30

    invoke-virtual {v0, v4, v1}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    add-int v1, v3, v13

    invoke-static {v1}, Lorg/jcodec/common/dct/FfmpegIntDct;->DESCALE18(I)S

    move-result v1

    const/16 v4, 0x10

    invoke-virtual {v0, v4, v1}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    sub-int/2addr v3, v13

    invoke-static {v3}, Lorg/jcodec/common/dct/FfmpegIntDct;->DESCALE18(I)S

    move-result v1

    const/16 v3, 0x28

    invoke-virtual {v0, v3, v1}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    add-int v1, v7, v2

    invoke-static {v1}, Lorg/jcodec/common/dct/FfmpegIntDct;->DESCALE18(I)S

    move-result v1

    const/16 v3, 0x18

    invoke-virtual {v0, v3, v1}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    sub-int/2addr v7, v2

    invoke-static {v7}, Lorg/jcodec/common/dct/FfmpegIntDct;->DESCALE18(I)S

    move-result v1

    const/16 v2, 0x20

    invoke-virtual {v0, v2, v1}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/jcodec/common/dct/FfmpegIntDct;->advance(Ljava/nio/ShortBuffer;I)Ljava/nio/ShortBuffer;

    move-result-object v0

    add-int/lit8 v1, v16, -0x1

    goto/16 :goto_0

    :cond_12
    return-void
.end method


# virtual methods
.method public decode([S)[S
    .locals 1

    invoke-static {p1}, Ljava/nio/ShortBuffer;->wrap([S)Ljava/nio/ShortBuffer;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/dct/FfmpegIntDct;->pass1(Ljava/nio/ShortBuffer;)V

    invoke-static {v0}, Lorg/jcodec/common/dct/FfmpegIntDct;->pass2(Ljava/nio/ShortBuffer;)V

    return-object p1
.end method
