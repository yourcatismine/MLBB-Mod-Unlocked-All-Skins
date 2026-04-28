.class public Lorg/jcodec/api/transcode/SinkImpl;
.super Ljava/lang/Object;
.source "SinkImpl.java"

# interfaces
.implements Lorg/jcodec/api/transcode/Sink;
.implements Lorg/jcodec/api/transcode/PacketSink;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/api/transcode/SinkImpl$RawAudioEncoder;
    }
.end annotation


# instance fields
.field private audioEncoder:Lorg/jcodec/common/AudioEncoder;

.field private audioOutputTrack:Lorg/jcodec/common/MuxerTrack;

.field private bufferStore:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private destName:Ljava/lang/String;

.field private destStream:Lorg/jcodec/common/io/SeekableByteChannel;

.field private framesOutput:Z

.field private interlaced:Z

.field private muxer:Lorg/jcodec/common/Muxer;

.field private outputAudioCodec:Lorg/jcodec/common/Codec;

.field private outputFormat:Lorg/jcodec/common/Format;

.field private outputVideoCodec:Lorg/jcodec/common/Codec;

.field private profile:Ljava/lang/String;

.field private videoEncoder:Lorg/jcodec/common/VideoEncoder;

.field private videoOutputTrack:Lorg/jcodec/common/MuxerTrack;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/jcodec/common/Format;Lorg/jcodec/common/Codec;Lorg/jcodec/common/Codec;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->bufferStore:Ljava/lang/ThreadLocal;

    if-nez p1, :cond_1

    sget-object v0, Lorg/jcodec/common/Format;->IMG:Lorg/jcodec/common/Format;

    if-eq p2, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "A destination file should be specified for the image muxer."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/jcodec/api/transcode/SinkImpl;->destName:Ljava/lang/String;

    iput-object p3, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputVideoCodec:Lorg/jcodec/common/Codec;

    iput-object p4, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputAudioCodec:Lorg/jcodec/common/Codec;

    iput-object p2, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputFormat:Lorg/jcodec/common/Format;

    return-void
.end method

.method private createAudioEncoder(Lorg/jcodec/common/Codec;Lorg/jcodec/common/AudioFormat;)Lorg/jcodec/common/AudioEncoder;
    .locals 0

    sget-object p2, Lorg/jcodec/common/Codec;->PCM:Lorg/jcodec/common/Codec;

    if-ne p1, p2, :cond_0

    new-instance p1, Lorg/jcodec/api/transcode/SinkImpl$RawAudioEncoder;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lorg/jcodec/api/transcode/SinkImpl$RawAudioEncoder;-><init>(Lorg/jcodec/api/transcode/SinkImpl$1;)V

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Only PCM audio encoding (RAW audio) is supported."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static createWithStream(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/Format;Lorg/jcodec/common/Codec;Lorg/jcodec/common/Codec;)Lorg/jcodec/api/transcode/SinkImpl;
    .locals 2

    new-instance v0, Lorg/jcodec/api/transcode/SinkImpl;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1, p2, p3}, Lorg/jcodec/api/transcode/SinkImpl;-><init>(Ljava/lang/String;Lorg/jcodec/common/Format;Lorg/jcodec/common/Codec;Lorg/jcodec/common/Codec;)V

    iput-object p0, v0, Lorg/jcodec/api/transcode/SinkImpl;->destStream:Lorg/jcodec/common/io/SeekableByteChannel;

    return-object v0
.end method


