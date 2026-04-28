.class public final synthetic Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;

.field public final synthetic f$1:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

.field public final synthetic f$2:Lcom/ss/bytertc/engine/video/IVideoProcessor;


# direct methods
.method public synthetic constructor <init>(Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;Lcom/ss/bytertc/engine/data/VideoPixelFormat;Lcom/ss/bytertc/engine/video/IVideoProcessor;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda5;->f$0:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;

    iput-object p2, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda5;->f$1:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    iput-object p3, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda5;->f$2:Lcom/ss/bytertc/engine/video/IVideoProcessor;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda5;->f$0:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda5;->f$1:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$$ExternalSyntheticLambda5;->f$2:Lcom/ss/bytertc/engine/video/IVideoProcessor;

    invoke-virtual {v0, v1, v2}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->lambda$registerLocalVideoProcessor$1$com-ss-bytertc-engine-handler-RTCVideoProcessor(Lcom/ss/bytertc/engine/data/VideoPixelFormat;Lcom/ss/bytertc/engine/video/IVideoProcessor;)V

    return-void
.end method
