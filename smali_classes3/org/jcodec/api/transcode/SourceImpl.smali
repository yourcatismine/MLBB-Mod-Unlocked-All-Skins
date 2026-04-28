.class public Lorg/jcodec/api/transcode/SourceImpl;
.super Ljava/lang/Object;
.source "SourceImpl.java"

# interfaces
.implements Lorg/jcodec/api/transcode/Source;
.implements Lorg/jcodec/api/transcode/PacketSource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/api/transcode/SourceImpl$RawAudioDecoder;
    }
.end annotation


# instance fields
.field private audioCodecMeta:Lorg/jcodec/common/AudioCodecMeta;

.field private audioDecoder:Lorg/jcodec/common/AudioDecoder;

.field private audioInputTrack:Lorg/jcodec/common/DemuxerTrack;

.field private demuxAudio:Lorg/jcodec/common/Demuxer;

.field private demuxVideo:Lorg/jcodec/common/Demuxer;

.field private downscale:I

.field private frameReorderBuffer:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/api/transcode/VideoFrameWithPacket;",
            ">;"
        }
    .end annotation
.end field

.field private inputAudioCodec:Lorg/jcodec/common/Tuple$_3;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jcodec/common/Tuple$_3<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Lorg/jcodec/common/Codec;",
            ">;"
        }
    .end annotation
.end field

.field private inputFormat:Lorg/jcodec/common/Format;

.field private inputVideoCodec:Lorg/jcodec/common/Tuple$_3;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jcodec/common/Tuple$_3<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Lorg/jcodec/common/Codec;",
            ">;"
        }
    .end annotation
.end field

.field private pixelStore:Lorg/jcodec/api/transcode/PixelStore;

.field private sourceName:Ljava/lang/String;

.field private sourceStream:Lorg/jcodec/common/io/SeekableByteChannel;

.field private videoCodecMeta:Lorg/jcodec/common/VideoCodecMeta;

.field private videoDecoder:Lorg/jcodec/common/VideoDecoder;

.field private videoInputTrack:Lorg/jcodec/common/DemuxerTrack;

.field private videoPacketReorderBuffer:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/common/model/Packet;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/jcodec/common/Format;Lorg/jcodec/common/Tuple$_3;Lorg/jcodec/common/Tuple$_3;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/jcodec/common/Format;",
            "Lorg/jcodec/common/Tuple$_3<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Lorg/jcodec/common/Codec;",
            ">;",
            "Lorg/jcodec/common/Tuple$_3<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Lorg/jcodec/common/Codec;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->frameReorderBuffer:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoPacketReorderBuffer:Ljava/util/List;

    const/4 v0, 0x1

    iput v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->downscale:I

    iput-object p1, p0, Lorg/jcodec/api/transcode/SourceImpl;->sourceName:Ljava/lang/String;

    iput-object p2, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputFormat:Lorg/jcodec/common/Format;

    iput-object p3, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputVideoCodec:Lorg/jcodec/common/Tuple$_3;

    iput-object p4, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputAudioCodec:Lorg/jcodec/common/Tuple$_3;

    return-void
.end method

