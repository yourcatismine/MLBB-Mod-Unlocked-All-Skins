.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RemoteVideoStats"
.end annotation


# instance fields
.field public decoderOutputFrameRate:I

.field public e2eDelay:J

.field public frozenRate:I

.field public height:I

.field public isScreen:Z

.field public receivedKBitrate:F

.field public rendererOutputFrameRate:I

.field public rtt:I

.field public stallCount:I

.field public stallDuration:I

.field public statsInterval:I

.field public videoIndex:I

.field public videoLossRate:F

.field public width:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/ss/bytertc/engine/InternalRemoteVideoStats;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->width:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->width:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->height:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->height:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->videoLossRate:F

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->videoLossRate:F

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->receivedKBitrate:F

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->receivedKBitrate:F

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->decoderOutputFrameRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->decoderOutputFrameRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->rendererOutputFrameRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->rendererOutputFrameRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->stallCount:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->stallCount:I

    iget-wide v0, p1, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->e2eDelay:J

    iput-wide v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->e2eDelay:J

    iget-boolean v0, p1, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->isScreen:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->isScreen:Z

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->statsInterval:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->statsInterval:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->rtt:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->rtt:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->frozenRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->frozenRate:I

    iget p1, p1, Lcom/ss/bytertc/engine/InternalRemoteVideoStats;->videoIndex:I

    iput p1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->videoIndex:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RemoteVideoStats{width=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', height=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', videoLossRate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->videoLossRate:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "\', receivedKBitrate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->receivedKBitrate:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "\', decoderOutputFrameRate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->decoderOutputFrameRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', rendererOutputFrameRate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->rendererOutputFrameRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', stallCount=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->stallCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', stallDuration=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->stallDuration:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', e2eDelay=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->e2eDelay:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\', isScreen=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->isScreen:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "\', rtt=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->rtt:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', frozenRate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->frozenRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', videoIndex=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;->videoIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
