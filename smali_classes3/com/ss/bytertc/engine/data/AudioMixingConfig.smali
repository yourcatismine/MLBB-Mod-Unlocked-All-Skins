.class public Lcom/ss/bytertc/engine/data/AudioMixingConfig;
.super Ljava/lang/Object;
.source "AudioMixingConfig.java"


# instance fields
.field public callbackOnProgressInterval:J

.field public playCount:I

.field public position:I

.field public type:Lcom/ss/bytertc/engine/data/AudioMixingType;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/data/AudioMixingType;I)V
    .locals 6

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/ss/bytertc/engine/data/AudioMixingConfig;-><init>(Lcom/ss/bytertc/engine/data/AudioMixingType;IIJ)V

    return-void
.end method

.method public constructor <init>(Lcom/ss/bytertc/engine/data/AudioMixingType;IIJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/data/AudioMixingConfig;->type:Lcom/ss/bytertc/engine/data/AudioMixingType;

    iput p2, p0, Lcom/ss/bytertc/engine/data/AudioMixingConfig;->playCount:I

    iput p3, p0, Lcom/ss/bytertc/engine/data/AudioMixingConfig;->position:I

    iput-wide p4, p0, Lcom/ss/bytertc/engine/data/AudioMixingConfig;->callbackOnProgressInterval:J

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioMixingConfig{type=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/data/AudioMixingConfig;->type:Lcom/ss/bytertc/engine/data/AudioMixingType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\', playCount=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/data/AudioMixingConfig;->playCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', pos=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/data/AudioMixingConfig;->position:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', callbackOnProgressInterval=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/data/AudioMixingConfig;->callbackOnProgressInterval:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
