.class public Lorg/jcodec/api/transcode/filters/ColorTransformFilter;
.super Ljava/lang/Object;
.source "ColorTransformFilter.java"

# interfaces
.implements Lorg/jcodec/api/transcode/Filter;


# instance fields
.field private outputColor:Lorg/jcodec/common/model/ColorSpace;

.field private transform:Lorg/jcodec/scale/Transform;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/model/ColorSpace;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/api/transcode/filters/ColorTransformFilter;->outputColor:Lorg/jcodec/common/model/ColorSpace;

    return-void
.end method


# virtual methods
.method public filter(Lorg/jcodec/common/model/Picture;Lorg/jcodec/api/transcode/PixelStore;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;
    .locals 3

    iget-object v0, p0, Lorg/jcodec/api/transcode/filters/ColorTransformFilter;->transform:Lorg/jcodec/scale/Transform;

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/api/transcode/filters/ColorTransformFilter;->outputColor:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v0, v1}, Lorg/jcodec/scale/ColorUtil;->getTransform(Lorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/scale/Transform;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/api/transcode/filters/ColorTransformFilter;->transform:Lorg/jcodec/scale/Transform;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Creating transform: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/jcodec/api/transcode/filters/ColorTransformFilter;->transform:Lorg/jcodec/scale/Transform;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v1

    iget-object v2, p0, Lorg/jcodec/api/transcode/filters/ColorTransformFilter;->outputColor:Lorg/jcodec/common/model/ColorSpace;

    invoke-interface {p2, v0, v1, v2}, Lorg/jcodec/api/transcode/PixelStore;->getPicture(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object p2

    invoke-virtual {p2}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->getPicture()Lorg/jcodec/common/model/Picture;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCrop()Lorg/jcodec/common/model/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->setCrop(Lorg/jcodec/common/model/Rect;)V

    iget-object v0, p0, Lorg/jcodec/api/transcode/filters/ColorTransformFilter;->transform:Lorg/jcodec/scale/Transform;

    invoke-virtual {p2}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->getPicture()Lorg/jcodec/common/model/Picture;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lorg/jcodec/scale/Transform;->transform(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;)V

    return-object p2
.end method

.method public getInputColor()Lorg/jcodec/common/model/ColorSpace;
    .locals 1

    sget-object v0, Lorg/jcodec/common/model/ColorSpace;->ANY_PLANAR:Lorg/jcodec/common/model/ColorSpace;

    return-object v0
.end method

.method public getOutputColor()Lorg/jcodec/common/model/ColorSpace;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/filters/ColorTransformFilter;->outputColor:Lorg/jcodec/common/model/ColorSpace;

    return-object v0
.end method
