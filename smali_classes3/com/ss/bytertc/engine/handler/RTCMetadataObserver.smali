.class public Lcom/ss/bytertc/engine/handler/RTCMetadataObserver;
.super Ljava/lang/Object;
.source "RTCMetadataObserver.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RtcMetadataObserver"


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

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCMetadataObserver;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method onMetadataReceived([BLjava/lang/String;J)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCMetadataObserver;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getMetadataObserver()Lcom/ss/bytertc/engine/IMetadataObserver;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/ss/bytertc/engine/IMetadataObserver;->onMetadataReceived([BLjava/lang/String;J)V

    :cond_1
    return-void
.end method

.method onReadyToSendMetadata(J)[B
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCMetadataObserver;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getMetadataObserver()Lcom/ss/bytertc/engine/IMetadataObserver;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p2}, Lcom/ss/bytertc/engine/IMetadataObserver;->onReadyToSendMetadata(J)[B

    move-result-object p1

    return-object p1

    :cond_1
    return-object v1
.end method
