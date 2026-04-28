.class public Lorg/jcodec/codecs/mpeg12/MPEGES;
.super Lorg/jcodec/codecs/mpeg12/SegmentReader;
.source "MPEGES.java"


# instance fields
.field private frameNo:I

.field public lastKnownDuration:J


# direct methods
.method public constructor <init>(Ljava/nio/channels/ReadableByteChannel;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/mpeg12/SegmentReader;-><init>(Ljava/nio/channels/ReadableByteChannel;I)V

    return-void
.end method


# virtual methods
.method public getFrame()Lorg/jcodec/containers/mps/MPEGPacket;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    iget v0, p0, Lorg/jcodec/codecs/mpeg12/MPEGES;->curMarker:I

    const/16 v1, 0x1b3

    const/16 v2, 0x100

    if-eq v0, v2, :cond_0

    iget v0, p0, Lorg/jcodec/codecs/mpeg12/MPEGES;->curMarker:I

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/jcodec/codecs/mpeg12/MPEGES;->skipToMarker()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_1
    iget v3, p0, Lorg/jcodec/codecs/mpeg12/MPEGES;->curMarker:I

    if-eq v3, v2, :cond_1

    iget-boolean v3, p0, Lorg/jcodec/codecs/mpeg12/MPEGES;->done:Z

    if-nez v3, :cond_1

    invoke-virtual {p0, v0}, Lorg/jcodec/codecs/mpeg12/MPEGES;->readToNextMarkerBuffers(Ljava/util/List;)V

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v0}, Lorg/jcodec/codecs/mpeg12/MPEGES;->readToNextMarkerBuffers(Ljava/util/List;)V

    :goto_2
    iget v3, p0, Lorg/jcodec/codecs/mpeg12/MPEGES;->curMarker:I

    if-eq v3, v2, :cond_2

    iget v3, p0, Lorg/jcodec/codecs/mpeg12/MPEGES;->curMarker:I

    if-eq v3, v1, :cond_2

    iget-boolean v3, p0, Lorg/jcodec/codecs/mpeg12/MPEGES;->done:Z

    if-nez v3, :cond_2

    invoke-virtual {p0, v0}, Lorg/jcodec/codecs/mpeg12/MPEGES;->readToNextMarkerBuffers(Ljava/util/List;)V

    goto :goto_2

    :cond_2
    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->combineBuffers(Ljava/lang/Iterable;)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->getPictureHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;

    move-result-object v0

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Lorg/jcodec/containers/mps/MPEGPacket;

    const-wide/16 v6, 0x0

    const v8, 0x15f90

    const-wide/16 v9, 0x0

    iget v2, p0, Lorg/jcodec/codecs/mpeg12/MPEGES;->frameNo:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lorg/jcodec/codecs/mpeg12/MPEGES;->frameNo:I

    int-to-long v11, v2

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    const/4 v2, 0x1

    if-gt v0, v2, :cond_3

    sget-object v0, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    goto :goto_3

    :cond_3
    sget-object v0, Lorg/jcodec/common/model/Packet$FrameType;->INTER:Lorg/jcodec/common/model/Packet$FrameType;

    :goto_3
    move-object v13, v0

    const/4 v14, 0x0

    move-object v4, v1

    invoke-direct/range {v4 .. v14}, Lorg/jcodec/containers/mps/MPEGPacket;-><init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;)V

    goto :goto_4

    :cond_4
    const/4 v1, 0x0

    :goto_4
    return-object v1
.end method

.method public getFrame(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/MPEGPacket;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v1

    :goto_0
    iget p1, p0, Lorg/jcodec/codecs/mpeg12/MPEGES;->curMarker:I

    const/16 v0, 0x1b3

    const/16 v2, 0x100

    if-eq p1, v2, :cond_0

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/MPEGES;->curMarker:I

    if-eq p1, v0, :cond_0

    invoke-virtual {p0}, Lorg/jcodec/codecs/mpeg12/MPEGES;->skipToMarker()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    :goto_1
    iget p1, p0, Lorg/jcodec/codecs/mpeg12/MPEGES;->curMarker:I

    if-eq p1, v2, :cond_1

    invoke-virtual {p0, v1}, Lorg/jcodec/codecs/mpeg12/MPEGES;->readToNextMarker(Ljava/nio/ByteBuffer;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v1}, Lorg/jcodec/codecs/mpeg12/MPEGES;->readToNextMarker(Ljava/nio/ByteBuffer;)Z

    :goto_2
    iget p1, p0, Lorg/jcodec/codecs/mpeg12/MPEGES;->curMarker:I

    if-eq p1, v2, :cond_2

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/MPEGES;->curMarker:I

    if-eq p1, v0, :cond_2

    invoke-virtual {p0, v1}, Lorg/jcodec/codecs/mpeg12/MPEGES;->readToNextMarker(Ljava/nio/ByteBuffer;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->getPictureHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;

    move-result-object p1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v11, Lorg/jcodec/containers/mps/MPEGPacket;

    const-wide/16 v2, 0x0

    const v4, 0x15f90

    const-wide/16 v5, 0x0

    iget v0, p0, Lorg/jcodec/codecs/mpeg12/MPEGES;->frameNo:I

    add-int/lit8 v7, v0, 0x1

    iput v7, p0, Lorg/jcodec/codecs/mpeg12/MPEGES;->frameNo:I

    int-to-long v7, v0

    iget p1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    const/4 v0, 0x1

    if-gt p1, v0, :cond_3

    sget-object p1, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    goto :goto_3

    :cond_3
    sget-object p1, Lorg/jcodec/common/model/Packet$FrameType;->INTER:Lorg/jcodec/common/model/Packet$FrameType;

    :goto_3
    move-object v9, p1

    const/4 v10, 0x0

    move-object v0, v11

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/containers/mps/MPEGPacket;-><init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;)V

    goto :goto_4

    :cond_4
    const/4 v11, 0x0

    :goto_4
    return-object v11
.end method
