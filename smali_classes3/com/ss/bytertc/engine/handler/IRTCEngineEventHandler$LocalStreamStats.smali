.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalStreamStats;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LocalStreamStats"
.end annotation


# instance fields
.field public audioStats:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalAudioStats;

.field public isScreen:Z

.field public rxQuality:I

.field public txQuality:I

.field public videoStats:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/ss/bytertc/engine/InternalLocalStreamStats;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalAudioStats;

    iget-object v1, p1, Lcom/ss/bytertc/engine/InternalLocalStreamStats;->audioStats:Lcom/ss/bytertc/engine/InternalLocalAudioStats;

    invoke-direct {v0, v1}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalAudioStats;-><init>(Lcom/ss/bytertc/engine/InternalLocalAudioStats;)V

    new-instance v1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;

    iget-object v2, p1, Lcom/ss/bytertc/engine/InternalLocalStreamStats;->videoStats:Lcom/ss/bytertc/engine/InternalLocalVideoStats;

    invoke-direct {v1, v2}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;-><init>(Lcom/ss/bytertc/engine/InternalLocalVideoStats;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalStreamStats;->audioStats:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalAudioStats;

    iput-object v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalStreamStats;->videoStats:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;

    iget-boolean v0, p1, Lcom/ss/bytertc/engine/InternalLocalStreamStats;->isScreen:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalStreamStats;->isScreen:Z

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalStreamStats;->txQuality:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalStreamStats;->txQuality:I

    iget p1, p1, Lcom/ss/bytertc/engine/InternalLocalStreamStats;->rxQuality:I

    iput p1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalStreamStats;->rxQuality:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LocalStreamStats{audioStats="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalStreamStats;->audioStats:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalAudioStats;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", videoStats="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalStreamStats;->videoStats:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isScreen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalStreamStats;->isScreen:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", txQuality="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalStreamStats;->txQuality:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rxQuality="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalStreamStats;->rxQuality:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
