.class public Lorg/jcodec/codecs/aac/AACDecoder;
.super Ljava/lang/Object;
.source "AACDecoder.java"

# interfaces
.implements Lorg/jcodec/common/AudioDecoder;


# instance fields
.field private decoder:Lnet/sourceforge/jaad/aac/Decoder;


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x7

    if-lt v0, v1, :cond_1

    invoke-static {p1}, Lorg/jcodec/codecs/aac/ADTSParser;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/aac/ADTSParser$Header;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lorg/jcodec/codecs/aac/AACUtils;->adtsToStreamInfo(Lorg/jcodec/codecs/aac/ADTSParser$Header;)Ljava/nio/ByteBuffer;

    move-result-object p1

    :cond_0
    const-string v0, "Creating AAC decoder from ADTS header."

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->info(Ljava/lang/String;)V

    :cond_1
    new-instance v0, Lnet/sourceforge/jaad/aac/Decoder;

    invoke-static {p1}, Lorg/jcodec/common/io/NIOUtils;->toArray(Ljava/nio/ByteBuffer;)[B

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sourceforge/jaad/aac/Decoder;-><init>([B)V

    iput-object v0, p0, Lorg/jcodec/codecs/aac/AACDecoder;->decoder:Lnet/sourceforge/jaad/aac/Decoder;

    return-void
.end method

.method public static probe(Ljava/nio/ByteBuffer;)I
    .locals 3

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x7

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    :cond_0
    invoke-static {p0}, Lorg/jcodec/codecs/aac/ADTSParser;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/aac/ADTSParser$Header;

    move-result-object p0

    if-eqz p0, :cond_1

    const/16 p0, 0x64

    return p0

    :cond_1
    return v2
.end method

.method private toAudioFormat(Lnet/sourceforge/jaad/aac/SampleBuffer;)Lorg/jcodec/common/AudioFormat;
    .locals 7

    new-instance v6, Lorg/jcodec/common/AudioFormat;

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/SampleBuffer;->getSampleRate()I

    move-result v1

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/SampleBuffer;->getBitsPerSample()I

    move-result v2

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/SampleBuffer;->getChannels()I

    move-result v3

    const/4 v4, 0x1

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/SampleBuffer;->isBigEndian()Z

    move-result v5

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/common/AudioFormat;-><init>(IIIZZ)V

    return-object v6
.end method


# virtual methods
.method public decodeFrame(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/AudioBuffer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lorg/jcodec/codecs/aac/ADTSParser;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/aac/ADTSParser$Header;

    new-instance p2, Lnet/sourceforge/jaad/aac/SampleBuffer;

    invoke-direct {p2}, Lnet/sourceforge/jaad/aac/SampleBuffer;-><init>()V

    iget-object v0, p0, Lorg/jcodec/codecs/aac/AACDecoder;->decoder:Lnet/sourceforge/jaad/aac/Decoder;

    invoke-static {p1}, Lorg/jcodec/common/io/NIOUtils;->toArray(Ljava/nio/ByteBuffer;)[B

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lnet/sourceforge/jaad/aac/Decoder;->decodeFrame([BLnet/sourceforge/jaad/aac/SampleBuffer;)V

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/SampleBuffer;->isBigEndian()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p2, v0}, Lnet/sourceforge/jaad/aac/SampleBuffer;->setBigEndian(Z)V

    :cond_0
    new-instance p1, Lorg/jcodec/common/model/AudioBuffer;

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/SampleBuffer;->getData()[B

    move-result-object v1

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-direct {p0, p2}, Lorg/jcodec/codecs/aac/AACDecoder;->toAudioFormat(Lnet/sourceforge/jaad/aac/SampleBuffer;)Lorg/jcodec/common/AudioFormat;

    move-result-object p2

    invoke-direct {p1, v1, p2, v0}, Lorg/jcodec/common/model/AudioBuffer;-><init>(Ljava/nio/ByteBuffer;Lorg/jcodec/common/AudioFormat;I)V

    return-object p1
.end method

.method public getCodecMeta(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/AudioCodecMeta;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lnet/sourceforge/jaad/aac/SampleBuffer;

    invoke-direct {v0}, Lnet/sourceforge/jaad/aac/SampleBuffer;-><init>()V

    iget-object v1, p0, Lorg/jcodec/codecs/aac/AACDecoder;->decoder:Lnet/sourceforge/jaad/aac/Decoder;

    invoke-static {p1}, Lorg/jcodec/common/io/NIOUtils;->toArray(Ljava/nio/ByteBuffer;)[B

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Lnet/sourceforge/jaad/aac/Decoder;->decodeFrame([BLnet/sourceforge/jaad/aac/SampleBuffer;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lnet/sourceforge/jaad/aac/SampleBuffer;->setBigEndian(Z)V

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/aac/AACDecoder;->toAudioFormat(Lnet/sourceforge/jaad/aac/SampleBuffer;)Lorg/jcodec/common/AudioFormat;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/common/AudioCodecMeta;->fromAudioFormat(Lorg/jcodec/common/AudioFormat;)Lorg/jcodec/common/AudioCodecMeta;

    move-result-object p1

    return-object p1
.end method
