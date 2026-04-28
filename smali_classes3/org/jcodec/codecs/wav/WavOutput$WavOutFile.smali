.class public Lorg/jcodec/codecs/wav/WavOutput$WavOutFile;
.super Lorg/jcodec/codecs/wav/WavOutput;
.source "WavOutput.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/wav/WavOutput;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "WavOutFile"
.end annotation


# direct methods
.method public constructor <init>(Ljava/io/File;Lorg/jcodec/common/AudioFormat;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lorg/jcodec/common/io/NIOUtils;->writableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/wav/WavOutput;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/AudioFormat;)V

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

    invoke-super {p0}, Lorg/jcodec/codecs/wav/WavOutput;->close()V

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavOutput$WavOutFile;->out:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-void
.end method
