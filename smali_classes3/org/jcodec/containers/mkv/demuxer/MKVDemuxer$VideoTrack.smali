.class public Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;
.super Ljava/lang/Object;
.source "MKVDemuxer.java"

# interfaces
.implements Lorg/jcodec/common/SeekableDemuxerTrack;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VideoTrack"
.end annotation


# instance fields
.field private avcC:Lorg/jcodec/codecs/h264/mp4/AvcCBox;

.field blocks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mkv/boxes/MkvBlock;",
            ">;"
        }
    .end annotation
.end field

.field private codec:Lorg/jcodec/common/Codec;

.field private demuxer:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;

.field private frameIdx:I

.field private state:Ljava/nio/ByteBuffer;

.field public final trackNo:I


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;ILjava/nio/ByteBuffer;Lorg/jcodec/common/Codec;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->frameIdx:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->blocks:Ljava/util/List;

    iput-object p1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->demuxer:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;

    iput p2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->trackNo:I

    iput-object p4, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->codec:Lorg/jcodec/common/Codec;

    sget-object p1, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    if-ne p4, p1, :cond_0

    invoke-static {p3}, Lorg/jcodec/codecs/h264/H264Utils;->parseAVCCFromBuffer(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/mp4/AvcCBox;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->avcC:Lorg/jcodec/codecs/h264/mp4/AvcCBox;

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils;->avcCToAnnexB(Lorg/jcodec/codecs/h264/mp4/AvcCBox;)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->state:Ljava/nio/ByteBuffer;

    goto :goto_0

    :cond_0
    iput-object p3, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->state:Ljava/nio/ByteBuffer;

    :goto_0
    return-void
.end method


# virtual methods
.method public getCodecState()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->state:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getCurFrame()J
    .locals 2

    iget v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->frameIdx:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public getFrameCount()I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->blocks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getMeta()Lorg/jcodec/common/DemuxerTrackMeta;
    .locals 11

    new-instance v10, Lorg/jcodec/common/DemuxerTrackMeta;

    sget-object v1, Lorg/jcodec/common/TrackType;->VIDEO:Lorg/jcodec/common/TrackType;

    iget-object v2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->codec:Lorg/jcodec/common/Codec;

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget-object v7, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->state:Ljava/nio/ByteBuffer;

    new-instance v0, Lorg/jcodec/common/model/Size;

    iget-object v8, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->demuxer:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;

    iget v8, v8, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->pictureWidth:I

    iget-object v9, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->demuxer:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;

    iget v9, v9, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->pictureHeight:I

    invoke-direct {v0, v8, v9}, Lorg/jcodec/common/model/Size;-><init>(II)V

    sget-object v8, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v0, v8}, Lorg/jcodec/common/VideoCodecMeta;->createSimpleVideoCodecMeta(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/VideoCodecMeta;

    move-result-object v8

    const/4 v9, 0x0

    move-object v0, v10

    invoke-direct/range {v0 .. v9}, Lorg/jcodec/common/DemuxerTrackMeta;-><init>(Lorg/jcodec/common/TrackType;Lorg/jcodec/common/Codec;D[IILjava/nio/ByteBuffer;Lorg/jcodec/common/VideoCodecMeta;Lorg/jcodec/common/AudioCodecMeta;)V

    return-object v10
.end method

.method public gotoFrame(J)Z
    .locals 4

    const-wide/32 v0, 0x7fffffff

    const/4 v2, 0x0

    cmp-long v3, p1, v0

    if-lez v3, :cond_0

    return v2

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->blocks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v0, v0

    cmp-long v3, p1, v0

    if-lez v3, :cond_1

    return v2

    :cond_1
    long-to-int p2, p1

    iput p2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->frameIdx:I

    const/4 p1, 0x1

    return p1
.end method

.method public gotoSyncFrame(J)Z
    .locals 0

    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Unsupported"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public nextFrame()Lorg/jcodec/common/model/Packet;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->frameIdx:I

    iget-object v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->blocks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->blocks:Ljava/util/List;

    iget v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->frameIdx:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mkv/boxes/MkvBlock;

    if-eqz v0, :cond_4

    iget v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->frameIdx:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->frameIdx:I

    iget-object v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->demuxer:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;

    invoke-static {v1}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->access$100(Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;)Lorg/jcodec/common/io/SeekableByteChannel;

    move-result-object v1

    iget-wide v2, v0, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->dataOffset:J

    invoke-interface {v1, v2, v3}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget v1, v0, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->dataLen:I

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    iget-object v2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->demuxer:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;

    invoke-static {v2}, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->access$100(Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;)Lorg/jcodec/common/io/SeekableByteChannel;

    move-result-object v2

    invoke-interface {v2, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->readFrames(Ljava/nio/ByteBuffer;)V

    iget v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->frameIdx:I

    iget-object v2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->blocks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    iget-object v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->blocks:Ljava/util/List;

    iget v2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->frameIdx:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mkv/boxes/MkvBlock;

    iget-wide v1, v1, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->absoluteTimecode:J

    iget-wide v3, v0, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->absoluteTimecode:J

    sub-long/2addr v1, v3

    goto :goto_0

    :cond_1
    const-wide/16 v1, 0x1

    :goto_0
    move-wide v7, v1

    iget-object v1, v0, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->frames:[Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v1

    iget-object v2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->codec:Lorg/jcodec/common/Codec;

    sget-object v3, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->avcC:Lorg/jcodec/codecs/h264/mp4/AvcCBox;

    invoke-static {v1, v2}, Lorg/jcodec/codecs/h264/H264Utils;->decodeMOVPacket(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/h264/mp4/AvcCBox;)Ljava/nio/ByteBuffer;

    move-result-object v1

    :cond_2
    move-object v3, v1

    iget-wide v4, v0, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->absoluteTimecode:J

    iget-object v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->demuxer:Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;

    iget v6, v1, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer;->timescale:I

    iget v1, p0, Lorg/jcodec/containers/mkv/demuxer/MKVDemuxer$VideoTrack;->frameIdx:I

    add-int/lit8 v1, v1, -0x1

    int-to-long v9, v1

    iget-boolean v0, v0, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->_keyFrame:Z

    if-eqz v0, :cond_3

    sget-object v0, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    goto :goto_1

    :cond_3
    sget-object v0, Lorg/jcodec/common/model/Packet$FrameType;->INTER:Lorg/jcodec/common/model/Packet$FrameType;

    :goto_1
    move-object v11, v0

    sget-object v12, Lorg/jcodec/common/model/TapeTimecode;->ZERO_TAPE_TIMECODE:Lorg/jcodec/common/model/TapeTimecode;

    invoke-static/range {v3 .. v12}, Lorg/jcodec/common/model/Packet;->createPacket(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;)Lorg/jcodec/common/model/Packet;

    move-result-object v0

    return-object v0

    :cond_4
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Something somewhere went wrong."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public seek(D)V
    .locals 0

    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Not implemented yet"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
