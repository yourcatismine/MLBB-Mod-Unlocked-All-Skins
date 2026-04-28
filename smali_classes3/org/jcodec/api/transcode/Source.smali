.class public interface abstract Lorg/jcodec/api/transcode/Source;
.super Ljava/lang/Object;
.source "Source.java"


# virtual methods
.method public abstract finish()V
.end method

.method public abstract getAudioCodecMeta()Lorg/jcodec/common/AudioCodecMeta;
.end method

.method public abstract getNextAudioFrame()Lorg/jcodec/api/transcode/AudioFrameWithPacket;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getNextVideoFrame()Lorg/jcodec/api/transcode/VideoFrameWithPacket;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getVideoCodecMeta()Lorg/jcodec/common/VideoCodecMeta;
.end method

.method public abstract haveAudio()Z
.end method

.method public abstract init(Lorg/jcodec/api/transcode/PixelStore;)V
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

.method public abstract seekFrames(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract setOption(Lorg/jcodec/api/transcode/Options;Ljava/lang/Object;)V
.end method
