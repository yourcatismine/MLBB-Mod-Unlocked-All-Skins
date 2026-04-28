.class public interface abstract Lorg/jcodec/api/transcode/PacketSink;
.super Ljava/lang/Object;
.source "PacketSink.java"


# virtual methods
.method public abstract outputAudioPacket(Lorg/jcodec/common/model/Packet;Lorg/jcodec/common/AudioCodecMeta;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract outputVideoPacket(Lorg/jcodec/common/model/Packet;Lorg/jcodec/common/VideoCodecMeta;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
