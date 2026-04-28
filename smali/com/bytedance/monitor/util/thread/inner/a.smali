.class public Lcom/bytedance/monitor/util/thread/inner/a;
.super Landroid/os/HandlerThread;
.source "ApmInnerHandlerThread.java"

# interfaces
.implements Lcom/bytedance/monitor/util/thread/inner/d;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/monitor/util/thread/inner/a$a;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field public final TAG:Ljava/lang/String;

.field private a:Ljava/lang/String;

.field private volatile b:Landroid/os/Handler;

.field private c:Landroid/os/Looper;

.field private d:Lcom/bytedance/monitor/util/thread/f;

.field private e:Landroid/util/SparseBooleanArray;

.field private final f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/monitor/util/thread/inner/a$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/bytedance/monitor/util/thread/inner/a;->TAG:Ljava/lang/String;

    new-instance p2, Landroid/util/SparseBooleanArray;

    invoke-direct {p2}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object p2, p0, Lcom/bytedance/monitor/util/thread/inner/a;->e:Landroid/util/SparseBooleanArray;

    new-instance p2, Ljava/util/LinkedList;

    invoke-direct {p2}, Ljava/util/LinkedList;-><init>()V

    iput-object p2, p0, Lcom/bytedance/monitor/util/thread/inner/a;->f:Ljava/util/List;

    iput-object p1, p0, Lcom/bytedance/monitor/util/thread/inner/a;->a:Ljava/lang/String;

    return-void
.end method

