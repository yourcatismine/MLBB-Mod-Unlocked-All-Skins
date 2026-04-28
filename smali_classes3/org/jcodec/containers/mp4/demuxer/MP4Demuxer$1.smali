.class final Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer$1;
.super Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;
.source "MP4Demuxer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;->createRawMP4Demuxer(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V

    return-void
.end method


# virtual methods
.method protected newTrack(Lorg/jcodec/containers/mp4/boxes/TrakBox;)Lorg/jcodec/containers/mp4/demuxer/AbstractMP4DemuxerTrack;
    .locals 3

    new-instance v0, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;

    iget-object v1, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer$1;->movie:Lorg/jcodec/containers/mp4/boxes/MovieBox;

    iget-object v2, p0, Lorg/jcodec/containers/mp4/demuxer/MP4Demuxer$1;->input:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-direct {v0, v1, p1, v2}, Lorg/jcodec/containers/mp4/demuxer/MP4DemuxerTrack;-><init>(Lorg/jcodec/containers/mp4/boxes/MovieBox;Lorg/jcodec/containers/mp4/boxes/TrakBox;Lorg/jcodec/common/io/SeekableByteChannel;)V

    return-object v0
.end method
