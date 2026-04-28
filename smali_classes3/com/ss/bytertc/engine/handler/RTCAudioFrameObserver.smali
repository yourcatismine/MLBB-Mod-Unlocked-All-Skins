.class public Lcom/ss/bytertc/engine/handler/RTCAudioFrameObserver;
.super Ljava/lang/Object;
.source "RTCAudioFrameObserver.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RtcAudioFrameObserver"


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

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCAudioFrameObserver;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private static createAudioFrameImpl(Ljava/nio/ByteBuffer;III)Lcom/ss/bytertc/engine/utils/IAudioFrame;
    .locals 1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    new-instance v0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;

    invoke-static {p2}, Lcom/ss/bytertc/engine/data/AudioSampleRate;->fromId(I)Lcom/ss/bytertc/engine/data/AudioSampleRate;

    move-result-object p2

    invoke-static {p3}, Lcom/ss/bytertc/engine/data/AudioChannel;->fromId(I)Lcom/ss/bytertc/engine/data/AudioChannel;

    move-result-object p3

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;-><init>(Ljava/nio/ByteBuffer;ILcom/ss/bytertc/engine/data/AudioSampleRate;Lcom/ss/bytertc/engine/data/AudioChannel;)V

    return-object v0
.end method


# virtual methods
.method onMixedAudioFrame(Lcom/ss/bytertc/engine/utils/IAudioFrame;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCAudioFrameObserver;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getAudioFrameObserver()Lcom/ss/bytertc/engine/IAudioFrameObserver;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/ss/bytertc/engine/IAudioFrameObserver;->onMixedAudioFrame(Lcom/ss/bytertc/engine/utils/IAudioFrame;)V

    :cond_1
    return-void
.end method

.method onPlaybackAudioFrame(Lcom/ss/bytertc/engine/utils/IAudioFrame;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCAudioFrameObserver;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getAudioFrameObserver()Lcom/ss/bytertc/engine/IAudioFrameObserver;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/ss/bytertc/engine/IAudioFrameObserver;->onPlaybackAudioFrame(Lcom/ss/bytertc/engine/utils/IAudioFrame;)V

    :cond_1
    return-void
.end method

.method onRecordAudioFrame(Lcom/ss/bytertc/engine/utils/IAudioFrame;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCAudioFrameObserver;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getAudioFrameObserver()Lcom/ss/bytertc/engine/IAudioFrameObserver;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/ss/bytertc/engine/IAudioFrameObserver;->onRecordAudioFrame(Lcom/ss/bytertc/engine/utils/IAudioFrame;)V

    :cond_1
    return-void
.end method

.method onRemoteUserAudioFrame(Ljava/lang/String;Ljava/lang/String;ILcom/ss/bytertc/engine/utils/IAudioFrame;)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCAudioFrameObserver;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getAudioFrameObserver()Lcom/ss/bytertc/engine/IAudioFrameObserver;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Lcom/ss/bytertc/engine/data/RemoteStreamKey;

    invoke-static {p3}, Lcom/ss/bytertc/engine/data/StreamIndex;->fromId(I)Lcom/ss/bytertc/engine/data/StreamIndex;

    move-result-object p3

    invoke-direct {v1, p1, p2, p3}, Lcom/ss/bytertc/engine/data/RemoteStreamKey;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/data/StreamIndex;)V

    invoke-interface {v0, v1, p4}, Lcom/ss/bytertc/engine/IAudioFrameObserver;->onRemoteUserAudioFrame(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/utils/IAudioFrame;)V

    :cond_1
    return-void
.end method
