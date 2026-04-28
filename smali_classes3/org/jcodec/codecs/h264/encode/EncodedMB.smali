.class public Lorg/jcodec/codecs/h264/encode/EncodedMB;
.super Ljava/lang/Object;
.source "EncodedMB.java"


# instance fields
.field private mx:[I

.field private my:[I

.field private nc:[I

.field private pixels:Lorg/jcodec/common/model/Picture;

.field private qp:I

.field private type:Lorg/jcodec/codecs/h264/io/model/MBType;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lorg/jcodec/common/model/ColorSpace;->YUV420J:Lorg/jcodec/common/model/ColorSpace;

    const/16 v1, 0x10

    invoke-static {v1, v1, v0}, Lorg/jcodec/common/model/Picture;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/codecs/h264/encode/EncodedMB;->pixels:Lorg/jcodec/common/model/Picture;

    new-array v0, v1, [I

    iput-object v0, p0, Lorg/jcodec/codecs/h264/encode/EncodedMB;->nc:[I

    new-array v0, v1, [I

    iput-object v0, p0, Lorg/jcodec/codecs/h264/encode/EncodedMB;->mx:[I

    new-array v0, v1, [I

    iput-object v0, p0, Lorg/jcodec/codecs/h264/encode/EncodedMB;->my:[I

    return-void
.end method


# virtual methods
.method public getMx()[I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/encode/EncodedMB;->mx:[I

    return-object v0
.end method

.method public getMy()[I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/encode/EncodedMB;->my:[I

    return-object v0
.end method

.method public getNc()[I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/encode/EncodedMB;->nc:[I

    return-object v0
.end method

.method public getPixels()Lorg/jcodec/common/model/Picture;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/encode/EncodedMB;->pixels:Lorg/jcodec/common/model/Picture;

    return-object v0
.end method

.method public getQp()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/h264/encode/EncodedMB;->qp:I

    return v0
.end method

.method public getType()Lorg/jcodec/codecs/h264/io/model/MBType;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/encode/EncodedMB;->type:Lorg/jcodec/codecs/h264/io/model/MBType;

    return-object v0
.end method

.method public setQp(I)V
    .locals 0

    iput p1, p0, Lorg/jcodec/codecs/h264/encode/EncodedMB;->qp:I

    return-void
.end method

.method public setType(Lorg/jcodec/codecs/h264/io/model/MBType;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/codecs/h264/encode/EncodedMB;->type:Lorg/jcodec/codecs/h264/io/model/MBType;

    return-void
.end method
