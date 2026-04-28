.class public Lcom/ss/bytertc/engine/type/LocalAudioStats;
.super Ljava/lang/Object;
.source "LocalAudioStats.java"


# instance fields
.field public audioLossRate:F

.field public numChannels:I

.field public recordSampleRate:I

.field public rtt:I

.field public sendKBitrate:F

.field public sentSampleRate:I

.field public statsInterval:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/ss/bytertc/engine/InternalLocalAudioStats;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalAudioStats;->audioLossRate:F

    iput v0, p0, Lcom/ss/bytertc/engine/type/LocalAudioStats;->audioLossRate:F

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalAudioStats;->sendKBitrate:I

    int-to-float v0, v0

    iput v0, p0, Lcom/ss/bytertc/engine/type/LocalAudioStats;->sendKBitrate:F

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalAudioStats;->recordSampleRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/LocalAudioStats;->recordSampleRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalAudioStats;->statsInterval:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/LocalAudioStats;->statsInterval:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalAudioStats;->rtt:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/LocalAudioStats;->rtt:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalAudioStats;->numChannels:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/LocalAudioStats;->numChannels:I

    iget p1, p1, Lcom/ss/bytertc/engine/InternalLocalAudioStats;->sentSampleRate:I

    iput p1, p0, Lcom/ss/bytertc/engine/type/LocalAudioStats;->sentSampleRate:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LocalAudioStats{audioLossRate=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ss/bytertc/engine/type/LocalAudioStats;->audioLossRate:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "\', sendKBitrate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/LocalAudioStats;->sendKBitrate:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "\', recordSampleRate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/LocalAudioStats;->recordSampleRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', rtt=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/LocalAudioStats;->rtt:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', numChannels=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/LocalAudioStats;->numChannels:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', sentSampleRate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/LocalAudioStats;->sentSampleRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