# virtual methods
.method protected encodeAudio(Lorg/jcodec/common/model/AudioBuffer;)Ljava/nio/ByteBuffer;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->audioEncoder:Lorg/jcodec/common/AudioEncoder;

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/common/model/AudioBuffer;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputAudioCodec:Lorg/jcodec/common/Codec;

    invoke-direct {p0, v1, v0}, Lorg/jcodec/api/transcode/SinkImpl;->createAudioEncoder(Lorg/jcodec/common/Codec;Lorg/jcodec/common/AudioFormat;)Lorg/jcodec/common/AudioEncoder;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->audioEncoder:Lorg/jcodec/common/AudioEncoder;

    :cond_0
    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->audioEncoder:Lorg/jcodec/common/AudioEncoder;

    invoke-virtual {p1}, Lorg/jcodec/common/model/AudioBuffer;->getData()Ljava/nio/ByteBuffer;

    move-result-object p1

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lorg/jcodec/common/AudioEncoder;->encode(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method protected encodeVideo(Lorg/jcodec/common/model/Picture;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoEncoder$EncodedFrame;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputFormat:Lorg/jcodec/common/Format;

    invoke-virtual {v0}, Lorg/jcodec/common/Format;->isVideo()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->videoEncoder:Lorg/jcodec/common/VideoEncoder;

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/common/VideoEncoder;->encodeFrame(Lorg/jcodec/common/model/Picture;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoEncoder$EncodedFrame;

    move-result-object p1

    return-object p1
.end method

.method public finish()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->framesOutput:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->muxer:Lorg/jcodec/common/Muxer;

    invoke-interface {v0}, Lorg/jcodec/common/Muxer;->finish()V

    goto :goto_0

    :cond_0
    const-string v0, "No frames output."

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    :goto_0
    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->destStream:Lorg/jcodec/common/io/SeekableByteChannel;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lorg/jcodec/common/io/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    :cond_1
    return-void
.end method

.method public getInputColor()Lorg/jcodec/common/model/ColorSpace;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->videoEncoder:Lorg/jcodec/common/VideoEncoder;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/jcodec/common/VideoEncoder;->getSupportedColorSpaces()[Lorg/jcodec/common/model/ColorSpace;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    aget-object v0, v0, v1

    :goto_0
    return-object v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Video encoder has not been initialized, init() must be called before using this class."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public init()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/api/transcode/SinkImpl;->initMuxer()V

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputFormat:Lorg/jcodec/common/Format;

    invoke-virtual {v0}, Lorg/jcodec/common/Format;->isVideo()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputVideoCodec:Lorg/jcodec/common/Codec;

    if-eqz v0, :cond_5

    sget-object v0, Lorg/jcodec/api/transcode/SinkImpl$1;->$SwitchMap$org$jcodec$common$Codec:[I

    iget-object v1, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputVideoCodec:Lorg/jcodec/common/Codec;

    invoke-virtual {v1}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    new-instance v0, Lorg/jcodec/codecs/raw/RAWVideoEncoder;

    invoke-direct {v0}, Lorg/jcodec/codecs/raw/RAWVideoEncoder;-><init>()V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->videoEncoder:Lorg/jcodec/common/VideoEncoder;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Could not find encoder for the codec: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputVideoCodec:Lorg/jcodec/common/Codec;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Lorg/jcodec/codecs/png/PNGEncoder;

    invoke-direct {v0}, Lorg/jcodec/codecs/png/PNGEncoder;-><init>()V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->videoEncoder:Lorg/jcodec/common/VideoEncoder;

    goto :goto_0

    :cond_2
    const/16 v0, 0xa

    invoke-static {v0}, Lorg/jcodec/codecs/vpx/VP8Encoder;->createVP8Encoder(I)Lorg/jcodec/codecs/vpx/VP8Encoder;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->videoEncoder:Lorg/jcodec/common/VideoEncoder;

    goto :goto_0

    :cond_3
    invoke-static {}, Lorg/jcodec/codecs/h264/H264Encoder;->createH264Encoder()Lorg/jcodec/codecs/h264/H264Encoder;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->videoEncoder:Lorg/jcodec/common/VideoEncoder;

    goto :goto_0

    :cond_4
    new-instance v0, Lorg/jcodec/codecs/prores/ProresEncoder;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SinkImpl;->profile:Ljava/lang/String;

    iget-boolean v2, p0, Lorg/jcodec/api/transcode/SinkImpl;->interlaced:Z

    invoke-direct {v0, v1, v2}, Lorg/jcodec/codecs/prores/ProresEncoder;-><init>(Ljava/lang/String;Z)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->videoEncoder:Lorg/jcodec/common/VideoEncoder;

    :cond_5
    :goto_0
    return-void
.end method

.method public initMuxer()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->destStream:Lorg/jcodec/common/io/SeekableByteChannel;

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputFormat:Lorg/jcodec/common/Format;

    sget-object v1, Lorg/jcodec/common/Format;->IMG:Lorg/jcodec/common/Format;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->destName:Ljava/lang/String;

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->writableFileChannel(Ljava/lang/String;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->destStream:Lorg/jcodec/common/io/SeekableByteChannel;

    :cond_0
    sget-object v0, Lorg/jcodec/api/transcode/SinkImpl$1;->$SwitchMap$org$jcodec$common$Format:[I

    iget-object v1, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputFormat:Lorg/jcodec/common/Format;

    invoke-virtual {v1}, Lorg/jcodec/common/Format;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The output format "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputFormat:Lorg/jcodec/common/Format;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " is not supported."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    new-instance v0, Lorg/jcodec/containers/raw/RawMuxer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SinkImpl;->destStream:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {v0, v1}, Lorg/jcodec/containers/raw/RawMuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->muxer:Lorg/jcodec/common/Muxer;

    goto :goto_0

    :pswitch_1
    new-instance v0, Lorg/jcodec/codecs/y4m/Y4MMuxer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SinkImpl;->destStream:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {v0, v1}, Lorg/jcodec/codecs/y4m/Y4MMuxer;-><init>(Ljava/nio/channels/WritableByteChannel;)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->muxer:Lorg/jcodec/common/Muxer;

    goto :goto_0

    :pswitch_2
    new-instance v0, Lorg/jcodec/codecs/wav/WavMuxer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SinkImpl;->destStream:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {v0, v1}, Lorg/jcodec/codecs/wav/WavMuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->muxer:Lorg/jcodec/common/Muxer;

    goto :goto_0

    :pswitch_3
    new-instance v0, Lorg/jcodec/containers/imgseq/ImageSequenceMuxer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SinkImpl;->destName:Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/jcodec/containers/imgseq/ImageSequenceMuxer;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->muxer:Lorg/jcodec/common/Muxer;

    goto :goto_0

    :pswitch_4
    new-instance v0, Lorg/jcodec/codecs/vpx/IVFMuxer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SinkImpl;->destStream:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {v0, v1}, Lorg/jcodec/codecs/vpx/IVFMuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->muxer:Lorg/jcodec/common/Muxer;

    goto :goto_0

    :pswitch_5
    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->destStream:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {v0}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->createMP4MuxerToChannel(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mp4/muxer/MP4Muxer;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->muxer:Lorg/jcodec/common/Muxer;

    goto :goto_0

    :pswitch_6
    new-instance v0, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SinkImpl;->destStream:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {v0, v1}, Lorg/jcodec/containers/mkv/muxer/MKVMuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    iput-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->muxer:Lorg/jcodec/common/Muxer;

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public isAudio()Z
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputFormat:Lorg/jcodec/common/Format;

    invoke-virtual {v0}, Lorg/jcodec/common/Format;->isAudio()Z

    move-result v0

    return v0
.end method

.method public isVideo()Z
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputFormat:Lorg/jcodec/common/Format;

    invoke-virtual {v0}, Lorg/jcodec/common/Format;->isVideo()Z

    move-result v0

    return v0
.end method

.method public outputAudioFrame(Lorg/jcodec/api/transcode/AudioFrameWithPacket;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputFormat:Lorg/jcodec/common/Format;

    invoke-virtual {v0}, Lorg/jcodec/common/Format;->isAudio()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputAudioCodec:Lorg/jcodec/common/Codec;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/api/transcode/AudioFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jcodec/api/transcode/AudioFrameWithPacket;->getAudio()Lorg/jcodec/common/model/AudioBuffer;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/jcodec/api/transcode/SinkImpl;->encodeAudio(Lorg/jcodec/common/model/AudioBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/jcodec/common/model/Packet;->createPacketWithData(Lorg/jcodec/common/model/Packet;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/Packet;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jcodec/api/transcode/AudioFrameWithPacket;->getAudio()Lorg/jcodec/common/model/AudioBuffer;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/common/model/AudioBuffer;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/common/AudioCodecMeta;->fromAudioFormat(Lorg/jcodec/common/AudioFormat;)Lorg/jcodec/common/AudioCodecMeta;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/jcodec/api/transcode/SinkImpl;->outputAudioPacket(Lorg/jcodec/common/model/Packet;Lorg/jcodec/common/AudioCodecMeta;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public outputAudioPacket(Lorg/jcodec/common/model/Packet;Lorg/jcodec/common/AudioCodecMeta;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputFormat:Lorg/jcodec/common/Format;

    invoke-virtual {v0}, Lorg/jcodec/common/Format;->isAudio()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->audioOutputTrack:Lorg/jcodec/common/MuxerTrack;

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->muxer:Lorg/jcodec/common/Muxer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputAudioCodec:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, p2}, Lorg/jcodec/common/Muxer;->addAudioTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/AudioCodecMeta;)Lorg/jcodec/common/MuxerTrack;

    move-result-object p2

    iput-object p2, p0, Lorg/jcodec/api/transcode/SinkImpl;->audioOutputTrack:Lorg/jcodec/common/MuxerTrack;

    :cond_1
    iget-object p2, p0, Lorg/jcodec/api/transcode/SinkImpl;->audioOutputTrack:Lorg/jcodec/common/MuxerTrack;

    invoke-interface {p2, p1}, Lorg/jcodec/common/MuxerTrack;->addFrame(Lorg/jcodec/common/model/Packet;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/jcodec/api/transcode/SinkImpl;->framesOutput:Z

    return-void
.end method

.method public outputVideoFrame(Lorg/jcodec/api/transcode/VideoFrameWithPacket;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputFormat:Lorg/jcodec/common/Format;

    invoke-virtual {v0}, Lorg/jcodec/common/Format;->isVideo()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputVideoCodec:Lorg/jcodec/common/Codec;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->bufferStore:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SinkImpl;->videoEncoder:Lorg/jcodec/common/VideoEncoder;

    invoke-virtual {p1}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getFrame()Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->getPicture()Lorg/jcodec/common/model/Picture;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/jcodec/common/VideoEncoder;->estimateBufferSize(Lorg/jcodec/common/model/Picture;)I

    move-result v1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    if-ge v1, v2, :cond_2

    :cond_1
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/api/transcode/SinkImpl;->bufferStore:Ljava/lang/ThreadLocal;

    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_2
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {p1}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getFrame()Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->getPicture()Lorg/jcodec/common/model/Picture;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lorg/jcodec/api/transcode/SinkImpl;->encodeVideo(Lorg/jcodec/common/model/Picture;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoEncoder$EncodedFrame;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;->getPacket()Lorg/jcodec/common/model/Packet;

    move-result-object p1

    invoke-virtual {v0}, Lorg/jcodec/common/VideoEncoder$EncodedFrame;->getData()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {v2}, Lorg/jcodec/common/io/NIOUtils;->clone(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {p1, v2}, Lorg/jcodec/common/model/Packet;->createPacketWithData(Lorg/jcodec/common/model/Packet;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/Packet;

    move-result-object p1

    invoke-virtual {v0}, Lorg/jcodec/common/VideoEncoder$EncodedFrame;->isKeyFrame()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    goto :goto_0

    :cond_3
    sget-object v0, Lorg/jcodec/common/model/Packet$FrameType;->INTER:Lorg/jcodec/common/model/Packet$FrameType;

    :goto_0
    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/Packet;->setFrameType(Lorg/jcodec/common/model/Packet$FrameType;)V

    new-instance v0, Lorg/jcodec/common/model/Size;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v3

    invoke-direct {v0, v2, v3}, Lorg/jcodec/common/model/Size;-><init>(II)V

    invoke-virtual {v1}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/jcodec/common/VideoCodecMeta;->createSimpleVideoCodecMeta(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/VideoCodecMeta;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/jcodec/api/transcode/SinkImpl;->outputVideoPacket(Lorg/jcodec/common/model/Packet;Lorg/jcodec/common/VideoCodecMeta;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public outputVideoPacket(Lorg/jcodec/common/model/Packet;Lorg/jcodec/common/VideoCodecMeta;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputFormat:Lorg/jcodec/common/Format;

    invoke-virtual {v0}, Lorg/jcodec/common/Format;->isVideo()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->videoOutputTrack:Lorg/jcodec/common/MuxerTrack;

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/jcodec/api/transcode/SinkImpl;->muxer:Lorg/jcodec/common/Muxer;

    iget-object v1, p0, Lorg/jcodec/api/transcode/SinkImpl;->outputVideoCodec:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, p2}, Lorg/jcodec/common/Muxer;->addVideoTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/VideoCodecMeta;)Lorg/jcodec/common/MuxerTrack;

    move-result-object p2

    iput-object p2, p0, Lorg/jcodec/api/transcode/SinkImpl;->videoOutputTrack:Lorg/jcodec/common/MuxerTrack;

    :cond_1
    iget-object p2, p0, Lorg/jcodec/api/transcode/SinkImpl;->videoOutputTrack:Lorg/jcodec/common/MuxerTrack;

    invoke-interface {p2, p1}, Lorg/jcodec/common/MuxerTrack;->addFrame(Lorg/jcodec/common/model/Packet;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/jcodec/api/transcode/SinkImpl;->framesOutput:Z

    return-void
.end method

.method public setInterlaced(Ljava/lang/Boolean;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lorg/jcodec/api/transcode/SinkImpl;->interlaced:Z

    return-void
.end method

.method public setOption(Lorg/jcodec/api/transcode/Options;Ljava/lang/Object;)V
    .locals 1

    sget-object v0, Lorg/jcodec/api/transcode/Options;->PROFILE:Lorg/jcodec/api/transcode/Options;

    if-ne p1, v0, :cond_0

    check-cast p2, Ljava/lang/String;

    iput-object p2, p0, Lorg/jcodec/api/transcode/SinkImpl;->profile:Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/jcodec/api/transcode/Options;->INTERLACED:Lorg/jcodec/api/transcode/Options;

    if-ne p1, v0, :cond_1

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lorg/jcodec/api/transcode/SinkImpl;->interlaced:Z

    :cond_1
    :goto_0
    return-void
.end method

.method public setProfile(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/api/transcode/SinkImpl;->profile:Ljava/lang/String;

    return-void
.end method
