.class public interface abstract Lorg/jcodec/api/transcode/PacketSource;
.super Ljava/lang/Object;
.source "PacketSource.java"


# virtual methods
.method public abstract inputAudioPacket()Lorg/jcodec/common/model/Packet;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract inputVideoPacket()Lorg/jcodec/common/model/Packet;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
