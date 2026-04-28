.class public final synthetic Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;

.field public final synthetic f$1:Lorg/webrtc/VideoFrame;


# direct methods
.method public synthetic constructor <init>(Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;Lorg/webrtc/VideoFrame;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame$$ExternalSyntheticLambda1;->f$0:Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;

    iput-object p2, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame$$ExternalSyntheticLambda1;->f$1:Lorg/webrtc/VideoFrame;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame$$ExternalSyntheticLambda1;->f$0:Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;

    iget-object v1, p0, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame$$ExternalSyntheticLambda1;->f$1:Lorg/webrtc/VideoFrame;

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/video/impl/WebrtcWrapperVideoFrame;->lambda$new$1$com-ss-bytertc-engine-video-impl-WebrtcWrapperVideoFrame(Lorg/webrtc/VideoFrame;)V

    return-void
.end method
