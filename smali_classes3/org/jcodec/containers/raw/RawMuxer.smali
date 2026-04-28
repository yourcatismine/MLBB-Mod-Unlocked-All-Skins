.class public Lorg/jcodec/containers/raw/RawMuxer;
.super Ljava/lang/Object;
.source "RawMuxer.java"

# interfaces
.implements Lorg/jcodec/common/Muxer;
.implements Lorg/jcodec/common/MuxerTrack;


# instance fields
.field private ch:Lorg/jcodec/common/io/SeekableByteChannel;

.field private hasAudio:Z

.field private hasVideo:Z


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/raw/RawMuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    return-void
.end method


# virtual methods
.method public addAudioTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/AudioCodecMeta;)Lorg/jcodec/common/MuxerTrack;
    .locals 0

    iget-boolean p1, p0, Lorg/jcodec/containers/raw/RawMuxer;->hasVideo:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/jcodec/containers/raw/RawMuxer;->hasAudio:Z

    return-object p0

    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Raw muxer supports either video or audio track but not both."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addFrame(Lorg/jcodec/common/model/Packet;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/raw/RawMuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    return-void
.end method

.method public addVideoTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/VideoCodecMeta;)Lorg/jcodec/common/MuxerTrack;
    .locals 0

    iget-boolean p1, p0, Lorg/jcodec/containers/raw/RawMuxer;->hasAudio:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/jcodec/containers/raw/RawMuxer;->hasVideo:Z

    return-object p0

    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Raw muxer supports either video or audio track but not both."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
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
