.class public final synthetic Lcom/ss/bytertc/engine/ui/VideoFrameRender$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ss/bytertc/engine/ui/VideoFrameRender;

.field public final synthetic f$1:Lorg/webrtc/EglBase$Context;


# direct methods
.method public synthetic constructor <init>(Lcom/ss/bytertc/engine/ui/VideoFrameRender;Lorg/webrtc/EglBase$Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender$$ExternalSyntheticLambda2;->f$0:Lcom/ss/bytertc/engine/ui/VideoFrameRender;

    iput-object p2, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender$$ExternalSyntheticLambda2;->f$1:Lorg/webrtc/EglBase$Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender$$ExternalSyntheticLambda2;->f$0:Lcom/ss/bytertc/engine/ui/VideoFrameRender;

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender$$ExternalSyntheticLambda2;->f$1:Lorg/webrtc/EglBase$Context;

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->lambda$init$0$com-ss-bytertc-engine-ui-VideoFrameRender(Lorg/webrtc/EglBase$Context;)V

    return-void
.end method
