.class public interface abstract Lorg/jcodec/api/transcode/Filter;
.super Ljava/lang/Object;
.source "Filter.java"


# virtual methods
.method public abstract filter(Lorg/jcodec/common/model/Picture;Lorg/jcodec/api/transcode/PixelStore;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;
.end method

.method public abstract getInputColor()Lorg/jcodec/common/model/ColorSpace;
.end method

.method public abstract getOutputColor()Lorg/jcodec/common/model/ColorSpace;
.end method
