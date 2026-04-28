.class public final synthetic Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lorg/webrtc/VideoFrame;

.field public final synthetic f$1:Lcom/ss/bytertc/engine/video/IVideoProcessor;


# direct methods
.method public synthetic constructor <init>(Lorg/webrtc/VideoFrame;Lcom/ss/bytertc/engine/video/IVideoProcessor;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda0;->f$0:Lorg/webrtc/VideoFrame;

    iput-object p2, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda0;->f$1:Lcom/ss/bytertc/engine/video/IVideoProcessor;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda0;->f$0:Lorg/webrtc/VideoFrame;

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda0;->f$1:Lcom/ss/bytertc/engine/video/IVideoProcessor;

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->lambda$processVideoFrameInternal$2(Lorg/webrtc/VideoFrame;Lcom/ss/bytertc/engine/video/IVideoProcessor;)Lcom/ss/bytertc/engine/video/VideoFrame;

    move-result-object v0

    return-object v0
.end method
