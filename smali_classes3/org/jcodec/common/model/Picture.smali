.class public Lorg/jcodec/common/model/Picture;
.super Ljava/lang/Object;
.source "Picture.java"


# instance fields
.field private color:Lorg/jcodec/common/model/ColorSpace;

.field private crop:Lorg/jcodec/common/model/Rect;

.field private data:[[B

.field private height:I

.field private lowBits:[[B

.field private lowBitsNum:I

.field private width:I


# direct methods
.method public constructor <init>(II[[B[[BLorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/common/model/Picture;->width:I

    iput p2, p0, Lorg/jcodec/common/model/Picture;->height:I

    iput-object p3, p0, Lorg/jcodec/common/model/Picture;->data:[[B

    iput-object p4, p0, Lorg/jcodec/common/model/Picture;->lowBits:[[B

    iput-object p5, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iput p6, p0, Lorg/jcodec/common/model/Picture;->lowBitsNum:I

    iput-object p7, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    if-eqz p5, :cond_6

    const/4 p3, 0x0

    :goto_0
    iget p4, p5, Lorg/jcodec/common/model/ColorSpace;->nComp:I

    if-ge p3, p4, :cond_6

    iget-object p4, p5, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget p4, p4, p3

    rsub-int/lit8 p4, p4, 0x8

    const/16 p6, 0xff

    shr-int p4, p6, p4

    and-int v0, p1, p4

    const-string v1, " for colorspace: "

    const-string v2, "Component "

    const/4 v3, 0x1

    if-nez v0, :cond_5

    if-eqz p7, :cond_1

    invoke-virtual {p7}, Lorg/jcodec/common/model/Rect;->getWidth()I

    move-result v0

    and-int/2addr p4, v0

    if-nez p4, :cond_0

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, " cropped width should be a multiple of "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p5, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget p3, p4, p3

    shl-int p3, v3, p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_1
    iget-object p4, p5, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget p4, p4, p3

    rsub-int/lit8 p4, p4, 0x8

    shr-int p4, p6, p4

    and-int p6, p2, p4

    if-nez p6, :cond_4

    if-eqz p7, :cond_3

    invoke-virtual {p7}, Lorg/jcodec/common/model/Rect;->getHeight()I

    move-result p6

    and-int/2addr p4, p6

    if-nez p4, :cond_2

    goto :goto_2

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, " cropped height should be a multiple of "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p5, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget p3, p4, p3

    shl-int p3, v3, p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_2
    add-int/lit8 p3, p3, 0x1

    goto/16 :goto_0

    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, " height should be a multiple of "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p5, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget p3, p4, p3

    shl-int p3, v3, p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, " width should be a multiple of "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p5, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget p3, p4, p3

    shl-int p3, v3, p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    return-void
.end method

.method public static copyPicture(Lorg/jcodec/common/model/Picture;)Lorg/jcodec/common/model/Picture;
    .locals 9

    new-instance v8, Lorg/jcodec/common/model/Picture;

    iget v1, p0, Lorg/jcodec/common/model/Picture;->width:I

    iget v2, p0, Lorg/jcodec/common/model/Picture;->height:I

    iget-object v3, p0, Lorg/jcodec/common/model/Picture;->data:[[B

    iget-object v4, p0, Lorg/jcodec/common/model/Picture;->lowBits:[[B

    iget-object v5, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    const/4 v6, 0x0

    iget-object v7, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/common/model/Picture;-><init>(II[[B[[BLorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    return-object v8
.end method

.method public static create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lorg/jcodec/common/model/Picture;->createCropped(IILorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/Rect;)Lorg/jcodec/common/model/Picture;

    move-result-object p0

    return-object p0
.end method

.method public static createCropped(IILorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/Rect;)Lorg/jcodec/common/model/Picture;
    .locals 9

    const/4 v0, 0x4

    new-array v1, v0, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    iget v4, p2, Lorg/jcodec/common/model/ColorSpace;->nComp:I

    if-ge v3, v4, :cond_0

    iget-object v4, p2, Lorg/jcodec/common/model/ColorSpace;->compPlane:[I

    aget v4, v4, v3

    aget v6, v1, v4

    iget-object v7, p2, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v7, v7, v3

    shr-int v7, p0, v7

    iget-object v8, p2, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v8, v8, v3

    shr-int v8, p1, v8

    mul-int v7, v7, v8

    add-int/2addr v6, v7

    aput v6, v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1
    if-ge v3, v0, :cond_2

    aget v6, v1, v3

    if-eqz v6, :cond_1

    const/4 v6, 0x1

    goto :goto_2

    :cond_1
    const/4 v6, 0x0

    :goto_2
    add-int/2addr v4, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    new-array v3, v4, [[B

    const/4 v4, 0x0

    :goto_3
    if-ge v2, v0, :cond_4

    aget v6, v1, v2

    if-eqz v6, :cond_3

    add-int/lit8 v7, v4, 0x1

    new-array v6, v6, [B

    aput-object v6, v3, v4

    move v4, v7

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_4
    new-instance v8, Lorg/jcodec/common/model/Picture;

    const/4 v4, 0x0

    move-object v0, v4

    check-cast v0, [[B

    const/4 v6, 0x0

    move-object v0, v8

    move v1, p0

    move v2, p1

    move-object v5, p2

    move-object v7, p3

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/common/model/Picture;-><init>(II[[B[[BLorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    return-object v8
.end method

.method public static createCroppedHiBD(IIILorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/Rect;)Lorg/jcodec/common/model/Picture;
    .locals 4

    invoke-static {p0, p1, p3, p4}, Lorg/jcodec/common/model/Picture;->createCropped(IILorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/Rect;)Lorg/jcodec/common/model/Picture;

    move-result-object p0

    if-gtz p2, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object p1

    array-length p3, p1

    new-array p4, p3, [[B

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v0, p3, :cond_1

    add-int/lit8 v2, v1, 0x1

    aget-object v3, p1, v0

    array-length v3, v3

    new-array v3, v3, [B

    aput-object v3, p4, v1

    add-int/lit8 v0, v0, 0x1

    move v1, v2

    goto :goto_0

    :cond_1
    invoke-direct {p0, p4}, Lorg/jcodec/common/model/Picture;->setLowBits([[B)V

    invoke-direct {p0, p2}, Lorg/jcodec/common/model/Picture;->setLowBitsNum(I)V

    return-object p0
.end method

.method public static createPicture(II[[BLorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;
    .locals 9

    new-instance v8, Lorg/jcodec/common/model/Picture;

    const/4 v4, 0x0

    move-object v0, v4

    check-cast v0, [[B

    const/4 v6, 0x0

    new-instance v7, Lorg/jcodec/common/model/Rect;

    const/4 v0, 0x0

    invoke-direct {v7, v0, v0, p0, p1}, Lorg/jcodec/common/model/Rect;-><init>(IIII)V

    move-object v0, v8

    move v1, p0

    move v2, p1

    move-object v3, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/common/model/Picture;-><init>(II[[B[[BLorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    return-object v8
.end method

.method public static createPictureHiBD(II[[B[[BLorg/jcodec/common/model/ColorSpace;I)Lorg/jcodec/common/model/Picture;
    .locals 9

    new-instance v8, Lorg/jcodec/common/model/Picture;

    new-instance v7, Lorg/jcodec/common/model/Rect;

    const/4 v0, 0x0

    invoke-direct {v7, v0, v0, p0, p1}, Lorg/jcodec/common/model/Rect;-><init>(IIII)V

    move-object v0, v8

    move v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/common/model/Picture;-><init>(II[[B[[BLorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    return-object v8
.end method

.method private cropSub([BIIIIII[B)V
    .locals 4

    mul-int p3, p3, p6

    add-int/2addr p3, p2

    const/4 p2, 0x0

    const/4 p4, 0x0

    const/4 v0, 0x0

    :goto_0
    if-ge p4, p5, :cond_1

    const/4 v1, 0x0

    :goto_1
    if-ge v1, p7, :cond_0

    add-int v2, v0, v1

    add-int v3, p3, v1

    aget-byte v3, p1, v3

    aput-byte v3, p8, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_0
    add-int/2addr p3, p6

    add-int/2addr v0, p7

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static fromPictureHiBD(Lorg/jcodec/common/model/PictureHiBD;)Lorg/jcodec/common/model/Picture;
    .locals 11

    invoke-virtual {p0}, Lorg/jcodec/common/model/PictureHiBD;->getBitDepth()I

    move-result v0

    add-int/lit8 v0, v0, -0x8

    const/4 v1, 0x1

    shl-int v2, v1, v0

    shr-int/lit8 v1, v2, 0x1

    invoke-virtual {p0}, Lorg/jcodec/common/model/PictureHiBD;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Lorg/jcodec/common/model/PictureHiBD;->getHeight()I

    move-result v3

    invoke-virtual {p0}, Lorg/jcodec/common/model/PictureHiBD;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v4

    invoke-virtual {p0}, Lorg/jcodec/common/model/PictureHiBD;->getCrop()Lorg/jcodec/common/model/Rect;

    move-result-object v5

    invoke-static {v2, v3, v0, v4, v5}, Lorg/jcodec/common/model/Picture;->createCroppedHiBD(IIILorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/Rect;)Lorg/jcodec/common/model/Picture;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/jcodec/common/model/PictureHiBD;->getData()[[I

    move-result-object v5

    array-length v5, v5

    invoke-virtual {v2}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v6

    array-length v6, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/16 v6, 0xff

    if-ge v4, v5, :cond_1

    const/4 v5, 0x0

    :goto_1
    invoke-virtual {p0}, Lorg/jcodec/common/model/PictureHiBD;->getData()[[I

    move-result-object v7

    aget-object v7, v7, v4

    array-length v7, v7

    invoke-virtual {v2}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v8

    aget-object v8, v8, v4

    array-length v8, v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    if-ge v5, v7, :cond_0

    invoke-virtual {p0}, Lorg/jcodec/common/model/PictureHiBD;->getData()[[I

    move-result-object v7

    aget-object v7, v7, v4

    aget v7, v7, v5

    add-int/2addr v7, v1

    shr-int/2addr v7, v0

    invoke-static {v7, v3, v6}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v7

    invoke-virtual {v2}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v8

    aget-object v8, v8, v4

    add-int/lit8 v7, v7, -0x80

    int-to-byte v7, v7

    aput-byte v7, v8, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Lorg/jcodec/common/model/Picture;->getLowBits()[[B

    move-result-object v4

    if-eqz v4, :cond_3

    const/4 v5, 0x0

    :goto_2
    invoke-virtual {p0}, Lorg/jcodec/common/model/PictureHiBD;->getData()[[I

    move-result-object v7

    array-length v7, v7

    invoke-virtual {v2}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v8

    array-length v8, v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    if-ge v5, v7, :cond_3

    const/4 v7, 0x0

    :goto_3
    invoke-virtual {p0}, Lorg/jcodec/common/model/PictureHiBD;->getData()[[I

    move-result-object v8

    aget-object v8, v8, v5

    array-length v8, v8

    invoke-virtual {v2}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v9

    aget-object v9, v9, v5

    array-length v9, v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    if-ge v7, v8, :cond_2

    invoke-virtual {p0}, Lorg/jcodec/common/model/PictureHiBD;->getData()[[I

    move-result-object v8

    aget-object v8, v8, v5

    aget v8, v8, v7

    add-int v9, v8, v1

    shr-int/2addr v9, v0

    invoke-static {v9, v3, v6}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v9

    aget-object v10, v4, v5

    shl-int/lit8 v9, v9, 0x2

    sub-int/2addr v8, v9

    int-to-byte v8, v8

    aput-byte v8, v10, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_3
    return-object v2
.end method

.method private planeEquals(Lorg/jcodec/common/model/Picture;I)Z
    .locals 11

    iget-object v0, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v0, v0, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v0, v0, p2

    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v1, v1, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v1, v1, p2

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCrop()Lorg/jcodec/common/model/Rect;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCrop()Lorg/jcodec/common/model/Rect;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/common/model/Rect;->getX()I

    move-result v2

    shr-int/2addr v2, v0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCrop()Lorg/jcodec/common/model/Rect;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jcodec/common/model/Rect;->getY()I

    move-result v4

    shr-int/2addr v4, v1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v5

    shr-int/2addr v5, v0

    mul-int v4, v4, v5

    add-int/2addr v2, v4

    :goto_0
    iget-object v4, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    if-nez v4, :cond_1

    const/4 v4, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Lorg/jcodec/common/model/Rect;->getX()I

    move-result v4

    shr-int/2addr v4, v0

    iget-object v5, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v5}, Lorg/jcodec/common/model/Rect;->getY()I

    move-result v5

    shr-int/2addr v5, v1

    iget v6, p0, Lorg/jcodec/common/model/Picture;->width:I

    shr-int/2addr v6, v0

    mul-int v5, v5, v6

    add-int/2addr v4, v5

    :goto_1
    invoke-virtual {p1, p2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v5

    const/4 v6, 0x0

    :goto_2
    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->getCroppedHeight()I

    move-result v7

    shr-int/2addr v7, v1

    if-ge v6, v7, :cond_4

    const/4 v7, 0x0

    :goto_3
    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->getCroppedWidth()I

    move-result v8

    shr-int/2addr v8, v0

    if-ge v7, v8, :cond_3

    add-int v8, v2, v7

    aget-byte v8, v5, v8

    iget-object v9, p0, Lorg/jcodec/common/model/Picture;->data:[[B

    aget-object v9, v9, p2

    add-int v10, v4, v7

    aget-byte v9, v9, v10

    if-eq v8, v9, :cond_2

    return v3

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_3
    add-int/lit8 v6, v6, 0x1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v7

    shr-int/2addr v7, v0

    add-int/2addr v2, v7

    iget v7, p0, Lorg/jcodec/common/model/Picture;->width:I

    shr-int/2addr v7, v0

    add-int/2addr v4, v7

    goto :goto_2

    :cond_4
    const/4 p1, 0x1

    return p1
.end method

.method private setLowBits([[B)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/common/model/Picture;->lowBits:[[B

    return-void
.end method

.method private setLowBitsNum(I)V
    .locals 0

    iput p1, p0, Lorg/jcodec/common/model/Picture;->lowBitsNum:I

    return-void
.end method

.method private toPictureHiBDInternal(Lorg/jcodec/common/model/PictureHiBD;)Lorg/jcodec/common/model/PictureHiBD;
    .locals 8

    invoke-virtual {p1}, Lorg/jcodec/common/model/PictureHiBD;->getData()[[I

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lorg/jcodec/common/model/Picture;->data:[[B

    array-length v3, v3

    if-ge v2, v3, :cond_1

    invoke-virtual {p0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v3

    invoke-virtual {p0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v4

    mul-int v3, v3, v4

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_0

    aget-object v5, v0, v2

    iget-object v6, p0, Lorg/jcodec/common/model/Picture;->data:[[B

    aget-object v6, v6, v2

    aget-byte v6, v6, v4

    add-int/lit16 v6, v6, 0x80

    iget v7, p0, Lorg/jcodec/common/model/Picture;->lowBitsNum:I

    shl-int/2addr v6, v7

    aput v6, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lorg/jcodec/common/model/Picture;->lowBits:[[B

    if-eqz v2, :cond_3

    const/4 v2, 0x0

    :goto_2
    iget-object v3, p0, Lorg/jcodec/common/model/Picture;->lowBits:[[B

    array-length v3, v3

    if-ge v2, v3, :cond_3

    invoke-virtual {p0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v3

    invoke-virtual {p0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v4

    mul-int v3, v3, v4

    const/4 v4, 0x0

    :goto_3
    if-ge v4, v3, :cond_2

    aget-object v5, v0, v2

    aget v6, v5, v4

    iget-object v7, p0, Lorg/jcodec/common/model/Picture;->lowBits:[[B

    aget-object v7, v7, v2

    aget-byte v7, v7, v4

    add-int/2addr v6, v7

    aput v6, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    return-object p1
.end method


# virtual methods
.method public cloneCropped()Lorg/jcodec/common/model/Picture;
    .locals 1

    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->cropNeeded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->cropped()Lorg/jcodec/common/model/Picture;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->createCompatible()Lorg/jcodec/common/model/Picture;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/jcodec/common/model/Picture;->copyFrom(Lorg/jcodec/common/model/Picture;)V

    return-object v0
.end method

.method public compatible(Lorg/jcodec/common/model/Picture;)Z
    .locals 2

    iget-object v0, p1, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    if-ne v0, v1, :cond_0

    iget v0, p1, Lorg/jcodec/common/model/Picture;->width:I

    iget v1, p0, Lorg/jcodec/common/model/Picture;->width:I

    if-ne v0, v1, :cond_0

    iget p1, p1, Lorg/jcodec/common/model/Picture;->height:I

    iget v0, p0, Lorg/jcodec/common/model/Picture;->height:I

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public copyFrom(Lorg/jcodec/common/model/Picture;)V
    .locals 7

    invoke-virtual {p0, p1}, Lorg/jcodec/common/model/Picture;->compatible(Lorg/jcodec/common/model/Picture;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget v2, v2, Lorg/jcodec/common/model/ColorSpace;->nComp:I

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lorg/jcodec/common/model/Picture;->data:[[B

    aget-object v2, v2, v1

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    iget-object v3, p1, Lorg/jcodec/common/model/Picture;->data:[[B

    aget-object v3, v3, v1

    iget v4, p0, Lorg/jcodec/common/model/Picture;->width:I

    iget-object v5, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v5, v5, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v5, v5, v1

    shr-int/2addr v4, v5

    iget v5, p0, Lorg/jcodec/common/model/Picture;->height:I

    iget-object v6, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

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

.method public createCompatible()Lorg/jcodec/common/model/Picture;
    .locals 3

    iget v0, p0, Lorg/jcodec/common/model/Picture;->width:I

    iget v1, p0, Lorg/jcodec/common/model/Picture;->height:I

    iget-object v2, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v0, v1, v2}, Lorg/jcodec/common/model/Picture;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v0

    return-object v0
.end method

.method protected cropNeeded()Z
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/jcodec/common/model/Rect;->getX()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Rect;->getY()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Rect;->getWidth()I

    move-result v0

    iget v1, p0, Lorg/jcodec/common/model/Picture;->width:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Rect;->getHeight()I

    move-result v0

    iget v1, p0, Lorg/jcodec/common/model/Picture;->height:I

    if-eq v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public cropped()Lorg/jcodec/common/model/Picture;
    .locals 13

    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->cropNeeded()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Rect;->getWidth()I

    move-result v0

    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rect;->getHeight()I

    move-result v1

    iget-object v2, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v0, v1, v2}, Lorg/jcodec/common/model/Picture;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-boolean v1, v1, Lorg/jcodec/common/model/ColorSpace;->planar:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    :goto_0
    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->data:[[B

    array-length v3, v1

    if-ge v2, v3, :cond_3

    aget-object v5, v1, v2

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rect;->getX()I

    move-result v1

    iget-object v3, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v3, v3, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v3, v3, v2

    shr-int v6, v1, v3

    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rect;->getY()I

    move-result v1

    iget-object v3, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v3, v3, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v3, v3, v2

    shr-int v7, v1, v3

    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rect;->getWidth()I

    move-result v1

    iget-object v3, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v3, v3, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v3, v3, v2

    shr-int v8, v1, v3

    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rect;->getHeight()I

    move-result v1

    iget-object v3, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v3, v3, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v3, v3, v2

    shr-int v9, v1, v3

    iget v1, p0, Lorg/jcodec/common/model/Picture;->width:I

    iget-object v3, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v3, v3, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v3, v3, v2

    shr-int v10, v1, v3

    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rect;->getWidth()I

    move-result v1

    iget-object v3, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v3, v3, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v3, v3, v2

    shr-int v11, v1, v3

    iget-object v1, v0, Lorg/jcodec/common/model/Picture;->data:[[B

    aget-object v12, v1, v2

    move-object v4, p0

    invoke-direct/range {v4 .. v12}, Lorg/jcodec/common/model/Picture;->cropSub([BIIIIII[B)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->data:[[B

    aget-object v4, v1, v2

    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rect;->getX()I

    move-result v5

    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rect;->getY()I

    move-result v6

    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rect;->getWidth()I

    move-result v7

    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rect;->getHeight()I

    move-result v8

    iget v1, p0, Lorg/jcodec/common/model/Picture;->width:I

    iget-object v3, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget v3, v3, Lorg/jcodec/common/model/ColorSpace;->nComp:I

    mul-int v9, v1, v3

    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Rect;->getWidth()I

    move-result v1

    iget-object v3, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget v3, v3, Lorg/jcodec/common/model/ColorSpace;->nComp:I

    mul-int v10, v1, v3

    iget-object v1, v0, Lorg/jcodec/common/model/Picture;->data:[[B

    aget-object v11, v1, v2

    move-object v3, p0

    invoke-direct/range {v3 .. v11}, Lorg/jcodec/common/model/Picture;->cropSub([BIIIIII[B)V

    :cond_3
    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    instance-of v1, p1, Lorg/jcodec/common/model/Picture;

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    check-cast p1, Lorg/jcodec/common/model/Picture;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedWidth()I

    move-result v1

    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->getCroppedWidth()I

    move-result v2

    if-ne v1, v2, :cond_4

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedHeight()I

    move-result v1

    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->getCroppedHeight()I

    move-result v2

    if-ne v1, v2, :cond_4

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v1

    iget-object v2, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    if-eq v1, v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_3

    invoke-direct {p0, p1, v1}, Lorg/jcodec/common/model/Picture;->planeEquals(Lorg/jcodec/common/model/Picture;I)Z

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

.method public fill(I)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->data:[[B

    array-length v2, v1

    if-ge v0, v2, :cond_0

    aget-object v1, v1, v0

    int-to-byte v2, p1

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([BB)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getColor()Lorg/jcodec/common/model/ColorSpace;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    return-object v0
.end method

.method public getCrop()Lorg/jcodec/common/model/Rect;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    return-object v0
.end method

.method public getCroppedHeight()I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    if-nez v0, :cond_0

    iget v0, p0, Lorg/jcodec/common/model/Picture;->height:I

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lorg/jcodec/common/model/Rect;->getHeight()I

    move-result v0

    :goto_0
    return v0
.end method

.method public getCroppedWidth()I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    if-nez v0, :cond_0

    iget v0, p0, Lorg/jcodec/common/model/Picture;->width:I

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lorg/jcodec/common/model/Rect;->getWidth()I

    move-result v0

    :goto_0
    return v0
.end method

.method public getData()[[B
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Picture;->data:[[B

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/model/Picture;->height:I

    return v0
.end method

.method public getLowBits()[[B
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Picture;->lowBits:[[B

    return-object v0
.end method

.method public getLowBitsNum()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/model/Picture;->lowBitsNum:I

    return v0
.end method

.method public getPlaneData(I)[B
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Picture;->data:[[B

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getPlaneHeight(I)I
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/Picture;->height:I

    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v1, v1, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget p1, v1, p1

    shr-int p1, v0, p1

    return p1
.end method

.method public getPlaneWidth(I)I
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/Picture;->width:I

    iget-object v1, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget-object v1, v1, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget p1, v1, p1

    shr-int p1, v0, p1

    return p1
.end method

.method public getSize()Lorg/jcodec/common/model/Size;
    .locals 3

    new-instance v0, Lorg/jcodec/common/model/Size;

    iget v1, p0, Lorg/jcodec/common/model/Picture;->width:I

    iget v2, p0, Lorg/jcodec/common/model/Picture;->height:I

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/model/Size;-><init>(II)V

    return-object v0
.end method

.method public getStartX()I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lorg/jcodec/common/model/Rect;->getX()I

    move-result v0

    :goto_0
    return v0
.end method

.method public getStartY()I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lorg/jcodec/common/model/Rect;->getY()I

    move-result v0

    :goto_0
    return v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/model/Picture;->width:I

    return v0
.end method

.method public isHiBD()Z
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/Picture;->lowBits:[[B

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setCrop(Lorg/jcodec/common/model/Rect;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    return-void
.end method

.method public toPictureHiBD()Lorg/jcodec/common/model/PictureHiBD;
    .locals 5

    iget v0, p0, Lorg/jcodec/common/model/Picture;->width:I

    iget v1, p0, Lorg/jcodec/common/model/Picture;->height:I

    iget-object v2, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget v3, p0, Lorg/jcodec/common/model/Picture;->lowBitsNum:I

    add-int/lit8 v3, v3, 0x8

    iget-object v4, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    invoke-static {v0, v1, v2, v3, v4}, Lorg/jcodec/common/model/PictureHiBD;->doCreate(IILorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)Lorg/jcodec/common/model/PictureHiBD;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/jcodec/common/model/Picture;->toPictureHiBDInternal(Lorg/jcodec/common/model/PictureHiBD;)Lorg/jcodec/common/model/PictureHiBD;

    move-result-object v0

    return-object v0
.end method

.method public toPictureHiBDWithBuffer([[I)Lorg/jcodec/common/model/PictureHiBD;
    .locals 8

    new-instance v7, Lorg/jcodec/common/model/PictureHiBD;

    iget v1, p0, Lorg/jcodec/common/model/Picture;->width:I

    iget v2, p0, Lorg/jcodec/common/model/Picture;->height:I

    iget-object v4, p0, Lorg/jcodec/common/model/Picture;->color:Lorg/jcodec/common/model/ColorSpace;

    iget v0, p0, Lorg/jcodec/common/model/Picture;->lowBitsNum:I

    add-int/lit8 v5, v0, 0x8

    iget-object v6, p0, Lorg/jcodec/common/model/Picture;->crop:Lorg/jcodec/common/model/Rect;

    move-object v0, v7

    move-object v3, p1

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/common/model/PictureHiBD;-><init>(II[[ILorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    invoke-direct {p0, v7}, Lorg/jcodec/common/model/Picture;->toPictureHiBDInternal(Lorg/jcodec/common/model/PictureHiBD;)Lorg/jcodec/common/model/PictureHiBD;

    move-result-object p1

    return-object p1
.end method
