.class public Lorg/jcodec/scale/highbd/RgbToBgrHiBD;
.super Ljava/lang/Object;
.source "RgbToBgrHiBD.java"

# interfaces
.implements Lorg/jcodec/scale/highbd/TransformHiBD;


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public transform(Lorg/jcodec/common/model/PictureHiBD;Lorg/jcodec/common/model/PictureHiBD;)V
    .locals 4

    invoke-virtual {p1}, Lorg/jcodec/common/model/PictureHiBD;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/common/model/PictureHiBD;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->BGR:Lorg/jcodec/common/model/ColorSpace;

    if-ne v0, v1, :cond_1

    :cond_0
    invoke-virtual {p2}, Lorg/jcodec/common/model/PictureHiBD;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    if-eq v0, v1, :cond_2

    invoke-virtual {p2}, Lorg/jcodec/common/model/PictureHiBD;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->BGR:Lorg/jcodec/common/model/ColorSpace;

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected RGB or BGR inputs, was: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/jcodec/common/model/PictureHiBD;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lorg/jcodec/common/model/PictureHiBD;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/PictureHiBD;->getCrop()Lorg/jcodec/common/model/Rect;

    move-result-object v0

    if-nez v0, :cond_4

    invoke-virtual {p2}, Lorg/jcodec/common/model/PictureHiBD;->getCrop()Lorg/jcodec/common/model/Rect;

    move-result-object v0

    if-nez v0, :cond_4

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object p1

    invoke-virtual {p2, v0}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object p2

    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_3

    add-int/lit8 v1, v0, 0x2

    aget v2, p1, v1

    aget v3, p1, v0

    aput v3, p2, v1

    aput v2, p2, v0

    add-int/lit8 v0, v0, 0x3

    goto :goto_1

    :cond_3
    return-void

    :cond_4
    new-instance p1, Lorg/jcodec/api/NotSupportedException;

    const-string p2, "Cropped images not supported"

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/jcodec/api/NotSupportedException;-><init>([Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method
