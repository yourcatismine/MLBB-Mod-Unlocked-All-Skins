.class public Lorg/jcodec/codecs/mpa/MpaPqmf;
.super Ljava/lang/Object;
.source "MpaPqmf.java"


# static fields
.field private static final MY_PI:D = 3.141592653589793

.field private static final bf16:[F

.field private static final bf32:[F

.field private static final bf8:[F

.field private static final cos11_32:F

.field private static final cos11_64:F

.field private static final cos13_32:F

.field private static final cos13_64:F

.field private static final cos15_32:F

.field private static final cos15_64:F

.field private static final cos17_64:F

.field private static final cos19_64:F

.field private static final cos1_16:F

.field private static final cos1_32:F

.field private static final cos1_4:F

.field private static final cos1_64:F

.field private static final cos1_8:F

.field private static final cos21_64:F

.field private static final cos23_64:F

.field private static final cos25_64:F

.field private static final cos27_64:F

.field private static final cos29_64:F

.field private static final cos31_64:F

.field private static final cos3_16:F

.field private static final cos3_32:F

.field private static final cos3_64:F

.field private static final cos3_8:F

.field private static final cos5_16:F

.field private static final cos5_32:F

.field private static final cos5_64:F

.field private static final cos7_16:F

.field private static final cos7_32:F

.field private static final cos7_64:F

.field private static final cos9_32:F

.field private static final cos9_64:F


# direct methods
.method static constructor <clinit>()V
    .locals 36

    const-wide v0, 0x3fa921fb54442d18L    # 0.04908738521234052

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double v0, v0, v2

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    div-double v0, v4, v0

    double-to-float v0, v0

    sput v0, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos1_64:F

    const-wide v6, 0x3fc2d97c7f3321d2L    # 0.14726215563702155

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    mul-double v6, v6, v2

    div-double v6, v4, v6

    double-to-float v1, v6

    sput v1, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos3_64:F

    const-wide v6, 0x3fcf6a7a2955385eL    # 0.2454369260617026

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    mul-double v6, v6, v2

    div-double v6, v4, v6

    double-to-float v6, v6

    sput v6, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos5_64:F

    const-wide v7, 0x3fd5fdbbe9bba775L    # 0.3436116964863836

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    mul-double v7, v7, v2

    div-double v7, v4, v7

    double-to-float v7, v7

    sput v7, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos7_64:F

    const-wide v8, 0x3fdc463abeccb2bbL    # 0.44178646691106466

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    mul-double v8, v8, v2

    div-double v8, v4, v8

    double-to-float v8, v8

    sput v8, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos9_64:F

    const-wide v9, 0x3fe1475cc9eedf00L    # 0.5399612373357456

    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    mul-double v9, v9, v2

    div-double v9, v4, v9

    double-to-float v9, v9

    sput v9, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos11_64:F

    const-wide v10, 0x3fe46b9c347764a4L    # 0.6381360077604268

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    mul-double v10, v10, v2

    div-double v10, v4, v10

    double-to-float v10, v10

    sput v10, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos13_64:F

    const-wide v11, 0x3fe78fdb9effea46L    # 0.7363107781851077

    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    mul-double v11, v11, v2

    div-double v11, v4, v11

    double-to-float v11, v11

    sput v11, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos15_64:F

    const-wide v12, 0x3feab41b09886feaL    # 0.8344855486097889

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    mul-double v12, v12, v2

    div-double v12, v4, v12

    double-to-float v12, v12

    sput v12, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos17_64:F

    const-wide v13, 0x3fedd85a7410f58cL    # 0.9326603190344698

    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    mul-double v13, v13, v2

    div-double v13, v4, v13

    double-to-float v13, v13

    sput v13, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos19_64:F

    const-wide v14, 0x3ff07e4cef4cbd98L    # 1.030835089459151

    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    mul-double v14, v14, v2

    div-double v14, v4, v14

    double-to-float v14, v14

    sput v14, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos21_64:F

    const-wide v15, 0x3ff2106ca4910069L    # 1.1290098598838318

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v15, v15, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos23_64:F

    const-wide v15, 0x3ff3a28c59d5433bL    # 1.227184630308513

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    const-wide/high16 v17, 0x4000000000000000L    # 2.0

    mul-double v15, v15, v17

    move/from16 v19, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos25_64:F

    const-wide v15, 0x3ff534ac0f19860cL    # 1.325359400733194

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v15, v15, v17

    move/from16 v20, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos27_64:F

    const-wide v15, 0x3ff6c6cbc45dc8deL    # 1.423534171157875

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v15, v15, v17

    move/from16 v21, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos29_64:F

    const-wide v15, 0x3ff858eb79a20bafL    # 1.521708941582556

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v15, v15, v17

    move/from16 v22, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos31_64:F

    const-wide v15, 0x3fb921fb54442d18L    # 0.09817477042468103

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v15, v15, v17

    move/from16 v23, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos1_32:F

    const-wide v15, 0x3fd2d97c7f3321d2L    # 0.2945243112740431

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v15, v15, v17

    move/from16 v24, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos3_32:F

    const-wide v15, 0x3fdf6a7a2955385eL    # 0.4908738521234052

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v15, v15, v17

    move/from16 v25, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos5_32:F

    const-wide v15, 0x3fe5fdbbe9bba775L    # 0.6872233929727672

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v15, v15, v17

    move/from16 v26, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos7_32:F

    const-wide v15, 0x3fec463abeccb2bbL    # 0.8835729338221293

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v15, v15, v17

    move/from16 v27, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos9_32:F

    const-wide v15, 0x3ff1475cc9eedf00L    # 1.0799224746714913

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v15, v15, v17

    move/from16 v28, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos11_32:F

    const-wide v15, 0x3ff46b9c347764a4L    # 1.2762720155208536

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v15, v15, v17

    move/from16 v29, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos13_32:F

    const-wide v15, 0x3ff78fdb9effea46L    # 1.4726215563702154

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v15, v15, v17

    move/from16 v30, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos15_32:F

    const-wide v15, 0x3fc921fb54442d18L    # 0.19634954084936207

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v15, v15, v17

    move/from16 v31, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos1_16:F

    const-wide v15, 0x3fe2d97c7f3321d2L    # 0.5890486225480862

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v15, v15, v17

    move/from16 v32, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos3_16:F

    const-wide v15, 0x3fef6a7a2955385eL    # 0.9817477042468103

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v15, v15, v17

    move/from16 v33, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos5_16:F

    const-wide v15, 0x3ff5fdbbe9bba775L    # 1.3744467859455345

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v15, v15, v17

    move/from16 v34, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos7_16:F

    const-wide v15, 0x3fd921fb54442d18L    # 0.39269908169872414

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v15, v15, v17

    move/from16 v35, v2

    div-double v2, v4, v15

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos1_8:F

    const-wide v2, 0x3ff2d97c7f3321d2L    # 1.1780972450961724

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    mul-double v2, v2, v17

    div-double v2, v4, v2

    double-to-float v2, v2

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos3_8:F

    const-wide v2, 0x3fe921fb54442d18L    # 0.7853981633974483

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    mul-double v2, v2, v17

    div-double/2addr v4, v2

    double-to-float v2, v4

    sput v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos1_4:F

    const/16 v2, 0x10

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    const/4 v0, 0x1

    aput v1, v2, v0

    const/4 v1, 0x2

    aput v6, v2, v1

    const/4 v4, 0x3

    aput v7, v2, v4

    const/4 v5, 0x4

    aput v8, v2, v5

    const/4 v6, 0x5

    aput v9, v2, v6

    const/4 v7, 0x6

    aput v10, v2, v7

    const/4 v8, 0x7

    aput v11, v2, v8

    const/16 v9, 0x8

    aput v12, v2, v9

    const/16 v10, 0x9

    aput v13, v2, v10

    const/16 v10, 0xa

    aput v14, v2, v10

    const/16 v10, 0xb

    aput v19, v2, v10

    const/16 v10, 0xc

    aput v20, v2, v10

    const/16 v10, 0xd

    aput v21, v2, v10

    const/16 v10, 0xe

    aput v22, v2, v10

    const/16 v10, 0xf

    aput v23, v2, v10

    sput-object v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->bf32:[F

    new-array v2, v9, [F

    aput v24, v2, v3

    aput v25, v2, v0

    aput v26, v2, v1

    aput v27, v2, v4

    aput v28, v2, v5

    aput v29, v2, v6

    aput v30, v2, v7

    aput v31, v2, v8

    sput-object v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->bf16:[F

    new-array v2, v5, [F

    aput v32, v2, v3

    aput v33, v2, v0

    aput v34, v2, v1

    aput v35, v2, v4

    sput-object v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->bf8:[F

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static butterfly16H([F)V
    .locals 6

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x8

    if-ge v0, v1, :cond_0

    add-int/lit8 v1, v0, 0x10

    aget v2, p0, v1

    rsub-int/lit8 v3, v0, 0x1f

    aget v4, p0, v3

    add-float v5, v2, v4

    aput v5, p0, v1

    sub-float/2addr v2, v4

    neg-float v1, v2

    sget-object v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->bf16:[F

    aget v2, v2, v0

    mul-float v1, v1, v2

    aput v1, p0, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static butterfly16L([F)V
    .locals 5

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x8

    if-ge v0, v1, :cond_0

    aget v1, p0, v0

    rsub-int/lit8 v2, v0, 0xf

    aget v3, p0, v2

    add-float v4, v1, v3

    aput v4, p0, v0

    sub-float/2addr v1, v3

    sget-object v3, Lorg/jcodec/codecs/mpa/MpaPqmf;->bf16:[F

    aget v3, v3, v0

    mul-float v1, v1, v3

    aput v1, p0, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static butterfly2H([FI)V
    .locals 4

    add-int/lit8 v0, p1, 0x2

    aget v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    aget v2, p0, p1

    add-float v3, v1, v2

    aput v3, p0, v0

    sub-float/2addr v1, v2

    neg-float v0, v1

    sget v1, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos1_4:F

    mul-float v0, v0, v1

    aput v0, p0, p1

    return-void
.end method

.method private static butterfly2L([FI)V
    .locals 4

    aget v0, p0, p1

    add-int/lit8 v1, p1, 0x1

    aget v2, p0, v1

    add-int/lit8 p1, p1, 0x0

    add-float v3, v0, v2

    aput v3, p0, p1

    sub-float/2addr v0, v2

    sget p1, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos1_4:F

    mul-float v0, v0, p1

    aput v0, p0, v1

    return-void
.end method

.method private static butterfly32([F)V
    .locals 5

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    aget v1, p0, v0

    rsub-int/lit8 v2, v0, 0x1f

    aget v3, p0, v2

    add-float v4, v1, v3

    aput v4, p0, v0

    sub-float/2addr v1, v3

    sget-object v3, Lorg/jcodec/codecs/mpa/MpaPqmf;->bf32:[F

    aget v3, v3, v0

    mul-float v1, v1, v3

    aput v1, p0, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static butterfly4H([FI)V
    .locals 5

    add-int/lit8 v0, p1, 0x4

    aget v1, p0, v0

    add-int/lit8 v2, p1, 0x7

    aget v3, p0, v2

    add-float v4, v1, v3

    aput v4, p0, v0

    sub-float/2addr v1, v3

    neg-float v0, v1

    sget v1, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos1_8:F

    mul-float v0, v0, v1

    aput v0, p0, v2

    add-int/lit8 v0, p1, 0x5

    aget v1, p0, v0

    add-int/lit8 p1, p1, 0x6

    aget v2, p0, p1

    add-float v3, v1, v2

    aput v3, p0, v0

    sub-float/2addr v1, v2

    neg-float v0, v1

    sget v1, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos3_8:F

    mul-float v0, v0, v1

    aput v0, p0, p1

    return-void
.end method

.method private static butterfly4L([FI)V
    .locals 5

    aget v0, p0, p1

    add-int/lit8 v1, p1, 0x3

    aget v2, p0, v1

    add-int/lit8 v3, p1, 0x0

    add-float v4, v0, v2

    aput v4, p0, v3

    sub-float/2addr v0, v2

    sget v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos1_8:F

    mul-float v0, v0, v2

    aput v0, p0, v1

    add-int/lit8 v0, p1, 0x1

    aget v1, p0, v0

    add-int/lit8 p1, p1, 0x2

    aget v2, p0, p1

    add-float v3, v1, v2

    aput v3, p0, v0

    sub-float/2addr v1, v2

    sget v0, Lorg/jcodec/codecs/mpa/MpaPqmf;->cos3_8:F

    mul-float v1, v1, v0

    aput v1, p0, p1

    return-void
.end method

.method private static butterfly8H([FI)V
    .locals 6

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    add-int/lit8 v1, p1, 0x8

    add-int/2addr v1, v0

    aget v2, p0, v1

    add-int/lit8 v3, p1, 0xf

    sub-int/2addr v3, v0

    aget v4, p0, v3

    add-float v5, v2, v4

    aput v5, p0, v1

    sub-float/2addr v2, v4

    neg-float v1, v2

    sget-object v2, Lorg/jcodec/codecs/mpa/MpaPqmf;->bf8:[F

    aget v2, v2, v0

    mul-float v1, v1, v2

    aput v1, p0, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static butterfly8L([FI)V
    .locals 6

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    add-int v1, p1, v0

    aget v2, p0, v1

    add-int/lit8 v3, p1, 0x7

    sub-int/2addr v3, v0

    aget v4, p0, v3

    add-float v5, v2, v4

    aput v5, p0, v1

    sub-float/2addr v2, v4

    sget-object v1, Lorg/jcodec/codecs/mpa/MpaPqmf;->bf8:[F

    aget v1, v1, v0

    mul-float v2, v2, v1

    aput v2, p0, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static computeButterfly(I[F)V
    .locals 51

    move-object/from16 v0, p1

    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/mpa/MpaPqmf;->butterfly32([F)V

    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/mpa/MpaPqmf;->butterfly16L([F)V

    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/mpa/MpaPqmf;->butterfly16H([F)V

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/jcodec/codecs/mpa/MpaPqmf;->butterfly8L([FI)V

    invoke-static {v0, v1}, Lorg/jcodec/codecs/mpa/MpaPqmf;->butterfly8H([FI)V

    const/16 v2, 0x10

    invoke-static {v0, v2}, Lorg/jcodec/codecs/mpa/MpaPqmf;->butterfly8L([FI)V

    invoke-static {v0, v2}, Lorg/jcodec/codecs/mpa/MpaPqmf;->butterfly8H([FI)V

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x20

    if-ge v3, v4, :cond_0

    invoke-static {v0, v3}, Lorg/jcodec/codecs/mpa/MpaPqmf;->butterfly4L([FI)V

    invoke-static {v0, v3}, Lorg/jcodec/codecs/mpa/MpaPqmf;->butterfly4H([FI)V

    add-int/lit8 v3, v3, 0x8

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_1
    if-ge v3, v4, :cond_1

    invoke-static {v0, v3}, Lorg/jcodec/codecs/mpa/MpaPqmf;->butterfly2L([FI)V

    invoke-static {v0, v3}, Lorg/jcodec/codecs/mpa/MpaPqmf;->butterfly2H([FI)V

    add-int/lit8 v3, v3, 0x4

    goto :goto_1

    :cond_1
    const/16 v3, 0xe

    aget v4, v0, v3

    neg-float v5, v4

    const/16 v6, 0xf

    aget v7, v0, v6

    sub-float/2addr v5, v7

    const/16 v8, 0xa

    aget v9, v0, v8

    sub-float/2addr v5, v9

    const/16 v9, 0xb

    aget v10, v0, v9

    sub-float/2addr v5, v10

    const/16 v11, 0x1d

    aget v12, v0, v11

    const/16 v13, 0x1f

    aget v14, v0, v13

    add-float v15, v12, v14

    const/16 v16, 0x19

    aget v17, v0, v16

    add-float v15, v15, v17

    const/16 v17, 0x11

    aget v18, v0, v17

    add-float v13, v15, v18

    const/16 v18, 0x15

    aget v19, v0, v18

    add-float v15, v15, v19

    const/16 v20, 0x17

    aget v21, v0, v20

    add-float v15, v15, v21

    add-float/2addr v10, v7

    const/16 v22, 0xd

    aget v23, v0, v22

    add-float v24, v7, v23

    const/16 v25, 0x9

    aget v26, v0, v25

    add-float v11, v24, v26

    const/16 v24, 0x7

    aget v26, v0, v24

    const/16 v27, 0x5

    aget v28, v0, v27

    add-float v6, v26, v28

    add-float v28, v14, v21

    const/16 v29, 0x1b

    aget v30, v0, v29

    add-float v31, v28, v30

    add-float v32, v14, v30

    const/16 v33, 0x13

    aget v34, v0, v33

    add-float v32, v32, v34

    const/16 v35, 0x1a

    aget v3, v0, v35

    neg-float v3, v3

    sub-float v3, v3, v30

    const/16 v30, 0x1e

    aget v30, v0, v30

    sub-float v3, v3, v30

    sub-float/2addr v3, v14

    const/16 v36, 0x18

    aget v9, v0, v36

    neg-float v9, v9

    const/16 v36, 0x1c

    aget v36, v0, v36

    sub-float v9, v9, v36

    sub-float v9, v9, v30

    sub-float/2addr v9, v14

    const/16 v37, 0x14

    aget v37, v0, v37

    const/16 v38, 0x16

    aget v38, v0, v38

    add-float v37, v37, v38

    add-float v37, v37, v21

    add-float v39, v19, v12

    aget v8, v0, v1

    const/16 v40, 0x1

    aget v40, v0, v40

    const/16 v41, 0x2

    aget v41, v0, v41

    const/16 v42, 0x3

    aget v1, v0, v42

    const/16 v42, 0x4

    aget v44, v0, v42

    const/16 v45, 0x6

    aget v2, v0, v45

    const/16 v45, 0x8

    aget v47, v0, v45

    const/16 v48, 0xc

    aget v48, v0, v48

    const/16 v46, 0x10

    aget v49, v0, v46

    const/16 v50, 0x12

    aget v50, v0, v50

    const/16 v43, 0x0

    aput v40, v0, v43

    const/16 v40, 0x1

    aput v13, v0, v40

    const/16 v40, 0x2

    aput v11, v0, v40

    const/16 v40, 0x3

    aput v15, v0, v40

    aput v6, v0, v42

    add-float v39, v31, v39

    aput v39, v0, v27

    const/16 v27, 0x6

    add-float v39, v10, v23

    aput v39, v0, v27

    add-float v27, v32, v12

    aput v27, v0, v24

    aput v1, v0, v45

    aput v32, v0, v25

    const/16 v24, 0xa

    aput v10, v0, v24

    const/16 v10, 0xb

    aput v31, v0, v10

    const/16 v10, 0xc

    aput v26, v0, v10

    aput v28, v0, v22

    const/16 v10, 0xe

    aput v7, v0, v10

    const/16 v10, 0xf

    aput v14, v0, v10

    neg-float v10, v13

    sub-float v10, v10, v30

    const/16 v13, 0x10

    aput v10, v0, v13

    neg-float v10, v11

    sub-float/2addr v10, v4

    aput v10, v0, v17

    neg-float v10, v15

    sub-float v10, v10, v38

    sub-float v10, v10, v30

    const/16 v11, 0x12

    aput v10, v0, v11

    neg-float v6, v6

    sub-float/2addr v6, v2

    aput v6, v0, v33

    sub-float v6, v3, v12

    sub-float v10, v6, v19

    sub-float v10, v10, v38

    sub-float v10, v10, v21

    const/16 v11, 0x14

    aput v10, v0, v11

    sub-float v10, v5, v23

    aput v10, v0, v18

    sub-float v6, v6, v50

    sub-float v6, v6, v34

    const/16 v10, 0x16

    aput v6, v0, v10

    neg-float v1, v1

    sub-float v1, v1, v41

    aput v1, v0, v20

    sub-float v3, v3, v36

    sub-float v1, v3, v50

    sub-float v1, v1, v34

    const/16 v6, 0x18

    aput v1, v0, v6

    sub-float v5, v5, v48

    aput v5, v0, v16

    sub-float v3, v3, v37

    aput v3, v0, v35

    neg-float v1, v2

    sub-float v1, v1, v26

    sub-float v1, v1, v44

    aput v1, v0, v29

    const/16 v1, 0x1c

    sub-float v2, v9, v37

    aput v2, v0, v1

    neg-float v1, v4

    sub-float/2addr v1, v7

    sub-float v1, v1, v48

    sub-float v1, v1, v47

    const/16 v2, 0x1d

    aput v1, v0, v2

    const/16 v1, 0x1e

    sub-float v9, v9, v49

    aput v9, v0, v1

    neg-float v1, v8

    const/16 v2, 0x1f

    aput v1, v0, v2

    return-void
.end method

.method public static computeFilter(I[F[SIF)V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x20

    if-ge v0, v2, :cond_0

    shl-int/lit8 v2, v0, 0x4

    add-int/lit8 v3, p0, 0x10

    and-int/lit8 v3, v3, 0xf

    add-int/2addr v3, v1

    aget v3, p1, v3

    sget-object v4, Lorg/jcodec/codecs/mpa/MpaConst;->dp:[F

    add-int/lit8 v5, v2, 0x0

    aget v4, v4, v5

    mul-float v3, v3, v4

    add-int/lit8 v4, p0, 0xf

    and-int/lit8 v4, v4, 0xf

    add-int/2addr v4, v1

    aget v4, p1, v4

    sget-object v5, Lorg/jcodec/codecs/mpa/MpaConst;->dp:[F

    add-int/lit8 v6, v2, 0x1

    aget v5, v5, v6

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    add-int/lit8 v4, p0, 0xe

    and-int/lit8 v4, v4, 0xf

    add-int/2addr v4, v1

    aget v4, p1, v4

    sget-object v5, Lorg/jcodec/codecs/mpa/MpaConst;->dp:[F

    add-int/lit8 v6, v2, 0x2

    aget v5, v5, v6

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    add-int/lit8 v4, p0, 0xd

    and-int/lit8 v4, v4, 0xf

    add-int/2addr v4, v1

    aget v4, p1, v4

    sget-object v5, Lorg/jcodec/codecs/mpa/MpaConst;->dp:[F

    add-int/lit8 v6, v2, 0x3

    aget v5, v5, v6

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    add-int/lit8 v4, p0, 0xc

    and-int/lit8 v4, v4, 0xf

    add-int/2addr v4, v1

    aget v4, p1, v4

    sget-object v5, Lorg/jcodec/codecs/mpa/MpaConst;->dp:[F

    add-int/lit8 v6, v2, 0x4

    aget v5, v5, v6

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    add-int/lit8 v4, p0, 0xb

    and-int/lit8 v4, v4, 0xf

    add-int/2addr v4, v1

    aget v4, p1, v4

    sget-object v5, Lorg/jcodec/codecs/mpa/MpaConst;->dp:[F

    add-int/lit8 v6, v2, 0x5

    aget v5, v5, v6

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    add-int/lit8 v4, p0, 0xa

    and-int/lit8 v4, v4, 0xf

    add-int/2addr v4, v1

    aget v4, p1, v4

    sget-object v5, Lorg/jcodec/codecs/mpa/MpaConst;->dp:[F

    add-int/lit8 v6, v2, 0x6

    aget v5, v5, v6

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    add-int/lit8 v4, p0, 0x9

    and-int/lit8 v4, v4, 0xf

    add-int/2addr v4, v1

    aget v4, p1, v4

    sget-object v5, Lorg/jcodec/codecs/mpa/MpaConst;->dp:[F

    add-int/lit8 v6, v2, 0x7

    aget v5, v5, v6

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    add-int/lit8 v4, p0, 0x8

    and-int/lit8 v4, v4, 0xf

    add-int/2addr v4, v1

    aget v4, p1, v4

    sget-object v5, Lorg/jcodec/codecs/mpa/MpaConst;->dp:[F

    add-int/lit8 v6, v2, 0x8

    aget v5, v5, v6

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    add-int/lit8 v4, p0, 0x7

    and-int/lit8 v4, v4, 0xf

    add-int/2addr v4, v1

    aget v4, p1, v4

    sget-object v5, Lorg/jcodec/codecs/mpa/MpaConst;->dp:[F

    add-int/lit8 v6, v2, 0x9

    aget v5, v5, v6

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    add-int/lit8 v4, p0, 0x6

    and-int/lit8 v4, v4, 0xf

    add-int/2addr v4, v1

    aget v4, p1, v4

    sget-object v5, Lorg/jcodec/codecs/mpa/MpaConst;->dp:[F

    add-int/lit8 v6, v2, 0xa

    aget v5, v5, v6

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    add-int/lit8 v4, p0, 0x5

    and-int/lit8 v4, v4, 0xf

    add-int/2addr v4, v1

    aget v4, p1, v4

    sget-object v5, Lorg/jcodec/codecs/mpa/MpaConst;->dp:[F

    add-int/lit8 v6, v2, 0xb

    aget v5, v5, v6

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    add-int/lit8 v4, p0, 0x4

    and-int/lit8 v4, v4, 0xf

    add-int/2addr v4, v1

    aget v4, p1, v4

    sget-object v5, Lorg/jcodec/codecs/mpa/MpaConst;->dp:[F

    add-int/lit8 v6, v2, 0xc

    aget v5, v5, v6

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    add-int/lit8 v4, p0, 0x3

    and-int/lit8 v4, v4, 0xf

    add-int/2addr v4, v1

    aget v4, p1, v4

    sget-object v5, Lorg/jcodec/codecs/mpa/MpaConst;->dp:[F

    add-int/lit8 v6, v2, 0xd

    aget v5, v5, v6

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    add-int/lit8 v4, p0, 0x2

    and-int/lit8 v4, v4, 0xf

    add-int/2addr v4, v1

    aget v4, p1, v4

    sget-object v5, Lorg/jcodec/codecs/mpa/MpaConst;->dp:[F

    add-int/lit8 v6, v2, 0xe

    aget v5, v5, v6

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    add-int/lit8 v4, p0, 0x1

    and-int/lit8 v4, v4, 0xf

    add-int/2addr v4, v1

    aget v4, p1, v4

    sget-object v5, Lorg/jcodec/codecs/mpa/MpaConst;->dp:[F

    add-int/lit8 v2, v2, 0xf

    aget v2, v5, v2

    mul-float v4, v4, v2

    add-float/2addr v3, v4

    mul-float v3, v3, p4

    add-int v2, p3, v0

    float-to-int v3, v3

    const/16 v4, -0x8000

    const/16 v5, 0x7fff

    invoke-static {v3, v4, v5}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v3

    int-to-short v3, v3

    aput-short v3, p2, v2

    add-int/lit8 v1, v1, 0x10

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_0
    return-void
.end method
