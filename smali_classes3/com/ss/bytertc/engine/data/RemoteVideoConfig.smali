.class public Lcom/ss/bytertc/engine/data/RemoteVideoConfig;
.super Ljava/lang/Object;
.source "RemoteVideoConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;
    }
.end annotation


# instance fields
.field public frameRateRation:Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;

.field private height:I

.field private width:I


# direct methods
.method public constructor <init>(III)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->width:I

    iput v0, p0, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->height:I

    sget-object v0, Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;->FRAME_RATE_RATION_ORIGIN:Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;

    iput-object v0, p0, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->frameRateRation:Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;

    iput p1, p0, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->width:I

    iput p2, p0, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->height:I

    if-eqz p3, :cond_2

    const/4 p1, 0x1

    if-eq p3, p1, :cond_1

    const/4 p1, 0x2

    if-eq p3, p1, :cond_0

    sget-object p1, Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;->FRAME_RATE_RATION_ORIGIN:Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;

    iput-object p1, p0, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->frameRateRation:Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;->FRAME_RATE_RATION_QUATER:Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;

    iput-object p1, p0, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->frameRateRation:Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;->FRAME_RATE_RATION_HALF:Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;

    iput-object p1, p0, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->frameRateRation:Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;->FRAME_RATE_RATION_ORIGIN:Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;

    iput-object p1, p0, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->frameRateRation:Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;

    :goto_0
    return-void
.end method


# virtual methods
.method public getFrameRateRation()Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->frameRateRation:Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->height:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->width:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RemoteVideoConfig{width="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", frameRateRation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->frameRateRation:Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
