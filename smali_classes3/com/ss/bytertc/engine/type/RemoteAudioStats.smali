.class public Lcom/ss/bytertc/engine/type/RemoteAudioStats;
.super Ljava/lang/Object;
.source "RemoteAudioStats.java"


# instance fields
.field public audioLossRate:F

.field public concealedSamples:I

.field public concealmentEvent:I

.field public decDuration:I

.field public decSampleRate:I

.field public e2eDelay:J

.field public frozenRate:I

.field public jitterBufferDelay:I

.field public numChannels:I

.field public playoutSampleRate:I

.field public quality:I

.field public receivedKBitrate:F

.field public receivedSampleRate:I

.field public rtt:I

.field public stallCount:I

.field public stallDuration:I

.field public statsInterval:I

.field public total_rtt:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/ss/bytertc/engine/InternalRemoteAudioStats;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->audioLossRate:F

    iput v0, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->audioLossRate:F

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->receivedKBitrate:I

    int-to-float v0, v0

    iput v0, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->receivedKBitrate:F

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->stallCount:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->stallCount:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->stallDuration:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->stallDuration:I

    iget-wide v0, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->e2eDelay:J

    iput-wide v0, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->e2eDelay:J

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->playoutSampleRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->playoutSampleRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->statsInterval:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->statsInterval:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->rtt:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->rtt:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->total_rtt:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->total_rtt:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->quality:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->quality:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->jitterBufferDelay:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->jitterBufferDelay:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->numChannels:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->numChannels:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->receivedSampleRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->receivedSampleRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->frozenRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->frozenRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->concealedSamples:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->concealedSamples:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->concealmentEvent:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->concealmentEvent:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->decSampleRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->decSampleRate:I

    iget p1, p1, Lcom/ss/bytertc/engine/InternalRemoteAudioStats;->decDuration:I

    iput p1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->decDuration:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RemoteAudioStats{audioLossRate=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->audioLossRate:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "\', receivedKBitrate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->receivedKBitrate:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "\', stallCount=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->stallCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', stallDuration=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->stallDuration:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', playoutSampleRate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->playoutSampleRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', e2eDelay=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->e2eDelay:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\', rtt=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->rtt:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', quality=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->quality:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', jitterBufferDelay=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->jitterBufferDelay:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', numChannels=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->numChannels:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', receivedSampleRate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->receivedSampleRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', frozenRate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->frozenRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', concealedSamples=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->concealedSamples:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', concealmentEvent=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->concealmentEvent:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', decSampleRate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->decSampleRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', decDuration=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->decDuration:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', total_rtt=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/type/RemoteAudioStats;->total_rtt:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
