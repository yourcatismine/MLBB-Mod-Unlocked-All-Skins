.class public Lorg/jcodec/codecs/vpx/IVFMuxer;
.super Ljava/lang/Object;
.source "IVFMuxer.java"

# interfaces
.implements Lorg/jcodec/common/Muxer;
.implements Lorg/jcodec/common/MuxerTrack;


# instance fields
.field private ch:Lorg/jcodec/common/io/SeekableByteChannel;

.field private dim:Lorg/jcodec/common/model/Size;

.field private frameRate:I

.field private headerWritten:Z

.field private nFrames:I


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    return-void
.end method

.method private writeHeader()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x20

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/16 v2, 0x44

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v2, 0x4b

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v2, 0x49

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v2, 0x46

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const v0, 0x30385056

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->dim:Lorg/jcodec/common/model/Size;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v0

    int-to-short v0, v0

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->dim:Lorg/jcodec/common/model/Size;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result v0

    int-to-short v0, v0

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v0, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->frameRate:I

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    return-void
.end method


# virtual methods
.method public addAudioTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/AudioCodecMeta;)Lorg/jcodec/common/MuxerTrack;
    .locals 0

    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Video-only container"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addFrame(Lorg/jcodec/common/model/Packet;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->headerWritten:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getTimescale()I

    move-result v0

    iput v0, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->frameRate:I

    invoke-direct {p0}, Lorg/jcodec/codecs/vpx/IVFMuxer;->writeHeader()V

    iput-boolean v1, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->headerWritten:Z

    :cond_0
    const/16 v0, 0xc

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget v2, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->nFrames:I

    int-to-long v2, v2

    invoke-virtual {v0, v2, v3}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v2, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v2, v0}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0, p1}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    iget p1, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->nFrames:I

    add-int/2addr p1, v1

    iput p1, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->nFrames:I

    return-void
.end method

.method public addVideoTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/VideoCodecMeta;)Lorg/jcodec/common/MuxerTrack;
    .locals 0

    iget-object p1, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->dim:Lorg/jcodec/common/model/Size;

    if-nez p1, :cond_0

    invoke-virtual {p2}, Lorg/jcodec/common/VideoCodecMeta;->getSize()Lorg/jcodec/common/model/Size;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->dim:Lorg/jcodec/common/model/Size;

    return-object p0

    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "IVF can not have multiple video tracks."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public close()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    const-wide/16 v1, 0x18

    invoke-interface {v0, v1, v2}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    iget v1, p0, Lorg/jcodec/codecs/vpx/IVFMuxer;->nFrames:I

    invoke-static {v0, v1}, Lorg/jcodec/common/io/NIOUtils;->writeIntLE(Ljava/nio/channels/WritableByteChannel;I)V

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
