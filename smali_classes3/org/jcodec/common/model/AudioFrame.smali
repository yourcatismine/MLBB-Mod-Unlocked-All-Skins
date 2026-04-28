.class public Lorg/jcodec/common/model/AudioFrame;
.super Lorg/jcodec/common/model/AudioBuffer;
.source "AudioFrame.java"


# instance fields
.field private duration:J

.field private frameNo:I

.field private pts:J

.field private timescale:J


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;Lorg/jcodec/common/AudioFormat;IJJJI)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/jcodec/common/model/AudioBuffer;-><init>(Ljava/nio/ByteBuffer;Lorg/jcodec/common/AudioFormat;I)V

    iput-wide p4, p0, Lorg/jcodec/common/model/AudioFrame;->pts:J

    iput-wide p6, p0, Lorg/jcodec/common/model/AudioFrame;->duration:J

    iput-wide p8, p0, Lorg/jcodec/common/model/AudioFrame;->timescale:J

    iput p10, p0, Lorg/jcodec/common/model/AudioFrame;->frameNo:I

    return-void
.end method


# virtual methods
.method public getDuration()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/common/model/AudioFrame;->duration:J

    return-wide v0
.end method

.method public getFrameNo()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/model/AudioFrame;->frameNo:I

    return v0
.end method

.method public getPts()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/common/model/AudioFrame;->pts:J

    return-wide v0
.end method

.method public getTimescale()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/common/model/AudioFrame;->timescale:J

    return-wide v0
.end method
