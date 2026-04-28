.class public Lcom/ss/bytertc/engine/SubscribeVideoConfig;
.super Ljava/lang/Object;
.source "SubscribeVideoConfig.java"


# instance fields
.field private priority:I

.field private videoIndex:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/ss/bytertc/engine/SubscribeVideoConfig;->videoIndex:I

    iput p2, p0, Lcom/ss/bytertc/engine/SubscribeVideoConfig;->priority:I

    return-void
.end method


# virtual methods
.method public getPriority()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/SubscribeVideoConfig;->priority:I

    return v0
.end method

.method public getVideoIndex()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/SubscribeVideoConfig;->videoIndex:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SubscribeVideoConfig{videoIndex="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ss/bytertc/engine/SubscribeVideoConfig;->videoIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", priority="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/SubscribeVideoConfig;->priority:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
