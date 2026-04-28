.class public final synthetic Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;

.field public final synthetic f$1:Lorg/webrtc/VideoFrame;

.field public final synthetic f$2:Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;


# direct methods
.method public synthetic constructor <init>(Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;Lorg/webrtc/VideoFrame;Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer$$ExternalSyntheticLambda2;->f$0:Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;

    iput-object p2, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer$$ExternalSyntheticLambda2;->f$1:Lorg/webrtc/VideoFrame;

    iput-object p3, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer$$ExternalSyntheticLambda2;->f$2:Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer$$ExternalSyntheticLambda2;->f$0:Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;

    iget-object v1, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer$$ExternalSyntheticLambda2;->f$1:Lorg/webrtc/VideoFrame;

    iget-object v2, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer$$ExternalSyntheticLambda2;->f$2:Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;

    invoke-virtual {v0, v1, v2}, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->lambda$onFrame$1$com-ss-bytertc-engine-mediaio-TextureEglRenderer(Lorg/webrtc/VideoFrame;Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;)V

    return-void
.end method
