.class Lnet/sourceforge/jaad/aac/sbr/DCT;
.super Ljava/lang/Object;
.source "DCT.java"


# static fields
.field private static final bit_rev_tab:[I

.field private static final dct4_64_tab:[F

.field private static final n:I = 0x20

.field private static final w_array_imag:[F

.field private static final w_array_real:[F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x10

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    sput-object v1, Lnet/sourceforge/jaad/aac/sbr/DCT;->w_array_real:[F

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    sput-object v0, Lnet/sourceforge/jaad/aac/sbr/DCT;->w_array_imag:[F

    const/16 v0, 0xc0

    new-array v0, v0, [F

    fill-array-data v0, :array_2

    sput-object v0, Lnet/sourceforge/jaad/aac/sbr/DCT;->dct4_64_tab:[F

    const/16 v0, 0x20

    new-array v0, v0, [I

    fill-array-data v0, :array_3

    sput-object v0, Lnet/sourceforge/jaad/aac/sbr/DCT;->bit_rev_tab:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7b14be
        0x3f6c835e
        0x3f54db31
        0x3f3504f3
        0x3f0e39d9
        0x3ec3ef14
        0x3e47c5bf
        0x0
        -0x41b83a3b
        -0x413c10e9
        -0x40f1c625
        -0x40cafb0c
        -0x40ab24ce
        -0x40937ca1
        -0x4084eb41
    .end array-data

    :array_1
    .array-data 4
        0x0
        -0x41b83a3e
        -0x413c10ea
        -0x40f1c626
        -0x40cafb0d
        -0x40ab24ce
        -0x40937ca1
        -0x4084eb41
        -0x40800000    # -1.0f
        -0x4084eb42
        -0x40937ca2
        -0x40ab24cf
        -0x40cafb0e
        -0x40f1c627
        -0x413c10ed
        -0x41b83a44
    .end array-data

    :array_2
    .array-data 4
        0x3f7ffb11    # 0.9999247f
        0x3f7f84ab
        0x3f7e70b0
        0x3f7cbfc9
        0x3f7a7302
        0x3f778bc5
        0x3f740bdd
        0x3f6ff573
        0x3f6b4b0c
        0x3f660f88
        0x3f604621
        0x3f59f26a
        0x3f531848
        0x3f4bbbf8
        0x3f43e200
        0x3f3b8f3b
        0x3f32c8c9
        0x3f299414
        0x3f1ff6ca
        0x3f15f6d9
        0x3f0b9a6b
        0x3f00e7e5
        0x3eebcbbb
        0x3ed53641
        0x3ebe1d48
        0x3ea68f10
        0x3e8e9a1f
        0x3e6c9a81
        0x3e3b6ecf
        0x3e09cf85
        0x3dafb67b
        0x3d16c31c
        -0x407e705a
        -0x4078644f
        -0x4072abe5
        -0x406d4aa5
        -0x406843df
        -0x40639aad
        -0x405f51f0
        -0x405b6c4b
        -0x4057ec25
        -0x4054d3a8
        -0x405224bd
        -0x404fe10a
        -0x404e09f6
        -0x404ca0a2
        -0x404ba5ee
        -0x404b1a74
        -0x404afe8a
        -0x404b5242
        -0x404c1568
        -0x404d4784
        -0x404ee7d8
        -0x4050f564
        -0x40536ee4
        -0x405652d2
        -0x40599f64
        -0x405d5292
        -0x40616a15
        -0x4065e364
        -0x406abbc0
        -0x406ff029
        -0x40757d6c
        -0x407b601b
        -0x40832929
        -0x40902e0c
        -0x409dc6d6
        -0x40abeb24
        -0x40ba923e
        -0x40c9b31c
        -0x40d94466    # -0.6513001f
        -0x40e93c84
        -0x40f9919e
        -0x4114733f
        -0x41365488
        -0x4158b232
        -0x417b770a
        -0x41bd1b34
        -0x42078128
        -0x42aaca30
        0x3c8e2b40
        0x3db19a98
        0x3e1f9e70
        0x3e660d18
        0x3e95f6f4
        0x3eb88adc
        0x3edaacf9
        0x3efc4837
        0x3f0ea3ef
        0x3f1ecbcb
        0x3f2e91b8
        0x3f3debf8
        0x3f4cd119    # 0.8000656f
        0x3f5b37eb
        0x3f691789
        0x3f766766
        0x3f800000    # 1.0f
        0x3f7fb10f
        0x3f7ec46d
        0x3f7d3aac
        0x3f7b14be
        0x3f7853f8
        0x3f74fa0b
        0x3f710908
        0x3f6c835e
        0x3f676bd8
        0x3f61c597
        0x3f5b941a
        0x3f54db31
        0x3f4d9f02
        0x3f45e403
        0x3f3daef9
        0x3f3504f3
        0x3f2beb49
        0x3f226799
        0x3f187fc0
        0x3f0e39d9
        0x3f039c3c
        0x3ef15ae7
        0x3edae881
        0x3ec3ef15
        0x3eac7cd3
        0x3e94a030
        0x3e78cfc8
        0x3e47c5bc
        0x3e164085
        0x3dc8bd35
        0x3d48fb29    # 0.04906765f
        -0x40800000    # -1.0f
        -0x4079df9f
        -0x407411f6
        -0x406e9a9a
        -0x40697ce9
        -0x4064bc0a
        -0x40605aee
        -0x405c5c47
        -0x4058c28c
        -0x40558ff4
        -0x4052c67a
        -0x405067d4
        -0x404e757a
        -0x404cf09f
        -0x404bda32
        -0x404b32de
        0x0
        -0x404b32de
        -0x404bda32
        -0x404cf09f
        -0x404e757a
        -0x405067d4
        -0x4052c67a
        -0x40558ff4
        -0x4058c28c
        -0x405c5c47
        -0x40605aee
        -0x4064bc0b
        -0x40697ce9
        -0x406e9a99
        -0x407411f6
        -0x4079df9f
        -0x40800000    # -1.0f
        -0x408cdea4
        -0x409a533a
        -0x40a85575
        -0x40b6dcb2
        -0x40c5dffb
        -0x40d5560e
        -0x40e53562
        -0x40f5742d
        -0x410c10d0
        -0x412dcfbc
        -0x41501046
        -0x4172bd52
        -0x41ab82f8
        -0x41f20e5c
        -0x4271e288
        0x0
        0x3d8e1d88
        0x3e0df1a8
        0x3e547d08
        0x3e8d42b2
        0x3eafefbe
        0x3ed23049
        0x3ef3ef2f
        0x3f0a8bd4
        0x3f1aca9e
        0x3f2aa9f3
        0x3f3a2006
        0x3f492350
        0x3f57aa8b
        0x3f65acc6
        0x3f73215c
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x10
        0x8
        0x18
        0x4
        0x14
        0xc
        0x1c
        0x2
        0x12
        0xa
        0x1a
        0x6
        0x16
        0xe
        0x1e
        0x1
        0x11
        0x9
        0x19
        0x5
        0x15
        0xd
        0x1d
        0x3
        0x13
        0xb
        0x1b
        0x7
        0x17
        0xf
        0x1f
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dct4_kernel([F[F[F[F)V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x20

    if-ge v1, v2, :cond_0

    aget v2, p0, v1

    aget v3, p1, v1

    add-float v4, v2, v3

    sget-object v5, Lnet/sourceforge/jaad/aac/sbr/DCT;->dct4_64_tab:[F

    aget v6, v5, v1

    mul-float v4, v4, v6

    add-int/lit8 v6, v1, 0x40

    aget v6, v5, v6

    mul-float v3, v3, v6

    add-float/2addr v3, v4

    aput v3, p0, v1

    add-int/lit8 v3, v1, 0x20

    aget v3, v5, v3

    mul-float v2, v2, v3

    add-float/2addr v2, v4

    aput v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, Lnet/sourceforge/jaad/aac/sbr/DCT;->fft_dif([F[F)V

    :goto_1
    const/16 v1, 0x10

    if-ge v0, v1, :cond_1

    sget-object v1, Lnet/sourceforge/jaad/aac/sbr/DCT;->bit_rev_tab:[I

    aget v1, v1, v0

    aget v3, p0, v1

    aget v1, p1, v1

    add-float v4, v3, v1

    sget-object v5, Lnet/sourceforge/jaad/aac/sbr/DCT;->dct4_64_tab:[F

    add-int/lit8 v6, v0, 0x60

    aget v6, v5, v6

    mul-float v4, v4, v6

    add-int/lit16 v6, v0, 0xa0

    aget v6, v5, v6

    mul-float v1, v1, v6

    add-float/2addr v1, v4

    aput v1, p2, v0

    add-int/lit16 v1, v0, 0x80

    aget v1, v5, v1

    mul-float v3, v3, v1

    add-float/2addr v3, v4

    aput v3, p3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x1

    aget v3, p1, v0

    aget v0, p0, v0

    sub-float v4, v3, v0

    sget-object v5, Lnet/sourceforge/jaad/aac/sbr/DCT;->dct4_64_tab:[F

    const/16 v6, 0x70

    aget v5, v5, v6

    mul-float v4, v4, v5

    aput v4, p3, v1

    add-float/2addr v0, v3

    mul-float v0, v0, v5

    aput v0, p2, v1

    const/16 v0, 0x11

    :goto_2
    if-ge v0, v2, :cond_2

    sget-object v1, Lnet/sourceforge/jaad/aac/sbr/DCT;->bit_rev_tab:[I

    aget v1, v1, v0

    aget v3, p0, v1

    aget v1, p1, v1

    add-float v4, v3, v1

    sget-object v5, Lnet/sourceforge/jaad/aac/sbr/DCT;->dct4_64_tab:[F

    add-int/lit8 v6, v0, 0x60

    aget v6, v5, v6

    mul-float v4, v4, v6

    add-int/lit16 v6, v0, 0xa0

    aget v6, v5, v6

    mul-float v1, v1, v6

    add-float/2addr v1, v4

    aput v1, p2, v0

    add-int/lit16 v1, v0, 0x80

    aget v1, v5, v1

    mul-float v3, v3, v1

    add-float/2addr v3, v4

    aput v3, p3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    return-void
.end method

.method private static fft_dif([F[F)V
    .locals 13

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x10

    if-ge v1, v2, :cond_0

    aget v2, p0, v1

    aget v3, p1, v1

    add-int/lit8 v4, v1, 0x10

    aget v5, p0, v4

    aget v6, p1, v4

    sget-object v7, Lnet/sourceforge/jaad/aac/sbr/DCT;->w_array_real:[F

    aget v7, v7, v1

    sget-object v8, Lnet/sourceforge/jaad/aac/sbr/DCT;->w_array_imag:[F

    aget v8, v8, v1

    sub-float v9, v2, v5

    sub-float/2addr v3, v6

    add-float/2addr v2, v5

    aput v2, p0, v1

    aget v2, p1, v1

    add-float/2addr v2, v6

    aput v2, p1, v1

    mul-float v2, v9, v7

    mul-float v5, v3, v8

    sub-float/2addr v2, v5

    aput v2, p0, v4

    mul-float v9, v9, v8

    mul-float v3, v3, v7

    add-float/2addr v9, v3

    aput v9, p1, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_1
    const/4 v3, 0x2

    const/16 v4, 0x8

    if-ge v1, v4, :cond_1

    sget-object v4, Lnet/sourceforge/jaad/aac/sbr/DCT;->w_array_real:[F

    aget v4, v4, v2

    sget-object v5, Lnet/sourceforge/jaad/aac/sbr/DCT;->w_array_imag:[F

    aget v5, v5, v2

    aget v6, p0, v1

    aget v7, p1, v1

    add-int/lit8 v8, v1, 0x8

    aget v9, p0, v8

    aget v10, p1, v8

    sub-float v11, v6, v9

    sub-float/2addr v7, v10

    add-float/2addr v6, v9

    aput v6, p0, v1

    aget v6, p1, v1

    add-float/2addr v6, v10

    aput v6, p1, v1

    mul-float v6, v11, v4

    mul-float v9, v7, v5

    sub-float/2addr v6, v9

    aput v6, p0, v8

    mul-float v11, v11, v5

    mul-float v7, v7, v4

    add-float/2addr v11, v7

    aput v11, p1, v8

    add-int/lit8 v6, v1, 0x10

    aget v7, p0, v6

    aget v8, p1, v6

    add-int/lit8 v9, v6, 0x8

    aget v10, p0, v9

    aget v11, p1, v9

    sub-float v12, v7, v10

    sub-float/2addr v8, v11

    add-float/2addr v7, v10

    aput v7, p0, v6

    aget v7, p1, v6

    add-float/2addr v7, v11

    aput v7, p1, v6

    mul-float v6, v12, v4

    mul-float v7, v8, v5

    sub-float/2addr v6, v7

    aput v6, p0, v9

    mul-float v12, v12, v5

    mul-float v8, v8, v4

    add-float/2addr v12, v8

    aput v12, p1, v9

    add-int/lit8 v1, v1, 0x1

    add-int/2addr v2, v3

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_2
    const/16 v2, 0x20

    if-ge v1, v2, :cond_2

    add-int/lit8 v2, v1, 0x4

    aget v4, p0, v1

    aget v5, p1, v1

    aget v6, p0, v2

    aget v7, p1, v2

    add-float v8, v4, v6

    aput v8, p0, v1

    aget v8, p1, v1

    add-float/2addr v8, v7

    aput v8, p1, v1

    sub-float/2addr v4, v6

    aput v4, p0, v2

    sub-float/2addr v5, v7

    aput v5, p1, v2

    add-int/lit8 v1, v1, 0x8

    goto :goto_2

    :cond_2
    sget-object v1, Lnet/sourceforge/jaad/aac/sbr/DCT;->w_array_real:[F

    const/4 v4, 0x4

    aget v1, v1, v4

    const/4 v4, 0x1

    const/4 v5, 0x1

    :goto_3
    if-ge v5, v2, :cond_3

    add-int/lit8 v6, v5, 0x4

    aget v7, p0, v5

    aget v8, p1, v5

    aget v9, p0, v6

    aget v10, p1, v6

    sub-float v11, v7, v9

    sub-float/2addr v8, v10

    add-float/2addr v7, v9

    aput v7, p0, v5

    aget v7, p1, v5

    add-float/2addr v7, v10

    aput v7, p1, v5

    add-float v7, v11, v8

    mul-float v7, v7, v1

    aput v7, p0, v6

    sub-float/2addr v8, v11

    mul-float v8, v8, v1

    aput v8, p1, v6

    add-int/lit8 v5, v5, 0x8

    goto :goto_3

    :cond_3
    :goto_4
    if-ge v3, v2, :cond_4

    add-int/lit8 v1, v3, 0x4

    aget v5, p0, v3

    aget v6, p1, v3

    aget v7, p0, v1

    aget v8, p1, v1

    add-float v9, v5, v7

    aput v9, p0, v3

    aget v9, p1, v3

    add-float/2addr v9, v8

    aput v9, p1, v3

    sub-float/2addr v6, v8

    aput v6, p0, v1

    sub-float/2addr v7, v5

    aput v7, p1, v1

    add-int/lit8 v3, v3, 0x8

    goto :goto_4

    :cond_4
    sget-object v1, Lnet/sourceforge/jaad/aac/sbr/DCT;->w_array_real:[F

    const/16 v3, 0xc

    aget v1, v1, v3

    const/4 v3, 0x3

    :goto_5
    if-ge v3, v2, :cond_5

    add-int/lit8 v5, v3, 0x4

    aget v6, p0, v3

    aget v7, p1, v3

    aget v8, p0, v5

    aget v9, p1, v5

    sub-float v10, v6, v8

    sub-float/2addr v7, v9

    add-float/2addr v6, v8

    aput v6, p0, v3

    aget v6, p1, v3

    add-float/2addr v6, v9

    aput v6, p1, v3

    sub-float v6, v10, v7

    mul-float v6, v6, v1

    aput v6, p0, v5

    add-float/2addr v10, v7

    mul-float v10, v10, v1

    aput v10, p1, v5

    add-int/lit8 v3, v3, 0x8

    goto :goto_5

    :cond_5
    const/4 v1, 0x0

    :goto_6
    if-ge v1, v2, :cond_6

    add-int/lit8 v3, v1, 0x2

    aget v5, p0, v1

    aget v6, p1, v1

    aget v7, p0, v3

    aget v8, p1, v3

    add-float v9, v5, v7

    aput v9, p0, v1

    aget v9, p1, v1

    add-float/2addr v9, v8

    aput v9, p1, v1

    sub-float/2addr v5, v7

    aput v5, p0, v3

    sub-float/2addr v6, v8

    aput v6, p1, v3

    add-int/lit8 v1, v1, 0x4

    goto :goto_6

    :cond_6
    :goto_7
    if-ge v4, v2, :cond_7

    add-int/lit8 v1, v4, 0x2

    aget v3, p0, v4

    aget v5, p1, v4

    aget v6, p0, v1

    aget v7, p1, v1

    add-float v8, v3, v6

    aput v8, p0, v4

    aget v8, p1, v4

    add-float/2addr v8, v7

    aput v8, p1, v4

    sub-float/2addr v5, v7

    aput v5, p0, v1

    sub-float/2addr v6, v3

    aput v6, p1, v1

    add-int/lit8 v4, v4, 0x4

    goto :goto_7

    :cond_7
    :goto_8
    if-ge v0, v2, :cond_8

    add-int/lit8 v1, v0, 0x1

    aget v3, p0, v0

    aget v4, p1, v0

    aget v5, p0, v1

    aget v6, p1, v1

    add-float v7, v3, v5

    aput v7, p0, v0

    aget v7, p1, v0

    add-float/2addr v7, v6

    aput v7, p1, v0

    sub-float/2addr v3, v5

    aput v3, p0, v1

    sub-float/2addr v4, v6

    aput v4, p1, v1

    add-int/lit8 v0, v0, 0x2

    goto :goto_8

    :cond_8
    return-void
.end method
