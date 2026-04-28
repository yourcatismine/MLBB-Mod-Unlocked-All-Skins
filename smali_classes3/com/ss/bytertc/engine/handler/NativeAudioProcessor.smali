.class public Lcom/ss/bytertc/engine/handler/NativeAudioProcessor;
.super Ljava/lang/Object;
.source "NativeAudioProcessor.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "NativeAudioProcesser"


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

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/NativeAudioProcessor;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private static createAudioFrameImpl(Ljava/nio/ByteBuffer;ILcom/ss/bytertc/engine/data/AudioSampleRate;Lcom/ss/bytertc/engine/data/AudioChannel;)Lcom/ss/bytertc/engine/utils/IAudioFrame;
    .locals 1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    new-instance v0, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/ss/bytertc/engine/utils/AudioFrameImpl;-><init>(Ljava/nio/ByteBuffer;ILcom/ss/bytertc/engine/data/AudioSampleRate;Lcom/ss/bytertc/engine/data/AudioChannel;)V

    return-object v0
.end method


# virtual methods
.method ProcessAudioFrame(Lcom/ss/bytertc/engine/utils/IAudioFrame;)I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/NativeAudioProcessor;->mRtcEngineImpl:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    invoke-virtual {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getAudioProcessor()Lcom/ss/bytertc/engine/IAudioProcessor;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/ss/bytertc/engine/IAudioProcessor;->processAudioFrame(Lcom/ss/bytertc/engine/utils/IAudioFrame;)I

    move-result p1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method
