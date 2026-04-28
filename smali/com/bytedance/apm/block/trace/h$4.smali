.class final Lcom/bytedance/apm/block/trace/h$4;
.super Ljava/lang/Object;
.source "MethodCollector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/block/trace/h;->p()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->k()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->l()Lcom/bytedance/monitor/collector/a;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/monitor/collector/j;->unregister(Lcom/bytedance/monitor/collector/a;)V

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->m()Landroid/os/HandlerThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    invoke-static {v1}, Lcom/bytedance/apm/block/trace/h;->a([J)[J

    return-void
.end method
