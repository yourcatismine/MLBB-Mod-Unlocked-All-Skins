.class Lcom/bytedance/monitor/util/thread/inner/b$1;
.super Ljava/lang/Object;
.source "ApmInnerThreadFactory.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/monitor/util/thread/inner/b;->newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/Runnable;

.field final synthetic b:Lcom/bytedance/monitor/util/thread/inner/b;


# direct methods
.method constructor <init>(Lcom/bytedance/monitor/util/thread/inner/b;Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/util/thread/inner/b$1;->b:Lcom/bytedance/monitor/util/thread/inner/b;

    iput-object p2, p0, Lcom/bytedance/monitor/util/thread/inner/b$1;->a:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/16 v0, 0xa

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/b$1;->b:Lcom/bytedance/monitor/util/thread/inner/b;

    invoke-static {v0}, Lcom/bytedance/monitor/util/thread/inner/b;->a(Lcom/bytedance/monitor/util/thread/inner/b;)Lcom/bytedance/monitor/util/thread/inner/b$a;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/b$1;->b:Lcom/bytedance/monitor/util/thread/inner/b;

    invoke-static {v0}, Lcom/bytedance/monitor/util/thread/inner/b;->a(Lcom/bytedance/monitor/util/thread/inner/b;)Lcom/bytedance/monitor/util/thread/inner/b$a;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getId()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lcom/bytedance/monitor/util/thread/inner/b$a;->onTid(J)V

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/b$1;->a:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/monitor/util/thread/c;->getAsyncTaskManagerInstance()Lcom/bytedance/monitor/util/thread/d;

    move-result-object v1

    const-string v2, "APM_INNER_ERROR_async_task"

    invoke-interface {v1, v0, v2}, Lcom/bytedance/monitor/util/thread/d;->directReportError(Ljava/lang/Throwable;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/inner/b$1;->b:Lcom/bytedance/monitor/util/thread/inner/b;

    invoke-static {v1}, Lcom/bytedance/monitor/util/thread/inner/b;->b(Lcom/bytedance/monitor/util/thread/inner/b;)Lcom/bytedance/monitor/util/thread/f;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/inner/b$1;->b:Lcom/bytedance/monitor/util/thread/inner/b;

    invoke-static {v1}, Lcom/bytedance/monitor/util/thread/inner/b;->b(Lcom/bytedance/monitor/util/thread/inner/b;)Lcom/bytedance/monitor/util/thread/f;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/monitor/util/thread/inner/b$1;->b:Lcom/bytedance/monitor/util/thread/inner/b;

    iget-object v2, v2, Lcom/bytedance/monitor/util/thread/inner/b;->TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Lcom/bytedance/monitor/util/thread/f;->onError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
