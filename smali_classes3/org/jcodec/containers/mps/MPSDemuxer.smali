.class public Lorg/jcodec/containers/mps/MPSDemuxer;
.super Lorg/jcodec/codecs/mpeg12/SegmentReader;
.source "MPSDemuxer.java"

# interfaces
.implements Lorg/jcodec/containers/mps/MPEGDemuxer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/mps/MPSDemuxer$AACTrack;,
        Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;,
        Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;,
        Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;
    }
.end annotation


# static fields
.field private static final BUFFER_SIZE:I = 0x100000


# instance fields
.field private bufPool:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private channel:Ljava/nio/channels/ReadableByteChannel;

.field private streams:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/nio/channels/ReadableByteChannel;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x1000

    invoke-direct {p0, p1, v0}, Lorg/jcodec/codecs/mpeg12/SegmentReader;-><init>(Ljava/nio/channels/ReadableByteChannel;I)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->streams:Ljava/util/Map;

    iput-object p1, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->channel:Ljava/nio/channels/ReadableByteChannel;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->bufPool:Ljava/util/List;

    invoke-virtual {p0}, Lorg/jcodec/containers/mps/MPSDemuxer;->findStreams()V

    return-void
.end method

.method static synthetic access$000(Lorg/jcodec/containers/mps/MPSDemuxer;Lorg/jcodec/containers/mps/PESPacket;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDemuxer;->addToStream(Lorg/jcodec/containers/mps/PESPacket;)V

    return-void
.end method

.method private addToStream(Lorg/jcodec/containers/mps/PESPacket;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->streams:Ljava/util/Map;

    iget v1, p1, Lorg/jcodec/containers/mps/PESPacket;->streamId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;

    if-nez v0, :cond_2

    iget-object v0, p1, Lorg/jcodec/containers/mps/PESPacket;->data:Ljava/nio/ByteBuffer;

    invoke-direct {p0, v0}, Lorg/jcodec/containers/mps/MPSDemuxer;->isMPEG(Ljava/nio/ByteBuffer;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;

    iget v1, p1, Lorg/jcodec/containers/mps/PESPacket;->streamId:I

    invoke-direct {v0, p0, v1, p1}, Lorg/jcodec/containers/mps/MPSDemuxer$MPEGTrack;-><init>(Lorg/jcodec/containers/mps/MPSDemuxer;ILorg/jcodec/containers/mps/PESPacket;)V

    goto :goto_0

    :cond_0
    iget-object v0, p1, Lorg/jcodec/containers/mps/PESPacket;->data:Ljava/nio/ByteBuffer;

    invoke-direct {p0, v0}, Lorg/jcodec/containers/mps/MPSDemuxer;->isAAC(Ljava/nio/ByteBuffer;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Lorg/jcodec/containers/mps/MPSDemuxer$AACTrack;

    iget v1, p1, Lorg/jcodec/containers/mps/PESPacket;->streamId:I

    invoke-direct {v0, p0, v1, p1}, Lorg/jcodec/containers/mps/MPSDemuxer$AACTrack;-><init>(Lorg/jcodec/containers/mps/MPSDemuxer;ILorg/jcodec/containers/mps/PESPacket;)V

    goto :goto_0

    :cond_1
    new-instance v0, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;

    iget v1, p1, Lorg/jcodec/containers/mps/PESPacket;->streamId:I

    invoke-direct {v0, p0, v1, p1}, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;-><init>(Lorg/jcodec/containers/mps/MPSDemuxer;ILorg/jcodec/containers/mps/PESPacket;)V

    :goto_0
    iget-object v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->streams:Ljava/util/Map;

    iget p1, p1, Lorg/jcodec/containers/mps/PESPacket;->streamId:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    invoke-virtual {v0, p1}, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;->pending(Lorg/jcodec/containers/mps/PESPacket;)V

    :goto_1
    return-void
.end method

.method private isAAC(Ljava/nio/ByteBuffer;)Z
    .locals 0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/codecs/aac/ADTSParser;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/aac/ADTSParser$Header;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isMPEG(Ljava/nio/ByteBuffer;)Z
    .locals 9

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :cond_0
    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_9

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v5

    const/16 v5, 0x100

    if-lt v0, v5, :cond_0

    const/16 v7, 0x1b8

    if-le v0, v7, :cond_1

    goto :goto_0

    :cond_1
    const/16 v8, 0x1b0

    if-lt v0, v8, :cond_4

    if-gt v0, v7, :cond_4

    if-eqz v3, :cond_2

    const/16 v5, 0x1b5

    if-eq v0, v5, :cond_2

    const/16 v5, 0x1b2

    if-ne v0, v5, :cond_9

    :cond_2
    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    add-int/lit8 v4, v4, 0x5

    goto :goto_0

    :cond_4
    if-ne v0, v5, :cond_6

    if-eqz v2, :cond_5

    goto :goto_1

    :cond_5
    const/4 v3, 0x1

    goto :goto_0

    :cond_6
    if-le v0, v5, :cond_0

    if-ge v0, v8, :cond_0

    if-nez v3, :cond_7

    goto :goto_1

    :cond_7
    if-nez v2, :cond_8

    add-int/lit8 v4, v4, 0x32

    const/4 v2, 0x1

    :cond_8
    add-int/2addr v4, v6

    goto :goto_0

    :cond_9
    :goto_1
    const/16 p1, 0x32

    if-le v4, p1, :cond_a

    const/4 v1, 0x1

    :cond_a
    return v1
.end method

.method public static probe(Ljava/nio/ByteBuffer;)I
    .locals 14

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :cond_0
    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v8

    const/4 v9, 0x3

    const/4 v10, 0x1

    if-eqz v8, :cond_15

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v8

    and-int/lit16 v8, v8, 0xff

    if-lt v3, v9, :cond_1

    add-int/lit8 v4, v4, 0x1

    :cond_1
    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v1, v8

    if-eqz v5, :cond_3

    new-array v5, v10, [I

    aput v8, v5, v2

    invoke-static {v5}, Lorg/jcodec/common/io/NIOUtils;->asByteBufferInt([I)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-static {v5}, Lorg/jcodec/codecs/h264/io/model/NALUnit;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/NALUnit;

    move-result-object v5

    iget-object v8, v5, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-eqz v8, :cond_2

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    const/4 v5, 0x0

    :cond_3
    if-eqz v6, :cond_4

    if-ne v1, v10, :cond_4

    const/4 v5, 0x1

    goto :goto_0

    :cond_4
    const/16 v8, 0x100

    if-lt v1, v8, :cond_0

    const/16 v11, 0x1ff

    if-le v1, v11, :cond_5

    goto :goto_0

    :cond_5
    const/16 v11, 0x1ba

    if-lt v1, v11, :cond_6

    invoke-static {v1}, Lorg/jcodec/containers/mps/MPSUtils;->videoMarker(I)Z

    move-result v6

    goto :goto_0

    :cond_6
    if-nez v6, :cond_7

    goto :goto_0

    :cond_7
    const/16 v11, 0x1b8

    const/16 v12, 0x1b0

    const/4 v13, 0x2

    if-eqz v3, :cond_12

    if-eq v3, v10, :cond_e

    if-eq v3, v13, :cond_c

    if-le v3, v9, :cond_8

    if-ge v4, v10, :cond_8

    add-int/lit8 v7, v7, 0x1

    :cond_8
    add-int/lit8 v4, v3, -0x1

    add-int/lit16 v11, v1, -0x100

    if-ne v4, v11, :cond_a

    add-int/lit8 v11, v11, 0x2

    move v3, v11

    :cond_9
    const/4 v4, 0x0

    goto :goto_2

    :cond_a
    if-eq v1, v8, :cond_b

    if-lt v1, v12, :cond_9

    :cond_b
    const/4 v4, 0x0

    const/4 v8, 0x1

    goto :goto_4

    :cond_c
    const/16 v8, 0x101

    if-ne v1, v8, :cond_d

    const/4 v3, 0x3

    goto :goto_2

    :cond_d
    const/16 v8, 0x1b5

    if-eq v1, v8, :cond_f

    const/16 v8, 0x1b2

    if-ne v1, v8, :cond_11

    goto :goto_1

    :cond_e
    if-ne v1, v8, :cond_10

    :cond_f
    :goto_1
    const/4 v3, 0x2

    :goto_2
    const/4 v8, 0x0

    goto :goto_4

    :cond_10
    if-lt v1, v12, :cond_11

    if-gt v1, v11, :cond_11

    goto :goto_3

    :cond_11
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_12
    if-lt v1, v12, :cond_13

    if-gt v1, v11, :cond_13

    :goto_3
    const/4 v3, 0x1

    goto :goto_2

    :cond_13
    if-ne v1, v8, :cond_14

    goto :goto_1

    :cond_14
    const/4 v3, 0x0

    goto :goto_2

    :goto_4
    if-eqz v8, :cond_0

    :cond_15
    invoke-static {v0}, Lorg/jcodec/containers/mps/MPSDemuxer;->rateSeq(Ljava/util/List;)I

    move-result p0

    if-lt v3, v9, :cond_16

    const/16 v0, 0x64

    add-int/2addr v7, v10

    div-int v2, v0, v7

    :cond_16
    invoke-static {p0, v2}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static rateSeq(Ljava/util/List;)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jcodec/codecs/h264/io/model/NALUnit;",
            ">;)I"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jcodec/codecs/h264/io/model/NALUnit;

    sget-object v5, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->SPS:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    iget-object v6, v4, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    const/4 v7, 0x1

    if-ne v5, v6, :cond_2

    if-eqz v1, :cond_1

    if-nez v3, :cond_1

    add-int/lit8 v0, v0, -0x1e

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1e

    :goto_1
    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    sget-object v5, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->PPS:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    iget-object v6, v4, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne v5, v6, :cond_5

    if-eqz v2, :cond_3

    if-nez v3, :cond_3

    add-int/lit8 v0, v0, -0x1e

    :cond_3
    if-eqz v1, :cond_4

    add-int/lit8 v0, v0, 0x14

    :cond_4
    const/4 v2, 0x1

    goto :goto_0

    :cond_5
    sget-object v5, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    iget-object v6, v4, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-eq v5, v6, :cond_6

    sget-object v5, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->NON_IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne v5, v4, :cond_0

    :cond_6
    if-nez v3, :cond_7

    add-int/lit8 v0, v0, 0x14

    :cond_7
    const/4 v3, 0x1

    goto :goto_0

    :cond_8
    return v0
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->channel:Ljava/nio/channels/ReadableByteChannel;

    invoke-interface {v0}, Ljava/nio/channels/ReadableByteChannel;->close()V

    return-void
.end method

.method protected findStreams()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_0

    iget-object v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->streams:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x5

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->streams:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_1

    :cond_0
    invoke-virtual {p0}, Lorg/jcodec/containers/mps/MPSDemuxer;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/jcodec/containers/mps/MPSDemuxer;->nextPacket(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/PESPacket;

    move-result-object v1

    if-nez v1, :cond_2

    :cond_1
    return-void

    :cond_2
    invoke-direct {p0, v1}, Lorg/jcodec/containers/mps/MPSDemuxer;->addToStream(Lorg/jcodec/containers/mps/PESPacket;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public getAudioTracks()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mps/MPEGDemuxer$MPEGDemuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->streams:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;

    iget v3, v2, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;->streamId:I

    invoke-static {v3}, Lorg/jcodec/containers/mps/MPSUtils;->audioStream(I)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getBuffer()Ljava/nio/ByteBuffer;
    .locals 3

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->bufPool:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->bufPool:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    iget-object v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->bufPool:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    monitor-exit v0

    return-object v1

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/high16 v0, 0x100000

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public getTracks()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mps/MPEGDemuxer$MPEGDemuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->streams:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getVideoTracks()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mps/MPEGDemuxer$MPEGDemuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->streams:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;

    iget v3, v2, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;->streamId:I

    invoke-static {v3}, Lorg/jcodec/containers/mps/MPSUtils;->videoStream(I)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public nextPacket(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/PESPacket;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    :cond_0
    iget v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->curMarker:I

    invoke-static {v0}, Lorg/jcodec/containers/mps/MPSUtils;->psMarker(I)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lorg/jcodec/containers/mps/MPSDemuxer;->skipToMarker()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p0, p1}, Lorg/jcodec/containers/mps/MPSDemuxer;->readToNextMarker(Ljava/nio/ByteBuffer;)Z

    invoke-virtual {p0}, Lorg/jcodec/containers/mps/MPSDemuxer;->curPos()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lorg/jcodec/containers/mps/MPSUtils;->readPESHeader(Ljava/nio/ByteBuffer;J)Lorg/jcodec/containers/mps/PESPacket;

    move-result-object v1

    iget v2, v1, Lorg/jcodec/containers/mps/PESPacket;->length:I

    if-nez v2, :cond_2

    :goto_0
    iget v2, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->curMarker:I

    invoke-static {v2}, Lorg/jcodec/containers/mps/MPSUtils;->psMarker(I)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {p0, p1}, Lorg/jcodec/containers/mps/MPSDemuxer;->readToNextMarker(Ljava/nio/ByteBuffer;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    :cond_2
    iget v2, v1, Lorg/jcodec/containers/mps/PESPacket;->length:I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    sub-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x6

    invoke-virtual {p0, p1, v2}, Lorg/jcodec/containers/mps/MPSDemuxer;->read(Ljava/nio/ByteBuffer;I)Z

    :cond_3
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    iput-object v0, v1, Lorg/jcodec/containers/mps/PESPacket;->data:Ljava/nio/ByteBuffer;

    return-object v1
.end method

.method public putBack(Ljava/nio/ByteBuffer;)V
    .locals 2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->bufPool:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->bufPool:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public reset()V
    .locals 2

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer;->streams:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;

    iget-object v1, v1, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;->_pending:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    goto :goto_0

    :cond_0
    return-void
.end method
