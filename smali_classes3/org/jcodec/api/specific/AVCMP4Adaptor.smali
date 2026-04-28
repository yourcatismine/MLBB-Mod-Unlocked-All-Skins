.class public Lorg/jcodec/api/specific/AVCMP4Adaptor;
.super Ljava/lang/Object;
.source "AVCMP4Adaptor.java"

# interfaces
.implements Lorg/jcodec/api/specific/ContainerAdaptor;


# instance fields
.field private curENo:I

.field private decoder:Lorg/jcodec/codecs/h264/H264Decoder;

.field private meta:Lorg/jcodec/common/DemuxerTrackMeta;

.field private size:Lorg/jcodec/common/model/Size;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/DemuxerTrackMeta;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/api/specific/AVCMP4Adaptor;->meta:Lorg/jcodec/common/DemuxerTrackMeta;

    const/4 p1, -0x1

    iput p1, p0, Lorg/jcodec/api/specific/AVCMP4Adaptor;->curENo:I

    invoke-direct {p0}, Lorg/jcodec/api/specific/AVCMP4Adaptor;->calcBufferSize()V

    return-void
.end method

.method private calcBufferSize()V
    .locals 6

    iget-object v0, p0, Lorg/jcodec/api/specific/AVCMP4Adaptor;->meta:Lorg/jcodec/common/DemuxerTrackMeta;

    invoke-virtual {v0}, Lorg/jcodec/common/DemuxerTrackMeta;->getCodecPrivate()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    const/high16 v1, -0x80000000

    const/high16 v2, -0x80000000

    :cond_0
    :goto_0
    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Utils;->nextNALUnit(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-static {v3}, Lorg/jcodec/codecs/h264/io/model/NALUnit;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/NALUnit;

    move-result-object v4

    iget-object v4, v4, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    sget-object v5, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->SPS:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-eq v4, v5, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {v3}, Lorg/jcodec/codecs/h264/H264Utils;->readSPS(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    move-result-object v3

    iget v4, v3, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    add-int/lit8 v4, v4, 0x1

    if-le v4, v1, :cond_2

    move v1, v4

    :cond_2
    invoke-static {v3}, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->getPicHeightInMbs(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;)I

    move-result v3

    if-le v3, v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_3
    new-instance v0, Lorg/jcodec/common/model/Size;

    shl-int/lit8 v1, v1, 0x4

    shl-int/lit8 v2, v2, 0x4

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/model/Size;-><init>(II)V

    iput-object v0, p0, Lorg/jcodec/api/specific/AVCMP4Adaptor;->size:Lorg/jcodec/common/model/Size;

    return-void
.end method

.method private updateState(Lorg/jcodec/common/model/Packet;)V
    .locals 1

    check-cast p1, Lorg/jcodec/containers/mp4/MP4Packet;

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/MP4Packet;->getEntryNo()I

    move-result p1

    iget v0, p0, Lorg/jcodec/api/specific/AVCMP4Adaptor;->curENo:I

    if-eq p1, v0, :cond_0

    iput p1, p0, Lorg/jcodec/api/specific/AVCMP4Adaptor;->curENo:I

    :cond_0
    iget-object p1, p0, Lorg/jcodec/api/specific/AVCMP4Adaptor;->decoder:Lorg/jcodec/codecs/h264/H264Decoder;

    if-nez p1, :cond_1

    iget-object p1, p0, Lorg/jcodec/api/specific/AVCMP4Adaptor;->meta:Lorg/jcodec/common/DemuxerTrackMeta;

    invoke-virtual {p1}, Lorg/jcodec/common/DemuxerTrackMeta;->getCodecPrivate()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Decoder;->createH264DecoderFromCodecPrivate(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/H264Decoder;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/api/specific/AVCMP4Adaptor;->decoder:Lorg/jcodec/codecs/h264/H264Decoder;

    :cond_1
    return-void
.end method


# virtual methods
.method public allocatePicture()[[B
    .locals 3

    iget-object v0, p0, Lorg/jcodec/api/specific/AVCMP4Adaptor;->size:Lorg/jcodec/common/model/Size;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v0

    iget-object v1, p0, Lorg/jcodec/api/specific/AVCMP4Adaptor;->size:Lorg/jcodec/common/model/Size;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result v1

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->YUV444:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v0, v1, v2}, Lorg/jcodec/common/model/Picture;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v0

    return-object v0
.end method

.method public canSeek(Lorg/jcodec/common/model/Packet;)Z
    .locals 0

    invoke-direct {p0, p1}, Lorg/jcodec/api/specific/AVCMP4Adaptor;->updateState(Lorg/jcodec/common/model/Packet;)V

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils;->splitFrame(Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils;->idrSlice(Ljava/util/List;)Z

    move-result p1

    return p1
.end method

.method public decodeFrame(Lorg/jcodec/common/model/Packet;[[B)Lorg/jcodec/common/model/Picture;
    .locals 1

    invoke-direct {p0, p1}, Lorg/jcodec/api/specific/AVCMP4Adaptor;->updateState(Lorg/jcodec/common/model/Packet;)V

    iget-object v0, p0, Lorg/jcodec/api/specific/AVCMP4Adaptor;->decoder:Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/codecs/h264/H264Decoder;->decodeFrame(Ljava/nio/ByteBuffer;[[B)Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object p1

    iget-object p2, p0, Lorg/jcodec/api/specific/AVCMP4Adaptor;->meta:Lorg/jcodec/common/DemuxerTrackMeta;

    invoke-virtual {p2}, Lorg/jcodec/common/DemuxerTrackMeta;->getVideoCodecMeta()Lorg/jcodec/common/VideoCodecMeta;

    move-result-object p2

    invoke-virtual {p2}, Lorg/jcodec/common/VideoCodecMeta;->getPixelAspectRatio()Lorg/jcodec/common/model/Rational;

    return-object p1
.end method

.method public getMediaInfo()Lorg/jcodec/api/MediaInfo;
    .locals 2

    new-instance v0, Lorg/jcodec/api/MediaInfo;

    iget-object v1, p0, Lorg/jcodec/api/specific/AVCMP4Adaptor;->size:Lorg/jcodec/common/model/Size;

    invoke-direct {v0, v1}, Lorg/jcodec/api/MediaInfo;-><init>(Lorg/jcodec/common/model/Size;)V

    return-object v0
.end method
