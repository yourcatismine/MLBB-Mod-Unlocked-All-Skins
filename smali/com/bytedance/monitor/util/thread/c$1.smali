.class final Lcom/bytedance/monitor/util/thread/c$1;
.super Ljava/lang/Object;
.source "AsyncTaskUtil.java"

# interfaces
.implements Lcom/bytedance/monitor/util/thread/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/monitor/util/thread/c;->wrapRunnable(Lcom/bytedance/monitor/util/thread/b;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/bytedance/monitor/util/thread/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/bytedance/monitor/util/thread/b;

.field final synthetic c:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/bytedance/monitor/util/thread/b;Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/util/thread/c$1;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/monitor/util/thread/c$1;->b:Lcom/bytedance/monitor/util/thread/b;

    iput-object p3, p0, Lcom/bytedance/monitor/util/thread/c$1;->c:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getTaskName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/c$1;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getTaskType()Lcom/bytedance/monitor/util/thread/b;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/c$1;->b:Lcom/bytedance/monitor/util/thread/b;

    return-object v0
.end method

.method public run()V
    .locals 4

    const-string v0, "task execute: "

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/c$1;->c:Ljava/lang/Runnable;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    invoke-static {}, Lcom/bytedance/monitor/util/thread/c;->getAsyncTaskManagerInstance()Lcom/bytedance/monitor/util/thread/d;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lcom/bytedance/monitor/util/thread/d;->getThreadLogListener()Lcom/bytedance/monitor/util/thread/f;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Lcom/bytedance/monitor/util/thread/d;->getThreadLogListener()Lcom/bytedance/monitor/util/thread/f;

    move-result-object v2

    invoke-interface {v2}, Lcom/bytedance/monitor/util/thread/f;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Lcom/bytedance/monitor/util/thread/d;->getThreadLogListener()Lcom/bytedance/monitor/util/thread/f;

    move-result-object v1

    const-string v2, "AsyncTaskUtil"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/c$1;->b:Lcom/bytedance/monitor/util/thread/b;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "  /  "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/c$1;->a:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v2, v0}, Lcom/bytedance/monitor/util/thread/c;->logd(Lcom/bytedance/monitor/util/thread/f;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/monitor/util/thread/c;->getAsyncTaskManagerInstance()Lcom/bytedance/monitor/util/thread/d;

    move-result-object v1

    const-string v2, "APM_INNER_ERROR_async_task"

    invoke-interface {v1, v0, v2}, Lcom/bytedance/monitor/util/thread/d;->directReportError(Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method
