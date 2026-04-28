.class public Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;
.super Ljava/lang/Object;
.source "FLVTrackDemuxer.java"

# interfaces
.implements Lorg/jcodec/common/SeekableDemuxerTrack;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/flv/FLVTrackDemuxer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FLVDemuxerTrack"
.end annotation


# instance fields
.field private codec:Lorg/jcodec/common/Codec;

.field private codecPrivate:[B

.field private curFrame:I

.field private demuxer:Lorg/jcodec/containers/flv/FLVTrackDemuxer;

.field private framePositions:Lorg/jcodec/common/LongArrayList;

.field private type:Lorg/jcodec/containers/flv/FLVTag$Type;


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/flv/FLVTrackDemuxer;Lorg/jcodec/containers/flv/FLVTag$Type;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lorg/jcodec/common/LongArrayList;->createLongArrayList()Lorg/jcodec/common/LongArrayList;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->framePositions:Lorg/jcodec/common/LongArrayList;

    iput-object p1, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->demuxer:Lorg/jcodec/containers/flv/FLVTrackDemuxer;

    iput-object p2, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->type:Lorg/jcodec/containers/flv/FLVTag$Type;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->access$000(Lorg/jcodec/containers/flv/FLVTrackDemuxer;Lorg/jcodec/containers/flv/FLVTag$Type;Z)Lorg/jcodec/containers/flv/FLVTag;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getTagHeader()Lorg/jcodec/containers/flv/FLVTag$TagHeader;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag$TagHeader;->getCodec()Lorg/jcodec/common/Codec;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->codec:Lorg/jcodec/common/Codec;

    return-void
.end method

.method private toPacket(Lorg/jcodec/containers/flv/FLVTag;)Lorg/jcodec/common/model/Packet;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public getCurFrame()J
    .locals 2

    iget v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->curFrame:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public getMeta()Lorg/jcodec/common/DemuxerTrackMeta;
    .locals 11

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->type:Lorg/jcodec/containers/flv/FLVTag$Type;

    sget-object v1, Lorg/jcodec/containers/flv/FLVTag$Type;->VIDEO:Lorg/jcodec/containers/flv/FLVTag$Type;

    if-ne v0, v1, :cond_0

    sget-object v0, Lorg/jcodec/common/TrackType;->VIDEO:Lorg/jcodec/common/TrackType;

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/jcodec/common/TrackType;->AUDIO:Lorg/jcodec/common/TrackType;

    :goto_0
    move-object v2, v0

    new-instance v0, Lorg/jcodec/common/DemuxerTrackMeta;

    iget-object v3, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->codec:Lorg/jcodec/common/Codec;

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    iget-object v1, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->codecPrivate:[B

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v10}, Lorg/jcodec/common/DemuxerTrackMeta;-><init>(Lorg/jcodec/common/TrackType;Lorg/jcodec/common/Codec;D[IILjava/nio/ByteBuffer;Lorg/jcodec/common/VideoCodecMeta;Lorg/jcodec/common/AudioCodecMeta;)V

    return-object v0
.end method

.method public gotoFrame(J)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->framePositions:Lorg/jcodec/common/LongArrayList;

    invoke-virtual {v0}, Lorg/jcodec/common/LongArrayList;->size()I

    move-result v0

    int-to-long v0, v0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->demuxer:Lorg/jcodec/containers/flv/FLVTrackDemuxer;

    iget-object v1, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->framePositions:Lorg/jcodec/common/LongArrayList;

    long-to-int p2, p1

    invoke-virtual {v1, p2}, Lorg/jcodec/common/LongArrayList;->get(I)J

    move-result-wide p1

    invoke-static {v0, p1, p2}, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->access$200(Lorg/jcodec/containers/flv/FLVTrackDemuxer;J)V

    const/4 p1, 0x1

    return p1
.end method

.method public gotoSyncFrame(J)Z
    .locals 0

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method

.method public nextFrame()Lorg/jcodec/common/model/Packet;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->demuxer:Lorg/jcodec/containers/flv/FLVTrackDemuxer;

    iget-object v1, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->type:Lorg/jcodec/containers/flv/FLVTag$Type;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->access$000(Lorg/jcodec/containers/flv/FLVTrackDemuxer;Lorg/jcodec/containers/flv/FLVTag$Type;Z)Lorg/jcodec/containers/flv/FLVTag;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->framePositions:Lorg/jcodec/common/LongArrayList;

    invoke-virtual {v0}, Lorg/jcodec/containers/flv/FLVTag;->getPosition()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lorg/jcodec/common/LongArrayList;->add(J)V

    invoke-direct {p0, v0}, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->toPacket(Lorg/jcodec/containers/flv/FLVTag;)Lorg/jcodec/common/model/Packet;

    move-result-object v0

    return-object v0
.end method

.method public pickFrame()Lorg/jcodec/common/model/Packet;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->demuxer:Lorg/jcodec/containers/flv/FLVTrackDemuxer;

    iget-object v1, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->type:Lorg/jcodec/containers/flv/FLVTag$Type;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->access$000(Lorg/jcodec/containers/flv/FLVTrackDemuxer;Lorg/jcodec/containers/flv/FLVTag$Type;Z)Lorg/jcodec/containers/flv/FLVTag;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->toPacket(Lorg/jcodec/containers/flv/FLVTag;)Lorg/jcodec/common/model/Packet;

    move-result-object v0

    return-object v0
.end method

.method public prevFrame()Lorg/jcodec/common/model/Packet;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->demuxer:Lorg/jcodec/containers/flv/FLVTrackDemuxer;

    iget-object v1, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->type:Lorg/jcodec/containers/flv/FLVTag$Type;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->access$100(Lorg/jcodec/containers/flv/FLVTrackDemuxer;Lorg/jcodec/containers/flv/FLVTag$Type;Z)Lorg/jcodec/containers/flv/FLVTag;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->toPacket(Lorg/jcodec/containers/flv/FLVTag;)Lorg/jcodec/common/model/Packet;

    move-result-object v0

    return-object v0
.end method

.method public seek(D)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTrackDemuxer$FLVDemuxerTrack;->demuxer:Lorg/jcodec/containers/flv/FLVTrackDemuxer;

    invoke-static {v0, p1, p2}, Lorg/jcodec/containers/flv/FLVTrackDemuxer;->access$300(Lorg/jcodec/containers/flv/FLVTrackDemuxer;D)V

    return-void
.end method
