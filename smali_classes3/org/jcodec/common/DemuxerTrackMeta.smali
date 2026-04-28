.class public Lorg/jcodec/common/DemuxerTrackMeta;
.super Ljava/lang/Object;
.source "DemuxerTrackMeta.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/common/DemuxerTrackMeta$Orientation;
    }
.end annotation


# instance fields
.field private audioCodecMeta:Lorg/jcodec/common/AudioCodecMeta;

.field private codec:Lorg/jcodec/common/Codec;

.field private codecPrivate:Ljava/nio/ByteBuffer;

.field private index:I

.field private orientation:Lorg/jcodec/common/DemuxerTrackMeta$Orientation;

.field private seekFrames:[I

.field private totalDuration:D

.field private totalFrames:I

.field private type:Lorg/jcodec/common/TrackType;

.field private videoCodecMeta:Lorg/jcodec/common/VideoCodecMeta;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/TrackType;Lorg/jcodec/common/Codec;D[IILjava/nio/ByteBuffer;Lorg/jcodec/common/VideoCodecMeta;Lorg/jcodec/common/AudioCodecMeta;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/common/DemuxerTrackMeta;->type:Lorg/jcodec/common/TrackType;

    iput-object p2, p0, Lorg/jcodec/common/DemuxerTrackMeta;->codec:Lorg/jcodec/common/Codec;

    iput-wide p3, p0, Lorg/jcodec/common/DemuxerTrackMeta;->totalDuration:D

    iput-object p5, p0, Lorg/jcodec/common/DemuxerTrackMeta;->seekFrames:[I

    iput p6, p0, Lorg/jcodec/common/DemuxerTrackMeta;->totalFrames:I

    iput-object p7, p0, Lorg/jcodec/common/DemuxerTrackMeta;->codecPrivate:Ljava/nio/ByteBuffer;

    iput-object p8, p0, Lorg/jcodec/common/DemuxerTrackMeta;->videoCodecMeta:Lorg/jcodec/common/VideoCodecMeta;

    iput-object p9, p0, Lorg/jcodec/common/DemuxerTrackMeta;->audioCodecMeta:Lorg/jcodec/common/AudioCodecMeta;

    sget-object p1, Lorg/jcodec/common/DemuxerTrackMeta$Orientation;->D_0:Lorg/jcodec/common/DemuxerTrackMeta$Orientation;

    iput-object p1, p0, Lorg/jcodec/common/DemuxerTrackMeta;->orientation:Lorg/jcodec/common/DemuxerTrackMeta$Orientation;

    return-void
.end method


# virtual methods
.method public getAudioCodecMeta()Lorg/jcodec/common/AudioCodecMeta;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/DemuxerTrackMeta;->audioCodecMeta:Lorg/jcodec/common/AudioCodecMeta;

    return-object v0
.end method

.method public getCodec()Lorg/jcodec/common/Codec;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/DemuxerTrackMeta;->codec:Lorg/jcodec/common/Codec;

    return-object v0
.end method

.method public getCodecPrivate()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/DemuxerTrackMeta;->codecPrivate:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getIndex()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/DemuxerTrackMeta;->index:I

    return v0
.end method

.method public getOrientation()Lorg/jcodec/common/DemuxerTrackMeta$Orientation;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/DemuxerTrackMeta;->orientation:Lorg/jcodec/common/DemuxerTrackMeta$Orientation;

    return-object v0
.end method

.method public getSeekFrames()[I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/DemuxerTrackMeta;->seekFrames:[I

    return-object v0
.end method

.method public getTotalDuration()D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/common/DemuxerTrackMeta;->totalDuration:D

    return-wide v0
.end method

.method public getTotalFrames()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/DemuxerTrackMeta;->totalFrames:I

    return v0
.end method

.method public getType()Lorg/jcodec/common/TrackType;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/DemuxerTrackMeta;->type:Lorg/jcodec/common/TrackType;

    return-object v0
.end method

.method public getVideoCodecMeta()Lorg/jcodec/common/VideoCodecMeta;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/DemuxerTrackMeta;->videoCodecMeta:Lorg/jcodec/common/VideoCodecMeta;

    return-object v0
.end method

.method public setOrientation(Lorg/jcodec/common/DemuxerTrackMeta$Orientation;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/common/DemuxerTrackMeta;->orientation:Lorg/jcodec/common/DemuxerTrackMeta$Orientation;

    return-void
.end method
