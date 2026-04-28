.class public Lorg/jcodec/codecs/mpa/Mp3Mdct;
.super Ljava/lang/Object;
.source "Mp3Mdct.java"


# static fields
.field private static final cos075:F = 0.9914449f

.field private static final cos225:F = 0.9238795f

.field private static final cos300:F = 0.8660254f

.field private static final cos375:F = 0.7933533f

.field private static final cos450:F = 0.70710677f

.field private static final cos525:F = 0.6087614f

.field private static final cos600:F = 0.5f

.field private static final cos675:F = 0.38268343f

.field private static final cos825:F = 0.13052619f

.field private static final factor12:[F

.field private static final factor12pt0:F = 1.9318516f

.field private static final factor12pt1:F = 0.5176381f

.field private static final factor36:[F

.field private static final factor36pt0:F = 0.34729636f

.field private static final factor36pt1:F = 1.5320889f

.field private static final factor36pt2:F = 1.8793852f

.field private static final factor36pt3:F = 1.7320508f

.field private static final factor36pt4:F = 1.9696155f

.field private static final factor36pt5:F = 1.2855753f

.field private static final factor36pt6:F = 0.6840403f

.field private static tmp:[F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lorg/jcodec/codecs/mpa/Mp3Mdct;->factor36:[F

    const/4 v0, 0x6

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    sput-object v0, Lorg/jcodec/codecs/mpa/Mp3Mdct;->factor12:[F

    const/16 v0, 0x10

    new-array v0, v0, [F

    sput-object v0, Lorg/jcodec/codecs/mpa/Mp3Mdct;->tmp:[F

    return-void

    :array_0
    .array-data 4
        0x3f007d2b
        0x3f0483ee
        0x3f0d3b7d
        0x3f1c4257
        0x3f5f2944
        0x3f976fd9
        0x3ff746ea
        0x40b79454
    .end array-data

    :array_1
    .array-data 4
        0x3f011ac1
        0x3f0a8bd4
        0x3f215729
        0x3f524353
        0x3fa73d75
        0x4075295a
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static imdct12([F[FII)V
    .locals 16

    add-int/lit8 v0, p3, 0xf

    add-int/lit8 v1, p3, 0xc

    move v2, v0

    move v3, v1

    :goto_0
    add-int/lit8 v4, p3, 0x3

    if-lt v2, v4, :cond_0

    aget v4, p0, v2

    aget v5, p0, v3

    add-float/2addr v4, v5

    aput v4, p0, v2

    add-int/lit8 v2, v2, -0x3

    add-int/lit8 v3, v3, -0x3

    goto :goto_0

    :cond_0
    aget v2, p0, v0

    add-int/lit8 v3, p3, 0x9

    aget v5, p0, v3

    add-float/2addr v2, v5

    aput v2, p0, v0

    aget v2, p0, v3

    aget v5, p0, v4

    add-float/2addr v2, v5

    aput v2, p0, v3

    aget v1, p0, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v5, v1, v2

    add-int/lit8 v6, p3, 0x6

    aget v6, p0, v6

    const v7, 0x3f5db3d7

    mul-float v6, v6, v7

    add-int/lit8 v8, p3, 0x0

    aget v8, p0, v8

    add-float/2addr v8, v5

    sget-object v5, Lorg/jcodec/codecs/mpa/Mp3Mdct;->tmp:[F

    aget v9, p0, p3

    sub-float/2addr v9, v1

    const/4 v1, 0x1

    aput v9, v5, v1

    add-float v10, v8, v6

    const/4 v11, 0x0

    aput v10, v5, v11

    sub-float/2addr v8, v6

    const/4 v6, 0x2

    aput v8, v5, v6

    aget v0, p0, v0

    mul-float v2, v2, v0

    aget v3, p0, v3

    mul-float v3, v3, v7

    aget v4, p0, v4

    add-float/2addr v2, v4

    sub-float/2addr v4, v0

    const/4 v0, 0x4

    aput v4, v5, v0

    add-float v7, v2, v3

    const/4 v12, 0x5

    aput v7, v5, v12

    sub-float/2addr v2, v3

    const/4 v3, 0x3

    aput v2, v5, v3

    const v13, 0x3ff746ea

    mul-float v2, v2, v13

    aput v2, v5, v3

    const v13, 0x3f3504f3

    mul-float v4, v4, v13

    aput v4, v5, v0

    const v13, 0x3f0483ee

    mul-float v7, v7, v13

    aput v7, v5, v12

    add-float v13, v10, v7

    aput v13, v5, v11

    sub-float/2addr v10, v7

    aput v10, v5, v12

    add-float v7, v9, v4

    aput v7, v5, v1

    sub-float/2addr v9, v4

    aput v9, v5, v0

    add-float v4, v8, v2

    aput v4, v5, v6

    sub-float/2addr v8, v2

    aput v8, v5, v3

    const/4 v2, 0x0

    :goto_1
    const/4 v4, 0x6

    if-ge v2, v4, :cond_1

    sget-object v4, Lorg/jcodec/codecs/mpa/Mp3Mdct;->tmp:[F

    aget v5, v4, v2

    sget-object v7, Lorg/jcodec/codecs/mpa/Mp3Mdct;->factor12:[F

    aget v7, v7, v2

    mul-float v5, v5, v7

    aput v5, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    sget-object v2, Lorg/jcodec/codecs/mpa/Mp3Mdct;->tmp:[F

    aget v5, v2, v11

    neg-float v7, v5

    const v8, 0x3f4b1934

    mul-float v7, v7, v8

    const/16 v9, 0x8

    aput v7, v2, v9

    neg-float v5, v5

    const v7, 0x3f1bd7ca

    mul-float v5, v5, v7

    const/16 v9, 0x9

    aput v5, v2, v9

    aget v5, v2, v1

    neg-float v9, v5

    const v10, 0x3f6c835e

    mul-float v9, v9, v10

    const/4 v13, 0x7

    aput v9, v2, v13

    neg-float v5, v5

    const v9, 0x3ec3ef15

    mul-float v5, v5, v9

    const/16 v13, 0xa

    aput v5, v2, v13

    aget v5, v2, v6

    neg-float v13, v5

    const v14, 0x3f7dcf55

    mul-float v13, v13, v14

    aput v13, v2, v4

    neg-float v5, v5

    const v13, 0x3e05a8a8

    mul-float v5, v5, v13

    const/16 v15, 0xb

    aput v5, v2, v15

    aget v5, v2, v3

    aput v5, v2, v11

    aget v15, v2, v0

    mul-float v9, v9, v15

    aput v9, v2, v1

    aget v9, v2, v12

    mul-float v7, v7, v9

    aput v7, v2, v6

    neg-float v6, v9

    mul-float v6, v6, v8

    aput v6, v2, v3

    neg-float v3, v15

    mul-float v3, v3, v10

    aput v3, v2, v0

    neg-float v0, v5

    mul-float v0, v0, v14

    aput v0, v2, v12

    mul-float v5, v5, v13

    aput v5, v2, v11

    add-int/lit8 v0, p2, 0x6

    :goto_2
    const/16 v2, 0xc

    if-ge v11, v2, :cond_2

    aget v2, p1, v0

    sget-object v3, Lorg/jcodec/codecs/mpa/Mp3Mdct;->tmp:[F

    aget v3, v3, v11

    add-float/2addr v2, v3

    aput v2, p1, v0

    add-int/lit8 v11, v11, 0x1

    add-int/2addr v0, v1

    goto :goto_2

    :cond_2
    return-void
.end method

.method static oneLong([F[F)V
    .locals 21

    const/16 v0, 0x11

    const/16 v1, 0x11

    :goto_0
    if-lez v1, :cond_0

    aget v2, p0, v1

    add-int/lit8 v3, v1, -0x1

    aget v3, p0, v3

    add-float/2addr v2, v3

    aput v2, p0, v1

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x11

    :goto_1
    const/4 v2, 0x2

    if-le v1, v2, :cond_1

    aget v2, p0, v1

    add-int/lit8 v3, v1, -0x2

    aget v3, p0, v3

    add-float/2addr v2, v3

    aput v2, p0, v1

    add-int/lit8 v1, v1, -0x2

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_2
    const/16 v5, 0x8

    if-ge v3, v2, :cond_2

    aget v6, p0, v3

    add-float/2addr v6, v6

    add-int/lit8 v7, v3, 0xc

    aget v8, p0, v7

    add-float/2addr v8, v6

    add-int/lit8 v9, v3, 0x6

    aget v9, p0, v9

    const v10, 0x3fddb3d7

    mul-float v9, v9, v10

    sget-object v11, Lorg/jcodec/codecs/mpa/Mp3Mdct;->tmp:[F

    add-int/lit8 v12, v4, 0x0

    add-int/lit8 v13, v3, 0x4

    aget v14, p0, v13

    const v15, 0x3ff08fb2

    mul-float v14, v14, v15

    add-float/2addr v14, v8

    add-int/lit8 v16, v3, 0x8

    aget v17, p0, v16

    const v18, 0x3fc41b7d

    mul-float v17, v17, v18

    add-float v14, v14, v17

    add-int/lit8 v17, v3, 0x10

    aget v19, p0, v17

    const v20, 0x3eb1d0d4

    mul-float v19, v19, v20

    add-float v14, v14, v19

    aput v14, v11, v12

    add-int/lit8 v12, v4, 0x1

    aget v14, p0, v13

    add-float/2addr v6, v14

    aget v14, p0, v16

    sub-float/2addr v6, v14

    aget v7, p0, v7

    sub-float/2addr v6, v7

    sub-float/2addr v6, v7

    aget v7, p0, v17

    sub-float/2addr v6, v7

    aput v6, v11, v12

    add-int/lit8 v6, v4, 0x2

    aget v7, p0, v13

    mul-float v7, v7, v20

    sub-float v7, v8, v7

    aget v12, p0, v16

    mul-float v12, v12, v15

    sub-float/2addr v7, v12

    aget v12, p0, v17

    mul-float v12, v12, v18

    add-float/2addr v7, v12

    aput v7, v11, v6

    add-int/lit8 v6, v4, 0x3

    aget v7, p0, v13

    mul-float v7, v7, v18

    sub-float/2addr v8, v7

    aget v7, p0, v16

    mul-float v7, v7, v20

    add-float/2addr v8, v7

    aget v7, p0, v17

    mul-float v7, v7, v15

    sub-float/2addr v8, v7

    aput v8, v11, v6

    add-int/lit8 v6, v4, 0x4

    add-int/lit8 v7, v3, 0x2

    aget v8, p0, v7

    const v12, 0x3ffc1c5c

    mul-float v8, v8, v12

    add-float/2addr v8, v9

    add-int/lit8 v13, v3, 0xa

    aget v14, p0, v13

    const v15, 0x3fa48dbb

    mul-float v14, v14, v15

    add-float/2addr v8, v14

    add-int/lit8 v14, v3, 0xe

    aget v16, p0, v14

    const v17, 0x3f2f1d44

    mul-float v16, v16, v17

    add-float v8, v8, v16

    aput v8, v11, v6

    add-int/lit8 v6, v4, 0x5

    aget v8, p0, v7

    aget v16, p0, v13

    sub-float v8, v8, v16

    aget v16, p0, v14

    sub-float v8, v8, v16

    mul-float v8, v8, v10

    aput v8, v11, v6

    add-int/lit8 v6, v4, 0x6

    aget v8, p0, v7

    mul-float v8, v8, v15

    sub-float/2addr v8, v9

    aget v10, p0, v13

    mul-float v10, v10, v17

    sub-float/2addr v8, v10

    aget v10, p0, v14

    mul-float v10, v10, v12

    add-float/2addr v8, v10

    aput v8, v11, v6

    add-int/lit8 v6, v4, 0x7

    aget v7, p0, v7

    mul-float v7, v7, v17

    sub-float/2addr v7, v9

    aget v8, p0, v13

    mul-float v8, v8, v12

    add-float/2addr v7, v8

    aget v8, p0, v14

    mul-float v8, v8, v15

    sub-float/2addr v7, v8

    aput v7, v11, v6

    add-int/lit8 v3, v3, 0x1

    add-int/2addr v4, v5

    goto/16 :goto_2

    :cond_2
    const/16 v2, 0xc

    const/4 v3, 0x4

    const/4 v4, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x4

    const/16 v8, 0xc

    :goto_3
    const/4 v9, 0x1

    if-ge v4, v3, :cond_3

    sget-object v10, Lorg/jcodec/codecs/mpa/Mp3Mdct;->tmp:[F

    aget v11, v10, v4

    aget v12, v10, v6

    aget v13, v10, v7

    add-float/2addr v13, v11

    aput v13, v10, v4

    aget v13, v10, v7

    sub-float/2addr v11, v13

    aput v11, v10, v7

    aget v11, v10, v6

    aget v13, v10, v8

    add-float/2addr v11, v13

    sget-object v13, Lorg/jcodec/codecs/mpa/Mp3Mdct;->factor36:[F

    aget v14, v13, v4

    mul-float v11, v11, v14

    aput v11, v10, v6

    aget v11, v10, v8

    sub-float/2addr v12, v11

    rsub-int/lit8 v11, v4, 0x7

    aget v11, v13, v11

    mul-float v12, v12, v11

    aput v12, v10, v8

    add-int/lit8 v4, v4, 0x1

    add-int/2addr v7, v9

    add-int/2addr v6, v9

    add-int/2addr v8, v9

    goto :goto_3

    :cond_3
    const/4 v4, 0x0

    :goto_4
    if-ge v4, v3, :cond_4

    rsub-int/lit8 v6, v4, 0x1a

    sget-object v7, Lorg/jcodec/codecs/mpa/Mp3Mdct;->tmp:[F

    aget v8, v7, v4

    add-int/lit8 v10, v4, 0x8

    aget v11, v7, v10

    add-float/2addr v8, v11

    aput v8, p1, v6

    rsub-int/lit8 v8, v4, 0x8

    aget v10, v7, v10

    aget v7, v7, v4

    sub-float/2addr v10, v7

    aput v10, p1, v8

    add-int/lit8 v7, v4, 0x1b

    aget v6, p1, v6

    aput v6, p1, v7

    add-int/lit8 v6, v4, 0x9

    aget v7, p1, v8

    neg-float v7, v7

    aput v7, p1, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_4
    const/4 v4, 0x0

    :goto_5
    if-ge v4, v3, :cond_5

    rsub-int/lit8 v6, v4, 0x15

    sget-object v7, Lorg/jcodec/codecs/mpa/Mp3Mdct;->tmp:[F

    rsub-int/lit8 v8, v4, 0x7

    aget v10, v7, v8

    rsub-int/lit8 v11, v4, 0xf

    aget v12, v7, v11

    add-float/2addr v10, v12

    aput v10, p1, v6

    rsub-int/lit8 v10, v4, 0x3

    aget v11, v7, v11

    aget v7, v7, v8

    sub-float/2addr v11, v7

    aput v11, p1, v10

    add-int/lit8 v7, v4, 0x20

    aget v6, p1, v6

    aput v6, p1, v7

    add-int/lit8 v6, v4, 0xe

    aget v7, p1, v10

    neg-float v7, v7

    aput v7, p1, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_5
    aget v1, p0, v1

    aget v4, p0, v3

    sub-float/2addr v1, v4

    aget v4, p0, v5

    add-float/2addr v1, v4

    aget v2, p0, v2

    sub-float/2addr v1, v2

    const/16 v2, 0x10

    aget v2, p0, v2

    add-float/2addr v1, v2

    aget v2, p0, v9

    const/4 v4, 0x5

    aget v4, p0, v4

    sub-float/2addr v2, v4

    const/16 v4, 0x9

    aget v4, p0, v4

    add-float/2addr v2, v4

    const/16 v4, 0xd

    aget v5, p0, v4

    sub-float/2addr v2, v5

    aget v0, p0, v0

    add-float/2addr v2, v0

    const v0, 0x3f3504f3

    mul-float v2, v2, v0

    sub-float v0, v2, v1

    aput v0, p1, v3

    neg-float v0, v0

    aput v0, p1, v4

    add-float/2addr v1, v2

    const/16 v0, 0x16

    aput v1, p1, v0

    const/16 v0, 0x1f

    aput v1, p1, v0

    return-void
.end method

.method static threeShort([F[F)V
    .locals 3

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/util/Arrays;->fill([FF)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v0, v2, :cond_0

    invoke-static {p0, p1, v1, v0}, Lorg/jcodec/codecs/mpa/Mp3Mdct;->imdct12([F[FII)V

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, v1, 0x6

    goto :goto_0

    :cond_0
    return-void
.end method
