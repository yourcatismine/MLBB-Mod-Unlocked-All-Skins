.class public Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;
.super Ljava/lang/Object;
.source "InternalNetworkQualityInfo.java"


# instance fields
.field public fractionLost:D

.field public rtt:I

.field public rxNetQuality:I

.field public totalBandwidth:I

.field public txNetQuality:I

.field public uid:Ljava/lang/String;


# direct methods
.method public constructor <init>(DIIII)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->uid:Ljava/lang/String;

    iput-wide p1, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->fractionLost:D

    iput p3, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->rtt:I

    iput p4, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->totalBandwidth:I

    iput p5, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->txNetQuality:I

    iput p6, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->rxNetQuality:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;DIIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->uid:Ljava/lang/String;

    iput-wide p2, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->fractionLost:D

    iput p4, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->rtt:I

    iput p5, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->totalBandwidth:I

    iput p6, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->txNetQuality:I

    iput p7, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->rxNetQuality:I

    return-void
.end method

.method private static create(Ljava/lang/String;DIIII)Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;
    .locals 9

    new-instance v8, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;

    move-object v0, v8

    move-object v1, p0

    move-wide v2, p1

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;-><init>(Ljava/lang/String;DIIII)V

    return-object v8
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "uid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->uid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",fractionLost="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->fractionLost:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ",rtt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->rtt:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",totalBandwidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->totalBandwidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",txNetQuality="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->txNetQuality:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",rxNetQuality="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/InternalNetworkQualityInfo;->rxNetQuality:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
