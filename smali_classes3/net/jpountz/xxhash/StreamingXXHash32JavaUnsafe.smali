.class final Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;
.super Lnet/jpountz/xxhash/AbstractStreamingXXHash32Java;
.source "StreamingXXHash32JavaUnsafe.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe$Factory;
    }
.end annotation


# direct methods
.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0, p1}, Lnet/jpountz/xxhash/AbstractStreamingXXHash32Java;-><init>(I)V

    return-void
.end method


# virtual methods
.method public getValue()I
    .locals 6

    iget-wide v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->totalLen:J

    const-wide/16 v2, 0x10

    const v4, 0x165667b1

    cmp-long v5, v0, v2

    if-ltz v5, :cond_0

    iget v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v1:I

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    iget v1, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v2:I

    const/4 v2, 0x7

    invoke-static {v1, v2}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v3:I

    const/16 v2, 0xc

    invoke-static {v1, v2}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v4:I

    const/16 v2, 0x12

    invoke-static {v1, v2}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    iget v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->seed:I

    add-int/2addr v0, v4

    :goto_0
    int-to-long v0, v0

    iget-wide v2, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->totalLen:J

    add-long/2addr v0, v2

    long-to-int v1, v0

    const/4 v0, 0x0

    :goto_1
    iget v2, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memSize:I

    add-int/lit8 v2, v2, -0x4

    const v3, -0x3d4d51c3

    if-gt v0, v2, :cond_1

    iget-object v2, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memory:[B

    invoke-static {v2, v0}, Lnet/jpountz/util/UnsafeUtils;->readIntLE([BI)I

    move-result v2

    mul-int v2, v2, v3

    add-int/2addr v1, v2

    const/16 v2, 0x11

    invoke-static {v1, v2}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    const v2, 0x27d4eb2f

    mul-int v1, v1, v2

    add-int/lit8 v0, v0, 0x4

    goto :goto_1

    :cond_1
    :goto_2
    iget v2, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memSize:I

    if-ge v0, v2, :cond_2

    iget-object v2, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memory:[B

    invoke-static {v2, v0}, Lnet/jpountz/util/UnsafeUtils;->readByte([BI)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    mul-int v2, v2, v4

    add-int/2addr v1, v2

    const/16 v2, 0xb

    invoke-static {v1, v2}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    const v2, -0x61c8864f

    mul-int v1, v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    ushr-int/lit8 v0, v1, 0xf

    xor-int/2addr v0, v1

    const v1, -0x7a143589

    mul-int v0, v0, v1

    ushr-int/lit8 v1, v0, 0xd

    xor-int/2addr v0, v1

    mul-int v0, v0, v3

    ushr-int/lit8 v1, v0, 0x10

    xor-int/2addr v0, v1

    return v0
.end method

.method public update([BII)V
    .locals 11

    invoke-static {p1, p2, p3}, Lnet/jpountz/util/SafeUtils;->checkRange([BII)V

    iget-wide v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->totalLen:J

    int-to-long v2, p3

    add-long/2addr v0, v2

    iput-wide v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->totalLen:J

    iget v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memSize:I

    add-int/2addr v0, p3

    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memory:[B

    iget v1, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memSize:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memSize:I

    add-int/2addr p1, p3

    iput p1, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memSize:I

    return-void

    :cond_0
    add-int/2addr p3, p2

    iget v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memSize:I

    const/4 v2, 0x0

    const/4 v3, 0x4

    const v4, -0x61c8864f

    const/16 v5, 0xd

    const v6, -0x7a143589

    if-lez v0, :cond_1

    iget-object v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memory:[B

    iget v7, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memSize:I

    iget v8, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memSize:I

    rsub-int/lit8 v8, v8, 0x10

    invoke-static {p1, p2, v0, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v1:I

    iget-object v7, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memory:[B

    invoke-static {v7, v2}, Lnet/jpountz/util/UnsafeUtils;->readIntLE([BI)I

    move-result v7

    mul-int v7, v7, v6

    add-int/2addr v0, v7

    iput v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v1:I

    iget v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v1:I

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    iput v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v1:I

    iget v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v1:I

    mul-int v0, v0, v4

    iput v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v1:I

    iget v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v2:I

    iget-object v7, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memory:[B

    invoke-static {v7, v3}, Lnet/jpountz/util/UnsafeUtils;->readIntLE([BI)I

    move-result v7

    mul-int v7, v7, v6

    add-int/2addr v0, v7

    iput v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v2:I

    iget v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v2:I

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    iput v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v2:I

    iget v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v2:I

    mul-int v0, v0, v4

    iput v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v2:I

    iget v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v3:I

    iget-object v7, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memory:[B

    const/16 v8, 0x8

    invoke-static {v7, v8}, Lnet/jpountz/util/UnsafeUtils;->readIntLE([BI)I

    move-result v7

    mul-int v7, v7, v6

    add-int/2addr v0, v7

    iput v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v3:I

    iget v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v3:I

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    iput v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v3:I

    iget v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v3:I

    mul-int v0, v0, v4

    iput v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v3:I

    iget v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v4:I

    iget-object v7, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memory:[B

    const/16 v8, 0xc

    invoke-static {v7, v8}, Lnet/jpountz/util/UnsafeUtils;->readIntLE([BI)I

    move-result v7

    mul-int v7, v7, v6

    add-int/2addr v0, v7

    iput v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v4:I

    iget v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v4:I

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    iput v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v4:I

    iget v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v4:I

    mul-int v0, v0, v4

    iput v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v4:I

    iget v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memSize:I

    sub-int/2addr v1, v0

    add-int/2addr p2, v1

    iput v2, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memSize:I

    :cond_1
    add-int/lit8 v0, p3, -0x10

    iget v1, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v1:I

    iget v7, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v2:I

    iget v8, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v3:I

    iget v9, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v4:I

    :goto_0
    if-gt p2, v0, :cond_2

    invoke-static {p1, p2}, Lnet/jpountz/util/UnsafeUtils;->readIntLE([BI)I

    move-result v10

    mul-int v10, v10, v6

    add-int/2addr v1, v10

    invoke-static {v1, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    mul-int v1, v1, v4

    add-int/lit8 p2, p2, 0x4

    invoke-static {p1, p2}, Lnet/jpountz/util/UnsafeUtils;->readIntLE([BI)I

    move-result v10

    mul-int v10, v10, v6

    add-int/2addr v7, v10

    invoke-static {v7, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v7

    mul-int v7, v7, v4

    add-int/2addr p2, v3

    invoke-static {p1, p2}, Lnet/jpountz/util/UnsafeUtils;->readIntLE([BI)I

    move-result v10

    mul-int v10, v10, v6

    add-int/2addr v8, v10

    invoke-static {v8, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v8

    mul-int v8, v8, v4

    add-int/2addr p2, v3

    invoke-static {p1, p2}, Lnet/jpountz/util/UnsafeUtils;->readIntLE([BI)I

    move-result v10

    mul-int v10, v10, v6

    add-int/2addr v9, v10

    invoke-static {v9, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v9

    mul-int v9, v9, v4

    add-int/2addr p2, v3

    goto :goto_0

    :cond_2
    iput v1, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v1:I

    iput v7, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v2:I

    iput v8, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v3:I

    iput v9, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->v4:I

    if-ge p2, p3, :cond_3

    iget-object v0, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memory:[B

    sub-int/2addr p3, p2

    invoke-static {p1, p2, v0, v2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput p3, p0, Lnet/jpountz/xxhash/StreamingXXHash32JavaUnsafe;->memSize:I

    :cond_3
    return-void
.end method
