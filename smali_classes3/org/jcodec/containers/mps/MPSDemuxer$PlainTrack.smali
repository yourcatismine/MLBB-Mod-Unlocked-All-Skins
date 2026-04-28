.class public Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;
.super Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;
.source "MPSDemuxer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/MPSDemuxer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PlainTrack"
.end annotation


# instance fields
.field private frameNo:I

.field private lastFrame:Lorg/jcodec/common/model/Packet;

.field private lastKnownDuration:J


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mps/MPSDemuxer;ILorg/jcodec/containers/mps/PESPacket;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3}, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;-><init>(Lorg/jcodec/containers/mps/MPSDemuxer;ILorg/jcodec/containers/mps/PESPacket;)V

    const-wide/16 p1, 0xbbb

    iput-wide p1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->lastKnownDuration:J

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public getMeta()Lorg/jcodec/common/DemuxerTrackMeta;
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->streamId:I

    invoke-static {v0}, Lorg/jcodec/containers/mps/MPSUtils;->videoStream(I)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lorg/jcodec/common/TrackType;->VIDEO:Lorg/jcodec/common/TrackType;

    goto :goto_0

    :cond_0
    iget v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->streamId:I

    invoke-static {v0}, Lorg/jcodec/containers/mps/MPSUtils;->audioStream(I)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lorg/jcodec/common/TrackType;->AUDIO:Lorg/jcodec/common/TrackType;

    goto :goto_0

    :cond_1
    sget-object v0, Lorg/jcodec/common/TrackType;->OTHER:Lorg/jcodec/common/TrackType;

    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public isOpen()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public nextFrame()Lorg/jcodec/common/model/Packet;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->lastFrame:Lorg/jcodec/common/model/Packet;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-virtual {p0, v1}, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->nextFrameWithBuffer(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/Packet;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->lastFrame:Lorg/jcodec/common/model/Packet;

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->lastFrame:Lorg/jcodec/common/model/Packet;

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    invoke-virtual {p0, v1}, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->nextFrameWithBuffer(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/Packet;

    move-result-object v1

    iput-object v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->lastFrame:Lorg/jcodec/common/model/Packet;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v1

    invoke-virtual {v0}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v3

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->lastKnownDuration:J

    :cond_2
    iget-wide v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->lastKnownDuration:J

    invoke-virtual {v0, v1, v2}, Lorg/jcodec/common/model/Packet;->setDuration(J)V

    return-object v0
.end method

.method public nextFrameWithBuffer(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/Packet;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->_pending:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_0

    iget-object p1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->_pending:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/jcodec/containers/mps/PESPacket;

    goto :goto_1

    :cond_0
    :goto_0
    iget-object p1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->demuxer:Lorg/jcodec/containers/mps/MPSDemuxer;

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->demuxer:Lorg/jcodec/containers/mps/MPSDemuxer;

    invoke-virtual {v0}, Lorg/jcodec/containers/mps/MPSDemuxer;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/jcodec/containers/mps/MPSDemuxer;->nextPacket(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/PESPacket;

    move-result-object p1

    if-eqz p1, :cond_1

    iget v0, p1, Lorg/jcodec/containers/mps/PESPacket;->streamId:I

    iget v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->streamId:I

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->demuxer:Lorg/jcodec/containers/mps/MPSDemuxer;

    invoke-static {v0, p1}, Lorg/jcodec/containers/mps/MPSDemuxer;->access$000(Lorg/jcodec/containers/mps/MPSDemuxer;Lorg/jcodec/containers/mps/PESPacket;)V

    goto :goto_0

    :cond_1
    :goto_1
    if-nez p1, :cond_2

    const/4 p1, 0x0

    goto :goto_2

    :cond_2
    iget-object v0, p1, Lorg/jcodec/containers/mps/PESPacket;->data:Ljava/nio/ByteBuffer;

    iget-wide v1, p1, Lorg/jcodec/containers/mps/PESPacket;->pts:J

    const v3, 0x15f90

    const-wide/16 v4, 0x0

    iget p1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->frameNo:I

    add-int/lit8 v6, p1, 0x1

    iput v6, p0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;->frameNo:I

    int-to-long v6, p1

    sget-object v8, Lorg/jcodec/common/model/Packet$FrameType;->UNKNOWN:Lorg/jcodec/common/model/Packet$FrameType;

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lorg/jcodec/common/model/Packet;->createPacket(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;)Lorg/jcodec/common/model/Packet;

    move-result-object p1

    :goto_2
    return-object p1
.end method
