.class public Lorg/jcodec/codecs/wav/WavInput$Source;
.super Ljava/lang/Object;
.source "WavInput.java"

# interfaces
.implements Lorg/jcodec/audio/AudioSource;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/wav/WavInput;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Source"
.end annotation


# instance fields
.field private format:Lorg/jcodec/common/AudioFormat;

.field private pos:I

.field private src:Lorg/jcodec/codecs/wav/WavInput;


# direct methods
.method public constructor <init>(Lorg/jcodec/codecs/wav/WavInput;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/wav/WavInput$Source;->src:Lorg/jcodec/codecs/wav/WavInput;

    invoke-virtual {p1}, Lorg/jcodec/codecs/wav/WavInput;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/wav/WavInput$Source;->format:Lorg/jcodec/common/AudioFormat;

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

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavInput$Source;->src:Lorg/jcodec/codecs/wav/WavInput;

    invoke-virtual {v0}, Lorg/jcodec/codecs/wav/WavInput;->close()V

    return-void
.end method

.method public getFormat()Lorg/jcodec/common/AudioFormat;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavInput$Source;->src:Lorg/jcodec/codecs/wav/WavInput;

    invoke-virtual {v0}, Lorg/jcodec/codecs/wav/WavInput;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object v0

    return-object v0
.end method

.method public read([II)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    array-length v0, p1

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavInput$Source;->format:Lorg/jcodec/common/AudioFormat;

    invoke-virtual {v0, p2}, Lorg/jcodec/common/AudioFormat;->samplesToBytes(I)I

    move-result p2

    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavInput$Source;->src:Lorg/jcodec/codecs/wav/WavInput;

    invoke-virtual {v0, p2}, Lorg/jcodec/codecs/wav/WavInput;->read(Ljava/nio/ByteBuffer;)I

    move-result v0

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object v1, p0, Lorg/jcodec/codecs/wav/WavInput$Source;->format:Lorg/jcodec/common/AudioFormat;

    invoke-static {v1, p2, p1}, Lorg/jcodec/common/AudioUtil;->toInt(Lorg/jcodec/common/AudioFormat;Ljava/nio/ByteBuffer;[I)I

    iget-object p1, p0, Lorg/jcodec/codecs/wav/WavInput$Source;->format:Lorg/jcodec/common/AudioFormat;

    invoke-virtual {p1, v0}, Lorg/jcodec/common/AudioFormat;->bytesToFrames(I)I

    move-result p1

    return p1
.end method

.method public readFloat(Ljava/nio/FloatBuffer;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/codecs/wav/WavInput$Source;->format:Lorg/jcodec/common/AudioFormat;

    invoke-virtual {p1}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jcodec/common/AudioFormat;->samplesToBytes(I)I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/codecs/wav/WavInput$Source;->src:Lorg/jcodec/codecs/wav/WavInput;

    invoke-virtual {v1, v0}, Lorg/jcodec/codecs/wav/WavInput;->read(Ljava/nio/ByteBuffer;)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    return v2

    :cond_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object v2, p0, Lorg/jcodec/codecs/wav/WavInput$Source;->format:Lorg/jcodec/common/AudioFormat;

    invoke-static {v2, v0, p1}, Lorg/jcodec/common/AudioUtil;->toFloat(Lorg/jcodec/common/AudioFormat;Ljava/nio/ByteBuffer;Ljava/nio/FloatBuffer;)V

    iget-object p1, p0, Lorg/jcodec/codecs/wav/WavInput$Source;->format:Lorg/jcodec/common/AudioFormat;

    invoke-virtual {p1, v1}, Lorg/jcodec/common/AudioFormat;->bytesToFrames(I)I

    move-result p1

    iget v0, p0, Lorg/jcodec/codecs/wav/WavInput$Source;->pos:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/jcodec/codecs/wav/WavInput$Source;->pos:I

    return p1
.end method
