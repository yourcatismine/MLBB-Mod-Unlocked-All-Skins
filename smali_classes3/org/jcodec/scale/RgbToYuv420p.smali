.class public Lorg/jcodec/scale/RgbToYuv420p;
.super Ljava/lang/Object;
.source "RgbToYuv420p.java"

# interfaces
.implements Lorg/jcodec/scale/Transform;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final rgb2yuv(BBB[B)V
    .locals 3

    add-int/lit16 p0, p0, 0x80

    add-int/lit16 p1, p1, 0x80

    add-int/lit16 p2, p2, 0x80

    mul-int/lit8 v0, p0, 0x42

    mul-int/lit16 v1, p1, 0x81

    add-int/2addr v0, v1

    mul-int/lit8 v1, p2, 0x19

    add-int/2addr v0, v1

    mul-int/lit8 v1, p0, -0x26

    mul-int/lit8 v2, p1, 0x4a

    sub-int/2addr v1, v2

    mul-int/lit8 v2, p2, 0x70

    add-int/2addr v1, v2

    mul-int/lit8 p0, p0, 0x70

    mul-int/lit8 p1, p1, 0x5e

    sub-int/2addr p0, p1

    mul-int/lit8 p2, p2, 0x12

    sub-int/2addr p0, p2

    add-int/lit16 v0, v0, 0x80

    shr-int/lit8 p1, v0, 0x8

    add-int/lit16 v1, v1, 0x80

    shr-int/lit8 p2, v1, 0x8

    add-int/lit16 p0, p0, 0x80

    shr-int/lit8 p0, p0, 0x8

    add-int/lit8 p1, p1, -0x70

    const/16 v0, -0x80

    const/16 v1, 0x7f

    invoke-static {p1, v0, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p1

    int-to-byte p1, p1

    const/4 v2, 0x0

    aput-byte p1, p3, v2

    invoke-static {p2, v0, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p1

    int-to-byte p1, p1

    const/4 p2, 0x1

    aput-byte p1, p3, p2

    invoke-static {p0, v0, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p0

    int-to-byte p0, p0

    const/4 p1, 0x2

    aput-byte p0, p3, p1

    return-void
.end method


# virtual methods
.method public transform(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;)V
    .locals 20

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v2

    const/4 v3, 0x2

    new-array v4, v3, [I

    fill-array-data v4, :array_0

    sget-object v5, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[B

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v5

    const/4 v6, 0x3

    mul-int/lit8 v5, v5, 0x3

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_0
    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v12

    const/4 v13, 0x1

    shr-int/2addr v12, v13

    if-ge v8, v12, :cond_1

    const/4 v12, 0x0

    :goto_1
    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v14

    shr-int/2addr v14, v13

    if-ge v12, v14, :cond_0

    aget-object v14, v2, v13

    aput-byte v1, v14, v9

    aget-object v14, v2, v3

    aput-byte v1, v14, v9

    aget-byte v14, v0, v11

    add-int/lit8 v15, v11, 0x1

    aget-byte v15, v0, v15

    add-int/lit8 v16, v11, 0x2

    aget-byte v6, v0, v16

    aget-object v3, v4, v1

    invoke-static {v14, v15, v6, v3}, Lorg/jcodec/scale/RgbToYuv420p;->rgb2yuv(BBB[B)V

    aget-object v3, v2, v1

    aget-object v6, v4, v1

    aget-byte v6, v6, v1

    aput-byte v6, v3, v10

    add-int v3, v11, v5

    aget-byte v6, v0, v3

    add-int/lit8 v14, v3, 0x1

    aget-byte v14, v0, v14

    add-int/lit8 v15, v3, 0x2

    aget-byte v15, v0, v15

    move/from16 p2, v8

    aget-object v8, v4, v13

    invoke-static {v6, v14, v15, v8}, Lorg/jcodec/scale/RgbToYuv420p;->rgb2yuv(BBB[B)V

    aget-object v6, v2, v1

    add-int v8, v10, v7

    aget-object v14, v4, v13

    aget-byte v14, v14, v1

    aput-byte v14, v6, v8

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v6, v11, 0x3

    aget-byte v6, v0, v6

    add-int/lit8 v8, v11, 0x4

    aget-byte v8, v0, v8

    add-int/lit8 v14, v11, 0x5

    aget-byte v14, v0, v14

    const/4 v15, 0x2

    aget-object v13, v4, v15

    invoke-static {v6, v8, v14, v13}, Lorg/jcodec/scale/RgbToYuv420p;->rgb2yuv(BBB[B)V

    aget-object v6, v2, v1

    aget-object v8, v4, v15

    aget-byte v8, v8, v1

    aput-byte v8, v6, v10

    add-int/lit8 v6, v3, 0x3

    aget-byte v6, v0, v6

    add-int/lit8 v8, v3, 0x4

    aget-byte v8, v0, v8

    add-int/lit8 v3, v3, 0x5

    aget-byte v3, v0, v3

    const/4 v13, 0x3

    aget-object v14, v4, v13

    invoke-static {v6, v8, v3, v14}, Lorg/jcodec/scale/RgbToYuv420p;->rgb2yuv(BBB[B)V

    aget-object v3, v2, v1

    add-int v6, v10, v7

    aget-object v8, v4, v13

    aget-byte v14, v8, v1

    aput-byte v14, v3, v6

    const/4 v3, 0x1

    add-int/2addr v10, v3

    aget-object v6, v2, v3

    aget-object v14, v4, v1

    aget-byte v15, v14, v3

    aget-object v17, v4, v3

    aget-byte v18, v17, v3

    add-int v15, v15, v18

    const/16 v16, 0x2

    aget-object v18, v4, v16

    aget-byte v19, v18, v3

    add-int v15, v15, v19

    aget-byte v19, v8, v3

    add-int v15, v15, v19

    add-int/lit8 v15, v15, 0x2

    shr-int/lit8 v15, v15, 0x2

    int-to-byte v15, v15

    aput-byte v15, v6, v9

    aget-object v6, v2, v16

    aget-byte v14, v14, v16

    aget-byte v15, v17, v16

    add-int/2addr v14, v15

    aget-byte v15, v18, v16

    add-int/2addr v14, v15

    aget-byte v8, v8, v16

    add-int/2addr v14, v8

    add-int/lit8 v14, v14, 0x2

    shr-int/lit8 v8, v14, 0x2

    int-to-byte v8, v8

    aput-byte v8, v6, v9

    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v11, v11, 0x6

    add-int/lit8 v12, v12, 0x1

    move/from16 v8, p2

    const/4 v3, 0x2

    const/4 v6, 0x3

    const/4 v13, 0x1

    goto/16 :goto_1

    :cond_0
    move/from16 p2, v8

    const/4 v13, 0x3

    const/16 v16, 0x2

    add-int/2addr v10, v7

    add-int/2addr v11, v5

    add-int/lit8 v8, p2, 0x1

    const/4 v3, 0x2

    const/4 v6, 0x3

    goto/16 :goto_0

    :cond_1
    return-void

    :array_0
    .array-data 4
        0x4
        0x3
    .end array-data
.end method
