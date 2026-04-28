.class public Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;
.super Ljava/lang/Object;
.source "MKVMuxerTrack.java"

# interfaces
.implements Lorg/jcodec/common/MuxerTrack;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack$MKVMuxerTrackType;
    }
.end annotation


# static fields
.field static final DEFAULT_TIMESCALE:I = 0x3b9aca00

.field static final MULTIPLIER:I = 0x3e8

.field static final NANOSECONDS_IN_A_MILISECOND:I = 0xf4240


# instance fields
.field public codecId:Ljava/lang/String;

.field private frameDuration:I

.field trackBlocks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mkv/boxes/MkvBlock;",
            ">;"
        }
    .end annotation
.end field

.field public trackNo:I

.field public type:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack$MKVMuxerTrackType;

.field public videoMeta:Lorg/jcodec/common/VideoCodecMeta;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->trackBlocks:Ljava/util/List;

    sget-object v0, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack$MKVMuxerTrackType;->VIDEO:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack$MKVMuxerTrackType;

    iput-object v0, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->type:Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack$MKVMuxerTrackType;

    return-void
.end method


# virtual methods
.method public addFrame(Lorg/jcodec/common/model/Packet;)V
    .locals 5

    iget v0, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->trackNo:I

    int-to-long v0, v0

    const/4 v2, 0x0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->keyFrame(JILjava/nio/ByteBuffer;)Lorg/jcodec/containers/mkv/boxes/MkvBlock;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Packet;->getPts()J

    move-result-wide v1

    const-wide/16 v3, 0x1

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lorg/jcodec/containers/mkv/boxes/MkvBlock;->absoluteTimecode:J

    iget-object p1, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->trackBlocks:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getTimescale()I
    .locals 1

    const v0, 0xf4240

    return v0
.end method

.method public getTrackNo()J
    .locals 2

    iget v0, p0, Lorg/jcodec/containers/mkv/muxer/MKVMuxerTrack;->trackNo:I

    int-to-long v0, v0

    return-wide v0
.end method
