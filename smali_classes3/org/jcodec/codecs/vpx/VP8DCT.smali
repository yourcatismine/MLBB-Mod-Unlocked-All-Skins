.class public Lorg/jcodec/codecs/vpx/VP8DCT;
.super Ljava/lang/Object;
.source "VP8DCT.java"


# static fields
.field private static final cospi8sqrt2minus1:I = 0x4e7b

.field private static final sinpi8sqrt2:I = 0x8a8c


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decodeDCT([I)[I
    .locals 16

    const/16 v0, 0x10

    new-array v1, v0, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const v5, 0x8a8c

    const/4 v6, 0x4

    if-ge v3, v6, :cond_0

    add-int/lit8 v6, v4, 0x0

    aget v7, p0, v6

    add-int/lit8 v8, v4, 0x8

    aget v9, p0, v8

    add-int v10, v7, v9

    sub-int/2addr v7, v9

    add-int/lit8 v9, v4, 0x4

    aget v11, p0, v9

    mul-int v12, v11, v5

    shr-int/2addr v12, v0

    add-int/lit8 v13, v4, 0xc

    aget v14, p0, v13

    mul-int/lit16 v15, v14, 0x4e7b

    shr-int/2addr v15, v0

    add-int/2addr v15, v14

    sub-int/2addr v12, v15

    mul-int/lit16 v15, v11, 0x4e7b

    shr-int/2addr v15, v0

    add-int/2addr v11, v15

    mul-int v14, v14, v5

    shr-int/lit8 v5, v14, 0x10

    add-int/2addr v11, v5

    add-int v5, v10, v11

    aput v5, v1, v6

    sub-int/2addr v10, v11

    aput v10, v1, v13

    add-int v5, v7, v12

    aput v5, v1, v9

    sub-int/2addr v7, v12

    aput v7, v1, v8

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_1
    if-ge v2, v6, :cond_1

    mul-int/lit8 v4, v3, 0x4

    add-int/lit8 v7, v4, 0x0

    aget v8, v1, v7

    add-int/lit8 v9, v4, 0x2

    aget v10, v1, v9

    add-int v11, v8, v10

    sub-int/2addr v8, v10

    add-int/lit8 v10, v4, 0x1

    aget v12, v1, v10

    mul-int v13, v12, v5

    shr-int/2addr v13, v0

    add-int/lit8 v4, v4, 0x3

    aget v14, v1, v4

    mul-int/lit16 v15, v14, 0x4e7b

    shr-int/2addr v15, v0

    add-int/2addr v15, v14

    sub-int/2addr v13, v15

    mul-int/lit16 v15, v12, 0x4e7b

    shr-int/2addr v15, v0

    add-int/2addr v12, v15

    mul-int v14, v14, v5

    shr-int/2addr v14, v0

    add-int/2addr v12, v14

    add-int v14, v11, v12

    add-int/2addr v14, v6

    shr-int/lit8 v14, v14, 0x3

    aput v14, v1, v7

    sub-int/2addr v11, v12

    add-int/2addr v11, v6

    shr-int/lit8 v7, v11, 0x3

    aput v7, v1, v4

    add-int v4, v8, v13

    add-int/2addr v4, v6

    shr-int/lit8 v4, v4, 0x3

    aput v4, v1, v10

    sub-int/2addr v8, v13

    add-int/2addr v8, v6

    shr-int/lit8 v4, v8, 0x3

    aput v4, v1, v9

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return-object v1
.end method

.method public static decodeWHT([I)[I
    .locals 18

    const/16 v0, 0x10

    new-array v0, v0, [I

    const/4 v1, 0x2

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    const/4 v6, 0x4

    const/4 v7, 0x1

    if-ge v4, v6, :cond_0

    add-int/lit8 v6, v5, 0x0

    aget v8, p0, v6

    add-int/lit8 v9, v5, 0xc

    aget v10, p0, v9

    add-int v11, v8, v10

    add-int/lit8 v12, v5, 0x4

    aget v13, p0, v12

    add-int/lit8 v14, v5, 0x8

    aget v15, p0, v14

    add-int v16, v13, v15

    sub-int/2addr v13, v15

    sub-int/2addr v8, v10

    add-int v10, v11, v16

    aput v10, v0, v6

    add-int v6, v13, v8

    aput v6, v0, v12

    sub-int v11, v11, v16

    aput v11, v0, v14

    sub-int/2addr v8, v13

    aput v8, v0, v9

    add-int/2addr v5, v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1
    if-ge v4, v6, :cond_1

    add-int/lit8 v8, v5, 0x0

    aget v9, v0, v8

    add-int/lit8 v10, v5, 0x3

    aget v11, v0, v10

    add-int v12, v9, v11

    add-int/lit8 v13, v5, 0x1

    aget v14, v0, v13

    add-int/lit8 v15, v5, 0x2

    aget v16, v0, v15

    add-int v17, v14, v16

    sub-int v14, v14, v16

    sub-int/2addr v9, v11

    add-int v11, v12, v17

    add-int v16, v14, v9

    sub-int v12, v12, v17

    sub-int/2addr v9, v14

    const/4 v14, 0x3

    add-int/2addr v11, v14

    shr-int/2addr v11, v14

    aput v11, v0, v8

    add-int/lit8 v16, v16, 0x3

    shr-int/lit8 v8, v16, 0x3

    aput v8, v0, v13

    add-int/2addr v12, v14

    shr-int/2addr v12, v14

    aput v12, v0, v15

    add-int/2addr v9, v14

    shr-int/2addr v9, v14

    aput v9, v0, v10

    aget-object v10, v2, v3

    aput v11, v10, v4

    aget-object v10, v2, v7

    aput v8, v10, v4

    aget-object v8, v2, v1

    aput v12, v8, v4

    aget-object v8, v2, v14

    aput v9, v8, v4

    add-int/2addr v5, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    return-object v0

    :array_0
    .array-data 4
        0x4
        0x4
    .end array-data
.end method

.method public static encodeDCT([I)[I
    .locals 12

    array-length v0, p0

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x4

    if-ge v2, v5, :cond_0

    add-int/lit8 v6, v3, 0x0

    aget v6, p0, v6

    add-int/lit8 v7, v3, 0x3

    aget v7, p0, v7

    add-int v8, v6, v7

    shl-int/lit8 v8, v8, 0x3

    add-int/lit8 v9, v3, 0x1

    aget v9, p0, v9

    add-int/lit8 v10, v3, 0x2

    aget v10, p0, v10

    add-int v11, v9, v10

    shl-int/lit8 v11, v11, 0x3

    sub-int/2addr v9, v10

    shl-int/lit8 v9, v9, 0x3

    sub-int/2addr v6, v7

    shl-int/lit8 v6, v6, 0x3

    add-int/lit8 v7, v4, 0x0

    add-int v10, v8, v11

    aput v10, v0, v7

    add-int/lit8 v7, v4, 0x2

    sub-int/2addr v8, v11

    aput v8, v0, v7

    add-int/lit8 v7, v4, 0x1

    mul-int/lit16 v8, v9, 0x8a9

    mul-int/lit16 v10, v6, 0x14e8

    add-int/2addr v8, v10

    add-int/lit16 v8, v8, 0x38a4

    shr-int/lit8 v8, v8, 0xc

    aput v8, v0, v7

    add-int/lit8 v7, v4, 0x3

    mul-int/lit16 v6, v6, 0x8a9

    mul-int/lit16 v9, v9, 0x14e8

    sub-int/2addr v6, v9

    add-int/lit16 v6, v6, 0x1d4c

    shr-int/lit8 v6, v6, 0xc

    aput v6, v0, v7

    add-int/2addr v3, v5

    add-int/2addr v4, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1
    if-ge p0, v5, :cond_2

    add-int/lit8 v4, v2, 0x0

    aget v4, v0, v4

    add-int/lit8 v6, v2, 0xc

    aget v6, v0, v6

    add-int v7, v4, v6

    add-int/lit8 v8, v2, 0x4

    aget v8, v0, v8

    add-int/lit8 v9, v2, 0x8

    aget v9, v0, v9

    add-int v10, v8, v9

    sub-int/2addr v8, v9

    sub-int/2addr v4, v6

    add-int/lit8 v6, v3, 0x0

    add-int v9, v7, v10

    add-int/lit8 v9, v9, 0x7

    shr-int/2addr v9, v5

    aput v9, v0, v6

    add-int/lit8 v6, v3, 0x8

    sub-int/2addr v7, v10

    add-int/lit8 v7, v7, 0x7

    shr-int/2addr v7, v5

    aput v7, v0, v6

    add-int/lit8 v6, v3, 0x4

    mul-int/lit16 v7, v8, 0x8a9

    mul-int/lit16 v9, v4, 0x14e8

    add-int/2addr v7, v9

    add-int/lit16 v7, v7, 0x2ee0

    shr-int/lit8 v7, v7, 0x10

    if-eqz v4, :cond_1

    const/4 v9, 0x1

    goto :goto_2

    :cond_1
    const/4 v9, 0x0

    :goto_2
    add-int/2addr v7, v9

    aput v7, v0, v6

    add-int/lit8 v6, v3, 0xc

    mul-int/lit16 v4, v4, 0x8a9

    mul-int/lit16 v8, v8, 0x14e8

    sub-int/2addr v4, v8

    const v7, 0xc738

    add-int/2addr v4, v7

    shr-int/lit8 v4, v4, 0x10

    aput v4, v0, v6

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_2
    return-object v0
.end method

.method public static encodeWHT([I)[I
    .locals 12

    array-length v0, p0

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x4

    const/4 v6, 0x1

    if-ge v2, v5, :cond_1

    add-int/lit8 v5, v3, 0x0

    aget v5, p0, v5

    add-int/lit8 v7, v3, 0x2

    aget v7, p0, v7

    add-int v8, v5, v7

    shl-int/lit8 v8, v8, 0x2

    add-int/lit8 v9, v3, 0x1

    aget v9, p0, v9

    add-int/lit8 v10, v3, 0x3

    aget v10, p0, v10

    add-int v11, v9, v10

    shl-int/lit8 v11, v11, 0x2

    sub-int/2addr v9, v10

    shl-int/lit8 v9, v9, 0x2

    sub-int/2addr v5, v7

    shl-int/lit8 v5, v5, 0x2

    add-int/lit8 v7, v4, 0x0

    add-int v10, v8, v11

    if-eqz v8, :cond_0

    goto :goto_1

    :cond_0
    const/4 v6, 0x0

    :goto_1
    add-int/2addr v10, v6

    aput v10, v0, v7

    add-int/lit8 v6, v4, 0x1

    add-int v7, v5, v9

    aput v7, v0, v6

    add-int/lit8 v6, v4, 0x2

    sub-int/2addr v5, v9

    aput v5, v0, v6

    add-int/lit8 v5, v4, 0x3

    sub-int/2addr v8, v11

    aput v8, v0, v5

    add-int/lit8 v3, v3, 0x4

    add-int/lit8 v4, v4, 0x4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_2
    if-ge p0, v5, :cond_6

    add-int/lit8 v4, v2, 0x0

    aget v4, v0, v4

    add-int/lit8 v7, v2, 0x8

    aget v7, v0, v7

    add-int v8, v4, v7

    add-int/lit8 v9, v2, 0x4

    aget v9, v0, v9

    add-int/lit8 v10, v2, 0xc

    aget v10, v0, v10

    add-int v11, v9, v10

    sub-int/2addr v9, v10

    sub-int/2addr v4, v7

    add-int v7, v8, v11

    add-int v10, v4, v9

    sub-int/2addr v4, v9

    sub-int/2addr v8, v11

    if-gez v7, :cond_2

    const/4 v9, 0x1

    goto :goto_3

    :cond_2
    const/4 v9, 0x0

    :goto_3
    add-int/2addr v7, v9

    if-gez v10, :cond_3

    const/4 v9, 0x1

    goto :goto_4

    :cond_3
    const/4 v9, 0x0

    :goto_4
    add-int/2addr v10, v9

    if-gez v4, :cond_4

    const/4 v9, 0x1

    goto :goto_5

    :cond_4
    const/4 v9, 0x0

    :goto_5
    add-int/2addr v4, v9

    if-gez v8, :cond_5

    const/4 v9, 0x1

    goto :goto_6

    :cond_5
    const/4 v9, 0x0

    :goto_6
    add-int/2addr v8, v9

    add-int/lit8 v9, v3, 0x0

    add-int/lit8 v7, v7, 0x3

    shr-int/lit8 v7, v7, 0x3

    aput v7, v0, v9

    add-int/lit8 v7, v3, 0x4

    add-int/lit8 v10, v10, 0x3

    shr-int/lit8 v9, v10, 0x3

    aput v9, v0, v7

    add-int/lit8 v7, v3, 0x8

    add-int/lit8 v4, v4, 0x3

    shr-int/lit8 v4, v4, 0x3

    aput v4, v0, v7

    add-int/lit8 v4, v3, 0xc

    add-int/lit8 v8, v8, 0x3

    shr-int/lit8 v7, v8, 0x3

    aput v7, v0, v4

    add-int/lit8 v2, v2, 0x1

    add-int/2addr v3, v6

    add-int/lit8 p0, p0, 0x1

    goto :goto_2

    :cond_6
    return-object v0
.end method
