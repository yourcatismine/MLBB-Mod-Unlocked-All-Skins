.class public interface abstract Lorg/jcodec/containers/mps/MPEGDemuxer$MPEGDemuxerTrack;
.super Ljava/lang/Object;
.source "MPEGDemuxer.java"

# interfaces
.implements Lorg/jcodec/common/DemuxerTrack;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/MPEGDemuxer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "MPEGDemuxerTrack"
.end annotation


# virtual methods
.method public abstract getMeta()Lorg/jcodec/common/DemuxerTrackMeta;
.end method

.method public abstract getPending()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mps/PESPacket;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getSid()I
.end method

.method public abstract ignore()V
.end method

.method public abstract nextFrameWithBuffer(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/Packet;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
