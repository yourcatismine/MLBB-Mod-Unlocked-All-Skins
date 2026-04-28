.class public Lcom/ss/bytertc/engine/handler/RTCASREngineEventHandler;
.super Ljava/lang/Object;
.source "RTCASREngineEventHandler.java"


# instance fields
.field private asrEventHandler:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(ILjava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCASREngineEventHandler;->asrEventHandler:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler;->onError(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onMessage(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCASREngineEventHandler;->asrEventHandler:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler;->onMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onSuccess()V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCASREngineEventHandler;->asrEventHandler:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler;->onSuccess()V

    :cond_0
    return-void
.end method

.method public setAsrEventHandler(Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/RTCASREngineEventHandler;->asrEventHandler:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler;

    return-void
.end method
