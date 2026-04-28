.class public Lorg/jcodec/api/transcode/filters/CropFilter;
.super Ljava/lang/Object;
.source "CropFilter.java"

# interfaces
.implements Lorg/jcodec/api/transcode/Filter;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public filter(Lorg/jcodec/common/model/Picture;Lorg/jcodec/api/transcode/PixelStore;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getInputColor()Lorg/jcodec/common/model/ColorSpace;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getOutputColor()Lorg/jcodec/common/model/ColorSpace;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
