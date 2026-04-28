.class public interface abstract Lorg/jcodec/common/Demuxer;
.super Ljava/lang/Object;
.source "Demuxer.java"

# interfaces
.implements Ljava/io/Closeable;


# virtual methods
.method public abstract getAudioTracks()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getTracks()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getVideoTracks()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation
.end method
