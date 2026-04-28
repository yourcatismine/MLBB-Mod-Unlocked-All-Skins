.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RTCRoomStats"
.end annotation


# instance fields
.field public cpuAppUsage:D

.field public cpuTotalUsage:D

.field public rtt:I

.field public rxAudioKBitRate:I

.field public rxBytes:J

.field public rxJitter:I

.field public rxKBitRate:I

.field public rxLostrate:D

.field public rxVideoKBitRate:I

.field public totalDuration:I

.field public txAudioKBitRate:I

.field public txBytes:J

.field public txJitter:I

.field public txKBitRate:I

.field public txLostrate:D

.field public txVideoKBitRate:I

.field public users:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/ss/bytertc/engine/InternalRTCStats;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRTCStats;->totalDuration:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->totalDuration:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRTCStats;->txBytes:I

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->txBytes:J

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRTCStats;->rxBytes:I

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->rxBytes:J

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRTCStats;->txKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->txKBitRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRTCStats;->rxKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->rxKBitRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRTCStats;->txAudioKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->txAudioKBitRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRTCStats;->rxAudioKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->rxAudioKBitRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRTCStats;->txVideoKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->txVideoKBitRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRTCStats;->rxVideoKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->rxVideoKBitRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRTCStats;->users:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->users:I

    iget-wide v0, p1, Lcom/ss/bytertc/engine/InternalRTCStats;->cpuTotalUsage:D

    iput-wide v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->cpuTotalUsage:D

    iget-wide v0, p1, Lcom/ss/bytertc/engine/InternalRTCStats;->cpuAppUsage:D

    iput-wide v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->cpuAppUsage:D

    iget-wide v0, p1, Lcom/ss/bytertc/engine/InternalRTCStats;->txLostrate:D

    iput-wide v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->txLostrate:D

    iget-wide v0, p1, Lcom/ss/bytertc/engine/InternalRTCStats;->rxLostrate:D

    iput-wide v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->rxLostrate:D

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRTCStats;->rtt:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->rtt:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRTCStats;->txJitter:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->txJitter:I

    iget p1, p1, Lcom/ss/bytertc/engine/InternalRTCStats;->rxJitter:I

    iput p1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->rxJitter:I

    return-void
.end method


# virtual methods
.method public reset()V
    .locals 3

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->totalDuration:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->txBytes:J

    iput-wide v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->rxBytes:J

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->txKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->rxKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->txAudioKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->rxAudioKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->txVideoKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->rxVideoKBitRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->users:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->cpuTotalUsage:D

    iput-wide v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->cpuAppUsage:D

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->txJitter:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->rxJitter:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RtcStats{totalDuration="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->totalDuration:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", txBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->txBytes:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", rxBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->rxBytes:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", txKBitRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->txKBitRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rxKBitRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->rxKBitRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", txAudioKBitRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->txAudioKBitRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rxAudioKBitRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->rxAudioKBitRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", txVideoKBitRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->txVideoKBitRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rxVideoKBitRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->rxVideoKBitRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", users="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->users:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", cpuTotalUsage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->cpuTotalUsage:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", cpuAppUsage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->cpuAppUsage:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", txJitter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->txJitter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rxJitter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;->rxJitter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
