.class public Lorg/jcodec/common/model/PictureHiBD;
.super Ljava/lang/Object;
.source "PictureHiBD.java"


# instance fields
.field private bitDepth:I

.field private color:Lorg/jcodec/common/model/ColorSpace;

.field private crop:Lorg/jcodec/common/model/Rect;

.field private data:[[I

.field private height:I

.field private width:I


# direct methods
.method public constructor <init>(II[[ILorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/common/model/PictureHiBD;->width:I

    iput p2, p0, Lorg/jcodec/common/model/PictureHiBD;->height:I

    iput-object p3, p0, Lorg/jcodec/common/model/PictureHiBD;->data:[[I

    iput-object p4, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    iput-object p6, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    iput p5, p0, Lorg/jcodec/common/model/PictureHiBD;->bitDepth:I

    return-void
.end method

.method public static clonePicture(Lorg/jcodec/common/model/PictureHiBD;)Lorg/jcodec/common/model/PictureHiBD;
    .locals 8

    new-instance v7, Lorg/jcodec/common/model/PictureHiBD;

    iget v1, p0, Lorg/jcodec/common/model/PictureHiBD;->width:I

    iget v2, p0, Lorg/jcodec/common/model/PictureHiBD;->height:I

    iget-object v3, p0, Lorg/jcodec/common/model/PictureHiBD;->data:[[I

    iget-object v4, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    iget v5, p0, Lorg/jcodec/common/model/PictureHiBD;->bitDepth:I

    iget-object v6, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/common/model/PictureHiBD;-><init>(II[[ILorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    return-object v7
.end method

.method public static create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/PictureHiBD;
    .locals 2

    const/16 v0, 0x8

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lorg/jcodec/common/model/PictureHiBD;->doCreate(IILorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)Lorg/jcodec/common/model/PictureHiBD;

    move-result-object p0

    return-object p0
.end method

.method public static createCropped(IILorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/Rect;)Lorg/jcodec/common/model/PictureHiBD;
    .locals 1

    const/16 v0, 0x8

    invoke-static {p0, p1, p2, v0, p3}, Lorg/jcodec/common/model/PictureHiBD;->doCreate(IILorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)Lorg/jcodec/common/model/PictureHiBD;

    move-result-object p0

    return-object p0
.end method

.method public static createPicture(II[[ILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/PictureHiBD;
    .locals 8

    new-instance v7, Lorg/jcodec/common/model/PictureHiBD;

    const/16 v5, 0x8

    new-instance v6, Lorg/jcodec/common/model/Rect;

    const/4 v0, 0x0

    invoke-direct {v6, v0, v0, p0, p1}, Lorg/jcodec/common/model/Rect;-><init>(IIII)V

    move-object v0, v7

    move v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/common/model/PictureHiBD;-><init>(II[[ILorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    return-object v7
.end method

.method public static createPictureCropped(II[[ILorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/Rect;)Lorg/jcodec/common/model/PictureHiBD;
    .locals 8

    new-instance v7, Lorg/jcodec/common/model/PictureHiBD;

    const/16 v5, 0x8

    move-object v0, v7

    move v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/common/model/PictureHiBD;-><init>(II[[ILorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    return-object v7
.end method

.method public static createPictureWithDepth(II[[ILorg/jcodec/common/model/ColorSpace;I)Lorg/jcodec/common/model/PictureHiBD;
    .locals 8

    new-instance v7, Lorg/jcodec/common/model/PictureHiBD;

    new-instance v6, Lorg/jcodec/common/model/Rect;

    const/4 v0, 0x0

    invoke-direct {v6, v0, v0, p0, p1}, Lorg/jcodec/common/model/Rect;-><init>(IIII)V

    move-object v0, v7

    move v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/common/model/PictureHiBD;-><init>(II[[ILorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    return-object v7
.end method

.method public static createWithDepth(IILorg/jcodec/common/model/ColorSpace;I)Lorg/jcodec/common/model/PictureHiBD;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lorg/jcodec/common/model/PictureHiBD;->doCreate(IILorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)Lorg/jcodec/common/model/PictureHiBD;

    move-result-object p0

    return-object p0
.end method

.method private cropSub([IIIIII[I)V
    .locals 5

    mul-int p3, p3, p6

    add-int/2addr p3, p2

    const/4 p2, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v0, p5, :cond_1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, p4, :cond_0

    add-int v3, v1, v2

    add-int v4, p3, v2

    aget v4, p1, v4

    aput v4, p7, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/2addr p3, p6

    add-int/2addr v1, p4

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static doCreate(IILorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)Lorg/jcodec/common/model/PictureHiBD;
    .locals 11

    const/4 p3, 0x4

    new-array v0, p3, [I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget v3, p2, Lorg/jcodec/common/model/ColorSpace;->nComp:I

    if-ge v2, v3, :cond_0

    iget-object v3, p2, Lorg/jcodec/common/model/ColorSpace;->compPlane:[I

    aget v3, v3, v2

    aget v4, v0, v3

    iget-object v5, p2, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v5, v5, v2

    shr-int v5, p0, v5

    iget-object v6, p2, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v6, v6, v2

    shr-int v6, p1, v6

    mul-int v5, v5, v6

    add-int/2addr v4, v5

    aput v4, v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1
    if-ge v2, p3, :cond_2

    aget v4, v0, v2

    if-eqz v4, :cond_1

    const/4 v4, 0x1

    goto :goto_2

    :cond_1
    const/4 v4, 0x0

    :goto_2
    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    new-array v7, v3, [[I

    const/4 v2, 0x0

    :goto_3
    if-ge v1, p3, :cond_4

    aget v3, v0, v1

    if-eqz v3, :cond_3

    add-int/lit8 v4, v2, 0x1

    new-array v3, v3, [I

    aput-object v3, v7, v2

    move v2, v4

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_4
    new-instance p3, Lorg/jcodec/common/model/PictureHiBD;

    const/16 v9, 0x8

    move-object v4, p3

    move v5, p0

    move v6, p1

    move-object v8, p2

    move-object v10, p4

    invoke-direct/range {v4 .. v10}, Lorg/jcodec/common/model/PictureHiBD;-><init>(II[[ILorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    return-object p3
.end method

.method private planeEquals(Lorg/jcodec/common/model/PictureHiBD;I)Z
    .locals 11

    iget-object v0, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v0, v0, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v0, v0, p2

    iget-object v1, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v1, v1, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v1, v1, p2

    invoke-virtual {p1}, Lorg/jcodec/common/model/PictureHiBD;->getCrop()Lorg/jcodec/common/model/Rect;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/PictureHiBD;->getCrop()Lorg/jcodec/common/model/Rect;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/common/model/Rect;->getX()I

    move-result v2

    shr-int/2addr v2, v0

    invoke-virtual {p1}, Lorg/jcodec/common/model/PictureHiBD;->getCrop()Lorg/jcodec/common/model/Rect;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jcodec/common/model/Rect;->getY()I

    move-result v4

    shr-int/2addr v4, v1

    invoke-virtual {p1}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v5

    shr-int/2addr v5, v0

    mul-int v4, v4, v5

    add-int/2addr v2, v4

    :goto_0
    iget-object v4, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    if-nez v4, :cond_1

    const/4 v4, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Lorg/jcodec/common/model/Rect;->getX()I

    move-result v4

    shr-int/2addr v4, v0

    iget-object v5, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v5}, Lorg/jcodec/common/model/Rect;->getY()I

    move-result v5

    shr-int/2addr v5, v1

    iget v6, p0, Lorg/jcodec/common/model/PictureHiBD;->width:I

    shr-int/2addr v6, v0

    mul-int v5, v5, v6

    add-int/2addr v4, v5

    :goto_1
    invoke-virtual {p1, p2}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v5

    const/4 v6, 0x0

    :goto_2
    invoke-virtual {p0}, Lorg/jcodec/common/model/PictureHiBD;->getCroppedHeight()I

    move-result v7

    shr-int/2addr v7, v1

    if-ge v6, v7, :cond_4

    const/4 v7, 0x0

    :goto_3
    invoke-virtual {p0}, Lorg/jcodec/common/model/PictureHiBD;->getCroppedWidth()I

    move-result v8

    shr-int/2addr v8, v0

    if-ge v7, v8, :cond_3

    add-int v8, v2, v7

    aget v8, v5, v8

    iget-object v9, p0, Lorg/jcodec/common/model/PictureHiBD;->data:[[I

    aget-object v9, v9, p2

    add-int v10, v4, v7

    aget v9, v9, v10

    if-eq v8, v9, :cond_2

    return v3

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_3
    add-int/lit8 v6, v6, 0x1

    invoke-virtual {p1}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v7

    shr-int/2addr v7, v0

    add-int/2addr v2, v7

    iget v7, p0, Lorg/jcodec/common/model/PictureHiBD;->width:I

    shr-int/2addr v7, v0

    add-int/2addr v4, v7

    goto :goto_2

    :cond_4
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public compatible(Lorg/jcodec/common/model/PictureHiBD;)Z
    .locals 2

    iget-object v0, p1, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v1, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    if-ne v0, v1, :cond_0

    iget v0, p1, Lorg/jcodec/common/model/PictureHiBD;->width:I

    iget v1, p0, Lorg/jcodec/common/model/PictureHiBD;->width:I

    if-ne v0, v1, :cond_0

    iget p1, p1, Lorg/jcodec/common/model/PictureHiBD;->height:I

    iget v0, p0, Lorg/jcodec/common/model/PictureHiBD;->height:I

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public copyFrom(Lorg/jcodec/common/model/PictureHiBD;)V
    .locals 7

    invoke-virtual {p0, p1}, Lorg/jcodec/common/model/PictureHiBD;->compatible(Lorg/jcodec/common/model/PictureHiBD;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    iget v2, v2, Lorg/jcodec/common/model/ColorSpace;->nComp:I

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lorg/jcodec/common/model/PictureHiBD;->data:[[I

    aget-object v2, v2, v1

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    iget-object v3, p1, Lorg/jcodec/common/model/PictureHiBD;->data:[[I

    aget-object v3, v3, v1

    iget v4, p0, Lorg/jcodec/common/model/PictureHiBD;->width:I

    iget-object v5, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v5, v5, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v5, v5, v1

    shr-int/2addr v4, v5

    iget v5, p0, Lorg/jcodec/common/model/PictureHiBD;->height:I

    iget-object v6, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v6, v6, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v6, v6, v1

    shr-int/2addr v5, v6

    mul-int v4, v4, v5

    invoke-static {v3, v0, v2, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Can not copy to incompatible picture"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public createCompatible()Lorg/jcodec/common/model/PictureHiBD;
    .locals 3

    iget v0, p0, Lorg/jcodec/common/model/PictureHiBD;->width:I

    iget v1, p0, Lorg/jcodec/common/model/PictureHiBD;->height:I

    iget-object v2, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v0, v1, v2}, Lorg/jcodec/common/model/PictureHiBD;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/PictureHiBD;

    move-result-object v0

    return-object v0
.end method

.method public cropped()Lorg/jcodec/common/model/PictureHiBD;
    .locals 11

    iget-object v0, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lorg/jcodec/common/model/Rect;->getX()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Rect;->getY()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Rect;->getWidth()I

    move-result v0

    iget v1, p0, Lorg/jcodec/common/model/PictureHiBD;->width:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Rect;->getHeight()I

    move-result v0

    iget v1, p0, Lorg/jcodec/common/model/PictureHiBD;->height:I

    if-ne v0, v1, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Rect;->getWidth()I

    move-result v0

    iget-object v1, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rect;->getHeight()I

    move-result v1

    iget-object v2, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v0, v1, v2}, Lorg/jcodec/common/model/PictureHiBD;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/PictureHiBD;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    iget v2, v2, Lorg/jcodec/common/model/ColorSpace;->nComp:I

    if-ge v1, v2, :cond_2

    iget-object v2, p0, Lorg/jcodec/common/model/PictureHiBD;->data:[[I

    aget-object v4, v2, v1

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v2}, Lorg/jcodec/common/model/Rect;->getX()I

    move-result v2

    iget-object v3, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v3, v3, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v3, v3, v1

    shr-int v5, v2, v3

    iget-object v2, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v2}, Lorg/jcodec/common/model/Rect;->getY()I

    move-result v2

    iget-object v3, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v3, v3, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v3, v3, v1

    shr-int v6, v2, v3

    iget-object v2, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v2}, Lorg/jcodec/common/model/Rect;->getWidth()I

    move-result v2

    iget-object v3, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v3, v3, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v3, v3, v1

    shr-int v7, v2, v3

    iget-object v2, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v2}, Lorg/jcodec/common/model/Rect;->getHeight()I

    move-result v2

    iget-object v3, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v3, v3, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v3, v3, v1

    shr-int v8, v2, v3

    iget v2, p0, Lorg/jcodec/common/model/PictureHiBD;->width:I

    iget-object v3, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v3, v3, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v3, v3, v1

    shr-int v9, v2, v3

    iget-object v2, v0, Lorg/jcodec/common/model/PictureHiBD;->data:[[I

    aget-object v10, v2, v1

    move-object v3, p0

    invoke-direct/range {v3 .. v10}, Lorg/jcodec/common/model/PictureHiBD;->cropSub([IIIIII[I)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0

    :cond_3
    :goto_2
    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    instance-of v1, p1, Lorg/jcodec/common/model/PictureHiBD;

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    check-cast p1, Lorg/jcodec/common/model/PictureHiBD;

    invoke-virtual {p1}, Lorg/jcodec/common/model/PictureHiBD;->getCroppedWidth()I

    move-result v1

    invoke-virtual {p0}, Lorg/jcodec/common/model/PictureHiBD;->getCroppedWidth()I

    move-result v2

    if-ne v1, v2, :cond_4

    invoke-virtual {p1}, Lorg/jcodec/common/model/PictureHiBD;->getCroppedHeight()I

    move-result v1

    invoke-virtual {p0}, Lorg/jcodec/common/model/PictureHiBD;->getCroppedHeight()I

    move-result v2

    if-ne v1, v2, :cond_4

    invoke-virtual {p1}, Lorg/jcodec/common/model/PictureHiBD;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v1

    iget-object v2, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    if-eq v1, v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/jcodec/common/model/PictureHiBD;->getData()[[I

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_3

    invoke-direct {p0, p1, v1}, Lorg/jcodec/common/model/PictureHiBD;->planeEquals(Lorg/jcodec/common/model/PictureHiBD;I)Z

    move-result v2

    if-nez v2, :cond_2

    return v0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x1

    return p1

    :cond_4
    :goto_1
    return v0
.end method

.method public getBitDepth()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/model/PictureHiBD;->bitDepth:I

    return v0
.end method

.method public getColor()Lorg/jcodec/common/model/ColorSpace;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    return-object v0
.end method

.method public getCrop()Lorg/jcodec/common/model/Rect;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    return-object v0
.end method

.method public getCroppedHeight()I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    if-nez v0, :cond_0

    iget v0, p0, Lorg/jcodec/common/model/PictureHiBD;->height:I

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lorg/jcodec/common/model/Rect;->getHeight()I

    move-result v0

    :goto_0
    return v0
.end method

.method public getCroppedWidth()I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    if-nez v0, :cond_0

    iget v0, p0, Lorg/jcodec/common/model/PictureHiBD;->width:I

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lorg/jcodec/common/model/Rect;->getWidth()I

    move-result v0

    :goto_0
    return v0
.end method

.method public getData()[[I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/PictureHiBD;->data:[[I

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/model/PictureHiBD;->height:I

    return v0
.end method

.method public getPlaneData(I)[I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/PictureHiBD;->data:[[I

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getPlaneHeight(I)I
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/PictureHiBD;->height:I

    iget-object v1, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v1, v1, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget p1, v1, p1

    shr-int p1, v0, p1

    return p1
.end method

.method public getPlaneWidth(I)I
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/PictureHiBD;->width:I

    iget-object v1, p0, Lorg/jcodec/common/model/PictureHiBD;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v1, v1, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget p1, v1, p1

    shr-int p1, v0, p1

    return p1
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/model/PictureHiBD;->width:I

    return v0
.end method

.method public setBitDepth(I)V
    .locals 0

    iput p1, p0, Lorg/jcodec/common/model/PictureHiBD;->bitDepth:I

    return-void
.end method

.method public setCrop(Lorg/jcodec/common/model/Rect;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/common/model/PictureHiBD;->crop:Lorg/jcodec/common/model/Rect;

    return-void
.end method
