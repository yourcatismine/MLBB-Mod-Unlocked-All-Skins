.class public Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;
.super Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;
.source "MPSRandomAccessDemuxer.java"

# interfaces
.implements Lorg/jcodec/common/SeekableDemuxerTrack;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Stream"
.end annotation


# static fields
.field private static final MPEG_TIMESCALE:I = 0x15f90


# instance fields
.field private _seekToFrame:I

.field private curFrame:I

.field private curPesIdx:I

.field private demuxer:Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;

.field private foffs:[J

.field private pesBuf:Ljava/nio/ByteBuffer;

.field protected source:Lorg/jcodec/common/io/SeekableByteChannel;


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v1, p2, Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;->streamId:I

    iget-object v2, p2, Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;->fsizes:[I

    iget-object v3, p2, Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;->fpts:[I

    iget-object v4, p2, Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;->fdur:[I

    iget-object v5, p2, Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;->sync:[I

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;-><init>(I[I[I[I[I)V

    const/4 v0, -0x1

    iput v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->_seekToFrame:I

    iput-object p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->demuxer:Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;

    iput-object p3, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->source:Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->fsizes:[I

    array-length p1, p1

    new-array p1, p1, [J

    iput-object p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->foffs:[J

    const-wide/16 v0, 0x0

    const/4 p1, 0x0

    const/4 p3, 0x0

    :goto_0
    iget-object v2, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->fsizes:[I

    array-length v2, v2

    if-ge p3, v2, :cond_0

    iget-object v2, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->foffs:[J

    aput-wide v0, v2, p3

    iget-object v2, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->fsizes:[I

    aget v2, v2, p3

    int-to-long v2, v2

    add-long/2addr v0, v2

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;->getFpts()[I

    move-result-object p2

    const/16 p3, 0x64

    invoke-static {p2, p3}, Lorg/jcodec/platform/Platform;->copyOfInt([II)[I

    move-result-object p2

    invoke-static {p2}, Ljava/util/Arrays;->sort([I)V

    iput p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->_seekToFrame:I

    invoke-direct {p0}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->seekToFrame()V

    return-void
.end method

.method private _nextFrame(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/Packet;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->seekToFrame()V

    iget v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curFrame:I

    iget-object v1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->fsizes:[I

    array-length v1, v1

    if-lt v0, v1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->fsizes:[I

    iget v1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curFrame:I

    aget v0, v0, v1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    add-int/2addr p1, v0

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    :goto_0
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->pesBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->pesBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p1, v0}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    goto :goto_0

    :cond_1
    iget p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    const-wide/16 v2, 0x0

    move-wide v4, v2

    :goto_1
    iget-object p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->demuxer:Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;

    invoke-static {p1}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;->access$000(Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;)[I

    move-result-object p1

    iget v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    aget p1, p1, v0

    iget v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->streamId:I

    if-eq p1, v0, :cond_2

    iget-object p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->demuxer:Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;

    invoke-static {p1}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;->access$100(Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;)[J

    move-result-object p1

    iget v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    aget-wide v6, p1, v0

    invoke-static {v6, v7}, Lorg/jcodec/containers/mps/index/MPSIndex;->pesLen(J)I

    move-result p1

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->demuxer:Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;

    invoke-static {v0}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;->access$100(Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;)[J

    move-result-object v0

    iget v6, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    aget-wide v6, v0, v6

    invoke-static {v6, v7}, Lorg/jcodec/containers/mps/index/MPSIndex;->leadingSize(J)I

    move-result v0

    add-int/2addr p1, v0

    int-to-long v6, p1

    add-long/2addr v4, v6

    iget p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    goto :goto_1

    :cond_2
    iget-object p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->demuxer:Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;

    invoke-static {p1}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;->access$100(Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;)[J

    move-result-object p1

    iget v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    aget-wide v6, p1, v0

    invoke-static {v6, v7}, Lorg/jcodec/containers/mps/index/MPSIndex;->leadingSize(J)I

    move-result p1

    int-to-long v6, p1

    add-long/2addr v4, v6

    invoke-virtual {p0, v4, v5}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->skip(J)V

    iget-object p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->demuxer:Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;

    invoke-static {p1}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;->access$100(Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;)[J

    move-result-object p1

    iget v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    aget-wide v4, p1, v0

    invoke-static {v4, v5}, Lorg/jcodec/containers/mps/index/MPSIndex;->pesLen(J)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->fetch(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->pesBuf:Ljava/nio/ByteBuffer;

    invoke-static {p1, v2, v3}, Lorg/jcodec/containers/mps/MPSUtils;->readPESHeader(Ljava/nio/ByteBuffer;J)Lorg/jcodec/containers/mps/PESPacket;

    goto/16 :goto_0

    :cond_3
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->fpts:[I

    iget v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curFrame:I

    aget p1, p1, v0

    int-to-long v2, p1

    const v4, 0x15f90

    iget-object p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->fdur:[I

    iget v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curFrame:I

    aget p1, p1, v0

    int-to-long v5, p1

    int-to-long v7, v0

    iget-object p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->sync:[I

    array-length p1, p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->sync:[I

    iget v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curFrame:I

    invoke-static {p1, v0}, Ljava/util/Arrays;->binarySearch([II)I

    move-result p1

    if-ltz p1, :cond_4

    goto :goto_2

    :cond_4
    sget-object p1, Lorg/jcodec/common/model/Packet$FrameType;->INTER:Lorg/jcodec/common/model/Packet$FrameType;

    goto :goto_3

    :cond_5
    :goto_2
    sget-object p1, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    :goto_3
    move-object v9, p1

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lorg/jcodec/common/model/Packet;->createPacket(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;)Lorg/jcodec/common/model/Packet;

    move-result-object p1

    iget v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curFrame:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curFrame:I

    return-object p1
.end method

.method private seekToFrame()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->_seekToFrame:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    iput v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curFrame:I

    iget-object v2, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->foffs:[J

    aget-wide v3, v2, v0

    invoke-virtual {p0}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->reset()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    const-wide/16 v5, 0x0

    move-wide v7, v5

    :goto_0
    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->demuxer:Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;

    invoke-static {v0}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;->access$000(Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;)[I

    move-result-object v0

    iget v2, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    aget v0, v0, v2

    iget v2, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->streamId:I

    if-ne v0, v2, :cond_2

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->demuxer:Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;

    invoke-static {v0}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;->access$100(Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;)[J

    move-result-object v0

    iget v2, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    aget-wide v9, v0, v2

    invoke-static {v9, v10}, Lorg/jcodec/containers/mps/index/MPSIndex;->payLoadSize(J)I

    move-result v0

    int-to-long v9, v0

    cmp-long v0, v3, v9

    if-gez v0, :cond_1

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->demuxer:Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;

    invoke-static {v0}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;->access$100(Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;)[J

    move-result-object v0

    iget v2, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    aget-wide v9, v0, v2

    invoke-static {v9, v10}, Lorg/jcodec/containers/mps/index/MPSIndex;->leadingSize(J)I

    move-result v0

    int-to-long v9, v0

    add-long/2addr v7, v9

    invoke-virtual {p0, v7, v8}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->skip(J)V

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->demuxer:Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;

    invoke-static {v0}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;->access$100(Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;)[J

    move-result-object v0

    iget v2, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    aget-wide v7, v0, v2

    invoke-static {v7, v8}, Lorg/jcodec/containers/mps/index/MPSIndex;->pesLen(J)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->fetch(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->pesBuf:Ljava/nio/ByteBuffer;

    invoke-static {v0, v5, v6}, Lorg/jcodec/containers/mps/MPSUtils;->readPESHeader(Ljava/nio/ByteBuffer;J)Lorg/jcodec/containers/mps/PESPacket;

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->pesBuf:Ljava/nio/ByteBuffer;

    long-to-int v2, v3

    invoke-static {v0, v2}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    iput v1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->_seekToFrame:I

    return-void

    :cond_1
    sub-long/2addr v3, v9

    :cond_2
    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->demuxer:Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;

    invoke-static {v0}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;->access$100(Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;)[J

    move-result-object v0

    iget v2, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    aget-wide v9, v0, v2

    invoke-static {v9, v10}, Lorg/jcodec/containers/mps/index/MPSIndex;->pesLen(J)I

    move-result v0

    iget-object v2, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->demuxer:Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;

    invoke-static {v2}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;->access$100(Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer;)[J

    move-result-object v2

    iget v9, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    aget-wide v9, v2, v9

    invoke-static {v9, v10}, Lorg/jcodec/containers/mps/index/MPSIndex;->leadingSize(J)I

    move-result v2

    add-int/2addr v0, v2

    int-to-long v9, v0

    add-long/2addr v7, v9

    iget v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curPesIdx:I

    goto :goto_0
.end method


# virtual methods
.method protected fetch(I)Ljava/nio/ByteBuffer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->source:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {v0, p1}, Lorg/jcodec/common/io/NIOUtils;->fetchFromChannel(Ljava/nio/channels/ReadableByteChannel;I)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method public getCurFrame()J
    .locals 2

    iget v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curFrame:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public getMeta()Lorg/jcodec/common/DemuxerTrackMeta;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public gotoFrame(J)Z
    .locals 0

    long-to-int p2, p1

    iput p2, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->_seekToFrame:I

    const/4 p1, 0x1

    return p1
.end method

.method public gotoSyncFrame(J)Z
    .locals 5

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->sync:[I

    array-length v1, v1

    const/4 v2, 0x1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->sync:[I

    aget v1, v1, v0

    int-to-long v3, v1

    cmp-long v1, v3, p1

    if-lez v1, :cond_0

    iget-object p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->sync:[I

    sub-int/2addr v0, v2

    aget p1, p1, v0

    iput p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->_seekToFrame:I

    return v2

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->sync:[I

    iget-object p2, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->sync:[I

    array-length p2, p2

    sub-int/2addr p2, v2

    aget p1, p1, p2

    iput p1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->_seekToFrame:I

    return v2
.end method

.method public nextFrame()Lorg/jcodec/common/model/Packet;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->seekToFrame()V

    iget v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curFrame:I

    iget-object v1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->fsizes:[I

    array-length v1, v1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->fsizes:[I

    iget v1, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->curFrame:I

    aget v0, v0, v1

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->_nextFrame(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/Packet;

    move-result-object v0

    return-object v0
.end method

.method protected reset()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->source:Lorg/jcodec/common/io/SeekableByteChannel;

    const-wide/16 v1, 0x0

    invoke-interface {v0, v1, v2}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    return-void
.end method

.method public seek(D)V
    .locals 0

    new-instance p1, Lorg/jcodec/api/NotSupportedException;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/String;

    invoke-direct {p1, p2}, Lorg/jcodec/api/NotSupportedException;-><init>([Ljava/lang/String;)V

    throw p1
.end method

.method protected skip(J)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MPSRandomAccessDemuxer$Stream;->source:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v1

    add-long/2addr v1, p1

    invoke-interface {v0, v1, v2}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    return-void
.end method
