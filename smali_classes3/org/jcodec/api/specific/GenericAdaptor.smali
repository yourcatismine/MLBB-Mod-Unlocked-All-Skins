.class public Lorg/jcodec/api/specific/GenericAdaptor;
.super Ljava/lang/Object;
.source "GenericAdaptor.java"

# interfaces
.implements Lorg/jcodec/api/specific/ContainerAdaptor;


# instance fields
.field private decoder:Lorg/jcodec/common/VideoDecoder;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/VideoDecoder;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/api/specific/GenericAdaptor;->decoder:Lorg/jcodec/common/VideoDecoder;

    return-void
.end method


# virtual methods
.method public allocatePicture()[[B
    .locals 3

    const/16 v0, 0x440

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV444:Lorg/jcodec/common/model/ColorSpace;

    const/16 v2, 0x780

    invoke-static {v2, v0, v1}, Lorg/jcodec/common/model/Picture;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v0

    return-object v0
.end method

.method public canSeek(Lorg/jcodec/common/model/Packet;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public decodeFrame(Lorg/jcodec/common/model/Packet;[[B)Lorg/jcodec/common/model/Picture;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/specific/GenericAdaptor;->decoder:Lorg/jcodec/common/VideoDecoder;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/common/VideoDecoder;->decodeFrame(Ljava/nio/ByteBuffer;[[B)Lorg/jcodec/common/model/Picture;

    move-result-object p1

    return-object p1
.end method

.method public getMediaInfo()Lorg/jcodec/api/MediaInfo;
    .locals 3

    new-instance v0, Lorg/jcodec/api/MediaInfo;

    new-instance v1, Lorg/jcodec/common/model/Size;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2}, Lorg/jcodec/common/model/Size;-><init>(II)V

    invoke-direct {v0, v1}, Lorg/jcodec/api/MediaInfo;-><init>(Lorg/jcodec/common/model/Size;)V

    return-object v0
.end method
