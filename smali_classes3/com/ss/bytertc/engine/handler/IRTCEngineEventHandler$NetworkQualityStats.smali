.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NetworkQualityStats"
.end annotation


# instance fields
.field public fractionLost:D

.field public rtt:I

.field public rxQuality:I

.field public totalBandwidth:I

.field public txQuality:I

.field public uid:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->uid:Ljava/lang/String;

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->uid:Ljava/lang/String;

    iget-wide v0, p1, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->fractionLost:D

    iput-wide v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->fractionLost:D

    iget v0, p1, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->rtt:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->rtt:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->totalBandwidth:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->totalBandwidth:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->txNetQuality:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->txQuality:I

    iget p1, p1, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->rxNetQuality:I

    iput p1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->rxQuality:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;DIIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->uid:Ljava/lang/String;

    iput-wide p2, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->fractionLost:D

    iput p4, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->rtt:I

    iput p5, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->totalBandwidth:I

    iput p6, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->txQuality:I

    iput p7, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->rxQuality:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "uid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->uid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",fractionLost="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->fractionLost:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ",rtt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->rtt:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",totalBandwidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->totalBandwidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",txQuality="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->txQuality:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",rxQuality="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;->rxQuality:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
