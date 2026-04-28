.class public Lorg/jcodec/codecs/wav/WavMuxer;
.super Ljava/lang/Object;
.source "WavMuxer.java"

# interfaces
.implements Lorg/jcodec/common/Muxer;
.implements Lorg/jcodec/common/MuxerTrack;


# instance fields
.field private format:Lorg/jcodec/common/AudioFormat;

.field protected header:Lorg/jcodec/codecs/wav/WavHeader;

.field protected out:Lorg/jcodec/common/io/SeekableByteChannel;

.field protected written:I


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/wav/WavMuxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    return-void
.end method


# virtual methods
.method public addAudioTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/AudioCodecMeta;)Lorg/jcodec/common/MuxerTrack;
    .locals 1

    invoke-virtual {p2}, Lorg/jcodec/common/AudioCodecMeta;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lorg/jcodec/codecs/wav/WavHeader;->createWavHeader(Lorg/jcodec/common/AudioFormat;I)Lorg/jcodec/codecs/wav/WavHeader;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/wav/WavMuxer;->header:Lorg/jcodec/codecs/wav/WavHeader;

    invoke-virtual {p2}, Lorg/jcodec/common/AudioCodecMeta;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/wav/WavMuxer;->format:Lorg/jcodec/common/AudioFormat;

    :try_start_0
    iget-object p1, p0, Lorg/jcodec/codecs/wav/WavMuxer;->header:Lorg/jcodec/codecs/wav/WavHeader;

    iget-object p2, p0, Lorg/jcodec/codecs/wav/WavMuxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {p1, p2}, Lorg/jcodec/codecs/wav/WavHeader;->write(Ljava/nio/channels/WritableByteChannel;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public addFrame(Lorg/jcodec/common/model/Packet;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/codecs/wav/WavMuxer;->written:I

    iget-object v1, p0, Lorg/jcodec/codecs/wav/WavMuxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-interface {v1, p1}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lorg/jcodec/codecs/wav/WavMuxer;->written:I

    return-void
.end method

.method public addVideoTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/VideoCodecMeta;)Lorg/jcodec/common/MuxerTrack;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public close()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavMuxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    const-wide/16 v1, 0x0

    invoke-interface {v0, v1, v2}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavMuxer;->format:Lorg/jcodec/common/AudioFormat;

    iget v1, p0, Lorg/jcodec/codecs/wav/WavMuxer;->written:I

    invoke-virtual {v0, v1}, Lorg/jcodec/common/AudioFormat;->bytesToFrames(I)I

    move-result v1

    invoke-static {v0, v1}, Lorg/jcodec/codecs/wav/WavHeader;->createWavHeader(Lorg/jcodec/common/AudioFormat;I)Lorg/jcodec/codecs/wav/WavHeader;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/codecs/wav/WavMuxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {v0, v1}, Lorg/jcodec/codecs/wav/WavHeader;->write(Ljava/nio/channels/WritableByteChannel;)V

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavMuxer;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-void
.end method

.method public finish()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method
