.class public Lorg/jcodec/api/PictureWithMetadata;
.super Ljava/lang/Object;
.source "PictureWithMetadata.java"


# instance fields
.field private duration:D

.field private orientation:Lorg/jcodec/common/DemuxerTrackMeta$Orientation;

.field private picture:Lorg/jcodec/common/model/Picture;

.field private timestamp:D


# direct methods
.method public constructor <init>(Lorg/jcodec/common/model/Picture;DD)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/api/PictureWithMetadata;->picture:Lorg/jcodec/common/model/Picture;

    iput-wide p2, p0, Lorg/jcodec/api/PictureWithMetadata;->timestamp:D

    iput-wide p4, p0, Lorg/jcodec/api/PictureWithMetadata;->duration:D

    sget-object p1, Lorg/jcodec/common/DemuxerTrackMeta$Orientation;->D_0:Lorg/jcodec/common/DemuxerTrackMeta$Orientation;

    iput-object p1, p0, Lorg/jcodec/api/PictureWithMetadata;->orientation:Lorg/jcodec/common/DemuxerTrackMeta$Orientation;

    return-void
.end method

.method public constructor <init>(Lorg/jcodec/common/model/Picture;DDLorg/jcodec/common/DemuxerTrackMeta$Orientation;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/api/PictureWithMetadata;->picture:Lorg/jcodec/common/model/Picture;

    iput-wide p2, p0, Lorg/jcodec/api/PictureWithMetadata;->timestamp:D

    iput-wide p4, p0, Lorg/jcodec/api/PictureWithMetadata;->duration:D

    iput-object p6, p0, Lorg/jcodec/api/PictureWithMetadata;->orientation:Lorg/jcodec/common/DemuxerTrackMeta$Orientation;

    return-void
.end method


# virtual methods
.method public getDuration()D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/api/PictureWithMetadata;->duration:D

    return-wide v0
.end method

.method public getOrientation()Lorg/jcodec/common/DemuxerTrackMeta$Orientation;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/PictureWithMetadata;->orientation:Lorg/jcodec/common/DemuxerTrackMeta$Orientation;

    return-object v0
.end method

.method public getPicture()Lorg/jcodec/common/model/Picture;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/PictureWithMetadata;->picture:Lorg/jcodec/common/model/Picture;

    return-object v0
.end method

.method public getTimestamp()D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/api/PictureWithMetadata;->timestamp:D

    return-wide v0
.end method
