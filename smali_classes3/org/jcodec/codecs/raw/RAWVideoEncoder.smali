.class public Lorg/jcodec/codecs/raw/RAWVideoEncoder;
.super Lorg/jcodec/common/VideoEncoder;
.source "RAWVideoEncoder.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/common/VideoEncoder;-><init>()V

    return-void
.end method


# virtual methods
.method public encodeFrame(Lorg/jcodec/common/model/Picture;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoEncoder$EncodedFrame;
    .locals 11

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v0

    iget-boolean v1, v0, Lorg/jcodec/common/model/ColorSpace;->planar:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    :goto_0
    iget v3, v0, Lorg/jcodec/common/model/ColorSpace;->nComp:I

    if-ge v1, v3, :cond_5

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v3

    iget-object v4, v0, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v4, v4, v1

    shr-int/2addr v3, v4

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getStartX()I

    move-result v4

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getStartY()I

    move-result v5

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedWidth()I

    move-result v6

    iget-object v7, v0, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v7, v7, v1

    shr-int/2addr v6, v7

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedHeight()I

    move-result v7

    iget-object v8, v0, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v8, v8, v1

    shr-int/2addr v7, v8

    invoke-virtual {p1, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v8

    mul-int v5, v5, v3

    add-int/2addr v5, v4

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v7, :cond_1

    const/4 v9, 0x0

    :goto_2
    if-ge v9, v6, :cond_0

    add-int v10, v5, v9

    aget-byte v10, v8, v10

    add-int/lit16 v10, v10, 0x80

    int-to-byte v10, v10

    invoke-virtual {p2, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_0
    add-int/2addr v5, v3

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    iget v0, v0, Lorg/jcodec/common/model/ColorSpace;->bitsPerPixel:I

    add-int/lit8 v0, v0, 0x7

    shr-int/lit8 v0, v0, 0x3

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v1

    mul-int v1, v1, v0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getStartX()I

    move-result v3

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getStartY()I

    move-result v4

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedWidth()I

    move-result v5

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedHeight()I

    move-result v6

    invoke-virtual {p1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object p1

    mul-int v4, v4, v1

    mul-int v3, v3, v0

    add-int/2addr v4, v3

    const/4 v3, 0x0

    :goto_3
    if-ge v3, v6, :cond_5

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_4
    if-ge v7, v5, :cond_4

    const/4 v9, 0x0

    :goto_5
    if-ge v9, v0, :cond_3

    add-int v10, v4, v8

    add-int/2addr v10, v9

    aget-byte v10, p1, v10

    add-int/lit16 v10, v10, 0x80

    int-to-byte v10, v10

    invoke-virtual {p2, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    :cond_3
    add-int/lit8 v7, v7, 0x1

    add-int/2addr v8, v0

    goto :goto_4

    :cond_4
    add-int/2addr v4, v1

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_5
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    new-instance p1, Lorg/jcodec/common/VideoEncoder$EncodedFrame;

    const/4 v0, 0x1

    invoke-direct {p1, p2, v0}, Lorg/jcodec/common/VideoEncoder$EncodedFrame;-><init>(Ljava/nio/ByteBuffer;Z)V

    return-object p1
.end method

.method public estimateBufferSize(Lorg/jcodec/common/model/Picture;)I
    .locals 5

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedHeight()I

    move-result v1

    mul-int v0, v0, v1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget v3, p1, Lorg/jcodec/common/model/ColorSpace;->nComp:I

    if-ge v1, v3, :cond_0

    iget-object v3, p1, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v3, v3, v1

    shr-int v3, v0, v3

    iget-object v4, p1, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v4, v4, v1

    shr-int/2addr v3, v4

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v2
.end method

.method public getSupportedColorSpaces()[Lorg/jcodec/common/model/ColorSpace;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
