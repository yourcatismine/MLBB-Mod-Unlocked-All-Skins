.class public Lorg/jcodec/codecs/vpx/VPXDCT;
.super Ljava/lang/Object;
.source "VPXDCT.java"


# static fields
.field public static cospi8sqrt2minus1:I = 0x4e7b

.field public static sinpi8sqrt2:I = 0x8a8c


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fdct4x4([I)V
    .locals 13

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x10

    if-ge v1, v2, :cond_0

    aget v2, p0, v1

    add-int/lit8 v3, v1, 0x3

    aget v4, p0, v3

    add-int v5, v2, v4

    shl-int/lit8 v5, v5, 0x3

    add-int/lit8 v6, v1, 0x1

    aget v7, p0, v6

    add-int/lit8 v8, v1, 0x2

    aget v9, p0, v8

    add-int v10, v7, v9

    shl-int/lit8 v10, v10, 0x3

    sub-int/2addr v7, v9

    shl-int/lit8 v7, v7, 0x3

    sub-int/2addr v2, v4

    shl-int/lit8 v2, v2, 0x3

    add-int v4, v5, v10

    aput v4, p0, v1

    sub-int/2addr v5, v10

    aput v5, p0, v8

    mul-int/lit16 v4, v7, 0x8a9

    mul-int/lit16 v5, v2, 0x14e8

    add-int/2addr v4, v5

    add-int/lit16 v4, v4, 0x38a4

    shr-int/lit8 v4, v4, 0xc

    aput v4, p0, v6

    mul-int/lit16 v2, v2, 0x8a9

    mul-int/lit16 v7, v7, 0x14e8

    sub-int/2addr v2, v7

    add-int/lit16 v2, v2, 0x1d4c

    shr-int/lit8 v2, v2, 0xc

    aput v2, p0, v3

    add-int/lit8 v1, v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_1
    const/4 v3, 0x4

    if-ge v1, v3, :cond_2

    aget v4, p0, v1

    add-int/lit8 v5, v1, 0xc

    aget v6, p0, v5

    add-int v7, v4, v6

    add-int/lit8 v8, v1, 0x4

    aget v9, p0, v8

    add-int/lit8 v10, v1, 0x8

    aget v11, p0, v10

    add-int v12, v9, v11

    sub-int/2addr v9, v11

    sub-int/2addr v4, v6

    add-int v6, v7, v12

    add-int/lit8 v6, v6, 0x7

    shr-int/2addr v6, v3

    aput v6, p0, v1

    sub-int/2addr v7, v12

    add-int/lit8 v7, v7, 0x7

    shr-int/lit8 v3, v7, 0x4

    aput v3, p0, v10

    mul-int/lit16 v3, v9, 0x8a9

    mul-int/lit16 v6, v4, 0x14e8

    add-int/2addr v3, v6

    add-int/lit16 v3, v3, 0x2ee0

    shr-int/2addr v3, v2

    if-eqz v4, :cond_1

    const/4 v6, 0x1

    goto :goto_2

    :cond_1
    const/4 v6, 0x0

    :goto_2
    add-int/2addr v3, v6

    aput v3, p0, v8

    mul-int/lit16 v4, v4, 0x8a9

    mul-int/lit16 v9, v9, 0x14e8

    sub-int/2addr v4, v9

    const v3, 0xc738

    add-int/2addr v4, v3

    shr-int/lit8 v3, v4, 0x10

    aput v3, p0, v5

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public static idct4x4([I)V
    .locals 14

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    const/16 v3, 0x10

    if-ge v1, v2, :cond_0

    aget v2, p0, v1

    add-int/lit8 v4, v1, 0x8

    aget v5, p0, v4

    add-int v6, v2, v5

    sub-int/2addr v2, v5

    add-int/lit8 v5, v1, 0x4

    aget v7, p0, v5

    sget v8, Lorg/jcodec/codecs/vpx/VPXDCT;->sinpi8sqrt2:I

    mul-int v9, v7, v8

    shr-int/2addr v9, v3

    add-int/lit8 v10, v1, 0xc

    aget v11, p0, v10

    sget v12, Lorg/jcodec/codecs/vpx/VPXDCT;->cospi8sqrt2minus1:I

    mul-int v13, v11, v12

    shr-int/2addr v13, v3

    add-int/2addr v13, v11

    sub-int/2addr v9, v13

    mul-int v12, v12, v7

    shr-int/2addr v12, v3

    add-int/2addr v7, v12

    mul-int v11, v11, v8

    shr-int/lit8 v3, v11, 0x10

    add-int/2addr v7, v3

    add-int v3, v6, v7

    aput v3, p0, v1

    sub-int/2addr v6, v7

    aput v6, p0, v10

    add-int v3, v2, v9

    aput v3, p0, v5

    sub-int/2addr v2, v9

    aput v2, p0, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge v0, v3, :cond_1

    aget v1, p0, v0

    add-int/lit8 v4, v0, 0x2

    aget v5, p0, v4

    add-int v6, v1, v5

    sub-int/2addr v1, v5

    add-int/lit8 v5, v0, 0x1

    aget v7, p0, v5

    sget v8, Lorg/jcodec/codecs/vpx/VPXDCT;->sinpi8sqrt2:I

    mul-int v9, v7, v8

    shr-int/2addr v9, v3

    add-int/lit8 v10, v0, 0x3

    aget v11, p0, v10

    sget v12, Lorg/jcodec/codecs/vpx/VPXDCT;->cospi8sqrt2minus1:I

    mul-int v13, v11, v12

    shr-int/2addr v13, v3

    add-int/2addr v13, v11

    sub-int/2addr v9, v13

    mul-int v12, v12, v7

    shr-int/2addr v12, v3

    add-int/2addr v7, v12

    mul-int v11, v11, v8

    shr-int/lit8 v8, v11, 0x10

    add-int/2addr v7, v8

    add-int v8, v6, v7

    add-int/2addr v8, v2

    shr-int/lit8 v8, v8, 0x3

    aput v8, p0, v0

    sub-int/2addr v6, v7

    add-int/2addr v6, v2

    shr-int/lit8 v6, v6, 0x3

    aput v6, p0, v10

    add-int v6, v1, v9

    add-int/2addr v6, v2

    shr-int/lit8 v6, v6, 0x3

    aput v6, p0, v5

    sub-int/2addr v1, v9

    add-int/2addr v1, v2

    shr-int/lit8 v1, v1, 0x3

    aput v1, p0, v4

    add-int/lit8 v0, v0, 0x4

    goto :goto_1

    :cond_1
    return-void
.end method

.method public static iwalsh4x4([I)V
    .locals 11

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    aget v2, p0, v1

    add-int/lit8 v3, v1, 0xc

    aget v4, p0, v3

    add-int v5, v2, v4

    add-int/lit8 v6, v1, 0x4

    aget v7, p0, v6

    add-int/lit8 v8, v1, 0x8

    aget v9, p0, v8

    add-int v10, v7, v9

    sub-int/2addr v7, v9

    sub-int/2addr v2, v4

    add-int v4, v5, v10

    aput v4, p0, v1

    add-int v4, v7, v2

    aput v4, p0, v6

    sub-int/2addr v5, v10

    aput v5, p0, v8

    sub-int/2addr v2, v7

    aput v2, p0, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    const/16 v1, 0x10

    if-ge v0, v1, :cond_1

    aget v1, p0, v0

    add-int/lit8 v2, v0, 0x3

    aget v3, p0, v2

    add-int v4, v1, v3

    add-int/lit8 v5, v0, 0x1

    aget v6, p0, v5

    add-int/lit8 v7, v0, 0x2

    aget v8, p0, v7

    add-int v9, v6, v8

    sub-int/2addr v6, v8

    sub-int/2addr v1, v3

    add-int v3, v4, v9

    add-int v8, v6, v1

    sub-int/2addr v4, v9

    sub-int/2addr v1, v6

    add-int/lit8 v3, v3, 0x3

    shr-int/lit8 v3, v3, 0x3

    aput v3, p0, v0

    add-int/lit8 v8, v8, 0x3

    shr-int/lit8 v3, v8, 0x3

    aput v3, p0, v5

    add-int/lit8 v4, v4, 0x3

    shr-int/lit8 v3, v4, 0x3

    aput v3, p0, v7

    add-int/lit8 v1, v1, 0x3

    shr-int/lit8 v1, v1, 0x3

    aput v1, p0, v2

    add-int/lit8 v0, v0, 0x4

    goto :goto_1

    :cond_1
    return-void
.end method

.method public static walsh4x4([I)V
    .locals 12

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x10

    const/4 v3, 0x1

    if-ge v1, v2, :cond_1

    aget v2, p0, v1

    add-int/lit8 v4, v1, 0x2

    aget v5, p0, v4

    add-int v6, v2, v5

    shl-int/lit8 v6, v6, 0x2

    add-int/lit8 v7, v1, 0x1

    aget v8, p0, v7

    add-int/lit8 v9, v1, 0x3

    aget v10, p0, v9

    add-int v11, v8, v10

    shl-int/lit8 v11, v11, 0x2

    sub-int/2addr v8, v10

    shl-int/lit8 v8, v8, 0x2

    sub-int/2addr v2, v5

    shl-int/lit8 v2, v2, 0x2

    add-int v5, v6, v11

    if-eqz v6, :cond_0

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_1
    add-int/2addr v5, v3

    aput v5, p0, v1

    add-int v3, v2, v8

    aput v3, p0, v7

    sub-int/2addr v2, v8

    aput v2, p0, v4

    sub-int/2addr v6, v11

    aput v6, p0, v9

    add-int/lit8 v1, v1, 0x4

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_2
    const/4 v2, 0x4

    if-ge v1, v2, :cond_6

    aget v2, p0, v1

    add-int/lit8 v4, v1, 0x8

    aget v5, p0, v4

    add-int v6, v2, v5

    add-int/lit8 v7, v1, 0x4

    aget v8, p0, v7

    add-int/lit8 v9, v1, 0xc

    aget v10, p0, v9

    add-int v11, v8, v10

    sub-int/2addr v8, v10

    sub-int/2addr v2, v5

    add-int v5, v6, v11

    add-int v10, v2, v8

    sub-int/2addr v2, v8

    sub-int/2addr v6, v11

    if-gez v5, :cond_2

    const/4 v8, 0x1

    goto :goto_3

    :cond_2
    const/4 v8, 0x0

    :goto_3
    add-int/2addr v5, v8

    if-gez v10, :cond_3

    const/4 v8, 0x1

    goto :goto_4

    :cond_3
    const/4 v8, 0x0

    :goto_4
    add-int/2addr v10, v8

    if-gez v2, :cond_4

    const/4 v8, 0x1

    goto :goto_5

    :cond_4
    const/4 v8, 0x0

    :goto_5
    add-int/2addr v2, v8

    if-gez v6, :cond_5

    const/4 v8, 0x1

    goto :goto_6

    :cond_5
    const/4 v8, 0x0

    :goto_6
    add-int/2addr v6, v8

    add-int/lit8 v5, v5, 0x3

    shr-int/lit8 v5, v5, 0x3

    aput v5, p0, v1

    add-int/lit8 v10, v10, 0x3

    shr-int/lit8 v5, v10, 0x3

    aput v5, p0, v7

    add-int/lit8 v2, v2, 0x3

    shr-int/lit8 v2, v2, 0x3

    aput v2, p0, v4

    add-int/lit8 v6, v6, 0x3

    shr-int/lit8 v2, v6, 0x3

    aput v2, p0, v9

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_6
    return-void
.end method
