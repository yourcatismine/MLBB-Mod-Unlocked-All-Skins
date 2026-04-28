.class public interface abstract Lorg/jcodec/api/transcode/PixelStore;
.super Ljava/lang/Object;
.source "PixelStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;
    }
.end annotation


# virtual methods
.method public abstract getPicture(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;
.end method

.method public abstract putBack(Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V
.end method

.method public abstract retake(Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V
.end method
