.class public Lorg/jcodec/common/VideoCodecMeta;
.super Lorg/jcodec/common/CodecMeta;
.source "VideoCodecMeta.java"


# instance fields
.field private color:Lorg/jcodec/common/model/ColorSpace;

.field private interlaced:Z

.field private pasp:Lorg/jcodec/common/model/Rational;

.field private size:Lorg/jcodec/common/model/Size;

.field private topFieldFirst:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/jcodec/common/CodecMeta;-><init>(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method public static createSimpleVideoCodecMeta(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/VideoCodecMeta;
    .locals 2

    new-instance v0, Lorg/jcodec/common/VideoCodecMeta;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lorg/jcodec/common/VideoCodecMeta;-><init>(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    iput-object p0, v0, Lorg/jcodec/common/VideoCodecMeta;->size:Lorg/jcodec/common/model/Size;

    iput-object p1, v0, Lorg/jcodec/common/VideoCodecMeta;->color:Lorg/jcodec/common/model/ColorSpace;

    return-object v0
.end method

.method public static createVideoCodecMeta(Ljava/lang/String;Ljava/nio/ByteBuffer;Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/Rational;)Lorg/jcodec/common/VideoCodecMeta;
    .locals 1

    new-instance v0, Lorg/jcodec/common/VideoCodecMeta;

    invoke-direct {v0, p0, p1}, Lorg/jcodec/common/VideoCodecMeta;-><init>(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    iput-object p2, v0, Lorg/jcodec/common/VideoCodecMeta;->size:Lorg/jcodec/common/model/Size;

    iput-object p3, v0, Lorg/jcodec/common/VideoCodecMeta;->pasp:Lorg/jcodec/common/model/Rational;

    return-object v0
.end method

.method public static createVideoCodecMeta2(Ljava/lang/String;Ljava/nio/ByteBuffer;Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/Rational;ZZ)Lorg/jcodec/common/VideoCodecMeta;
    .locals 1

    new-instance v0, Lorg/jcodec/common/VideoCodecMeta;

    invoke-direct {v0, p0, p1}, Lorg/jcodec/common/VideoCodecMeta;-><init>(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    iput-object p2, v0, Lorg/jcodec/common/VideoCodecMeta;->size:Lorg/jcodec/common/model/Size;

    iput-object p3, v0, Lorg/jcodec/common/VideoCodecMeta;->pasp:Lorg/jcodec/common/model/Rational;

    iput-boolean p4, v0, Lorg/jcodec/common/VideoCodecMeta;->interlaced:Z

    iput-boolean p5, v0, Lorg/jcodec/common/VideoCodecMeta;->topFieldFirst:Z

    return-object v0
.end method


# virtual methods
.method public getColor()Lorg/jcodec/common/model/ColorSpace;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/VideoCodecMeta;->color:Lorg/jcodec/common/model/ColorSpace;

    return-object v0
.end method

.method public getPasp()Lorg/jcodec/common/model/Rational;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/VideoCodecMeta;->pasp:Lorg/jcodec/common/model/Rational;

    return-object v0
.end method

.method public getPixelAspectRatio()Lorg/jcodec/common/model/Rational;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/VideoCodecMeta;->pasp:Lorg/jcodec/common/model/Rational;

    return-object v0
.end method

.method public getSize()Lorg/jcodec/common/model/Size;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/VideoCodecMeta;->size:Lorg/jcodec/common/model/Size;

    return-object v0
.end method

.method public isInterlaced()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/common/VideoCodecMeta;->interlaced:Z

    return v0
.end method

.method public isTopFieldFirst()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/common/VideoCodecMeta;->topFieldFirst:Z

    return v0
.end method

.method public setPixelAspectRatio(Lorg/jcodec/common/model/Rational;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/common/VideoCodecMeta;->pasp:Lorg/jcodec/common/model/Rational;

    return-void
.end method
