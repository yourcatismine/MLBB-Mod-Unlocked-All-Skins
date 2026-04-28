.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamStats;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RemoteStreamStats"
.end annotation


# instance fields
.field public audioStats:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteAudioStats;

.field public isScreen:Z

.field public rxQuality:I

.field public txQuality:I

.field public uid:Ljava/lang/String;

.field public videoStats:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/ss/bytertc/engine/InternalRemoteStreamStats;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteAudioStats;

    iget-object v1, p1, Lcom/ss/bytertc/engine/InternalRemoteStreamStats;->audioStats:Lcom/ss/bytertc/engine/InternalRemoteAudioStats;

    invoke-direct {v0, v1}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteAudioStats;-><init>(Lcom/ss/bytertc/engine/InternalRemoteAudioStats;)V

    new-instance v1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;

    iget-object v2, p1, Lcom/ss/bytertc/engine/InternalRemoteStreamStats;->videoStats:Lcom/ss/bytertc/engine/InternalRemoteVideoStats;

    invoke-direct {v1, v2}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;-><init>(Lcom/ss/bytertc/engine/InternalRemoteVideoStats;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamStats;->audioStats:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteAudioStats;

    iput-object v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamStats;->videoStats:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;

    iget-object v0, p1, Lcom/ss/bytertc/engine/InternalRemoteStreamStats;->uid:Ljava/lang/String;

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamStats;->uid:Ljava/lang/String;

    iget-boolean v0, p1, Lcom/ss/bytertc/engine/InternalRemoteStreamStats;->isScreen:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamStats;->isScreen:Z

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteStreamStats;->rxQuality:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamStats;->rxQuality:I

    iget p1, p1, Lcom/ss/bytertc/engine/InternalRemoteStreamStats;->txQuality:I

    iput p1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamStats;->txQuality:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RemoteStreamStats{uid=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamStats;->uid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', audioStats="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamStats;->audioStats:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteAudioStats;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", videoStats="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamStats;->videoStats:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isScreen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamStats;->isScreen:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", txQuality="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamStats;->txQuality:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rxQuality="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamStats;->rxQuality:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
