.class public Lorg/jcodec/scale/ColorUtil$Idential;
.super Ljava/lang/Object;
.source "ColorUtil.java"

# interfaces
.implements Lorg/jcodec/scale/Transform;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/scale/ColorUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Idential"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public transform(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;)V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v2

    array-length v2, v2

    invoke-virtual {p2}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v3

    array-length v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v1, v2, :cond_0

    invoke-virtual {p1, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v2

    invoke-virtual {p2, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    invoke-virtual {p1, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v4

    array-length v4, v4

    invoke-virtual {p2, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v5

    array-length v5, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v2, v0, v3, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getLowBits()[[B

    move-result-object v1

    invoke-virtual {p2}, Lorg/jcodec/common/model/Picture;->getLowBits()[[B

    move-result-object v2

    if-eqz v1, :cond_1

    if-eqz v2, :cond_1

    const/4 v3, 0x0

    :goto_1
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v4

    array-length v4, v4

    invoke-virtual {p2}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v5

    array-length v5, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ge v3, v4, :cond_1

    aget-object v4, v1, v3

    aget-object v5, v2, v3

    invoke-virtual {p1, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v6

    array-length v6, v6

    invoke-virtual {p2, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v7

    array-length v7, v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v4, v0, v5, v0, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method
