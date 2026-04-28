.class public Lorg/jcodec/api/transcode/AudioFrameWithPacket;
.super Ljava/lang/Object;
.source "AudioFrameWithPacket.java"


# instance fields
.field private audio:Lorg/jcodec/common/model/AudioBuffer;

.field private packet:Lorg/jcodec/common/model/Packet;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/model/AudioBuffer;Lorg/jcodec/common/model/Packet;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/api/transcode/AudioFrameWithPacket;->audio:Lorg/jcodec/common/model/AudioBuffer;

    iput-object p2, p0, Lorg/jcodec/api/transcode/AudioFrameWithPacket;->packet:Lorg/jcodec/common/model/Packet;

    return-void
.end method


# virtual methods
.method public getAudio()Lorg/jcodec/common/model/AudioBuffer;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/AudioFrameWithPacket;->audio:Lorg/jcodec/common/model/AudioBuffer;

    return-object v0
.end method

.method public getPacket()Lorg/jcodec/common/model/Packet;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/transcode/AudioFrameWithPacket;->packet:Lorg/jcodec/common/model/Packet;

    return-object v0
.end method
