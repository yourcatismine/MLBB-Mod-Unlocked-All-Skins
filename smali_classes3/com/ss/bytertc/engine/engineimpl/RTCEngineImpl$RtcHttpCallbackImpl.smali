.class public Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;
.super Ljava/lang/Object;
.source "RTCEngineImpl.java"

# interfaces
.implements Lcom/ss/bytertc/engine/RTCHttpClient$RtcHttpCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RtcHttpCallbackImpl"
.end annotation


# instance fields
.field private callbackId:I

.field private clientId:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCallbackId()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;->callbackId:I

    return v0
.end method

.method public run(ILjava/lang/String;)V
    .locals 2

    iget v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;->callbackId:I

    iget v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;->clientId:I

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeHttpClientCallback(IIILjava/lang/String;)I

    return-void
.end method

.method public setCallbackId(I)V
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;->callbackId:I

    return-void
.end method

.method public setClientId(I)V
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;->clientId:I

    return-void
.end method
