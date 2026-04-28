.class public Lorg/jcodec/api/transcode/PixelStoreImpl;
.super Ljava/lang/Object;
.source "PixelStoreImpl.java"

# interfaces
.implements Lorg/jcodec/api/transcode/PixelStore;


# instance fields
.field private buffers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/common/model/Picture;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/api/transcode/PixelStoreImpl;->buffers:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getPicture(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;
    .locals 4

    iget-object v0, p0, Lorg/jcodec/api/transcode/PixelStoreImpl;->buffers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/common/model/Picture;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v3

    if-ne v3, p1, :cond_0

    invoke-virtual {v1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v3

    if-ne v3, p2, :cond_0

    invoke-virtual {v1}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v3

    if-ne v3, p3, :cond_0

    iget-object p1, p0, Lorg/jcodec/api/transcode/PixelStoreImpl;->buffers:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    new-instance p1, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    invoke-direct {p1, v1, v2}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;-><init>(Lorg/jcodec/common/model/Picture;I)V

    return-object p1

    :cond_1
    new-instance v0, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    invoke-static {p1, p2, p3}, Lorg/jcodec/common/model/Picture;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object p1

    invoke-direct {v0, p1, v2}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;-><init>(Lorg/jcodec/common/model/Picture;I)V

    return-object v0
.end method

.method public putBack(Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V
    .locals 1

    invoke-virtual {p1}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->decRefCnt()V

    invoke-virtual {p1}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->unused()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->getPicture()Lorg/jcodec/common/model/Picture;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/Picture;->setCrop(Lorg/jcodec/common/model/Rect;)V

    iget-object v0, p0, Lorg/jcodec/api/transcode/PixelStoreImpl;->buffers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public retake(Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V
    .locals 0

    invoke-virtual {p1}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->incRefCnt()V

    return-void
.end method
