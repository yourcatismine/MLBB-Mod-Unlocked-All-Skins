.class public Lorg/jcodec/codecs/mpeg4/es/SL;
.super Lorg/jcodec/codecs/mpeg4/es/Descriptor;
.source "SL.java"


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-static {}, Lorg/jcodec/codecs/mpeg4/es/SL;->tag()I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/jcodec/codecs/mpeg4/es/Descriptor;-><init>(II)V

    return-void
.end method

.method protected static parse(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/mpeg4/es/IDescriptorFactory;)Lorg/jcodec/codecs/mpeg4/es/SL;
    .locals 0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    const/4 p1, 0x2

    invoke-static {p1, p0}, Lorg/jcodec/common/Assert;->assertEquals(II)V

    new-instance p0, Lorg/jcodec/codecs/mpeg4/es/SL;

    invoke-direct {p0}, Lorg/jcodec/codecs/mpeg4/es/SL;-><init>()V

    return-object p0
.end method

.method public static tag()I
    .locals 1

    const/4 v0, 0x6

    return v0
.end method


# virtual methods
.method protected doWrite(Ljava/nio/ByteBuffer;)V
    .locals 1

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-void
.end method
