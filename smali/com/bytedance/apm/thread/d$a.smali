.class Lcom/bytedance/apm/thread/d$a;
.super Ljava/lang/Object;
.source "ThreadWithHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/thread/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/thread/d;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/thread/d;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/thread/d$a;->a:Lcom/bytedance/apm/thread/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method a()V
    .locals 6

    :goto_0
    iget-object v0, p0, Lcom/bytedance/apm/thread/d$a;->a:Lcom/bytedance/apm/thread/d;

    invoke-static {v0}, Lcom/bytedance/apm/thread/d;->c(Lcom/bytedance/apm/thread/d;)Ljava/util/Queue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/thread/d$a;->a:Lcom/bytedance/apm/thread/d;

    invoke-static {v0}, Lcom/bytedance/apm/thread/d;->a(Lcom/bytedance/apm/thread/d;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/apm/thread/d$a;->a:Lcom/bytedance/apm/thread/d;

    invoke-static {v1}, Lcom/bytedance/apm/thread/d;->c(Lcom/bytedance/apm/thread/d;)Ljava/util/Queue;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/thread/d$c;

    iget-object v2, p0, Lcom/bytedance/apm/thread/d$a;->a:Lcom/bytedance/apm/thread/d;

    invoke-static {v2}, Lcom/bytedance/apm/thread/d;->b(Lcom/bytedance/apm/thread/d;)Landroid/os/Handler;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/bytedance/apm/thread/d$a;->a:Lcom/bytedance/apm/thread/d;

    invoke-static {v2}, Lcom/bytedance/apm/thread/d;->b(Lcom/bytedance/apm/thread/d;)Landroid/os/Handler;

    move-result-object v2

    iget-object v3, v1, Lcom/bytedance/apm/thread/d$c;->a:Landroid/os/Message;

    iget-wide v4, v1, Lcom/bytedance/apm/thread/d$c;->b:J

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    return-void
.end method

.method b()V
    .locals 3

    :goto_0
    iget-object v0, p0, Lcom/bytedance/apm/thread/d$a;->a:Lcom/bytedance/apm/thread/d;

    invoke-static {v0}, Lcom/bytedance/apm/thread/d;->d(Lcom/bytedance/apm/thread/d;)Ljava/util/Queue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/thread/d$a;->a:Lcom/bytedance/apm/thread/d;

    invoke-static {v0}, Lcom/bytedance/apm/thread/d;->a(Lcom/bytedance/apm/thread/d;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/apm/thread/d$a;->a:Lcom/bytedance/apm/thread/d;

    invoke-static {v1}, Lcom/bytedance/apm/thread/d;->b(Lcom/bytedance/apm/thread/d;)Landroid/os/Handler;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/apm/thread/d$a;->a:Lcom/bytedance/apm/thread/d;

    invoke-static {v1}, Lcom/bytedance/apm/thread/d;->b(Lcom/bytedance/apm/thread/d;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/apm/thread/d$a;->a:Lcom/bytedance/apm/thread/d;

    invoke-static {v2}, Lcom/bytedance/apm/thread/d;->d(Lcom/bytedance/apm/thread/d;)Ljava/util/Queue;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Message;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    return-void
.end method

.method public run()V
    .locals 0

    invoke-virtual {p0}, Lcom/bytedance/apm/thread/d$a;->b()V

    invoke-virtual {p0}, Lcom/bytedance/apm/thread/d$a;->a()V

    return-void
.end method
