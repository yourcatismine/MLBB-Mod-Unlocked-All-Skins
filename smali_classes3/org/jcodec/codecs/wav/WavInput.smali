.class public Lorg/jcodec/codecs/wav/WavInput;
.super Ljava/lang/Object;
.source "WavInput.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/wav/WavInput$Source;,
        Lorg/jcodec/codecs/wav/WavInput$WavFile;
    }
.end annotation


# instance fields
.field protected _in:Ljava/nio/channels/ReadableByteChannel;

.field protected format:Lorg/jcodec/common/AudioFormat;

.field protected header:Lorg/jcodec/codecs/wav/WavHeader;

.field protected prevBuf:[B


# direct methods
.method public constructor <init>(Ljava/nio/channels/ReadableByteChannel;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lorg/jcodec/codecs/wav/WavHeader;->readChannel(Ljava/nio/channels/ReadableByteChannel;)Lorg/jcodec/codecs/wav/WavHeader;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/codecs/wav/WavInput;->header:Lorg/jcodec/codecs/wav/WavHeader;

    invoke-virtual {v0}, Lorg/jcodec/codecs/wav/WavHeader;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/codecs/wav/WavInput;->format:Lorg/jcodec/common/AudioFormat;

    iput-object p1, p0, Lorg/jcodec/codecs/wav/WavInput;->_in:Ljava/nio/channels/ReadableByteChannel;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavInput;->_in:Ljava/nio/channels/ReadableByteChannel;

    invoke-interface {v0}, Ljava/nio/channels/ReadableByteChannel;->close()V

    return-void
.end method

.method public getFormat()Lorg/jcodec/common/AudioFormat;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavInput;->format:Lorg/jcodec/common/AudioFormat;

    return-object v0
.end method

.method public getHeader()Lorg/jcodec/codecs/wav/WavHeader;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavInput;->header:Lorg/jcodec/codecs/wav/WavHeader;

    return-object v0
.end method

.method public read(Ljava/nio/ByteBuffer;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavInput;->format:Lorg/jcodec/common/AudioFormat;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jcodec/common/AudioFormat;->bytesToFrames(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jcodec/common/AudioFormat;->framesToBytes(I)I

    move-result v0

    iget-object v1, p0, Lorg/jcodec/codecs/wav/WavInput;->_in:Ljava/nio/channels/ReadableByteChannel;

    invoke-static {v1, p1, v0}, Lorg/jcodec/common/io/NIOUtils;->readL(Ljava/nio/channels/ReadableByteChannel;Ljava/nio/ByteBuffer;I)I

    move-result p1

    return p1
.end method
