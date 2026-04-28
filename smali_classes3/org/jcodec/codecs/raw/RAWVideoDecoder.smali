.class public Lorg/jcodec/codecs/raw/RAWVideoDecoder;
.super Lorg/jcodec/common/VideoDecoder;
.source "RAWVideoDecoder.java"


# instance fields
.field private height:I

.field private width:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/common/VideoDecoder;-><init>()V

    iput p1, p0, Lorg/jcodec/codecs/raw/RAWVideoDecoder;->width:I

    iput p2, p0, Lorg/jcodec/codecs/raw/RAWVideoDecoder;->height:I

    return-void
.end method


# virtual methods
.method copy(Ljava/nio/ByteBuffer;[BI)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_0

    if-ge v0, p3, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v1, v1, -0x80

    int-to-byte v1, v1

    aput-byte v1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public decodeFrame(Ljava/nio/ByteBuffer;[[B)Lorg/jcodec/common/model/Picture;
    .locals 3

    iget v0, p0, Lorg/jcodec/codecs/raw/RAWVideoDecoder;->width:I

    iget v1, p0, Lorg/jcodec/codecs/raw/RAWVideoDecoder;->height:I

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v0, v1, p2, v2}, Lorg/jcodec/common/model/Picture;->createPicture(II[[BLorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object p2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v0

    iget v1, p0, Lorg/jcodec/codecs/raw/RAWVideoDecoder;->width:I

    iget v2, p0, Lorg/jcodec/codecs/raw/RAWVideoDecoder;->height:I

    mul-int v1, v1, v2

    invoke-virtual {p0, p1, v0, v1}, Lorg/jcodec/codecs/raw/RAWVideoDecoder;->copy(Ljava/nio/ByteBuffer;[BI)V

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v0

    iget v1, p0, Lorg/jcodec/codecs/raw/RAWVideoDecoder;->width:I

    iget v2, p0, Lorg/jcodec/codecs/raw/RAWVideoDecoder;->height:I

    mul-int v1, v1, v2

    div-int/lit8 v1, v1, 0x4

    invoke-virtual {p0, p1, v0, v1}, Lorg/jcodec/codecs/raw/RAWVideoDecoder;->copy(Ljava/nio/ByteBuffer;[BI)V

    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v0

    iget v1, p0, Lorg/jcodec/codecs/raw/RAWVideoDecoder;->width:I

    iget v2, p0, Lorg/jcodec/codecs/raw/RAWVideoDecoder;->height:I

    mul-int v1, v1, v2

    div-int/lit8 v1, v1, 0x4

    invoke-virtual {p0, p1, v0, v1}, Lorg/jcodec/codecs/raw/RAWVideoDecoder;->copy(Ljava/nio/ByteBuffer;[BI)V

    return-object p2
.end method

.method public getCodecMeta(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoCodecMeta;
    .locals 2

    new-instance p1, Lorg/jcodec/common/model/Size;

    iget v0, p0, Lorg/jcodec/codecs/raw/RAWVideoDecoder;->width:I

    iget v1, p0, Lorg/jcodec/codecs/raw/RAWVideoDecoder;->height:I

    invoke-direct {p1, v0, v1}, Lorg/jcodec/common/model/Size;-><init>(II)V

    sget-object v0, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {p1, v0}, Lorg/jcodec/common/VideoCodecMeta;->createSimpleVideoCodecMeta(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/VideoCodecMeta;

    move-result-object p1

    return-object p1
.end method
