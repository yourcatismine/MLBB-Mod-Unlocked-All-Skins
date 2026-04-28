.class public interface abstract Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler;
.super Ljava/lang/Object;
.source "IRTCASREngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;
    }
.end annotation


# virtual methods
.method public abstract onError(ILjava/lang/String;)V
.end method

.method public abstract onMessage(Ljava/lang/String;)V
.end method

.method public abstract onSuccess()V
.end method
