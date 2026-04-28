.class public Lorg/jcodec/scale/Yuv444jToYuv420j;
.super Ljava/lang/Object;
.source "Yuv444jToYuv420j.java"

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

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v1

    mul-int v0, v0, v1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v2

    invoke-virtual {p2, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    invoke-static {v2, v1, v3, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v0, 0x1

    const/4 v2, 0x1

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_2

    invoke-virtual {p1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    invoke-virtual {p2, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v4

    invoke-virtual {p1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_1
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v9

    if-ge v6, v9, :cond_1

    const/4 v9, 0x0

    :goto_2
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v10

    if-ge v9, v10, :cond_0

    aget-byte v10, v3, v7

    add-int/lit8 v11, v7, 0x1

    aget-byte v11, v3, v11

    add-int/2addr v10, v11

    add-int v11, v7, v5

    aget-byte v12, v3, v11

    add-int/2addr v10, v12

    add-int/2addr v11, v0

    aget-byte v11, v3, v11

    add-int/2addr v10, v11

    add-int/lit8 v10, v10, 0x2

    shr-int/lit8 v10, v10, 0x2

    int-to-byte v10, v10

    aput-byte v10, v4, v8

    add-int/lit8 v9, v9, 0x2

    add-int/lit8 v7, v7, 0x2

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_0
    add-int/lit8 v6, v6, 0x2

    add-int/2addr v7, v5

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method
