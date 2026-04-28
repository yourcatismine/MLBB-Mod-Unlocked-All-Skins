.class Lcom/ss/bytertc/engine/ui/VideoFrameRender$1;
.super Ljava/lang/Object;
.source "VideoFrameRender.java"

# interfaces
.implements Lcom/ss/bytertc/engine/ui/VideoFrameRender$SurfaceLifecycleCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/bytertc/engine/ui/VideoFrameRender;-><init>(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/engine/ui/VideoFrameRender;


# direct methods
.method constructor <init>(Lcom/ss/bytertc/engine/ui/VideoFrameRender;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender$1;->this$0:Lcom/ss/bytertc/engine/ui/VideoFrameRender;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreated()V
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender$1;->this$0:Lcom/ss/bytertc/engine/ui/VideoFrameRender;

    invoke-static {v0}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->access$000(Lcom/ss/bytertc/engine/ui/VideoFrameRender;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "VideoFrameRender"

    const-string v1, "Already has an another surface created."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender$1;->this$0:Lcom/ss/bytertc/engine/ui/VideoFrameRender;

    invoke-static {v0}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->access$100(Lcom/ss/bytertc/engine/ui/VideoFrameRender;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender$1;->this$0:Lcom/ss/bytertc/engine/ui/VideoFrameRender;

    invoke-static {v0}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->access$000(Lcom/ss/bytertc/engine/ui/VideoFrameRender;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender$1;->this$0:Lcom/ss/bytertc/engine/ui/VideoFrameRender;

    invoke-static {v0}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->access$000(Lcom/ss/bytertc/engine/ui/VideoFrameRender;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "VideoFrameRender"

    const-string v1, "Already has an another surface destroyed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
