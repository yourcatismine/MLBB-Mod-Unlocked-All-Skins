.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LocalVideoStats"
.end annotation


# instance fields
.field public codecType:I

.field public encodedBitrate:I

.field public encodedFrameCount:I

.field public encodedFrameHeight:I

.field public encodedFrameWidth:I

.field public encoderOutputFrameRate:I

.field public inputFrameRate:I

.field public isScreen:Z

.field public rendererOutputFrameRate:I

.field public rtt:I

.field public sentFrameRate:I

.field public sentKBitrate:F

.field public statsInterval:I

.field public targetFrameRate:I

.field public targetKBitrate:I

.field public videoLossRate:F


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/ss/bytertc/engine/InternalLocalVideoStats;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->sentKBitrate:F

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->sentKBitrate:F

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->inputFrameRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->inputFrameRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->sentFrameRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->sentFrameRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->encoderOutputFrameRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->encoderOutputFrameRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->rendererOutputFrameRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->rendererOutputFrameRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->targetKBitrate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->targetKBitrate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->targetFrameRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->targetFrameRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->statsInterval:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->statsInterval:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->videoLossRate:F

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->videoLossRate:F

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->rtt:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->rtt:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->encodedBitrate:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->encodedBitrate:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->encodedFrameWidth:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->encodedFrameWidth:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->encodedFrameHeight:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->encodedFrameHeight:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->encodedFrameCount:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->encodedFrameCount:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->codecType:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->codecType:I

    iget-boolean p1, p1, Lcom/ss/bytertc/engine/InternalLocalVideoStats;->isScreen:Z

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->isScreen:Z

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LocalVideoStats{sentKBitrate=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->sentKBitrate:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "\', inputFrameRate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->inputFrameRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', sentFrameRate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->sentFrameRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', encoderOutputFrameRate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->encoderOutputFrameRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', rendererOutputFrameRate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->rendererOutputFrameRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', targetKBitrate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->targetKBitrate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', targetFrameRate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->targetFrameRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', videoLossRate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->videoLossRate:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "\', rtt=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->rtt:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', encodedBitrate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->encodedBitrate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', encodedFrameWidth=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->encodedFrameWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', encodedFrameHeight=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->encodedFrameHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', encodedFrameCount=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->encodedFrameCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', codecType=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->codecType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', isScreen=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;->isScreen:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
