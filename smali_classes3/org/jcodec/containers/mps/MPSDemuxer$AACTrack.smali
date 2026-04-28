.class public Lorg/jcodec/containers/mps/MPSDemuxer$AACTrack;
.super Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;
.source "MPSDemuxer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/MPSDemuxer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AACTrack"
.end annotation


# instance fields
.field private audioStash:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/common/model/Packet;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mps/MPSDemuxer;ILorg/jcodec/containers/mps/PESPacket;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3}, Lorg/jcodec/containers/mps/MPSDemuxer$PlainTrack;-><init>(Lorg/jcodec/containers/mps/MPSDemuxer;ILorg/jcodec/containers/mps/PESPacket;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$AACTrack;->audioStash:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public nextFrame()Lorg/jcodec/common/model/Packet;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$AACTrack;->audioStash:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-virtual {p0, v1}, Lorg/jcodec/containers/mps/MPSDemuxer$AACTrack;->nextFrameWithBuffer(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/Packet;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/codecs/aac/ADTSParser;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/aac/ADTSParser$Header;

    move-result-object v3

    invoke-virtual {v0}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v4

    :cond_0
    :goto_0
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v3}, Lorg/jcodec/codecs/aac/ADTSParser$Header;->getSize()I

    move-result v6

    invoke-static {v2, v6}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-static {v0, v6}, Lorg/jcodec/common/model/Packet;->createPacketWithData(Lorg/jcodec/common/model/Packet;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/Packet;

    move-result-object v6

    invoke-virtual {v6}, Lorg/jcodec/common/model/Packet;->getTimescale()I

    move-result v7

    mul-int/lit16 v7, v7, 0x400

    sget-object v8, Lorg/jcodec/codecs/aac/AACConts;->AAC_SAMPLE_RATES:[I

    invoke-virtual {v3}, Lorg/jcodec/codecs/aac/ADTSParser$Header;->getSamplingIndex()I

    move-result v9

    aget v8, v8, v9

    div-int/2addr v7, v8

    int-to-long v7, v7

    invoke-virtual {v6, v7, v8}, Lorg/jcodec/common/model/Packet;->setDuration(J)V

    invoke-virtual {v6, v4, v5}, Lorg/jcodec/common/model/Packet;->setPts(J)V

    invoke-virtual {v6}, Lorg/jcodec/common/model/Packet;->getDuration()J

    move-result-wide v7

    add-long/2addr v4, v7

    iget-object v7, p0, Lorg/jcodec/containers/mps/MPSDemuxer$AACTrack;->audioStash:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/codecs/aac/ADTSParser;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/aac/ADTSParser$Header;

    move-result-object v3

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$AACTrack;->audioStash:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_2

    return-object v1

    :cond_2
    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$AACTrack;->audioStash:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/common/model/Packet;

    return-object v0
.end method
