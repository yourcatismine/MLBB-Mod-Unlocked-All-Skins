.class public Lcom/ss/bytertc/engine/data/AudioPropertiesInfo;
.super Ljava/lang/Object;
.source "AudioPropertiesInfo.java"


# instance fields
.field private SPECTRUM_SIZE:I

.field public linearVolume:I

.field public nonlinearVolume:I

.field public spectrum:[F

.field public vad:I


# direct methods
.method public constructor <init>(II[FI)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x101

    iput v0, p0, Lcom/ss/bytertc/engine/data/AudioPropertiesInfo;->SPECTRUM_SIZE:I

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/ss/bytertc/engine/data/AudioPropertiesInfo;->spectrum:[F

    iput p1, p0, Lcom/ss/bytertc/engine/data/AudioPropertiesInfo;->linearVolume:I

    iput p2, p0, Lcom/ss/bytertc/engine/data/AudioPropertiesInfo;->nonlinearVolume:I

    const/4 p1, 0x0

    invoke-static {p3, p1, v1, p1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput p4, p0, Lcom/ss/bytertc/engine/data/AudioPropertiesInfo;->vad:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioPropertiesInfo{linearVolume=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ss/bytertc/engine/data/AudioPropertiesInfo;->linearVolume:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\'nonlinearVolume=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/data/AudioPropertiesInfo;->nonlinearVolume:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
