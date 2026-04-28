.class public abstract Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;
.super Ljava/lang/Object;
.source "MPSDemuxer.java"

# interfaces
.implements Lorg/jcodec/containers/mps/MPEGDemuxer$MPEGDemuxerTrack;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/MPSDemuxer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "BaseTrack"
.end annotation


# instance fields
.field protected _pending:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mps/PESPacket;",
            ">;"
        }
    .end annotation
.end field

.field protected demuxer:Lorg/jcodec/containers/mps/MPSDemuxer;

.field protected streamId:I


# direct methods
.method public constructor <init>(Lorg/jcodec/containers/mps/MPSDemuxer;ILorg/jcodec/containers/mps/PESPacket;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;->_pending:Ljava/util/List;

    iput-object p1, p0, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;->demuxer:Lorg/jcodec/containers/mps/MPSDemuxer;

    iput p2, p0, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;->streamId:I

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public getPending()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mps/PESPacket;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;->_pending:Ljava/util/List;

    return-object v0
.end method

.method public getSid()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;->streamId:I

    return v0
.end method

.method public ignore()V
    .locals 3

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;->_pending:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mps/PESPacket;

    iget-object v2, p0, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;->demuxer:Lorg/jcodec/containers/mps/MPSDemuxer;

    iget-object v1, v1, Lorg/jcodec/containers/mps/PESPacket;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v1}, Lorg/jcodec/containers/mps/MPSDemuxer;->putBack(Ljava/nio/ByteBuffer;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;->_pending:Ljava/util/List;

    return-void
.end method

.method public pending(Lorg/jcodec/containers/mps/PESPacket;)V
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;->_pending:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDemuxer$BaseTrack;->demuxer:Lorg/jcodec/containers/mps/MPSDemuxer;

    iget-object p1, p1, Lorg/jcodec/containers/mps/PESPacket;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Lorg/jcodec/containers/mps/MPSDemuxer;->putBack(Ljava/nio/ByteBuffer;)V

    :goto_0
    return-void
.end method
