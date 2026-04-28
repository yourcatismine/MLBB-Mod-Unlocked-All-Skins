.class final Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;
.super Lnet/jpountz/xxhash/AbstractStreamingXXHash64Java;
.source "StreamingXXHash64JavaUnsafe.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe$Factory;
    }
.end annotation


# direct methods
.method constructor <init>(J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lnet/jpountz/xxhash/AbstractStreamingXXHash64Java;-><init>(J)V

    return-void
.end method


# virtual methods
.method public getValue()J
    .locals 16

    move-object/from16 v0, p0

    iget-wide v1, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->totalLen:J

    const-wide/16 v3, 0x20

    const/16 v9, 0x1f

    const-wide v10, -0x3d4d51c2d82b14b1L    # -2.053955963005931E13

    cmp-long v14, v1, v3

    if-ltz v14, :cond_0

    iget-wide v1, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v1:J

    iget-wide v3, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v2:J

    iget-wide v14, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v3:J

    iget-wide v5, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v4:J

    const/4 v7, 0x1

    invoke-static {v1, v2, v7}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v7

    const/4 v12, 0x7

    invoke-static {v3, v4, v12}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v12

    add-long/2addr v7, v12

    const/16 v12, 0xc

    invoke-static {v14, v15, v12}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v12

    add-long/2addr v7, v12

    const/16 v12, 0x12

    invoke-static {v5, v6, v12}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v12

    add-long/2addr v7, v12

    mul-long v1, v1, v10

    invoke-static {v1, v2, v9}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v1

    const-wide v12, -0x61c8864e7a143579L

    mul-long v1, v1, v12

    xor-long/2addr v1, v7

    mul-long v1, v1, v12

    const-wide v7, -0x7a1435883d4d519dL    # -3.827511455475344E-280

    add-long/2addr v1, v7

    mul-long v3, v3, v10

    invoke-static {v3, v4, v9}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v3

    mul-long v3, v3, v12

    xor-long/2addr v1, v3

    mul-long v1, v1, v12

    add-long/2addr v1, v7

    mul-long v14, v14, v10

    invoke-static {v14, v15, v9}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v3

    mul-long v3, v3, v12

    xor-long/2addr v1, v3

    mul-long v1, v1, v12

    add-long/2addr v1, v7

    mul-long v5, v5, v10

    invoke-static {v5, v6, v9}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v3

    mul-long v3, v3, v12

    xor-long/2addr v1, v3

    mul-long v1, v1, v12

    add-long/2addr v1, v7

    goto :goto_0

    :cond_0
    iget-wide v1, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->seed:J

    const-wide v3, 0x27d4eb2f165667c5L    # 8.29537680305513E-117

    add-long/2addr v1, v3

    :goto_0
    iget-wide v3, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->totalLen:J

    add-long/2addr v1, v3

    const/4 v3, 0x0

    :goto_1
    iget v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memSize:I

    add-int/lit8 v4, v4, -0x8

    if-gt v3, v4, :cond_1

    iget-object v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memory:[B

    invoke-static {v4, v3}, Lnet/jpountz/util/UnsafeUtils;->readLongLE([BI)J

    move-result-wide v4

    mul-long v4, v4, v10

    invoke-static {v4, v5, v9}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v4

    const-wide v6, -0x61c8864e7a143579L

    mul-long v4, v4, v6

    xor-long/2addr v1, v4

    const/16 v4, 0x1b

    invoke-static {v1, v2, v4}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v1

    mul-long v1, v1, v6

    const-wide v4, -0x7a1435883d4d519dL    # -3.827511455475344E-280

    add-long/2addr v1, v4

    add-int/lit8 v3, v3, 0x8

    goto :goto_1

    :cond_1
    iget v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memSize:I

    add-int/lit8 v4, v4, -0x4

    const-wide v5, 0x165667b19e3779f9L    # 4.573502279054734E-201

    if-gt v3, v4, :cond_2

    iget-object v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memory:[B

    invoke-static {v4, v3}, Lnet/jpountz/util/UnsafeUtils;->readIntLE([BI)I

    move-result v4

    int-to-long v7, v4

    const-wide v12, 0xffffffffL

    and-long/2addr v7, v12

    const-wide v12, -0x61c8864e7a143579L

    mul-long v7, v7, v12

    xor-long/2addr v1, v7

    const/16 v4, 0x17

    invoke-static {v1, v2, v4}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v1

    mul-long v1, v1, v10

    add-long/2addr v1, v5

    add-int/lit8 v3, v3, 0x4

    :cond_2
    :goto_2
    iget v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memSize:I

    if-ge v3, v4, :cond_3

    iget-object v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memory:[B

    aget-byte v4, v4, v3

    and-int/lit16 v4, v4, 0xff

    int-to-long v7, v4

    const-wide v12, 0x27d4eb2f165667c5L    # 8.29537680305513E-117

    mul-long v7, v7, v12

    xor-long/2addr v1, v7

    const/16 v4, 0xb

    invoke-static {v1, v2, v4}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v1

    const-wide v7, -0x61c8864e7a143579L

    mul-long v1, v1, v7

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    const/16 v3, 0x21

    ushr-long v3, v1, v3

    xor-long/2addr v1, v3

    mul-long v1, v1, v10

    const/16 v3, 0x1d

    ushr-long v3, v1, v3

    xor-long/2addr v1, v3

    mul-long v1, v1, v5

    const/16 v3, 0x20

    ushr-long v3, v1, v3

    xor-long/2addr v1, v3

    return-wide v1
.end method

.method public update([BII)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    invoke-static/range {p1 .. p3}, Lnet/jpountz/util/SafeUtils;->checkRange([BII)V

    iget-wide v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->totalLen:J

    int-to-long v6, v3

    add-long/2addr v4, v6

    iput-wide v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->totalLen:J

    iget v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memSize:I

    add-int/2addr v4, v3

    const/16 v5, 0x20

    if-ge v4, v5, :cond_0

    iget-object v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memory:[B

    iget v5, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memSize:I

    invoke-static {v1, v2, v4, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v1, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memSize:I

    add-int/2addr v1, v3

    iput v1, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memSize:I

    return-void

    :cond_0
    add-int/2addr v3, v2

    iget v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memSize:I

    const/4 v6, 0x0

    const/16 v7, 0x8

    const-wide v8, -0x61c8864e7a143579L

    const/16 v10, 0x1f

    const-wide v11, -0x3d4d51c2d82b14b1L    # -2.053955963005931E13

    if-lez v4, :cond_1

    iget-object v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memory:[B

    iget v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memSize:I

    iget v14, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memSize:I

    rsub-int/lit8 v14, v14, 0x20

    invoke-static {v1, v2, v4, v13, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v1:J

    iget-object v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memory:[B

    invoke-static {v4, v6}, Lnet/jpountz/util/UnsafeUtils;->readLongLE([BI)J

    move-result-wide v15

    mul-long v15, v15, v11

    add-long/2addr v13, v15

    iput-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v1:J

    iget-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v1:J

    invoke-static {v13, v14, v10}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v13

    iput-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v1:J

    iget-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v1:J

    mul-long v13, v13, v8

    iput-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v1:J

    iget-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v2:J

    iget-object v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memory:[B

    invoke-static {v4, v7}, Lnet/jpountz/util/UnsafeUtils;->readLongLE([BI)J

    move-result-wide v15

    mul-long v15, v15, v11

    add-long/2addr v13, v15

    iput-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v2:J

    iget-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v2:J

    invoke-static {v13, v14, v10}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v13

    iput-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v2:J

    iget-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v2:J

    mul-long v13, v13, v8

    iput-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v2:J

    iget-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v3:J

    iget-object v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memory:[B

    const/16 v15, 0x10

    invoke-static {v4, v15}, Lnet/jpountz/util/UnsafeUtils;->readLongLE([BI)J

    move-result-wide v15

    mul-long v15, v15, v11

    add-long/2addr v13, v15

    iput-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v3:J

    iget-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v3:J

    invoke-static {v13, v14, v10}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v13

    iput-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v3:J

    iget-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v3:J

    mul-long v13, v13, v8

    iput-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v3:J

    iget-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v4:J

    iget-object v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memory:[B

    const/16 v15, 0x18

    invoke-static {v4, v15}, Lnet/jpountz/util/UnsafeUtils;->readLongLE([BI)J

    move-result-wide v15

    mul-long v15, v15, v11

    add-long/2addr v13, v15

    iput-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v4:J

    iget-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v4:J

    invoke-static {v13, v14, v10}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v13

    iput-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v4:J

    iget-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v4:J

    mul-long v13, v13, v8

    iput-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v4:J

    iget v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memSize:I

    sub-int/2addr v5, v4

    add-int/2addr v2, v5

    iput v6, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memSize:I

    :cond_1
    add-int/lit8 v4, v3, -0x20

    iget-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v1:J

    iget-wide v6, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v2:J

    move-wide v15, v6

    iget-wide v5, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v3:J

    iget-wide v8, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v4:J

    move-wide/from16 v19, v13

    move-wide v13, v8

    move-wide v7, v15

    :goto_0
    if-gt v2, v4, :cond_2

    invoke-static {v1, v2}, Lnet/jpountz/util/UnsafeUtils;->readLongLE([BI)J

    move-result-wide v15

    mul-long v15, v15, v11

    move-wide/from16 v11, v19

    add-long/2addr v11, v15

    invoke-static {v11, v12, v10}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v11

    const-wide v15, -0x61c8864e7a143579L

    mul-long v19, v11, v15

    add-int/lit8 v2, v2, 0x8

    invoke-static {v1, v2}, Lnet/jpountz/util/UnsafeUtils;->readLongLE([BI)J

    move-result-wide v11

    const-wide v17, -0x3d4d51c2d82b14b1L    # -2.053955963005931E13

    mul-long v11, v11, v17

    add-long/2addr v7, v11

    invoke-static {v7, v8, v10}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v7

    mul-long v7, v7, v15

    const/16 v9, 0x8

    add-int/2addr v2, v9

    invoke-static {v1, v2}, Lnet/jpountz/util/UnsafeUtils;->readLongLE([BI)J

    move-result-wide v11

    mul-long v11, v11, v17

    add-long/2addr v5, v11

    invoke-static {v5, v6, v10}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v5

    mul-long v5, v5, v15

    add-int/2addr v2, v9

    invoke-static {v1, v2}, Lnet/jpountz/util/UnsafeUtils;->readLongLE([BI)J

    move-result-wide v11

    mul-long v11, v11, v17

    add-long/2addr v13, v11

    invoke-static {v13, v14, v10}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v11

    mul-long v13, v11, v15

    add-int/2addr v2, v9

    move-wide/from16 v11, v17

    goto :goto_0

    :cond_2
    move-wide/from16 v11, v19

    iput-wide v11, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v1:J

    iput-wide v7, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v2:J

    iput-wide v5, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v3:J

    iput-wide v13, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->v4:J

    if-ge v2, v3, :cond_3

    iget-object v4, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memory:[B

    sub-int/2addr v3, v2

    const/4 v5, 0x0

    invoke-static {v1, v2, v4, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput v3, v0, Lnet/jpountz/xxhash/StreamingXXHash64JavaUnsafe;->memSize:I

    :cond_3
    return-void
.end method
