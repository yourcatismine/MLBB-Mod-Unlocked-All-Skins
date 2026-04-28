.class public Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;
.super Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;
.source "MPSDemuxer.java"

# interfaces
.implements Ljava/nio/channels/ReadableByteChannel;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/MPSDemuxer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MPEGTrack"
.end annotation


# instance fields
.field private durationHistogram:Lorg/jcodec/common/IntIntHistogram;

.field private es:Lorg/jcodec/codecs/mpeg12/MPEGES;

.field private lastPts:J

.field private lastSeq:I

.field private lastSeqSeen:I

.field private ptsSeen:Lorg/jcodec/common/LongArrayList;

.field private seqWrap:I


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mps/MPSDemuxer;ILorg/jcodec/containers/mps/PESPacket;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3}, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;-><init>(Lorg/jcodec/containers/mps/MPSDemuxer;ILorg/jcodec/containers/mps/PESPacket;)V

    new-instance p1, Lorg/jcodec/common/LongArrayList;

    const/16 p2, 0x20

    invoke-direct {p1, p2}, Lorg/jcodec/common/LongArrayList;-><init>(I)V

    iput-object p1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->ptsSeen:Lorg/jcodec/common/LongArrayList;

    const/high16 p1, -0x80000000

    iput p1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->lastSeq:I

    const p1, 0x7ffffc17

    iput p1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->lastSeqSeen:I

    iput p1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->seqWrap:I

    new-instance p1, Lorg/jcodec/common/IntIntHistogram;

    invoke-direct {p1}, Lorg/jcodec/common/IntIntHistogram;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->durationHistogram:Lorg/jcodec/common/IntIntHistogram;

    new-instance p1, Lorg/jcodec/codecs/mpeg12/MPEGES;

    const/16 p2, 0x1000

    invoke-direct {p1, p0, p2}, Lorg/jcodec/codecs/mpeg12/MPEGES;-><init>(Ljava/nio/channels/ReadableByteChannel;I)V

    iput-object p1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->es:Lorg/jcodec/codecs/mpeg12/MPEGES;

    return-void
.end method

