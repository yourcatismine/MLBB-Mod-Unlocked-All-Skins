.class public final synthetic Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender;

.field public final synthetic f$1:Landroid/view/SurfaceView;


# direct methods
.method public synthetic constructor <init>(Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender;Landroid/view/SurfaceView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender$$ExternalSyntheticLambda0;->f$0:Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender;

    iput-object p2, p0, Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender$$ExternalSyntheticLambda0;->f$1:Landroid/view/SurfaceView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender$$ExternalSyntheticLambda0;->f$0:Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender;

    iget-object v1, p0, Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender$$ExternalSyntheticLambda0;->f$1:Landroid/view/SurfaceView;

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender;->lambda$bind$0$com-ss-bytertc-engine-mediaio-SurfaceEglRender(Landroid/view/SurfaceView;)V

    return-void
.end method
