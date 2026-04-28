.class public Lorg/jcodec/containers/imgseq/ImageSequenceMuxer;
.super Ljava/lang/Object;
.source "ImageSequenceMuxer.java"

# interfaces
.implements Lorg/jcodec/common/Muxer;
.implements Lorg/jcodec/common/MuxerTrack;


# instance fields
.field private fileNamePattern:Ljava/lang/String;

.field private frameNo:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/imgseq/ImageSequenceMuxer;->fileNamePattern:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public addAudioTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/AudioCodecMeta;)Lorg/jcodec/common/MuxerTrack;
    .locals 0

    const-string p1, "Audio is not supported for image sequence muxer."

    invoke-static {p1}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public addFrame(Lorg/jcodec/common/model/Packet;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v0, p0, Lorg/jcodec/containers/imgseq/ImageSequenceMuxer;->fileNamePattern:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    iget v2, p0, Lorg/jcodec/containers/imgseq/ImageSequenceMuxer;->frameNo:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lorg/jcodec/containers/imgseq/ImageSequenceMuxer;->frameNo:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/tools/MainUtils;->tildeExpand(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/jcodec/common/io/NIOUtils;->writeTo(Ljava/nio/ByteBuffer;Ljava/io/File;)V

    return-void
.end method

.method public addVideoTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/VideoCodecMeta;)Lorg/jcodec/common/MuxerTrack;
    .locals 0

    return-object p0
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
