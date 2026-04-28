.class public Lorg/jcodec/common/JCodecUtil;
.super Ljava/lang/Object;
.source "JCodecUtil.java"


# static fields
.field private static final decoders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/jcodec/common/Codec;",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation
.end field

.field private static final demuxers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/jcodec/common/Format;",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jcodec/common/JCodecUtil;->decoders:Ljava/util/Map;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lorg/jcodec/common/JCodecUtil;->demuxers:Ljava/util/Map;

    sget-object v2, Lorg/jcodec/common/Codec;->VP8:Lorg/jcodec/common/Codec;

    const-class v3, Lorg/jcodec/codecs/vpx/VP8Decoder;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lorg/jcodec/common/Codec;->PRORES:Lorg/jcodec/common/Codec;

    const-class v3, Lorg/jcodec/codecs/prores/ProresDecoder;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    const-class v3, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    const-class v3, Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lorg/jcodec/common/Codec;->AAC:Lorg/jcodec/common/Codec;

    const-class v3, Lorg/jcodec/codecs/aac/AACDecoder;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lorg/jcodec/common/Codec;->MPEG4:Lorg/jcodec/common/Codec;

    const-class v3, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/common/Format;->MPEG_TS:Lorg/jcodec/common/Format;

    const-class v2, Lorg/jcodec/containers/mps/MTSDemuxer;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/common/Format;->MPEG_PS:Lorg/jcodec/common/Format;

    const-class v2, Lorg/jcodec/containers/mps/MPSDemuxer;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    const-class v2, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/common/Format;->WEBP:Lorg/jcodec/common/Format;

    const-class v2, Lorg/jcodec/containers/webp/WebpDemuxer;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/common/Format;->MPEG_AUDIO:Lorg/jcodec/common/Format;

    const-class v2, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static asciiString(Ljava/lang/String;)[B
    .locals 3

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    aget-char v2, p0, v1

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static createAudioDecoder(Lorg/jcodec/common/Codec;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/AudioDecoder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lorg/jcodec/common/JCodecUtil$2;->$SwitchMap$org$jcodec$common$Codec:[I

    invoke-virtual {p0}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Codec "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " is not supported"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance p0, Lorg/jcodec/codecs/aac/AACDecoder;

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/aac/AACDecoder;-><init>(Ljava/nio/ByteBuffer;)V

    return-object p0
.end method

.method public static createDemuxer(Lorg/jcodec/common/Format;Ljava/io/File;)Lorg/jcodec/common/Demuxer;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lorg/jcodec/common/Format;->IMG:Lorg/jcodec/common/Format;

    const/4 v1, 0x0

    if-eq p0, v0, :cond_0

    invoke-static {p1}, Lorg/jcodec/common/io/NIOUtils;->readableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    sget-object v2, Lorg/jcodec/common/JCodecUtil$2;->$SwitchMap$org$jcodec$common$Format:[I

    invoke-virtual {p0}, Lorg/jcodec/common/Format;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Format "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " is not supported"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    return-object v1

    :pswitch_0
    new-instance p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;

    invoke-direct {p0, v0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    return-object p0

    :pswitch_1
    new-instance p0, Lorg/jcodec/codecs/wav/WavDemuxer;

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/wav/WavDemuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    return-object p0

    :pswitch_2
    new-instance p0, Lorg/jcodec/codecs/h264/BufferH264ES;

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->fetchFromChannel(Lorg/jcodec/common/io/SeekableByteChannel;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/h264/BufferH264ES;-><init>(Ljava/nio/ByteBuffer;)V

    return-object p0

    :pswitch_3
    new-instance p0, Lorg/jcodec/containers/webp/WebpDemuxer;

    invoke-direct {p0, v0}, Lorg/jcodec/containers/webp/WebpDemuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    return-object p0

    :pswitch_4
    new-instance p0, Lorg/jcodec/containers/y4m/Y4MDemuxer;

    invoke-direct {p0, v0}, Lorg/jcodec/containers/y4m/Y4MDemuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    return-object p0

    :pswitch_5
    new-instance p0, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const v0, 0x7fffffff

    invoke-direct {p0, p1, v0}, Lorg/jcodec/containers/imgseq/ImageSequenceDemuxer;-><init>(Ljava/lang/String;I)V

    return-object p0

    :pswitch_6
    new-instance p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;

    invoke-direct {p0, v0}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    return-object p0

    :pswitch_7
    new-instance p0, Lorg/jcodec/containers/mps/MPSDemuxer;

    invoke-direct {p0, v0}, Lorg/jcodec/containers/mps/MPSDemuxer;-><init>(Ljava/nio/channels/ReadableByteChannel;)V

    return-object p0

    :pswitch_8
    invoke-static {v0}, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->createMP4Demuxer(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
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

.method public static createM2TSDemuxer(Ljava/io/File;Lorg/jcodec/common/TrackType;)Lorg/jcodec/common/Tuple$_2;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lorg/jcodec/common/TrackType;",
            ")",
            "Lorg/jcodec/common/Tuple$_2<",
            "Ljava/lang/Integer;",
            "Lorg/jcodec/common/Demuxer;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->readableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object p0

    new-instance v0, Lorg/jcodec/containers/mps/MTSDemuxer;

    invoke-direct {v0, p0}, Lorg/jcodec/containers/mps/MTSDemuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    invoke-virtual {v0}, Lorg/jcodec/containers/mps/MTSDemuxer;->getPrograms()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const-string p0, "The MPEG TS stream contains no programs"

    invoke-static {p0}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    return-object v2

    :cond_0
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v0, v3}, Lorg/jcodec/containers/mps/MTSDemuxer;->getProgram(I)Ljava/nio/channels/ReadableByteChannel;

    move-result-object v3

    if-eqz v2, :cond_1

    invoke-interface {v3}, Ljava/nio/channels/ReadableByteChannel;->close()V

    goto :goto_0

    :cond_1
    new-instance v4, Lorg/jcodec/containers/mps/MPSDemuxer;

    invoke-direct {v4, v3}, Lorg/jcodec/containers/mps/MPSDemuxer;-><init>(Ljava/nio/channels/ReadableByteChannel;)V

    sget-object v5, Lorg/jcodec/common/TrackType;->AUDIO:Lorg/jcodec/common/TrackType;

    if-ne p1, v5, :cond_2

    invoke-virtual {v4}, Lorg/jcodec/containers/mps/MPSDemuxer;->getAudioTracks()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-gtz v5, :cond_3

    :cond_2
    sget-object v5, Lorg/jcodec/common/TrackType;->VIDEO:Lorg/jcodec/common/TrackType;

    if-ne p1, v5, :cond_4

    invoke-virtual {v4}, Lorg/jcodec/containers/mps/MPSDemuxer;->getVideoTracks()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_4

    :cond_3
    invoke-static {v1, v4}, Lorg/jcodec/common/Tuple;->_2(Ljava/lang/Object;Ljava/lang/Object;)Lorg/jcodec/common/Tuple$_2;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Using M2TS program: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " for "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " track."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/jcodec/common/logging/Logger;->info(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    invoke-interface {v3}, Ljava/nio/channels/ReadableByteChannel;->close()V

    goto :goto_0

    :cond_5
    return-object v2
.end method

.method public static createVideoDecoder(Lorg/jcodec/common/Codec;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoDecoder;
    .locals 2

    sget-object v0, Lorg/jcodec/common/JCodecUtil$2;->$SwitchMap$org$jcodec$common$Codec:[I

    invoke-virtual {p0}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 p1, 0x3

    if-eq v0, p1, :cond_2

    const/4 p1, 0x4

    if-eq v0, p1, :cond_1

    const/4 p1, 0x5

    if-eq v0, p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Codec "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " is not supported"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance p0, Lorg/jcodec/codecs/mjpeg/JpegDecoder;

    invoke-direct {p0}, Lorg/jcodec/codecs/mjpeg/JpegDecoder;-><init>()V

    return-object p0

    :cond_1
    new-instance p0, Lorg/jcodec/codecs/vpx/VP8Decoder;

    invoke-direct {p0}, Lorg/jcodec/codecs/vpx/VP8Decoder;-><init>()V

    return-object p0

    :cond_2
    new-instance p0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;

    invoke-direct {p0}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;-><init>()V

    return-object p0

    :cond_3
    if-eqz p1, :cond_4

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Decoder;->createH264DecoderFromCodecPrivate(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/H264Decoder;

    move-result-object p0

    goto :goto_0

    :cond_4
    new-instance p0, Lorg/jcodec/codecs/h264/H264Decoder;

    invoke-direct {p0}, Lorg/jcodec/codecs/h264/H264Decoder;-><init>()V

    :goto_0
    return-object p0
.end method

.method public static detectDecoder(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/Codec;
    .locals 6

    sget-object v0, Lorg/jcodec/common/JCodecUtil;->decoders:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Class;

    invoke-static {v4, v5}, Lorg/jcodec/common/JCodecUtil;->probe(Ljava/nio/ByteBuffer;Ljava/lang/Class;)I

    move-result v4

    if-le v4, v1, :cond_0

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/common/Codec;

    move-object v2, v1

    move v1, v4

    goto :goto_0

    :cond_1
    return-object v2
.end method

.method public static detectFormat(Ljava/io/File;)Lorg/jcodec/common/Format;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0x32000

    invoke-static {p0, v0}, Lorg/jcodec/common/io/NIOUtils;->fetchFromFileL(Ljava/io/File;I)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/common/JCodecUtil;->detectFormatBuffer(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/Format;

    move-result-object p0

    return-object p0
.end method

.method public static detectFormatBuffer(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/Format;
    .locals 6

    sget-object v0, Lorg/jcodec/common/JCodecUtil;->demuxers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Class;

    invoke-static {v4, v5}, Lorg/jcodec/common/JCodecUtil;->probe(Ljava/nio/ByteBuffer;Ljava/lang/Class;)I

    move-result v4

    if-le v4, v1, :cond_0

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/common/Format;

    move-object v2, v1

    move v1, v4

    goto :goto_0

    :cond_1
    return-object v2
.end method

.method public static detectFormatChannel(Ljava/nio/channels/ReadableByteChannel;)Lorg/jcodec/common/Format;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0x32000

    invoke-static {p0, v0}, Lorg/jcodec/common/io/NIOUtils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/common/JCodecUtil;->detectFormatBuffer(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/Format;

    move-result-object p0

    return-object p0
.end method

.method public static dwToFourCC(I)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x4

    new-array v0, v0, [C

    shr-int/lit8 v1, p0, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-char v1, v1

    const/4 v2, 0x0

    aput-char v1, v0, v2

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-char v1, v1

    const/4 v3, 0x1

    aput-char v1, v0, v3

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-char v1, v1

    const/4 v3, 0x2

    aput-char v1, v0, v3

    shr-int/2addr p0, v2

    and-int/lit16 p0, p0, 0xff

    int-to-char p0, p0

    const/4 v1, 0x3

    aput-char p0, v0, v1

    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method public static getAsIntArray(Ljava/nio/ByteBuffer;I)[I
    .locals 3

    new-array v0, p1, [B

    new-array v1, p1, [I

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    const/4 p0, 0x0

    :goto_0
    if-ge p0, p1, :cond_0

    aget-byte v2, v0, p0

    and-int/lit16 v2, v2, 0xff

    aput v2, v1, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public static getPriorityExecutor(I)Ljava/util/concurrent/ThreadPoolExecutor;
    .locals 8

    new-instance v7, Lorg/jcodec/common/JCodecUtil$1;

    const-wide/16 v3, 0x0

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/PriorityBlockingQueue;

    const/16 v0, 0xa

    sget-object v1, Lorg/jcodec/common/PriorityFuture;->COMP:Ljava/util/Comparator;

    invoke-direct {v6, v0, v1}, Ljava/util/concurrent/PriorityBlockingQueue;-><init>(ILjava/util/Comparator;)V

    move-object v0, v7

    move v1, p0

    move v2, p0

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/common/JCodecUtil$1;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    return-object v7
.end method

.method public static getVideoDecoder(Ljava/lang/String;)Lorg/jcodec/common/VideoDecoder;
    .locals 1

    const-string v0, "apch"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "apcs"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "apco"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "apcn"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "ap4h"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "m2v1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    new-instance p0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;

    invoke-direct {p0}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;-><init>()V

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0

    :cond_2
    :goto_0
    new-instance p0, Lorg/jcodec/codecs/prores/ProresDecoder;

    invoke-direct {p0}, Lorg/jcodec/codecs/prores/ProresDecoder;-><init>()V

    return-object p0
.end method

.method private static probe(Ljava/nio/ByteBuffer;Ljava/lang/Class;)I
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/ByteBuffer;",
            "Ljava/lang/Class<",
            "*>;)I"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "probe"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/nio/ByteBuffer;

    aput-object v4, v3, v0

    invoke-virtual {p1, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    if-eqz p1, :cond_0

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v0

    const/4 p0, 0x0

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_0
    return v0
.end method

.method public static readBER32(Ljava/nio/ByteBuffer;)I
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v0, v2, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    shl-int/lit8 v1, v1, 0x7

    and-int/lit8 v3, v2, 0x7f

    or-int/2addr v1, v3

    and-int/lit16 v2, v2, 0xff

    shr-int/lit8 v2, v2, 0x7

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v1
.end method

.method public static removeExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "\\.[^\\.]+$"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static savePictureAsPPM(Lorg/jcodec/common/model/Picture;Ljava/io/File;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v0, v1}, Lorg/jcodec/scale/ColorUtil;->getTransform(Lorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/scale/Transform;

    move-result-object v0

    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v2

    sget-object v3, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v1, v2, v3}, Lorg/jcodec/common/model/Picture;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Lorg/jcodec/scale/Transform;->transform(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;)V

    new-instance p0, Lorg/jcodec/codecs/ppm/PPMEncoder;

    invoke-direct {p0}, Lorg/jcodec/codecs/ppm/PPMEncoder;-><init>()V

    invoke-virtual {p0, v1}, Lorg/jcodec/codecs/ppm/PPMEncoder;->encodeFrame(Lorg/jcodec/common/model/Picture;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0, p1}, Lorg/jcodec/common/io/NIOUtils;->writeTo(Ljava/nio/ByteBuffer;Ljava/io/File;)V

    return-void
.end method

.method public static writeBER32(Ljava/nio/ByteBuffer;I)V
    .locals 1

    shr-int/lit8 v0, p1, 0x15

    or-int/lit16 v0, v0, 0x80

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    shr-int/lit8 v0, p1, 0xe

    or-int/lit16 v0, v0, 0x80

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    shr-int/lit8 v0, p1, 0x7

    or-int/lit16 v0, v0, 0x80

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    and-int/lit8 p1, p1, 0x7f

    int-to-byte p1, p1

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public static writeBER32Var(Ljava/nio/ByteBuffer;I)V
    .locals 3

    invoke-static {p1}, Lorg/jcodec/common/tools/MathUtil;->log2(I)I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    if-lez v0, :cond_1

    add-int/lit8 v0, v0, -0x7

    shr-int v2, p1, v0

    if-lez v0, :cond_0

    or-int/lit16 v2, v2, 0x80

    :cond_0
    int-to-byte v2, v2

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
