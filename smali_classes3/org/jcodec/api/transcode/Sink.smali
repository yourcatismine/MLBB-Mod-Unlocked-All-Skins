.class public interface abstract Lorg/jcodec/api/transcode/Sink;
.super Ljava/lang/Object;
.source "Sink.java"


# virtual methods
.method public abstract finish()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getInputColor()Lorg/jcodec/common/model/ColorSpace;
.end method

.method public abstract init()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract isAudio()Z
.end method

.method public abstract isVideo()Z
.end method

.method public abstract outputAudioFrame(Lorg/jcodec/api/transcode/AudioFrameWithPacket;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract outputVideoFrame(Lorg/jcodec/api/transcode/VideoFrameWithPacket;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract setOption(Lorg/jcodec/api/transcode/Options;Ljava/lang/Object;)V
.end method