.method private getPacket()Lorg/jcodec/containers/mps/PESPacket;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->_pending:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->_pending:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mps/PESPacket;

    return-object v0

    :cond_0
    :goto_0
    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->demuxer:Lorg/jcodec/containers/mps/MPSDemuxer;

    iget-object v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->demuxer:Lorg/jcodec/containers/mps/MPSDemuxer;

    invoke-virtual {v1}, Lorg/jcodec/containers/mps/MPSDemuxer;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mps/MPSDemuxer;->nextPacket(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/PESPacket;

    move-result-object v0

    if-eqz v0, :cond_3

    iget v1, v0, Lorg/jcodec/containers/mps/PESPacket;->streamId:I

    iget v2, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->streamId:I

    if-ne v1, v2, :cond_2

    iget-wide v1, v0, Lorg/jcodec/containers/mps/PESPacket;->pts:J

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_1

    iget-object v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->ptsSeen:Lorg/jcodec/common/LongArrayList;

    iget-wide v2, v0, Lorg/jcodec/containers/mps/PESPacket;->pts:J

    invoke-virtual {v1, v2, v3}, Lorg/jcodec/common/LongArrayList;->add(J)V

    :cond_1
    return-object v0

    :cond_2
    iget-object v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->demuxer:Lorg/jcodec/containers/mps/MPSDemuxer;

    invoke-static {v1, v0}, Lorg/jcodec/containers/mps/MPSDemuxer;->access$000(Lorg/jcodec/containers/mps/MPSDemuxer;Lorg/jcodec/containers/mps/PESPacket;)V

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    return-object v0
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

.method public getES()Lorg/jcodec/codecs/mpeg12/MPEGES;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->es:Lorg/jcodec/codecs/mpeg12/MPEGES;

    return-object v0
.end method

.method public getMeta()Lorg/jcodec/common/DemuxerTrackMeta;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public isOpen()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public nextFrame()Lorg/jcodec/common/model/Packet;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->es:Lorg/jcodec/codecs/mpeg12/MPEGES;

    invoke-virtual {v0}, Lorg/jcodec/codecs/mpeg12/MPEGES;->getFrame()Lorg/jcodec/containers/mps/MPEGPacket;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-virtual {v0}, Lorg/jcodec/containers/mps/MPEGPacket;->getData()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {v1}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->getSequenceNumber(Ljava/nio/ByteBuffer;)I

    move-result v1

    if-nez v1, :cond_1

    iget v2, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->lastSeqSeen:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->seqWrap:I

    :cond_1
    iput v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->lastSeqSeen:I

    iget-object v2, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->ptsSeen:Lorg/jcodec/common/LongArrayList;

    invoke-virtual {v2}, Lorg/jcodec/common/LongArrayList;->size()I

    move-result v2

    if-gtz v2, :cond_2

    iget v2, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->lastSeq:I

    sub-int v3, v1, v2

    sub-int v2, v1, v2

    iget v4, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->seqWrap:I

    add-int/2addr v2, v4

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget-object v3, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->durationHistogram:Lorg/jcodec/common/IntIntHistogram;

    invoke-virtual {v3}, Lorg/jcodec/common/IntIntHistogram;->max()I

    move-result v3

    mul-int v2, v2, v3

    int-to-long v2, v2

    iget-wide v4, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->lastPts:J

    add-long/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Lorg/jcodec/containers/mps/MPEGPacket;->setPts(J)V

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->ptsSeen:Lorg/jcodec/common/LongArrayList;

    invoke-virtual {v2}, Lorg/jcodec/common/LongArrayList;->shift()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lorg/jcodec/containers/mps/MPEGPacket;->setPts(J)V

    iget v2, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->lastSeq:I

    if-ltz v2, :cond_3

    if-le v1, v2, :cond_3

    iget-object v2, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->durationHistogram:Lorg/jcodec/common/IntIntHistogram;

    invoke-virtual {v0}, Lorg/jcodec/containers/mps/MPEGPacket;->getPts()J

    move-result-wide v3

    iget-wide v5, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->lastPts:J

    sub-long/2addr v3, v5

    long-to-int v4, v3

    iget v3, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->lastSeq:I

    sub-int v5, v1, v3

    sub-int v3, v1, v3

    iget v6, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->seqWrap:I

    add-int/2addr v3, v6

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    div-int/2addr v4, v3

    invoke-virtual {v2, v4}, Lorg/jcodec/common/IntIntHistogram;->increment(I)V

    :cond_3
    invoke-virtual {v0}, Lorg/jcodec/containers/mps/MPEGPacket;->getPts()J

    move-result-wide v2

    iput-wide v2, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->lastPts:J

    iput v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->lastSeq:I

    :goto_0
    iget-object v2, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->durationHistogram:Lorg/jcodec/common/IntIntHistogram;

    invoke-virtual {v2}, Lorg/jcodec/common/IntIntHistogram;->max()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v2, v3}, Lorg/jcodec/containers/mps/MPEGPacket;->setDuration(J)V

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v2, v1}, Ljava/io/PrintStream;->println(I)V

    return-object v0
.end method

.method public nextFrameWithBuffer(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/Packet;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->es:Lorg/jcodec/codecs/mpeg12/MPEGES;

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/mpeg12/MPEGES;->getFrame(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/MPEGPacket;

    move-result-object p1

    return-object p1
.end method

.method public read(Ljava/nio/ByteBuffer;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->_pending:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->_pending:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mps/PESPacket;

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->getPacket()Lorg/jcodec/containers/mps/PESPacket;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_3

    iget-object v2, v0, Lorg/jcodec/containers/mps/PESPacket;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    iget-object v3, v0, Lorg/jcodec/containers/mps/PESPacket;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget-object v3, v0, Lorg/jcodec/containers/mps/PESPacket;->data:Ljava/nio/ByteBuffer;

    invoke-static {v3, v2}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    iget-object p1, v0, Lorg/jcodec/containers/mps/PESPacket;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->_pending:Ljava/util/List;

    invoke-interface {p1, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_1

    :cond_2
    iget-object p1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;->demuxer:Lorg/jcodec/containers/mps/MPSDemuxer;

    iget-object v0, v0, Lorg/jcodec/containers/mps/PESPacket;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Lorg/jcodec/containers/mps/MPSDemuxer;->putBack(Ljava/nio/ByteBuffer;)V

    :goto_1
    return v2

    :cond_3
    :goto_2
    const/4 p1, -0x1

    return p1
.end method
