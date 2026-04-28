.class public interface abstract Lorg/jcodec/common/SeekableDemuxerTrack;
.super Ljava/lang/Object;
.source "SeekableDemuxerTrack.java"

# interfaces
.implements Lorg/jcodec/common/DemuxerTrack;


# virtual methods
.method public abstract getCurFrame()J
.end method

.method public abstract gotoFrame(J)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract gotoSyncFrame(J)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract seek(D)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
