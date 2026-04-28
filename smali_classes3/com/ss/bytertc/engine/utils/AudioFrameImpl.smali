.class public Lcom/ss/bytertc/engine/utils/AudioFrameImpl;
.super Ljava/lang/Object;
.source "AudioFrameImpl.java"

# interfaces
.implements Lcom/ss/bytertc/engine/utils/IAudioFrame;


# instance fields
.field private byteBuffer:Ljava/nio/ByteBuffer;

.field private channel:Lcom/ss/bytertc/engine/data/AudioChannel;

.field private frameType:Lcom/ss/bytertc/engine/data/AudioFrameType;

.field private sampleRate:Lcom/ss/bytertc/engine/data/AudioSampleRate;

.field private samples_per_channel:I

.field private timestamp:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->byteBuffer:Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->samples_per_channel:I

    sget-object v0, Lcom/ss/bytertc/engine/data/AudioFrameType;->FRAME_TYPE_PCM16:Lcom/ss/bytertc/engine/data/AudioFrameType;

    iput-object v0, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->frameType:Lcom/ss/bytertc/engine/data/AudioFrameType;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->timestamp:J

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;ILcom/ss/bytertc/engine/data/AudioSampleRate;Lcom/ss/bytertc/engine/data/AudioChannel;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->byteBuffer:Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->samples_per_channel:I

    sget-object v0, Lcom/ss/bytertc/engine/data/AudioFrameType;->FRAME_TYPE_PCM16:Lcom/ss/bytertc/engine/data/AudioFrameType;

    iput-object v0, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->frameType:Lcom/ss/bytertc/engine/data/AudioFrameType;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->timestamp:J

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->byteBuffer:Ljava/nio/ByteBuffer;

    iput p2, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->samples_per_channel:I

    iput-object p3, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->sampleRate:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    iput-object p4, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->channel:Lcom/ss/bytertc/engine/data/AudioChannel;

    return-void
.end method

.method public constructor <init>([BILcom/ss/bytertc/engine/data/AudioSampleRate;Lcom/ss/bytertc/engine/data/AudioChannel;)V
    .locals 0

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;-><init>(Ljava/nio/ByteBuffer;ILcom/ss/bytertc/engine/data/AudioSampleRate;Lcom/ss/bytertc/engine/data/AudioChannel;)V

    return-void
.end method


# virtual methods
.method public channel()Lcom/ss/bytertc/engine/data/AudioChannel;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->channel:Lcom/ss/bytertc/engine/data/AudioChannel;

    return-object v0
.end method

.method public data_size()I
    .locals 2

    iget v0, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->samples_per_channel:I

    iget-object v1, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->channel:Lcom/ss/bytertc/engine/data/AudioChannel;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/data/AudioChannel;->value()I

    move-result v1

    mul-int v0, v0, v1

    mul-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public frame_type()Lcom/ss/bytertc/engine/data/AudioFrameType;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->frameType:Lcom/ss/bytertc/engine/data/AudioFrameType;

    return-object v0
.end method

.method public getDataBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->byteBuffer:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public release()V
    .locals 0

    return-void
.end method

.method public sample_rate()Lcom/ss/bytertc/engine/data/AudioSampleRate;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->sampleRate:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    return-object v0
.end method

.method public timestamp_us()J
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;->timestamp:J

    return-wide v0
.end method
