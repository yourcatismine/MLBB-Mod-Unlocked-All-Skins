.class public Lorg/jcodec/scale/RgbToYuv422p;
.super Ljava/lang/Object;
.source "RgbToYuv422p.java"

# interfaces
.implements Lorg/jcodec/scale/Transform;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public transform(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;)V
    .locals 13

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const/4 v2, 0x3

    new-array v3, v2, [B

    new-array v2, v2, [B

    invoke-virtual {p2}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object p2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v7

    if-ge v4, v7, :cond_1

    const/4 v7, 0x0

    :goto_1
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v8

    const/4 v9, 0x1

    shr-int/2addr v8, v9

    if-ge v7, v8, :cond_0

    shl-int/lit8 v8, v5, 0x1

    add-int/lit8 v10, v6, 0x1

    aget-byte v6, v0, v6

    add-int/lit8 v11, v10, 0x1

    aget-byte v10, v0, v10

    add-int/lit8 v12, v11, 0x1

    aget-byte v11, v0, v11

    invoke-static {v6, v10, v11, v3}, Lorg/jcodec/scale/RgbToYuv420p;->rgb2yuv(BBB[B)V

    aget-object v6, p2, v1

    aget-byte v10, v3, v1

    aput-byte v10, v6, v8

    add-int/lit8 v6, v12, 0x1

    aget-byte v10, v0, v12

    add-int/lit8 v11, v6, 0x1

    aget-byte v6, v0, v6

    add-int/lit8 v12, v11, 0x1

    aget-byte v11, v0, v11

    invoke-static {v10, v6, v11, v2}, Lorg/jcodec/scale/RgbToYuv420p;->rgb2yuv(BBB[B)V

    aget-object v6, p2, v1

    add-int/2addr v8, v9

    aget-byte v10, v2, v1

    aput-byte v10, v6, v8

    aget-object v6, p2, v9

    aget-byte v8, v3, v9

    aget-byte v10, v2, v9

    add-int/2addr v8, v10

    add-int/2addr v8, v9

    shr-int/2addr v8, v9

    int-to-byte v8, v8

    aput-byte v8, v6, v5

    const/4 v6, 0x2

    aget-object v8, p2, v6

    aget-byte v10, v3, v6

    aget-byte v6, v2, v6

    add-int/2addr v10, v6

    add-int/2addr v10, v9

    shr-int/lit8 v6, v10, 0x1

    int-to-byte v6, v6

    aput-byte v6, v8, v5

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v7, v7, 0x1

    move v6, v12

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
