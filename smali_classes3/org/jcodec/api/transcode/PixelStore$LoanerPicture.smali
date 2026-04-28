.class public Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;
.super Ljava/lang/Object;
.source "PixelStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/api/transcode/PixelStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LoanerPicture"
.end annotation


# instance fields
.field private picture:Lorg/jcodec/common/model/Picture;

.field private refCnt:I


# direct methods
.method public constructor <init>(Lorg/jcodec/common/model/Picture;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->picture:Lorg/jcodec/common/model/Picture;

    iput p2, p0, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->refCnt:I

    return-void
.end method


# virtual methods
.method public decRefCnt()V
    .locals 1

    iget v0, p0, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->refCnt:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->refCnt:I

    return-void
.end method

.method public getPicture()Lorg/jcodec/common/model/Picture;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->picture:Lorg/jcodec/common/model/Picture;

    return-object v0
.end method

.method public getRefCnt()I
    .locals 1

    iget v0, p0, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->refCnt:I

    return v0
.end method

.method public incRefCnt()V
    .locals 1

    iget v0, p0, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->refCnt:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->refCnt:I

    return-void
.end method

.method public unused()Z
    .locals 1

    iget v0, p0, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->refCnt:I

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
