.class public Lorg/jcodec/codecs/mpeg4/es/DecoderSpecific;
.super Lorg/jcodec/codecs/mpeg4/es/Descriptor;
.source "DecoderSpecific.java"


# instance fields
.field private data:Ljava/nio/ByteBuffer;


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 2

    invoke-static {}, Lorg/jcodec/codecs/mpeg4/es/DecoderSpecific;->tag()I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/jcodec/codecs/mpeg4/es/Descriptor;-><init>(II)V

    iput-object p1, p0, Lorg/jcodec/codecs/mpeg4/es/DecoderSpecific;->data:Ljava/nio/ByteBuffer;

    return-void
.end method

.method protected static parse(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/mpeg4/es/IDescriptorFactory;)Lorg/jcodec/codecs/mpeg4/es/DecoderSpecific;
    .locals 0

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->readBuf(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p0

    new-instance p1, Lorg/jcodec/codecs/mpeg4/es/DecoderSpecific;

    invoke-direct {p1, p0}, Lorg/jcodec/codecs/mpeg4/es/DecoderSpecific;-><init>(Ljava/nio/ByteBuffer;)V

    return-object p1
.end method

.method public static tag()I
    .locals 1

    const/4 v0, 0x5

    return v0
.end method


# virtual methods
.method protected doWrite(Ljava/nio/ByteBuffer;)V
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg4/es/DecoderSpecific;->data:Ljava/nio/ByteBuffer;

    invoke-static {p1, v0}, Lorg/jcodec/common/io/NIOUtils;->write(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method public getData()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg4/es/DecoderSpecific;->data:Ljava/nio/ByteBuffer;

    return-object v0
.end method
