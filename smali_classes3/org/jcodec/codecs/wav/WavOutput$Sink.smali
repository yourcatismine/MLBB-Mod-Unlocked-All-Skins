.class public Lorg/jcodec/codecs/wav/WavOutput$Sink;
.super Ljava/lang/Object;
.source "WavOutput.java"

# interfaces
.implements Lorg/jcodec/audio/AudioSink;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/wav/WavOutput;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Sink"
.end annotation


# instance fields
.field private out:Lorg/jcodec/codecs/wav/WavOutput;


# direct methods
.method public constructor <init>(Lorg/jcodec/codecs/wav/WavOutput;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/wav/WavOutput$Sink;->out:Lorg/jcodec/codecs/wav/WavOutput;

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

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavOutput$Sink;->out:Lorg/jcodec/codecs/wav/WavOutput;

    invoke-virtual {v0}, Lorg/jcodec/codecs/wav/WavOutput;->close()V

    return-void
.end method

.method public write([II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    array-length v0, p1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavOutput$Sink;->out:Lorg/jcodec/codecs/wav/WavOutput;

    iget-object v0, v0, Lorg/jcodec/codecs/wav/WavOutput;->format:Lorg/jcodec/common/AudioFormat;

    invoke-virtual {v0, p2}, Lorg/jcodec/common/AudioFormat;->samplesToBytes(I)I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/codecs/wav/WavOutput$Sink;->out:Lorg/jcodec/codecs/wav/WavOutput;

    iget-object v1, v1, Lorg/jcodec/codecs/wav/WavOutput;->format:Lorg/jcodec/common/AudioFormat;

    invoke-static {p1, p2, v1, v0}, Lorg/jcodec/common/AudioUtil;->fromInt([IILorg/jcodec/common/AudioFormat;Ljava/nio/ByteBuffer;)I

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object p1, p0, Lorg/jcodec/codecs/wav/WavOutput$Sink;->out:Lorg/jcodec/codecs/wav/WavOutput;

    invoke-virtual {p1, v0}, Lorg/jcodec/codecs/wav/WavOutput;->write(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method public writeFloat(Ljava/nio/FloatBuffer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavOutput$Sink;->out:Lorg/jcodec/codecs/wav/WavOutput;

    iget-object v0, v0, Lorg/jcodec/codecs/wav/WavOutput;->format:Lorg/jcodec/common/AudioFormat;

    invoke-virtual {p1}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jcodec/common/AudioFormat;->samplesToBytes(I)I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/codecs/wav/WavOutput$Sink;->out:Lorg/jcodec/codecs/wav/WavOutput;

    iget-object v1, v1, Lorg/jcodec/codecs/wav/WavOutput;->format:Lorg/jcodec/common/AudioFormat;

    invoke-static {p1, v1, v0}, Lorg/jcodec/common/AudioUtil;->fromFloat(Ljava/nio/FloatBuffer;Lorg/jcodec/common/AudioFormat;Ljava/nio/ByteBuffer;)V

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object p1, p0, Lorg/jcodec/codecs/wav/WavOutput$Sink;->out:Lorg/jcodec/codecs/wav/WavOutput;

    invoke-virtual {p1, v0}, Lorg/jcodec/codecs/wav/WavOutput;->write(Ljava/nio/ByteBuffer;)V

    return-void
.end method