.method private a(Ljava/lang/Runnable;)Landroid/os/Message;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->b:Landroid/os/Handler;

    invoke-static {v0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object p1

    return-object p1
.end method

.method static synthetic a(Lcom/bytedance/monitor/util/thread/inner/a;)Landroid/util/SparseBooleanArray;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->e:Landroid/util/SparseBooleanArray;

    return-object p0
.end method

.method private a()V
    .locals 7

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->b:Landroid/os/Handler;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->f:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/inner/a;->f:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/monitor/util/thread/inner/a$a;

    iget-object v3, p0, Lcom/bytedance/monitor/util/thread/inner/a;->b:Landroid/os/Handler;

    iget-object v4, v2, Lcom/bytedance/monitor/util/thread/inner/a$a;->a:Lcom/bytedance/monitor/util/thread/e;

    iget-wide v5, v2, Lcom/bytedance/monitor/util/thread/inner/a$a;->b:J

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method private a(Lcom/bytedance/monitor/util/thread/e;)V
    .locals 0

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/bytedance/monitor/util/thread/e;->run()V

    :cond_0
    return-void
.end method

.method private a(Lcom/bytedance/monitor/util/thread/e;J)V
    .locals 4

    const-string v0, "enqueueWaitLooperPrepared "

    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/inner/a;->f:Ljava/util/List;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lcom/bytedance/monitor/util/thread/inner/a;->f:Ljava/util/List;

    new-instance v3, Lcom/bytedance/monitor/util/thread/inner/a$a;

    invoke-direct {v3, p1, p2, p3}, Lcom/bytedance/monitor/util/thread/inner/a$a;-><init>(Lcom/bytedance/monitor/util/thread/e;J)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/bytedance/monitor/util/thread/inner/a;->f:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/monitor/util/thread/inner/a;->a(Ljava/lang/String;)V

    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method static synthetic a(Lcom/bytedance/monitor/util/thread/inner/a;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/monitor/util/thread/inner/a;->a(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->d:Lcom/bytedance/monitor/util/thread/f;

    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/inner/a;->TAG:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/bytedance/monitor/util/thread/c;->logd(Lcom/bytedance/monitor/util/thread/f;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private b(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->d:Lcom/bytedance/monitor/util/thread/f;

    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/inner/a;->TAG:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/bytedance/monitor/util/thread/c;->loge(Lcom/bytedance/monitor/util/thread/f;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private b()Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->c:Landroid/os/Looper;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic b(Lcom/bytedance/monitor/util/thread/inner/a;)Z
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/monitor/util/thread/inner/a;->c()Z

    move-result p0

    return p0
.end method

.method static synthetic c(Lcom/bytedance/monitor/util/thread/inner/a;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->b:Landroid/os/Handler;

    return-object p0
.end method

.method private c()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->d:Lcom/bytedance/monitor/util/thread/f;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/bytedance/monitor/util/thread/f;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public getHandler()Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->b:Landroid/os/Handler;

    return-object v0
.end method

.method public isPending(Lcom/bytedance/monitor/util/thread/e;)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->b:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->b:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method protected onLooperPrepared()V
    .locals 4

    invoke-super {p0}, Landroid/os/HandlerThread;->onLooperPrepared()V

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->c:Landroid/os/Looper;

    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/inner/a;->c:Landroid/os/Looper;

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->b:Landroid/os/Handler;

    invoke-direct {p0}, Lcom/bytedance/monitor/util/thread/inner/a;->a()V

    :goto_0
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->loop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/inner/a;->d:Lcom/bytedance/monitor/util/thread/f;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/inner/a;->d:Lcom/bytedance/monitor/util/thread/f;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lcom/bytedance/monitor/util/thread/f;->onError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/bytedance/monitor/util/thread/c;->getAsyncTaskManagerInstance()Lcom/bytedance/monitor/util/thread/d;

    move-result-object v1

    const-string v2, "APM_INNER_ERROR_async_task_handler_thread"

    invoke-interface {v1, v0, v2}, Lcom/bytedance/monitor/util/thread/d;->directReportError(Ljava/lang/Throwable;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public post(Lcom/bytedance/monitor/util/thread/e;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->b:Landroid/os/Handler;

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "post failed!, mRealHandler is null "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/bytedance/monitor/util/thread/c;->getTaskInfo(Lcom/bytedance/monitor/util/thread/e;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/monitor/util/thread/inner/a;->b(Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/bytedance/monitor/util/thread/inner/a;->a(Lcom/bytedance/monitor/util/thread/e;J)V

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/bytedance/monitor/util/thread/inner/a;->b()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "inTargetThread, execute now"

    invoke-direct {p0, v0}, Lcom/bytedance/monitor/util/thread/inner/a;->a(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/bytedance/monitor/util/thread/inner/a;->a(Lcom/bytedance/monitor/util/thread/e;)V

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lcom/bytedance/monitor/util/thread/inner/a;->c()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "post "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/bytedance/monitor/util/thread/c;->getTaskInfo(Lcom/bytedance/monitor/util/thread/e;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/monitor/util/thread/inner/a;->a(Ljava/lang/String;)V

    :cond_3
    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->b:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method public postDelayed(Lcom/bytedance/monitor/util/thread/e;J)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->b:Landroid/os/Handler;

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "postDelayed failed!, mRealHandler is null "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/bytedance/monitor/util/thread/c;->getTaskInfo(Lcom/bytedance/monitor/util/thread/e;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/monitor/util/thread/inner/a;->b(Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/monitor/util/thread/inner/a;->a(Lcom/bytedance/monitor/util/thread/e;J)V

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/bytedance/monitor/util/thread/inner/a;->c()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "postDelayed "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/bytedance/monitor/util/thread/c;->getTaskInfo(Lcom/bytedance/monitor/util/thread/e;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/monitor/util/thread/inner/a;->a(Ljava/lang/String;)V

    :cond_2
    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->b:Landroid/os/Handler;

    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public release()V
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/monitor/util/thread/inner/a;->quit()Z

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public removeTask(Lcom/bytedance/monitor/util/thread/e;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->b:Landroid/os/Handler;

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeCallbacks failed!, mRealHandler is null "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/bytedance/monitor/util/thread/c;->getTaskInfo(Lcom/bytedance/monitor/util/thread/e;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/monitor/util/thread/inner/a;->b(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/bytedance/monitor/util/thread/inner/a;->c()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeTask "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/bytedance/monitor/util/thread/c;->getTaskInfo(Lcom/bytedance/monitor/util/thread/e;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/monitor/util/thread/inner/a;->a(Ljava/lang/String;)V

    :cond_2
    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->b:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->e:Landroid/util/SparseBooleanArray;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseBooleanArray;->put(IZ)V

    return-void
.end method

.method public scheduleWithFixedDelay(Lcom/bytedance/monitor/util/thread/e;JJ)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lcom/bytedance/monitor/util/thread/inner/a;->removeTask(Lcom/bytedance/monitor/util/thread/e;)V

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a;->e:Landroid/util/SparseBooleanArray;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    invoke-interface {p1}, Lcom/bytedance/monitor/util/thread/e;->getTaskName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/bytedance/monitor/util/thread/inner/a$2;

    invoke-direct {v1, p0, p1, p4, p5}, Lcom/bytedance/monitor/util/thread/inner/a$2;-><init>(Lcom/bytedance/monitor/util/thread/inner/a;Lcom/bytedance/monitor/util/thread/e;J)V

    invoke-static {v0, v1}, Lcom/bytedance/monitor/util/thread/c;->wrapLightWeightTask(Ljava/lang/String;Ljava/lang/Runnable;)Lcom/bytedance/monitor/util/thread/e;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lcom/bytedance/monitor/util/thread/inner/a;->postDelayed(Lcom/bytedance/monitor/util/thread/e;J)V

    return-void
.end method

.method public setThreadLogListener(Lcom/bytedance/monitor/util/thread/f;)V
    .locals 1

    iput-object p1, p0, Lcom/bytedance/monitor/util/thread/inner/a;->d:Lcom/bytedance/monitor/util/thread/f;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/bytedance/monitor/util/thread/f;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/monitor/util/thread/inner/a;->c:Landroid/os/Looper;

    if-eqz p1, :cond_0

    new-instance v0, Lcom/bytedance/monitor/util/thread/inner/a$1;

    invoke-direct {v0, p0}, Lcom/bytedance/monitor/util/thread/inner/a$1;-><init>(Lcom/bytedance/monitor/util/thread/inner/a;)V

    invoke-virtual {p1, v0}, Landroid/os/Looper;->setMessageLogging(Landroid/util/Printer;)V

    :cond_0
    return-void
.end method
