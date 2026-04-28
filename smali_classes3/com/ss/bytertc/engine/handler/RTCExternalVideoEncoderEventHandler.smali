.class public Lcom/ss/bytertc/engine/handler/RTCExternalVideoEncoderEventHandler;
.super Ljava/lang/Object;
.source "RTCExternalVideoEncoderEventHandler.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RTCExternalVideoEncoderEventHandler"


# instance fields
.field private mRtcEngineImpl:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCExternalVideoEncoderEventHandler;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method OnRateUpdate(IIII)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCExternalVideoEncoderEventHandler;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getExternalVideoEncoderEventHandler()Lcom/ss/bytertc/engine/handler/IExternalVideoEncoderEventHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->fromId(I)Lcom/ss/bytertc/engine/data/StreamIndex;

    move-result-object p1

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/ss/bytertc/engine/handler/IExternalVideoEncoderEventHandler;->OnRateUpdate(Lcom/ss/bytertc/engine/data/StreamIndex;III)V

    :cond_1
    return-void
.end method

.method OnRequestKeyFrame(II)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCExternalVideoEncoderEventHandler;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getExternalVideoEncoderEventHandler()Lcom/ss/bytertc/engine/handler/IExternalVideoEncoderEventHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->fromId(I)Lcom/ss/bytertc/engine/data/StreamIndex;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lcom/ss/bytertc/engine/handler/IExternalVideoEncoderEventHandler;->OnRequestKeyFrame(Lcom/ss/bytertc/engine/data/StreamIndex;I)V

    :cond_1
    return-void
.end method

.method OnStart(I)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCExternalVideoEncoderEventHandler;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getExternalVideoEncoderEventHandler()Lcom/ss/bytertc/engine/handler/IExternalVideoEncoderEventHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->fromId(I)Lcom/ss/bytertc/engine/data/StreamIndex;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/handler/IExternalVideoEncoderEventHandler;->OnStart(Lcom/ss/bytertc/engine/data/StreamIndex;)V

    :cond_1
    return-void
.end method

.method OnStop(I)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCExternalVideoEncoderEventHandler;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getExternalVideoEncoderEventHandler()Lcom/ss/bytertc/engine/handler/IExternalVideoEncoderEventHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->fromId(I)Lcom/ss/bytertc/engine/data/StreamIndex;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/handler/IExternalVideoEncoderEventHandler;->OnStop(Lcom/ss/bytertc/engine/data/StreamIndex;)V

    :cond_1
    return-void
.end method
