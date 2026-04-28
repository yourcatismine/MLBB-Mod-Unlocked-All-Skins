.class public final synthetic Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;

.field public final synthetic f$1:Lcom/ss/bytertc/engine/video/VideoFrame;


# direct methods
.method public synthetic constructor <init>(Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;Lcom/ss/bytertc/engine/video/VideoFrame;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda1;->f$0:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;

    iput-object p2, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda1;->f$1:Lcom/ss/bytertc/engine/video/VideoFrame;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda1;->f$0:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda1;->f$1:Lcom/ss/bytertc/engine/video/VideoFrame;

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->lambda$byteTextureFrame2WebrtcTextureFrame$3$com-ss-bytertc-engine-handler-RTCVideoProcessor(Lcom/ss/bytertc/engine/video/VideoFrame;)V

    return-void
.end method