.method private createAudioDecoder(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/AudioDecoder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    sget-object v0, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Codec:[I

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputAudioCodec:Lorg/jcodec/common/Tuple$_3;

    iget-object v1, v1, Lorg/jcodec/common/Tuple$_3;->v2:Ljava/lang/Object;

    check-cast v1, Lorg/jcodec/common/Codec;

    invoke-virtual {v1}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 p1, 0x2

    if-eq v0, p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    new-instance p1, Lorg/jcodec/api/transcode/SourceImpl$RawAudioDecoder;

    invoke-virtual {p0}, Lorg/jcodec/api/transcode/SourceImpl;->getAudioMeta()Lorg/jcodec/common/DemuxerTrackMeta;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/DemuxerTrackMeta;->getAudioCodecMeta()Lorg/jcodec/common/AudioCodecMeta;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/AudioCodecMeta;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/jcodec/api/transcode/SourceImpl$RawAudioDecoder;-><init>(Lorg/jcodec/common/AudioFormat;)V

    return-object p1

    :cond_1
    new-instance v0, Lorg/jcodec/codecs/aac/AACDecoder;

    invoke-direct {v0, p1}, Lorg/jcodec/codecs/aac/AACDecoder;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v0
.end method

.method private createVideoDecoder(Lorg/jcodec/common/Codec;ILjava/nio/ByteBuffer;Lorg/jcodec/common/VideoCodecMeta;)Lorg/jcodec/common/VideoDecoder;
    .locals 1

    sget-object v0, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Codec:[I

    invoke-virtual {p1}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    return-object p1

    :pswitch_0
    invoke-virtual {p4}, Lorg/jcodec/common/VideoCodecMeta;->getSize()Lorg/jcodec/common/model/Size;

    move-result-object p1

    new-instance p2, Lorg/jcodec/codecs/raw/RAWVideoDecoder;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result p3

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result p1

    invoke-direct {p2, p3, p1}, Lorg/jcodec/codecs/raw/RAWVideoDecoder;-><init>(II)V

    return-object p2

    :pswitch_1
    new-instance p1, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;

    invoke-direct {p1}, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;-><init>()V

    return-object p1

    :pswitch_2
    invoke-static {p2}, Lorg/jcodec/codecs/mjpeg/JpegDecoder;->createJpegDecoder(I)Lorg/jcodec/codecs/mjpeg/JpegDecoder;

    move-result-object p1

    return-object p1

    :pswitch_3
    new-instance p1, Lorg/jcodec/codecs/vpx/VP8Decoder;

    invoke-direct {p1}, Lorg/jcodec/codecs/vpx/VP8Decoder;-><init>()V

    return-object p1

    :pswitch_4
    invoke-static {p2}, Lorg/jcodec/codecs/prores/ProresDecoder;->createProresDecoder(I)Lorg/jcodec/codecs/prores/ProresDecoder;

    move-result-object p1

    return-object p1

    :pswitch_5
    invoke-static {p2}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->createMpegDecoder(I)Lorg/jcodec/codecs/mpeg12/MPEGDecoder;

    move-result-object p1

    return-object p1

    :pswitch_6
    new-instance p1, Lorg/jcodec/codecs/png/PNGDecoder;

    invoke-direct {p1}, Lorg/jcodec/codecs/png/PNGDecoder;-><init>()V

    return-object p1

    :pswitch_7
    invoke-static {p3}, Lorg/jcodec/codecs/h264/H264Decoder;->createH264DecoderFromCodecPrivate(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/H264Decoder;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private detectFrameType(Lorg/jcodec/common/model/Packet;)V
    .locals 2

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputVideoCodec:Lorg/jcodec/common/Tuple$_3;

    iget-object v0, v0, Lorg/jcodec/common/Tuple$_3;->v2:Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/codecs/h264/H264Utils;->isByteBufferIDRSlice(Ljava/nio/ByteBuffer;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    goto :goto_0

    :cond_1
    sget-object v0, Lorg/jcodec/common/model/Packet$FrameType;->INTER:Lorg/jcodec/common/model/Packet$FrameType;

    :goto_0
    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/Packet;->setFrameType(Lorg/jcodec/common/model/Packet$FrameType;)V

    return-void
.end method

.method private getNextVideoPacket()Lorg/jcodec/common/model/Packet;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoInputTrack:Lorg/jcodec/common/DemuxerTrack;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-interface {v0}, Lorg/jcodec/common/DemuxerTrack;->nextFrame()Lorg/jcodec/common/model/Packet;

    move-result-object v0

    iget-object v2, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoDecoder:Lorg/jcodec/common/VideoDecoder;

    if-nez v2, :cond_1

    iget-object v2, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputVideoCodec:Lorg/jcodec/common/Tuple$_3;

    iget-object v2, v2, Lorg/jcodec/common/Tuple$_3;->v2:Ljava/lang/Object;

    check-cast v2, Lorg/jcodec/common/Codec;

    iget v3, p0, Lorg/jcodec/api/transcode/SourceImpl;->downscale:I

    invoke-virtual {v0}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-direct {p0, v2, v3, v4, v1}, Lorg/jcodec/api/transcode/SourceImpl;->createVideoDecoder(Lorg/jcodec/common/Codec;ILjava/nio/ByteBuffer;Lorg/jcodec/common/VideoCodecMeta;)Lorg/jcodec/common/VideoDecoder;

    move-result-object v1

    iput-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoDecoder:Lorg/jcodec/common/VideoDecoder;

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/jcodec/common/VideoDecoder;->getCodecMeta(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoCodecMeta;

    move-result-object v1

    iput-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoCodecMeta:Lorg/jcodec/common/VideoCodecMeta;

    :cond_1
    return-object v0
.end method

.method private openTSTrack(Lorg/jcodec/containers/mps/MPSDemuxer;Ljava/lang/Integer;)Lorg/jcodec/containers/mps/MPEGDemuxer$MPEGDemuxerTrack;
    .locals 3

    invoke-virtual {p1}, Lorg/jcodec/containers/mps/MPSDemuxer;->getTracks()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mps/MPEGDemuxer$MPEGDemuxerTrack;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v0, v2, :cond_0

    return-object v1

    :cond_0
    invoke-interface {v1}, Lorg/jcodec/containers/mps/MPEGDemuxer$MPEGDemuxerTrack;->ignore()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private removeFirstFixDuration(Ljava/util/List;)Lorg/jcodec/api/transcode/VideoFrameWithPacket;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jcodec/api/transcode/VideoFrameWithPacket;",
            ">;)",
            "Lorg/jcodec/api/transcode/VideoFrameWithPacket;"
        }
    .end annotation

    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    invoke-virtual {v1}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v2

    invoke-virtual {v1}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v4

    sub-long/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Lorg/jcodec/common/model/Packet;->setDuration(J)V

    :cond_0
    return-object v1
.end method


# virtual methods
.method protected decodeAudio(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputAudioCodec:Lorg/jcodec/common/Tuple$_3;

    iget-object v0, v0, Lorg/jcodec/common/Tuple$_3;->v2:Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/Codec;->PCM:Lorg/jcodec/common/Codec;

    if-ne v0, v1, :cond_0

    return-object p1

    :cond_0
    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->audioDecoder:Lorg/jcodec/common/AudioDecoder;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lorg/jcodec/common/AudioDecoder;->decodeFrame(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/AudioBuffer;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/common/model/AudioBuffer;->getData()Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method public decodeVideo(Ljava/nio/ByteBuffer;Lorg/jcodec/common/model/Picture;)Lorg/jcodec/common/model/Picture;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoDecoder:Lorg/jcodec/common/VideoDecoder;

    invoke-virtual {p2}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/common/VideoDecoder;->decodeFrame(Ljava/nio/ByteBuffer;[[B)Lorg/jcodec/common/model/Picture;

    move-result-object p1

    return-object p1
.end method

.method public finish()V
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->sourceStream:Lorg/jcodec/common/io/SeekableByteChannel;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lorg/jcodec/common/io/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    :cond_0
    return-void
.end method

.method public getAudioCodecMeta()Lorg/jcodec/common/AudioCodecMeta;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->audioInputTrack:Lorg/jcodec/common/DemuxerTrack;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/jcodec/common/DemuxerTrack;->getMeta()Lorg/jcodec/common/DemuxerTrackMeta;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->audioInputTrack:Lorg/jcodec/common/DemuxerTrack;

    invoke-interface {v0}, Lorg/jcodec/common/DemuxerTrack;->getMeta()Lorg/jcodec/common/DemuxerTrackMeta;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/DemuxerTrackMeta;->getAudioCodecMeta()Lorg/jcodec/common/AudioCodecMeta;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->audioInputTrack:Lorg/jcodec/common/DemuxerTrack;

    invoke-interface {v0}, Lorg/jcodec/common/DemuxerTrack;->getMeta()Lorg/jcodec/common/DemuxerTrackMeta;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/DemuxerTrackMeta;->getAudioCodecMeta()Lorg/jcodec/common/AudioCodecMeta;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->audioCodecMeta:Lorg/jcodec/common/AudioCodecMeta;

    return-object v0
.end method

.method public getAudioMeta()Lorg/jcodec/common/DemuxerTrackMeta;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->audioInputTrack:Lorg/jcodec/common/DemuxerTrack;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-interface {v0}, Lorg/jcodec/common/DemuxerTrack;->getMeta()Lorg/jcodec/common/DemuxerTrackMeta;

    move-result-object v0

    return-object v0
.end method

.method public getInputAudioCode()Lorg/jcodec/common/Tuple$_3;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jcodec/common/Tuple$_3<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Lorg/jcodec/common/Codec;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputAudioCodec:Lorg/jcodec/common/Tuple$_3;

    return-object v0
.end method

.method public getIntputVideoCodec()Lorg/jcodec/common/Tuple$_3;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jcodec/common/Tuple$_3<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Lorg/jcodec/common/Codec;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputVideoCodec:Lorg/jcodec/common/Tuple$_3;

    return-object v0
.end method

.method public getNextAudioFrame()Lorg/jcodec/api/transcode/AudioFrameWithPacket;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/api/transcode/SourceImpl;->inputAudioPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    iget-object v2, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputAudioCodec:Lorg/jcodec/common/Tuple$_3;

    iget-object v2, v2, Lorg/jcodec/common/Tuple$_3;->v2:Ljava/lang/Object;

    sget-object v3, Lorg/jcodec/common/Codec;->PCM:Lorg/jcodec/common/Codec;

    if-ne v2, v3, :cond_1

    invoke-virtual {p0}, Lorg/jcodec/api/transcode/SourceImpl;->getAudioMeta()Lorg/jcodec/common/DemuxerTrackMeta;

    move-result-object v1

    new-instance v2, Lorg/jcodec/common/model/AudioBuffer;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v1}, Lorg/jcodec/common/DemuxerTrackMeta;->getAudioCodecMeta()Lorg/jcodec/common/AudioCodecMeta;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jcodec/common/AudioCodecMeta;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object v4

    invoke-virtual {v1}, Lorg/jcodec/common/DemuxerTrackMeta;->getTotalFrames()I

    move-result v1

    invoke-direct {v2, v3, v4, v1}, Lorg/jcodec/common/model/AudioBuffer;-><init>(Ljava/nio/ByteBuffer;Lorg/jcodec/common/AudioFormat;I)V

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lorg/jcodec/api/transcode/SourceImpl;->audioDecoder:Lorg/jcodec/common/AudioDecoder;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Lorg/jcodec/common/AudioDecoder;->decodeFrame(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/AudioBuffer;

    move-result-object v2

    :goto_0
    new-instance v1, Lorg/jcodec/api/transcode/AudioFrameWithPacket;

    invoke-direct {v1, v2, v0}, Lorg/jcodec/api/transcode/AudioFrameWithPacket;-><init>(Lorg/jcodec/common/model/AudioBuffer;Lorg/jcodec/common/model/Packet;)V

    return-object v1
.end method

.method public getNextVideoFrame()Lorg/jcodec/api/transcode/VideoFrameWithPacket;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :cond_0
    :goto_0
    invoke-direct {p0}, Lorg/jcodec/api/transcode/SourceImpl;->getNextVideoPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lorg/jcodec/common/model/Packet;->getFrameType()Lorg/jcodec/common/model/Packet$FrameType;

    move-result-object v1

    sget-object v2, Lorg/jcodec/common/model/Packet$FrameType;->UNKNOWN:Lorg/jcodec/common/model/Packet$FrameType;

    if-ne v1, v2, :cond_1

    invoke-direct {p0, v0}, Lorg/jcodec/api/transcode/SourceImpl;->detectFrameType(Lorg/jcodec/common/model/Packet;)V

    :cond_1
    invoke-virtual {v0}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/jcodec/api/transcode/SourceImpl;->getPixelBuffer(Ljava/nio/ByteBuffer;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object v1

    invoke-virtual {v0}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v1}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->getPicture()Lorg/jcodec/common/model/Picture;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lorg/jcodec/api/transcode/SourceImpl;->decodeVideo(Ljava/nio/ByteBuffer;Lorg/jcodec/common/model/Picture;)Lorg/jcodec/common/model/Picture;

    move-result-object v2

    if-nez v2, :cond_2

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->pixelStore:Lorg/jcodec/api/transcode/PixelStore;

    invoke-interface {v0, v1}, Lorg/jcodec/api/transcode/PixelStore;->putBack(Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->frameReorderBuffer:Ljava/util/List;

    new-instance v3, Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    new-instance v4, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    const/4 v5, 0x1

    invoke-direct {v4, v2, v5}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;-><init>(Lorg/jcodec/common/model/Picture;I)V

    invoke-direct {v3, v0, v4}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;-><init>(Lorg/jcodec/common/model/Packet;Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->frameReorderBuffer:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x7

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->frameReorderBuffer:Ljava/util/List;

    invoke-direct {p0, v0}, Lorg/jcodec/api/transcode/SourceImpl;->removeFirstFixDuration(Ljava/util/List;)Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    move-result-object v0

    return-object v0

    :cond_3
    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->frameReorderBuffer:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_4

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->frameReorderBuffer:Ljava/util/List;

    invoke-direct {p0, v0}, Lorg/jcodec/api/transcode/SourceImpl;->removeFirstFixDuration(Ljava/util/List;)Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    move-result-object v0

    return-object v0

    :cond_4
    const/4 v0, 0x0

    return-object v0
.end method

.method protected getPixelBuffer(Ljava/nio/ByteBuffer;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;
    .locals 3

    invoke-virtual {p0}, Lorg/jcodec/api/transcode/SourceImpl;->getVideoCodecMeta()Lorg/jcodec/common/VideoCodecMeta;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/common/VideoCodecMeta;->getSize()Lorg/jcodec/common/model/Size;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->pixelStore:Lorg/jcodec/api/transcode/PixelStore;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v2

    add-int/lit8 v2, v2, 0xf

    and-int/lit8 v2, v2, -0x10

    invoke-virtual {v0}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result v0

    add-int/lit8 v0, v0, 0xf

    and-int/lit8 v0, v0, -0x10

    invoke-virtual {p1}, Lorg/jcodec/common/VideoCodecMeta;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object p1

    invoke-interface {v1, v2, v0, p1}, Lorg/jcodec/api/transcode/PixelStore;->getPicture(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object p1

    return-object p1
.end method

.method public getTrackVideoMeta()Lorg/jcodec/common/DemuxerTrackMeta;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoInputTrack:Lorg/jcodec/common/DemuxerTrack;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-interface {v0}, Lorg/jcodec/common/DemuxerTrack;->getMeta()Lorg/jcodec/common/DemuxerTrackMeta;

    move-result-object v0

    return-object v0
.end method

.method public getVideoCodecMeta()Lorg/jcodec/common/VideoCodecMeta;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoCodecMeta:Lorg/jcodec/common/VideoCodecMeta;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Lorg/jcodec/api/transcode/SourceImpl;->getTrackVideoMeta()Lorg/jcodec/common/DemuxerTrackMeta;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/jcodec/common/DemuxerTrackMeta;->getVideoCodecMeta()Lorg/jcodec/common/VideoCodecMeta;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lorg/jcodec/common/DemuxerTrackMeta;->getVideoCodecMeta()Lorg/jcodec/common/VideoCodecMeta;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoCodecMeta:Lorg/jcodec/common/VideoCodecMeta;

    :cond_1
    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoCodecMeta:Lorg/jcodec/common/VideoCodecMeta;

    return-object v0
.end method

.method public haveAudio()Z
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->audioInputTrack:Lorg/jcodec/common/DemuxerTrack;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public init(Lorg/jcodec/api/transcode/PixelStore;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iput-object p1, p0, Lorg/jcodec/api/transcode/SourceImpl;->pixelStore:Lorg/jcodec/api/transcode/PixelStore;

    invoke-virtual {p0}, Lorg/jcodec/api/transcode/SourceImpl;->initDemuxer()V

    return-void
.end method

.method public initDemuxer()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputFormat:Lorg/jcodec/common/Format;

    sget-object v1, Lorg/jcodec/common/Format;->IMG:Lorg/jcodec/common/Format;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->sourceName:Ljava/lang/String;

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->readableFileChannel(Ljava/lang/String;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->sourceStream:Lorg/jcodec/common/io/SeekableByteChannel;

    :cond_0
    sget-object v0, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Format:[I

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputFormat:Lorg/jcodec/common/Format;

    invoke-virtual {v1}, Lorg/jcodec/common/Format;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Input format: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputFormat:Lorg/jcodec/common/Format;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " is not supported."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    new-instance v0, Lorg/jcodec/containers/mps/MTSDemuxer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->sourceStream:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mps/MTSDemuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputVideoCodec:Lorg/jcodec/common/Tuple$_3;

    if-eqz v1, :cond_1

    new-instance v2, Lorg/jcodec/containers/mps/MPSDemuxer;

    iget-object v1, v1, Lorg/jcodec/common/Tuple$_3;->v0:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mps/MTSDemuxer;->getProgram(I)Ljava/nio/channels/ReadableByteChannel;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/jcodec/containers/mps/MPSDemuxer;-><init>(Ljava/nio/channels/ReadableByteChannel;)V

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputVideoCodec:Lorg/jcodec/common/Tuple$_3;

    iget-object v1, v1, Lorg/jcodec/common/Tuple$_3;->v1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-direct {p0, v2, v1}, Lorg/jcodec/api/transcode/SourceImpl;->openTSTrack(Lorg/jcodec/containers/mps/MPSDemuxer;Ljava/lang/Integer;)Lorg/jcodec/containers/mps/MPEGDemuxer$MPEGDemuxerTrack;

    move-result-object v1

    iput-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoInputTrack:Lorg/jcodec/common/DemuxerTrack;

    iput-object v2, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxVideo:Lorg/jcodec/common/Demuxer;

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputAudioCodec:Lorg/jcodec/common/Tuple$_3;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputVideoCodec:Lorg/jcodec/common/Tuple$_3;

    if-eqz v1, :cond_2

    iget-object v1, v1, Lorg/jcodec/common/Tuple$_3;->v0:Ljava/lang/Object;

    iget-object v3, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputAudioCodec:Lorg/jcodec/common/Tuple$_3;

    iget-object v3, v3, Lorg/jcodec/common/Tuple$_3;->v0:Ljava/lang/Object;

    if-eq v1, v3, :cond_3

    :cond_2
    new-instance v2, Lorg/jcodec/containers/mps/MPSDemuxer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputAudioCodec:Lorg/jcodec/common/Tuple$_3;

    iget-object v1, v1, Lorg/jcodec/common/Tuple$_3;->v0:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mps/MTSDemuxer;->getProgram(I)Ljava/nio/channels/ReadableByteChannel;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/jcodec/containers/mps/MPSDemuxer;-><init>(Ljava/nio/channels/ReadableByteChannel;)V

    :cond_3
    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputAudioCodec:Lorg/jcodec/common/Tuple$_3;

    iget-object v1, v1, Lorg/jcodec/common/Tuple$_3;->v1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-direct {p0, v2, v1}, Lorg/jcodec/api/transcode/SourceImpl;->openTSTrack(Lorg/jcodec/containers/mps/MPSDemuxer;Ljava/lang/Integer;)Lorg/jcodec/containers/mps/MPEGDemuxer$MPEGDemuxerTrack;

    move-result-object v1

    iput-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->audioInputTrack:Lorg/jcodec/common/DemuxerTrack;

    iput-object v2, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxAudio:Lorg/jcodec/common/Demuxer;

    :cond_4
    invoke-virtual {v0}, Lorg/jcodec/containers/mps/MTSDemuxer;->getPrograms()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v3, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputVideoCodec:Lorg/jcodec/common/Tuple$_3;

    if-eqz v3, :cond_6

    iget-object v3, v3, Lorg/jcodec/common/Tuple$_3;->v0:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eq v2, v3, :cond_5

    :cond_6
    iget-object v3, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputAudioCodec:Lorg/jcodec/common/Tuple$_3;

    if-eqz v3, :cond_7

    iget-object v3, v3, Lorg/jcodec/common/Tuple$_3;->v0:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eq v2, v3, :cond_5

    :cond_7
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unused program: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/common/logging/Logger;->info(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lorg/jcodec/containers/mps/MTSDemuxer;->getProgram(I)Ljava/nio/channels/ReadableByteChannel;

    move-result-object v2

    invoke-interface {v2}, Ljava/nio/channels/ReadableByteChannel;->close()V

    goto :goto_1

    :pswitch_1
    new-instance v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->sourceStream:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxAudio:Lorg/jcodec/common/Demuxer;

    goto :goto_2

    :pswitch_2
    new-instance v0, Lorg/jcodec/codecs/wav/WavDemuxer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->sourceStream:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {v0, v1}, Lorg/jcodec/codecs/wav/WavDemuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxAudio:Lorg/jcodec/common/Demuxer;

    goto :goto_2

    :pswitch_3
    new-instance v0, Lorg/jcodec/codecs/h264/BufferH264ES;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->sourceStream:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {v1}, Lorg/jcodec/common/io/NIOUtils;->fetchFromChannel(Lorg/jcodec/common/io/SeekableByteChannel;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/jcodec/codecs/h264/BufferH264ES;-><init>(Ljava/nio/ByteBuffer;)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxVideo:Lorg/jcodec/common/Demuxer;

    goto :goto_2

    :pswitch_4
    new-instance v0, Lorg/jcodec/containers/y4m/Y4MDemuxer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->sourceStream:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {v0, v1}, Lorg/jcodec/containers/y4m/Y4MDemuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxAudio:Lorg/jcodec/common/Demuxer;

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxVideo:Lorg/jcodec/common/Demuxer;

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoInputTrack:Lorg/jcodec/common/DemuxerTrack;

    goto :goto_2

    :pswitch_5
    new-instance v0, Lorg/jcodec/containers/mps/MPSDemuxer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->sourceStream:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mps/MPSDemuxer;-><init>(Ljava/nio/channels/ReadableByteChannel;)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxAudio:Lorg/jcodec/common/Demuxer;

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxVideo:Lorg/jcodec/common/Demuxer;

    goto :goto_2

    :pswitch_6
    new-instance v0, Lorg/jcodec/containers/webp/WebpDemuxer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->sourceStream:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {v0, v1}, Lorg/jcodec/containers/webp/WebpDemuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxVideo:Lorg/jcodec/common/Demuxer;

    goto :goto_2

    :pswitch_7
    new-instance v0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->sourceName:Ljava/lang/String;

    const v2, 0x7fffffff

    invoke-direct {v0, v1, v2}, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxVideo:Lorg/jcodec/common/Demuxer;

    goto :goto_2

    :pswitch_8
    new-instance v0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->sourceStream:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxAudio:Lorg/jcodec/common/Demuxer;

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxVideo:Lorg/jcodec/common/Demuxer;

    goto :goto_2

    :pswitch_9
    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->sourceStream:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {v0}, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->createMP4Demuxer(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxAudio:Lorg/jcodec/common/Demuxer;

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxVideo:Lorg/jcodec/common/Demuxer;

    :cond_8
    :goto_2
    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxVideo:Lorg/jcodec/common/Demuxer;

    if-eqz v0, :cond_9

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputVideoCodec:Lorg/jcodec/common/Tuple$_3;

    if-eqz v1, :cond_9

    invoke-interface {v0}, Lorg/jcodec/common/Demuxer;->getVideoTracks()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_9

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputVideoCodec:Lorg/jcodec/common/Tuple$_3;

    iget-object v1, v1, Lorg/jcodec/common/Tuple$_3;->v1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/common/DemuxerTrack;

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoInputTrack:Lorg/jcodec/common/DemuxerTrack;

    :cond_9
    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxAudio:Lorg/jcodec/common/Demuxer;

    if-eqz v0, :cond_a

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputAudioCodec:Lorg/jcodec/common/Tuple$_3;

    if-eqz v1, :cond_a

    invoke-interface {v0}, Lorg/jcodec/common/Demuxer;->getAudioTracks()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_a

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputAudioCodec:Lorg/jcodec/common/Tuple$_3;

    iget-object v1, v1, Lorg/jcodec/common/Tuple$_3;->v1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/common/DemuxerTrack;

    iput-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->audioInputTrack:Lorg/jcodec/common/DemuxerTrack;

    :cond_a
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public inputAudioPacket()Lorg/jcodec/common/model/Packet;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->audioInputTrack:Lorg/jcodec/common/DemuxerTrack;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-interface {v0}, Lorg/jcodec/common/DemuxerTrack;->nextFrame()Lorg/jcodec/common/model/Packet;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->audioDecoder:Lorg/jcodec/common/AudioDecoder;

    if-nez v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jcodec/api/transcode/SourceImpl;->createAudioDecoder(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/AudioDecoder;

    move-result-object v1

    iput-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->audioDecoder:Lorg/jcodec/common/AudioDecoder;

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/jcodec/common/AudioDecoder;->getCodecMeta(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/AudioCodecMeta;

    move-result-object v1

    iput-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->audioCodecMeta:Lorg/jcodec/common/AudioCodecMeta;

    :cond_1
    return-object v0
.end method

.method public inputVideoPacket()Lorg/jcodec/common/model/Packet;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :cond_0
    invoke-direct {p0}, Lorg/jcodec/api/transcode/SourceImpl;->getNextVideoPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoPacketReorderBuffer:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoPacketReorderBuffer:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x7

    if-le v0, v1, :cond_0

    :cond_2
    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoPacketReorderBuffer:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, 0x0

    return-object v0

    :cond_3
    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoPacketReorderBuffer:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/common/model/Packet;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoPacketReorderBuffer:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const v2, 0x7fffffff

    const v3, 0x7fffffff

    :cond_4
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jcodec/common/model/Packet;

    invoke-virtual {v4}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v4

    invoke-virtual {v0}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v6

    sub-long/2addr v4, v6

    long-to-int v5, v4

    if-lez v5, :cond_4

    if-ge v5, v3, :cond_4

    move v3, v5

    goto :goto_0

    :cond_5
    if-eq v3, v2, :cond_6

    int-to-long v1, v3

    invoke-virtual {v0, v1, v2}, Lorg/jcodec/common/model/Packet;->setDuration(J)V

    :cond_6
    return-object v0
.end method

.method public isAudio()Z
    .locals 2

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputFormat:Lorg/jcodec/common/Format;

    invoke-virtual {v0}, Lorg/jcodec/common/Format;->isAudio()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxAudio:Lorg/jcodec/common/Demuxer;

    invoke-interface {v0}, Lorg/jcodec/common/Demuxer;->getAudioTracks()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public isVideo()Z
    .locals 2

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->inputFormat:Lorg/jcodec/common/Format;

    invoke-virtual {v0}, Lorg/jcodec/common/Format;->isVideo()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->demuxVideo:Lorg/jcodec/common/Demuxer;

    invoke-interface {v0}, Lorg/jcodec/common/Demuxer;->getVideoTracks()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public seekFrames(I)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lorg/jcodec/api/transcode/SourceImpl;->seekToKeyFrame(I)I

    move-result v0

    sub-int/2addr p1, v0

    :cond_1
    :goto_0
    if-lez p1, :cond_3

    invoke-direct {p0}, Lorg/jcodec/api/transcode/SourceImpl;->getNextVideoPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/jcodec/api/transcode/SourceImpl;->getPixelBuffer(Ljava/nio/ByteBuffer;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object v1

    invoke-virtual {v0}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v1}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->getPicture()Lorg/jcodec/common/model/Picture;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lorg/jcodec/api/transcode/SourceImpl;->decodeVideo(Ljava/nio/ByteBuffer;Lorg/jcodec/common/model/Picture;)Lorg/jcodec/common/model/Picture;

    move-result-object v2

    if-nez v2, :cond_2

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->pixelStore:Lorg/jcodec/api/transcode/PixelStore;

    invoke-interface {v0, v1}, Lorg/jcodec/api/transcode/PixelStore;->putBack(Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->frameReorderBuffer:Ljava/util/List;

    new-instance v3, Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    new-instance v4, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    const/4 v5, 0x1

    invoke-direct {v4, v2, v5}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;-><init>(Lorg/jcodec/common/model/Picture;I)V

    invoke-direct {v3, v0, v4}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;-><init>(Lorg/jcodec/common/model/Packet;Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->frameReorderBuffer:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x7

    if-le v0, v1, :cond_1

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->frameReorderBuffer:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->frameReorderBuffer:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getFrame()Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lorg/jcodec/api/transcode/SourceImpl;->pixelStore:Lorg/jcodec/api/transcode/PixelStore;

    invoke-virtual {v0}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getFrame()Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object v0

    invoke-interface {v1, v0}, Lorg/jcodec/api/transcode/PixelStore;->putBack(Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method protected seekToKeyFrame(I)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoInputTrack:Lorg/jcodec/common/DemuxerTrack;

    instance-of v1, v0, Lorg/jcodec/common/SeekableDemuxerTrack;

    if-eqz v1, :cond_0

    check-cast v0, Lorg/jcodec/common/SeekableDemuxerTrack;

    int-to-long v1, p1

    invoke-interface {v0, v1, v2}, Lorg/jcodec/common/SeekableDemuxerTrack;->gotoSyncFrame(J)Z

    invoke-interface {v0}, Lorg/jcodec/common/SeekableDemuxerTrack;->getCurFrame()J

    move-result-wide v0

    long-to-int p1, v0

    return p1

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Can not seek in "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/jcodec/api/transcode/SourceImpl;->videoInputTrack:Lorg/jcodec/common/DemuxerTrack;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " container."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1
.end method

.method public setOption(Lorg/jcodec/api/transcode/Options;Ljava/lang/Object;)V
    .locals 1

    sget-object v0, Lorg/jcodec/api/transcode/Options;->DOWNSCALE:Lorg/jcodec/api/transcode/Options;

    if-ne p1, v0, :cond_0

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lorg/jcodec/api/transcode/SourceImpl;->downscale:I

    :cond_0
    return-void
.end method
