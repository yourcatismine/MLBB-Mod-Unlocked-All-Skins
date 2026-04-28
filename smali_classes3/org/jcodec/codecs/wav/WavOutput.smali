.class public Lorg/jcodec/codecs/wav/WavOutput;
.super Ljava/lang/Object;
.source "WavOutput.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/wav/WavOutput$Sink;,
        Lorg/jcodec/codecs/wav/WavOutput$WavOutFile;
    }
.end annotation


# instance fields
.field protected format:Lorg/jcodec/common/AudioFormat;

.field protected header:Lorg/jcodec/codecs/wav/WavHeader;

.field protected out:Lorg/jcodec/common/io/SeekableByteChannel;

.field protected written:I


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/AudioFormat;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/wav/WavOutput;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    iput-object p2, p0, Lorg/jcodec/codecs/wav/WavOutput;->format:Lorg/jcodec/common/AudioFormat;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lorg/jcodec/codecs/wav/WavHeader;->createWavHeader(Lorg/jcodec/common/AudioFormat;I)Lorg/jcodec/codecs/wav/WavHeader;

    move-result-object p2

    iput-object p2, p0, Lorg/jcodec/codecs/wav/WavOutput;->header:Lorg/jcodec/codecs/wav/WavHeader;

    invoke-virtual {p2, p1}, Lorg/jcodec/codecs/wav/WavHeader;->write(Ljava/nio/channels/WritableByteChannel;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavOutput;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    const-wide/16 v1, 0x0

    invoke-interface {v0, v1, v2}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavOutput;->format:Lorg/jcodec/common/AudioFormat;

    iget v1, p0, Lorg/jcodec/codecs/wav/WavOutput;->written:I

    invoke-virtual {v0, v1}, Lorg/jcodec/common/AudioFormat;->bytesToFrames(I)I

    move-result v1

    invoke-static {v0, v1}, Lorg/jcodec/codecs/wav/WavHeader;->createWavHeader(Lorg/jcodec/common/AudioFormat;I)Lorg/jcodec/codecs/wav/WavHeader;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/codecs/wav/WavOutput;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {v0, v1}, Lorg/jcodec/codecs/wav/WavHeader;->write(Ljava/nio/channels/WritableByteChannel;)V

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavOutput;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-void
.end method

.method public write(Ljava/nio/ByteBuffer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/codecs/wav/WavOutput;->written:I

    iget-object v1, p0, Lorg/jcodec/codecs/wav/WavOutput;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v1, p1}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lorg/jcodec/codecs/wav/WavOutput;->written:I

    return-void
.end method
