.class public Lorg/jcodec/codecs/mpeg4/MPEG4DCT;
.super Ljava/lang/Object;
.source "MPEG4DCT.java"


# static fields
.field private static final W1:I = 0xb19

.field private static final W2:I = 0xa74

.field private static final W3:I = 0x968

.field private static final W5:I = 0x649

.field private static final W6:I = 0x454

.field private static final W7:I = 0x235


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final clamp255(I)B
    .locals 1

    add-int/lit16 p0, p0, -0xff

    shr-int/lit8 v0, p0, 0x1f

    and-int/2addr p0, v0

    add-int/lit16 p0, p0, 0xff

    neg-int p0, p0

    shr-int/lit8 v0, p0, 0x1f

    and-int/2addr p0, v0

    neg-int p0, p0

    add-int/lit8 p0, p0, -0x80

    int-to-byte p0, p0

    return p0
.end method

.method public static idctAdd([[B[SIZ)V
    .locals 7

    invoke-static {p1}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctRows([S)V

    const/16 v0, 0x10

    const/4 v1, 0x0

    if-eqz p2, :cond_7

    const/4 v2, 0x1

    const/16 v3, 0x8

    if-eq p2, v2, :cond_6

    const/16 v4, 0x20

    const/4 v5, 0x2

    if-eq p2, v5, :cond_4

    const/4 v6, 0x3

    if-eq p2, v6, :cond_2

    const/4 p3, 0x4

    if-eq p2, p3, :cond_1

    const/4 p3, 0x5

    if-eq p2, p3, :cond_0

    goto :goto_0

    :cond_0
    aget-object p0, p0, v5

    invoke-static {p1, p0, v1, v3}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctColumnsAdd([S[BII)V

    goto :goto_0

    :cond_1
    aget-object p0, p0, v2

    invoke-static {p1, p0, v1, v3}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctColumnsAdd([S[BII)V

    goto :goto_0

    :cond_2
    if-eqz p3, :cond_3

    aget-object p0, p0, v1

    const/16 p2, 0x18

    invoke-static {p1, p0, p2, v4}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctColumnsAdd([S[BII)V

    goto :goto_0

    :cond_3
    aget-object p0, p0, v1

    const/16 p2, 0x88

    invoke-static {p1, p0, p2, v0}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctColumnsAdd([S[BII)V

    goto :goto_0

    :cond_4
    if-eqz p3, :cond_5

    aget-object p0, p0, v1

    invoke-static {p1, p0, v0, v4}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctColumnsAdd([S[BII)V

    goto :goto_0

    :cond_5
    aget-object p0, p0, v1

    const/16 p2, 0x80

    invoke-static {p1, p0, p2, v0}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctColumnsAdd([S[BII)V

    goto :goto_0

    :cond_6
    aget-object p0, p0, v1

    invoke-static {p1, p0, v3, v0}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctColumnsAdd([S[BII)V

    goto :goto_0

    :cond_7
    aget-object p0, p0, v1

    invoke-static {p1, p0, v1, v0}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctColumnsAdd([S[BII)V

    :goto_0
    return-void
.end method

.method public static idctColumnsAdd([S[BII)V
    .locals 15

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x8

    if-ge v0, v1, :cond_1

    add-int v2, p2, v0

    add-int/lit8 v3, v0, 0x20

    aget-short v3, p0, v3

    shl-int/2addr v3, v1

    add-int/lit8 v4, v0, 0x30

    aget-short v4, p0, v4

    or-int v5, v3, v4

    add-int/lit8 v6, v0, 0x10

    aget-short v6, p0, v6

    or-int/2addr v5, v6

    add-int/lit8 v7, v0, 0x8

    aget-short v7, p0, v7

    or-int/2addr v5, v7

    add-int/lit8 v8, v0, 0x38

    aget-short v8, p0, v8

    or-int/2addr v5, v8

    add-int/lit8 v9, v0, 0x28

    aget-short v9, p0, v9

    or-int/2addr v5, v9

    add-int/lit8 v10, v0, 0x18

    aget-short v10, p0, v10

    or-int/2addr v5, v10

    const/16 v11, 0x7f

    const/16 v12, -0x80

    if-nez v5, :cond_0

    add-int/lit8 v1, v0, 0x0

    aget-short v1, p0, v1

    add-int/lit8 v1, v1, 0x20

    shr-int/lit8 v1, v1, 0x6

    mul-int/lit8 v3, p3, 0x0

    add-int/2addr v3, v2

    aget-byte v4, p1, v3

    add-int/2addr v4, v1

    invoke-static {v4, v12, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, p1, v3

    mul-int/lit8 v3, p3, 0x1

    add-int/2addr v3, v2

    aget-byte v4, p1, v3

    add-int/2addr v4, v1

    invoke-static {v4, v12, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, p1, v3

    mul-int/lit8 v3, p3, 0x2

    add-int/2addr v3, v2

    aget-byte v4, p1, v3

    add-int/2addr v4, v1

    invoke-static {v4, v12, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, p1, v3

    mul-int/lit8 v3, p3, 0x3

    add-int/2addr v3, v2

    aget-byte v4, p1, v3

    add-int/2addr v4, v1

    invoke-static {v4, v12, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, p1, v3

    mul-int/lit8 v3, p3, 0x4

    add-int/2addr v3, v2

    aget-byte v4, p1, v3

    add-int/2addr v4, v1

    invoke-static {v4, v12, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, p1, v3

    mul-int/lit8 v3, p3, 0x5

    add-int/2addr v3, v2

    aget-byte v4, p1, v3

    add-int/2addr v4, v1

    invoke-static {v4, v12, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, p1, v3

    mul-int/lit8 v3, p3, 0x6

    add-int/2addr v3, v2

    aget-byte v4, p1, v3

    add-int/2addr v4, v1

    invoke-static {v4, v12, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, p1, v3

    mul-int/lit8 v3, p3, 0x7

    add-int/2addr v2, v3

    aget-byte v3, p1, v2

    add-int/2addr v3, v1

    invoke-static {v3, v12, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v1

    int-to-byte v1, v1

    aput-byte v1, p1, v2

    goto/16 :goto_1

    :cond_0
    add-int/lit8 v5, v0, 0x0

    aget-short v5, p0, v5

    shl-int/2addr v5, v1

    add-int/lit16 v5, v5, 0x2000

    add-int v13, v7, v8

    mul-int/lit16 v13, v13, 0x235

    add-int/lit8 v13, v13, 0x4

    mul-int/lit16 v7, v7, 0x8e4

    add-int/2addr v7, v13

    shr-int/lit8 v7, v7, 0x3

    mul-int/lit16 v8, v8, 0xd4e

    sub-int/2addr v13, v8

    shr-int/lit8 v8, v13, 0x3

    add-int v13, v9, v10

    mul-int/lit16 v13, v13, 0x968

    add-int/lit8 v13, v13, 0x4

    mul-int/lit16 v9, v9, 0x31f

    sub-int v9, v13, v9

    shr-int/lit8 v9, v9, 0x3

    mul-int/lit16 v10, v10, 0xfb1

    sub-int/2addr v13, v10

    shr-int/lit8 v10, v13, 0x3

    add-int v13, v5, v3

    sub-int/2addr v5, v3

    add-int v3, v6, v4

    mul-int/lit16 v3, v3, 0x454

    add-int/lit8 v3, v3, 0x4

    mul-int/lit16 v4, v4, 0xec8

    sub-int v4, v3, v4

    shr-int/lit8 v4, v4, 0x3

    mul-int/lit16 v6, v6, 0x620

    add-int/2addr v3, v6

    shr-int/lit8 v3, v3, 0x3

    add-int v6, v7, v9

    sub-int/2addr v7, v9

    add-int v9, v8, v10

    sub-int/2addr v8, v10

    add-int v10, v13, v3

    sub-int/2addr v13, v3

    add-int v3, v5, v4

    sub-int/2addr v5, v4

    add-int v4, v7, v8

    mul-int/lit16 v4, v4, 0xb5

    add-int/lit16 v4, v4, 0x80

    shr-int/2addr v4, v1

    sub-int/2addr v7, v8

    mul-int/lit16 v7, v7, 0xb5

    add-int/lit16 v7, v7, 0x80

    shr-int/lit8 v1, v7, 0x8

    mul-int/lit8 v7, p3, 0x0

    add-int/2addr v7, v2

    aget-byte v8, p1, v7

    add-int v14, v10, v6

    shr-int/lit8 v14, v14, 0xe

    add-int/2addr v8, v14

    invoke-static {v8, v12, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, p1, v7

    mul-int/lit8 v7, p3, 0x1

    add-int/2addr v7, v2

    aget-byte v8, p1, v7

    add-int v14, v3, v4

    shr-int/lit8 v14, v14, 0xe

    add-int/2addr v8, v14

    invoke-static {v8, v12, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, p1, v7

    mul-int/lit8 v7, p3, 0x2

    add-int/2addr v7, v2

    aget-byte v8, p1, v7

    add-int v14, v5, v1

    shr-int/lit8 v14, v14, 0xe

    add-int/2addr v8, v14

    invoke-static {v8, v12, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, p1, v7

    mul-int/lit8 v7, p3, 0x3

    add-int/2addr v7, v2

    aget-byte v8, p1, v7

    add-int v14, v13, v9

    shr-int/lit8 v14, v14, 0xe

    add-int/2addr v8, v14

    invoke-static {v8, v12, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, p1, v7

    mul-int/lit8 v7, p3, 0x4

    add-int/2addr v7, v2

    aget-byte v8, p1, v7

    sub-int/2addr v13, v9

    shr-int/lit8 v9, v13, 0xe

    add-int/2addr v8, v9

    invoke-static {v8, v12, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, p1, v7

    mul-int/lit8 v7, p3, 0x5

    add-int/2addr v7, v2

    aget-byte v8, p1, v7

    sub-int/2addr v5, v1

    shr-int/lit8 v1, v5, 0xe

    add-int/2addr v8, v1

    invoke-static {v8, v12, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v1

    int-to-byte v1, v1

    aput-byte v1, p1, v7

    mul-int/lit8 v1, p3, 0x6

    add-int/2addr v1, v2

    aget-byte v5, p1, v1

    sub-int/2addr v3, v4

    shr-int/lit8 v3, v3, 0xe

    add-int/2addr v5, v3

    invoke-static {v5, v12, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, p1, v1

    mul-int/lit8 v1, p3, 0x7

    add-int/2addr v2, v1

    aget-byte v1, p1, v2

    sub-int/2addr v10, v6

    shr-int/lit8 v3, v10, 0xe

    add-int/2addr v1, v3

    invoke-static {v1, v12, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v1

    int-to-byte v1, v1

    aput-byte v1, p1, v2

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_1
    return-void
.end method

.method public static idctColumnsPut([S[BII)V
    .locals 12

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x8

    if-ge v0, v1, :cond_1

    add-int v2, p2, v0

    add-int/lit8 v3, v0, 0x20

    aget-short v3, p0, v3

    shl-int/2addr v3, v1

    add-int/lit8 v4, v0, 0x30

    aget-short v4, p0, v4

    or-int v5, v3, v4

    add-int/lit8 v6, v0, 0x10

    aget-short v6, p0, v6

    or-int/2addr v5, v6

    add-int/lit8 v7, v0, 0x8

    aget-short v7, p0, v7

    or-int/2addr v5, v7

    add-int/lit8 v8, v0, 0x38

    aget-short v8, p0, v8

    or-int/2addr v5, v8

    add-int/lit8 v9, v0, 0x28

    aget-short v9, p0, v9

    or-int/2addr v5, v9

    add-int/lit8 v10, v0, 0x18

    aget-short v10, p0, v10

    or-int/2addr v5, v10

    if-nez v5, :cond_0

    mul-int/lit8 v1, p3, 0x0

    add-int/2addr v1, v2

    mul-int/lit8 v3, p3, 0x1

    add-int/2addr v3, v2

    mul-int/lit8 v4, p3, 0x2

    add-int/2addr v4, v2

    mul-int/lit8 v5, p3, 0x3

    add-int/2addr v5, v2

    mul-int/lit8 v6, p3, 0x4

    add-int/2addr v6, v2

    mul-int/lit8 v7, p3, 0x5

    add-int/2addr v7, v2

    mul-int/lit8 v8, p3, 0x6

    add-int/2addr v8, v2

    mul-int/lit8 v9, p3, 0x7

    add-int/2addr v2, v9

    add-int/lit8 v9, v0, 0x0

    aget-short v9, p0, v9

    add-int/lit8 v9, v9, 0x20

    shr-int/lit8 v9, v9, 0x6

    invoke-static {v9}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->clamp255(I)B

    move-result v9

    aput-byte v9, p1, v2

    aput-byte v9, p1, v8

    aput-byte v9, p1, v7

    aput-byte v9, p1, v6

    aput-byte v9, p1, v5

    aput-byte v9, p1, v4

    aput-byte v9, p1, v3

    aput-byte v9, p1, v1

    goto/16 :goto_1

    :cond_0
    add-int/lit8 v5, v0, 0x0

    aget-short v5, p0, v5

    shl-int/2addr v5, v1

    add-int/lit16 v5, v5, 0x2000

    add-int v11, v7, v8

    mul-int/lit16 v11, v11, 0x235

    add-int/lit8 v11, v11, 0x4

    mul-int/lit16 v7, v7, 0x8e4

    add-int/2addr v7, v11

    shr-int/lit8 v7, v7, 0x3

    mul-int/lit16 v8, v8, 0xd4e

    sub-int/2addr v11, v8

    shr-int/lit8 v8, v11, 0x3

    add-int v11, v9, v10

    mul-int/lit16 v11, v11, 0x968

    add-int/lit8 v11, v11, 0x4

    mul-int/lit16 v9, v9, 0x31f

    sub-int v9, v11, v9

    shr-int/lit8 v9, v9, 0x3

    mul-int/lit16 v10, v10, 0xfb1

    sub-int/2addr v11, v10

    shr-int/lit8 v10, v11, 0x3

    add-int v11, v5, v3

    sub-int/2addr v5, v3

    add-int v3, v6, v4

    mul-int/lit16 v3, v3, 0x454

    add-int/lit8 v3, v3, 0x4

    mul-int/lit16 v4, v4, 0xec8

    sub-int v4, v3, v4

    shr-int/lit8 v4, v4, 0x3

    mul-int/lit16 v6, v6, 0x620

    add-int/2addr v3, v6

    shr-int/lit8 v3, v3, 0x3

    add-int v6, v7, v9

    sub-int/2addr v7, v9

    add-int v9, v8, v10

    sub-int/2addr v8, v10

    add-int v10, v11, v3

    sub-int/2addr v11, v3

    add-int v3, v5, v4

    sub-int/2addr v5, v4

    add-int v4, v7, v8

    mul-int/lit16 v4, v4, 0xb5

    add-int/lit16 v4, v4, 0x80

    shr-int/2addr v4, v1

    sub-int/2addr v7, v8

    mul-int/lit16 v7, v7, 0xb5

    add-int/lit16 v7, v7, 0x80

    shr-int/lit8 v1, v7, 0x8

    mul-int/lit8 v7, p3, 0x0

    add-int/2addr v7, v2

    add-int v8, v10, v6

    shr-int/lit8 v8, v8, 0xe

    invoke-static {v8}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->clamp255(I)B

    move-result v8

    aput-byte v8, p1, v7

    mul-int/lit8 v7, p3, 0x1

    add-int/2addr v7, v2

    add-int v8, v3, v4

    shr-int/lit8 v8, v8, 0xe

    invoke-static {v8}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->clamp255(I)B

    move-result v8

    aput-byte v8, p1, v7

    mul-int/lit8 v7, p3, 0x2

    add-int/2addr v7, v2

    add-int v8, v5, v1

    shr-int/lit8 v8, v8, 0xe

    invoke-static {v8}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->clamp255(I)B

    move-result v8

    aput-byte v8, p1, v7

    mul-int/lit8 v7, p3, 0x3

    add-int/2addr v7, v2

    add-int v8, v11, v9

    shr-int/lit8 v8, v8, 0xe

    invoke-static {v8}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->clamp255(I)B

    move-result v8

    aput-byte v8, p1, v7

    mul-int/lit8 v7, p3, 0x4

    add-int/2addr v7, v2

    sub-int/2addr v11, v9

    shr-int/lit8 v8, v11, 0xe

    invoke-static {v8}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->clamp255(I)B

    move-result v8

    aput-byte v8, p1, v7

    mul-int/lit8 v7, p3, 0x5

    add-int/2addr v7, v2

    sub-int/2addr v5, v1

    shr-int/lit8 v1, v5, 0xe

    invoke-static {v1}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->clamp255(I)B

    move-result v1

    aput-byte v1, p1, v7

    mul-int/lit8 v1, p3, 0x6

    add-int/2addr v1, v2

    sub-int/2addr v3, v4

    shr-int/lit8 v3, v3, 0xe

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->clamp255(I)B

    move-result v3

    aput-byte v3, p1, v1

    mul-int/lit8 v1, p3, 0x7

    add-int/2addr v2, v1

    sub-int/2addr v10, v6

    shr-int/lit8 v1, v10, 0xe

    invoke-static {v1}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->clamp255(I)B

    move-result v1

    aput-byte v1, p1, v2

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_1
    return-void
.end method

.method public static idctPut([[B[[SZ)V
    .locals 10

    const/4 v0, 0x0

    aget-object v1, p1, v0

    invoke-static {v1}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctRows([S)V

    const/4 v1, 0x1

    aget-object v2, p1, v1

    invoke-static {v2}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctRows([S)V

    const/4 v2, 0x2

    aget-object v3, p1, v2

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctRows([S)V

    const/4 v3, 0x3

    aget-object v4, p1, v3

    invoke-static {v4}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctRows([S)V

    const/4 v4, 0x4

    aget-object v5, p1, v4

    invoke-static {v5}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctRows([S)V

    const/4 v5, 0x5

    aget-object v6, p1, v5

    invoke-static {v6}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctRows([S)V

    const/16 v6, 0x10

    if-eqz p2, :cond_0

    const/16 p2, 0x20

    const/16 p2, 0x10

    const/16 v6, 0x20

    goto :goto_0

    :cond_0
    const/16 p2, 0x80

    :goto_0
    aget-object v7, p1, v0

    aget-object v8, p0, v0

    invoke-static {v7, v8, v0, v6}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctColumnsPut([S[BII)V

    aget-object v7, p1, v1

    aget-object v8, p0, v0

    const/16 v9, 0x8

    invoke-static {v7, v8, v9, v6}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctColumnsPut([S[BII)V

    aget-object v7, p1, v2

    aget-object v8, p0, v0

    invoke-static {v7, v8, p2, v6}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctColumnsPut([S[BII)V

    aget-object v3, p1, v3

    aget-object v7, p0, v0

    add-int/2addr p2, v9

    invoke-static {v3, v7, p2, v6}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctColumnsPut([S[BII)V

    aget-object p2, p1, v4

    aget-object v1, p0, v1

    invoke-static {p2, v1, v0, v9}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctColumnsPut([S[BII)V

    aget-object p1, p1, v5

    aget-object p0, p0, v2

    invoke-static {p1, p0, v0, v9}, Lorg/jcodec/codecs/mpeg4/MPEG4DCT;->idctColumnsPut([S[BII)V

    return-void
.end method

.method public static idctRows([S)V
    .locals 19

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x8

    if-ge v0, v1, :cond_1

    shl-int/lit8 v2, v0, 0x3

    add-int/lit8 v3, v2, 0x4

    aget-short v4, p0, v3

    shl-int/lit8 v4, v4, 0xb

    add-int/lit8 v5, v2, 0x6

    aget-short v6, p0, v5

    or-int v7, v4, v6

    add-int/lit8 v8, v2, 0x2

    aget-short v9, p0, v8

    or-int/2addr v7, v9

    add-int/lit8 v10, v2, 0x1

    aget-short v11, p0, v10

    or-int/2addr v7, v11

    add-int/lit8 v12, v2, 0x7

    aget-short v13, p0, v12

    or-int/2addr v7, v13

    add-int/lit8 v14, v2, 0x5

    aget-short v15, p0, v14

    or-int/2addr v7, v15

    add-int/lit8 v16, v2, 0x3

    aget-short v1, p0, v16

    or-int/2addr v7, v1

    if-nez v7, :cond_0

    aget-short v1, p0, v2

    shl-int/lit8 v1, v1, 0x3

    int-to-short v1, v1

    aput-short v1, p0, v12

    aput-short v1, p0, v5

    aput-short v1, p0, v14

    aput-short v1, p0, v3

    aput-short v1, p0, v16

    aput-short v1, p0, v8

    aput-short v1, p0, v10

    aput-short v1, p0, v2

    move/from16 v18, v0

    goto/16 :goto_1

    :cond_0
    aget-short v7, p0, v2

    shl-int/lit8 v7, v7, 0xb

    add-int/lit16 v7, v7, 0x80

    move/from16 v18, v0

    add-int v0, v11, v13

    mul-int/lit16 v0, v0, 0x235

    mul-int/lit16 v11, v11, 0x8e4

    add-int/2addr v11, v0

    mul-int/lit16 v13, v13, 0xd4e

    sub-int/2addr v0, v13

    add-int v13, v15, v1

    mul-int/lit16 v13, v13, 0x968

    mul-int/lit16 v15, v15, 0x31f

    sub-int v15, v13, v15

    mul-int/lit16 v1, v1, 0xfb1

    sub-int/2addr v13, v1

    add-int v1, v7, v4

    sub-int/2addr v7, v4

    add-int v4, v9, v6

    mul-int/lit16 v4, v4, 0x454

    mul-int/lit16 v6, v6, 0xec8

    sub-int v6, v4, v6

    mul-int/lit16 v9, v9, 0x620

    add-int/2addr v4, v9

    add-int v9, v11, v15

    sub-int/2addr v11, v15

    add-int v15, v0, v13

    sub-int/2addr v0, v13

    add-int v13, v1, v4

    sub-int/2addr v1, v4

    add-int v4, v7, v6

    sub-int/2addr v7, v6

    add-int v6, v11, v0

    mul-int/lit16 v6, v6, 0xb5

    add-int/lit16 v6, v6, 0x80

    const/16 v17, 0x8

    shr-int/lit8 v6, v6, 0x8

    sub-int/2addr v11, v0

    mul-int/lit16 v11, v11, 0xb5

    add-int/lit16 v11, v11, 0x80

    shr-int/lit8 v0, v11, 0x8

    add-int v11, v13, v9

    shr-int/lit8 v11, v11, 0x8

    int-to-short v11, v11

    aput-short v11, p0, v2

    add-int v2, v4, v6

    shr-int/lit8 v2, v2, 0x8

    int-to-short v2, v2

    aput-short v2, p0, v10

    add-int v2, v7, v0

    shr-int/lit8 v2, v2, 0x8

    int-to-short v2, v2

    aput-short v2, p0, v8

    add-int v2, v1, v15

    shr-int/lit8 v2, v2, 0x8

    int-to-short v2, v2

    aput-short v2, p0, v16

    sub-int/2addr v1, v15

    shr-int/lit8 v1, v1, 0x8

    int-to-short v1, v1

    aput-short v1, p0, v3

    sub-int/2addr v7, v0

    shr-int/lit8 v0, v7, 0x8

    int-to-short v0, v0

    aput-short v0, p0, v14

    sub-int/2addr v4, v6

    shr-int/lit8 v0, v4, 0x8

    int-to-short v0, v0

    aput-short v0, p0, v5

    sub-int/2addr v13, v9

    shr-int/lit8 v0, v13, 0x8

    int-to-short v0, v0

    aput-short v0, p0, v12

    :goto_1
    add-int/lit8 v0, v18, 0x1

    goto/16 :goto_0

    :cond_1
    return-void
.end method
