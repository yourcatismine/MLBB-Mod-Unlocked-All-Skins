.class public Lorg/jcodec/api/transcode/filters/ScaleFilter;
.super Ljava/lang/Object;
.source "ScaleFilter.java"

# interfaces
.implements Lorg/jcodec/api/transcode/Filter;


# instance fields
.field private currentColor:Lorg/jcodec/common/model/ColorSpace;

.field private currentSize:Lorg/jcodec/common/model/Size;

.field private height:I

.field private resampler:Lorg/jcodec/scale/BaseResampler;

.field private targetSize:Lorg/jcodec/common/model/Size;

.field private width:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->width:I

    iput p2, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->height:I

    return-void
.end method


# virtual methods
.method public filter(Lorg/jcodec/common/model/Picture;Lorg/jcodec/api/transcode/PixelStore;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;
    .locals 4

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getSize()Lorg/jcodec/common/model/Size;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->resampler:Lorg/jcodec/scale/BaseResampler;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->currentColor:Lorg/jcodec/common/model/ColorSpace;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v2

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->currentSize:Lorg/jcodec/common/model/Size;

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Size;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->currentColor:Lorg/jcodec/common/model/ColorSpace;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getSize()Lorg/jcodec/common/model/Size;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->currentSize:Lorg/jcodec/common/model/Size;

    new-instance v0, Lorg/jcodec/common/model/Size;

    iget v1, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->width:I

    iget-object v2, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->currentColor:Lorg/jcodec/common/model/ColorSpace;

    invoke-virtual {v2}, Lorg/jcodec/common/model/ColorSpace;->getWidthMask()I

    move-result v2

    and-int/2addr v1, v2

    iget v2, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->height:I

    iget-object v3, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->currentColor:Lorg/jcodec/common/model/ColorSpace;

    invoke-virtual {v3}, Lorg/jcodec/common/model/ColorSpace;->getHeightMask()I

    move-result v3

    and-int/2addr v2, v3

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/model/Size;-><init>(II)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->targetSize:Lorg/jcodec/common/model/Size;

    new-instance v1, Lorg/jcodec/scale/LanczosResampler;

    iget-object v2, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->currentSize:Lorg/jcodec/common/model/Size;

    invoke-direct {v1, v2, v0}, Lorg/jcodec/scale/LanczosResampler;-><init>(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/Size;)V

    iput-object v1, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->resampler:Lorg/jcodec/scale/BaseResampler;

    :cond_1
    iget-object v0, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->targetSize:Lorg/jcodec/common/model/Size;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v0

    iget-object v1, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->targetSize:Lorg/jcodec/common/model/Size;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result v1

    iget-object v2, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->currentColor:Lorg/jcodec/common/model/ColorSpace;

    invoke-interface {p2, v0, v1, v2}, Lorg/jcodec/api/transcode/PixelStore;->getPicture(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object p2

    iget-object v0, p0, Lorg/jcodec/api/transcode/filters/ScaleFilter;->resampler:Lorg/jcodec/scale/BaseResampler;

    invoke-virtual {p2}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->getPicture()Lorg/jcodec/common/model/Picture;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/jcodec/scale/BaseResampler;->resample(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;)V

    return-object p2
.end method

.method public getInputColor()Lorg/jcodec/common/model/ColorSpace;
    .locals 1

    sget-object v0, Lorg/jcodec/common/model/ColorSpace;->ANY_PLANAR:Lorg/jcodec/common/model/ColorSpace;

    return-object v0
.end method

.method public getOutputColor()Lorg/jcodec/common/model/ColorSpace;
    .locals 1

    sget-object v0, Lorg/jcodec/common/model/ColorSpace;->SAME:Lorg/jcodec/common/model/ColorSpace;

    return-object v0
.end method
