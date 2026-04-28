.class public Lcom/ss/bytertc/engine/data/AudioPropertiesConfig;
.super Ljava/lang/Object;
.source "AudioPropertiesConfig.java"


# instance fields
.field public enable_spectrum:Z

.field public enable_vad:Z

.field public interval:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/data/AudioPropertiesConfig;->enable_spectrum:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/data/AudioPropertiesConfig;->enable_vad:Z

    iput p1, p0, Lcom/ss/bytertc/engine/data/AudioPropertiesConfig;->interval:I

    return-void
.end method

.method public constructor <init>(IZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/ss/bytertc/engine/data/AudioPropertiesConfig;->interval:I

    iput-boolean p2, p0, Lcom/ss/bytertc/engine/data/AudioPropertiesConfig;->enable_spectrum:Z

    iput-boolean p3, p0, Lcom/ss/bytertc/engine/data/AudioPropertiesConfig;->enable_vad:Z

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioPropertiesConfig{interval=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ss/bytertc/engine/data/AudioPropertiesConfig;->interval:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\'enable_spectrum=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/ss/bytertc/engine/data/AudioPropertiesConfig;->enable_spectrum:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "\'enable_vad=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/ss/bytertc/engine/data/AudioPropertiesConfig;->enable_vad:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
