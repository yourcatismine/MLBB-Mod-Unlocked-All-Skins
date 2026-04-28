.class public Lcom/bytedance/apm/thread/b;
.super Ljava/lang/Object;
.source "AsyncEventManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/thread/b$b;,
        Lcom/bytedance/apm/thread/b$a;
    }
.end annotation


# static fields
.field public static WAIT_INTERVAL_MS:J = 0x7530L

.field private static e:J = 0x7530L


# instance fields
.field a:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/bytedance/apm/thread/b$b;",
            ">;"
        }
    .end annotation
.end field

.field b:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/bytedance/apm/thread/b$b;",
            ">;"
        }
    .end annotation
.end field

.field private volatile c:Ljava/util/concurrent/ExecutorService;

.field private volatile d:Z

.field private f:Lcom/bytedance/monitor/util/thread/d;

.field private final g:Lcom/bytedance/monitor/util/thread/e;

.field private final h:Lcom/bytedance/monitor/util/thread/e;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/thread/b;->d:Z

    new-instance v0, Lcom/bytedance/apm/thread/b$1;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/thread/b$1;-><init>(Lcom/bytedance/apm/thread/b;)V

    iput-object v0, p0, Lcom/bytedance/apm/thread/b;->g:Lcom/bytedance/monitor/util/thread/e;

    new-instance v0, Lcom/bytedance/apm/thread/b$2;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/thread/b$2;-><init>(Lcom/bytedance/apm/thread/b;)V

    iput-object v0, p0, Lcom/bytedance/apm/thread/b;->h:Lcom/bytedance/monitor/util/thread/e;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/thread/b;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/thread/b;->b:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-static {}, Lcom/bytedance/monitor/util/thread/c;->getAsyncTaskManagerInstance()Lcom/bytedance/monitor/util/thread/d;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/thread/b;->f:Lcom/bytedance/monitor/util/thread/d;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/thread/b$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/thread/b;-><init>()V

    return-void
.end method

.method static synthetic a()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/thread/b;->e:J

    return-wide v0
.end method

.method private a(Ljava/lang/Runnable;Ljava/lang/String;)Lcom/bytedance/monitor/util/thread/e;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AsyncEventManager-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lcom/bytedance/monitor/util/thread/c;->wrapLightWeightTask(Ljava/lang/String;Ljava/lang/Runnable;)Lcom/bytedance/monitor/util/thread/e;

    move-result-object p1

    return-object p1
.end method

.method static synthetic a(Lcom/bytedance/apm/thread/b;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/thread/b;->d:Z

    return p0
.end method

.method private b()Landroid/os/Handler;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public static getInstance()Lcom/bytedance/apm/thread/b;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/thread/b$a;->a:Lcom/bytedance/apm/thread/b;

    return-object v0
.end method

.method public static setPollingIntervalMs(J)V
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/constant/k;->MIN_POLLING_INTERVAL_LIMIT_MS:J

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/apm/thread/b;->e:J

    return-void
.end method


# virtual methods
.method public addControlledTimeTask(Lcom/bytedance/apm/thread/b$b;)V
    .locals 2

    if-eqz p1, :cond_0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm/thread/b;->d:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->b:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/bytedance/apm/thread/b;->h:Lcom/bytedance/monitor/util/thread/e;

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/thread/b;->removeCallbacks(Lcom/bytedance/monitor/util/thread/e;)V

    iget-object p1, p0, Lcom/bytedance/apm/thread/b;->h:Lcom/bytedance/monitor/util/thread/e;

    sget-wide v0, Lcom/bytedance/apm/thread/b;->e:J

    invoke-virtual {p0, p1, v0, v1}, Lcom/bytedance/apm/thread/b;->postDelay(Lcom/bytedance/monitor/util/thread/e;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public addTimeTask(Lcom/bytedance/apm/thread/b$b;)V
    .locals 2

    if-eqz p1, :cond_0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm/thread/b;->d:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/bytedance/apm/thread/b;->g:Lcom/bytedance/monitor/util/thread/e;

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/thread/b;->removeCallbacks(Lcom/bytedance/monitor/util/thread/e;)V

    iget-object p1, p0, Lcom/bytedance/apm/thread/b;->g:Lcom/bytedance/monitor/util/thread/e;

    sget-wide v0, Lcom/bytedance/apm/thread/b;->WAIT_INTERVAL_MS:J

    invoke-virtual {p0, p1, v0, v1}, Lcom/bytedance/apm/thread/b;->postDelay(Lcom/bytedance/monitor/util/thread/e;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public getLooper()Landroid/os/Looper;
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/thread/b;->b()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/bytedance/apm/thread/b;->b()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public inWorkThread()Z
    .locals 5

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->f:Lcom/bytedance/monitor/util/thread/d;

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/apm/thread/b;->f:Lcom/bytedance/monitor/util/thread/d;

    sget-object v3, Lcom/bytedance/monitor/util/thread/b;->LIGHT_WEIGHT:Lcom/bytedance/monitor/util/thread/b;

    invoke-interface {v2, v3}, Lcom/bytedance/monitor/util/thread/d;->getWorkThreadId(Lcom/bytedance/monitor/util/thread/b;)J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public injectExecutor(Ljava/util/concurrent/ExecutorService;)V
    .locals 1

    iput-object p1, p0, Lcom/bytedance/apm/thread/b;->c:Ljava/util/concurrent/ExecutorService;

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->f:Lcom/bytedance/monitor/util/thread/d;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/bytedance/monitor/util/thread/d;->setIOExecutor(Ljava/util/concurrent/ExecutorService;)V

    :cond_0
    return-void
.end method

.method public post(Ljava/lang/Runnable;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->f:Lcom/bytedance/monitor/util/thread/d;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/apm/thread/b;->d:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->f:Lcom/bytedance/monitor/util/thread/d;

    const-string v1, "post"

    invoke-direct {p0, p1, v1}, Lcom/bytedance/apm/thread/b;->a(Ljava/lang/Runnable;Ljava/lang/String;)Lcom/bytedance/monitor/util/thread/e;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/bytedance/monitor/util/thread/d;->post(Lcom/bytedance/monitor/util/thread/e;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public postDelay(Lcom/bytedance/monitor/util/thread/e;J)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->f:Lcom/bytedance/monitor/util/thread/d;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/apm/thread/b;->d:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->f:Lcom/bytedance/monitor/util/thread/d;

    invoke-interface {v0, p1, p2, p3}, Lcom/bytedance/monitor/util/thread/d;->postDelayed(Lcom/bytedance/monitor/util/thread/e;J)V

    :cond_1
    :goto_0
    return-void
.end method

.method public postDelay(Ljava/lang/Runnable;J)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->f:Lcom/bytedance/monitor/util/thread/d;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/apm/thread/b;->d:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->f:Lcom/bytedance/monitor/util/thread/d;

    const-string v1, "postDelayed"

    invoke-direct {p0, p1, v1}, Lcom/bytedance/apm/thread/b;->a(Ljava/lang/Runnable;Ljava/lang/String;)Lcom/bytedance/monitor/util/thread/e;

    move-result-object p1

    invoke-interface {v0, p1, p2, p3}, Lcom/bytedance/monitor/util/thread/d;->postDelayed(Lcom/bytedance/monitor/util/thread/e;J)V

    :cond_1
    :goto_0
    return-void
.end method

.method public removeCallbacks(Lcom/bytedance/monitor/util/thread/e;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->f:Lcom/bytedance/monitor/util/thread/d;

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v0, p1}, Lcom/bytedance/monitor/util/thread/d;->removeTask(Lcom/bytedance/monitor/util/thread/e;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public removeControlledTimeTask(Lcom/bytedance/apm/thread/b$b;)V
    .locals 1

    if-eqz p1, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->b:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/bytedance/apm/thread/b;->b:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/apm/thread/b;->h:Lcom/bytedance/monitor/util/thread/e;

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/thread/b;->removeCallbacks(Lcom/bytedance/monitor/util/thread/e;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public removeTimeTask(Lcom/bytedance/apm/thread/b$b;)V
    .locals 1

    if-eqz p1, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public resumeTimer()V
    .locals 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/thread/b;->d:Z

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->g:Lcom/bytedance/monitor/util/thread/e;

    invoke-virtual {p0, v0}, Lcom/bytedance/apm/thread/b;->removeCallbacks(Lcom/bytedance/monitor/util/thread/e;)V

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->g:Lcom/bytedance/monitor/util/thread/e;

    sget-wide v1, Lcom/bytedance/apm/thread/b;->WAIT_INTERVAL_MS:J

    invoke-virtual {p0, v0, v1, v2}, Lcom/bytedance/apm/thread/b;->postDelay(Lcom/bytedance/monitor/util/thread/e;J)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->b:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->h:Lcom/bytedance/monitor/util/thread/e;

    invoke-virtual {p0, v0}, Lcom/bytedance/apm/thread/b;->removeCallbacks(Lcom/bytedance/monitor/util/thread/e;)V

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->h:Lcom/bytedance/monitor/util/thread/e;

    sget-wide v1, Lcom/bytedance/apm/thread/b;->e:J

    invoke-virtual {p0, v0, v1, v2}, Lcom/bytedance/apm/thread/b;->postDelay(Lcom/bytedance/monitor/util/thread/e;J)V

    :cond_1
    return-void
.end method

.method public sendMessage(Landroid/os/Message;)V
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/thread/b;->b()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/bytedance/apm/thread/b;->b()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method public stopTimer()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/thread/b;->d:Z

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->g:Lcom/bytedance/monitor/util/thread/e;

    invoke-virtual {p0, v0}, Lcom/bytedance/apm/thread/b;->removeCallbacks(Lcom/bytedance/monitor/util/thread/e;)V

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->h:Lcom/bytedance/monitor/util/thread/e;

    invoke-virtual {p0, v0}, Lcom/bytedance/apm/thread/b;->removeCallbacks(Lcom/bytedance/monitor/util/thread/e;)V

    return-void
.end method

.method public submitTask(Ljava/lang/Runnable;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->c:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->c:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->f:Lcom/bytedance/monitor/util/thread/d;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/bytedance/monitor/util/thread/d;->getIOExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/thread/b;->c:Ljava/util/concurrent/ExecutorService;

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/bytedance/apm/thread/b$3;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/thread/b$3;-><init>(Lcom/bytedance/apm/thread/b;)V

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/thread/b;->c:Ljava/util/concurrent/ExecutorService;

    :cond_1
    :goto_0
    monitor-exit p0

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/bytedance/apm/thread/b;->c:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method
