.class public Lcom/bytedance/perf/monitor/c;
.super Ljava/lang/Object;
.source "AsyncEventManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/perf/monitor/c$b;,
        Lcom/bytedance/perf/monitor/c$a;
    }
.end annotation


# static fields
.field public static final ASYNC_EVENT_MANAGER_THREAD:Ljava/lang/String; = "AsyncEventManager-Thread"

.field public static WAIT_INTERVAL_MS:J = 0x7530L

.field private static final c:J = 0x1388L

.field private static g:J = 0x7530L


# instance fields
.field a:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/bytedance/perf/monitor/c$b;",
            ">;"
        }
    .end annotation
.end field

.field b:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/bytedance/perf/monitor/c$b;",
            ">;"
        }
    .end annotation
.end field

.field private volatile d:Ljava/util/concurrent/ExecutorService;

.field private e:Lcom/bytedance/apm/thread/d;

.field private volatile f:Z

.field private final h:Ljava/lang/Runnable;

.field private final i:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/perf/monitor/c;->f:Z

    new-instance v0, Lcom/bytedance/perf/monitor/c$1;

    invoke-direct {v0, p0}, Lcom/bytedance/perf/monitor/c$1;-><init>(Lcom/bytedance/perf/monitor/c;)V

    iput-object v0, p0, Lcom/bytedance/perf/monitor/c;->h:Ljava/lang/Runnable;

    new-instance v0, Lcom/bytedance/perf/monitor/c$2;

    invoke-direct {v0, p0}, Lcom/bytedance/perf/monitor/c$2;-><init>(Lcom/bytedance/perf/monitor/c;)V

    iput-object v0, p0, Lcom/bytedance/perf/monitor/c;->i:Ljava/lang/Runnable;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/perf/monitor/c;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/perf/monitor/c;->b:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Lcom/bytedance/apm/thread/d;

    const-string v1, "AsyncEventManager-Thread"

    invoke-direct {v0, v1}, Lcom/bytedance/apm/thread/d;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/thread/d;->start()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/perf/monitor/c$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/perf/monitor/c;-><init>()V

    return-void
.end method

.method static synthetic a()J
    .locals 2

    sget-wide v0, Lcom/bytedance/perf/monitor/c;->g:J

    return-wide v0
.end method

.method static synthetic a(Lcom/bytedance/perf/monitor/c;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/perf/monitor/c;->f:Z

    return p0
.end method

.method static synthetic b(Lcom/bytedance/perf/monitor/c;)Lcom/bytedance/apm/thread/d;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    return-object p0
.end method

.method public static getInstance()Lcom/bytedance/perf/monitor/c;
    .locals 1

    sget-object v0, Lcom/bytedance/perf/monitor/c$a;->a:Lcom/bytedance/perf/monitor/c;

    return-object v0
.end method

.method public static setPollingIntervalMs(J)V
    .locals 2

    const-wide/16 v0, 0x1388

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/perf/monitor/c;->g:J

    return-void
.end method


# virtual methods
.method public addControlledTimeTask(Lcom/bytedance/perf/monitor/c$b;)V
    .locals 3

    if-eqz p1, :cond_0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/perf/monitor/c;->f:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->b:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->i:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/thread/d;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->i:Ljava/lang/Runnable;

    sget-wide v1, Lcom/bytedance/perf/monitor/c;->g:J

    invoke-virtual {p1, v0, v1, v2}, Lcom/bytedance/apm/thread/d;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public addTimeTask(Lcom/bytedance/perf/monitor/c$b;)V
    .locals 3

    if-eqz p1, :cond_0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/perf/monitor/c;->f:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->h:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/thread/d;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->h:Ljava/lang/Runnable;

    sget-wide v1, Lcom/bytedance/perf/monitor/c;->WAIT_INTERVAL_MS:J

    invoke-virtual {p1, v0, v1, v2}, Lcom/bytedance/apm/thread/d;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public getLooper()Landroid/os/Looper;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/thread/d;->getLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public injectExecutor(Ljava/util/concurrent/ExecutorService;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/perf/monitor/c;->d:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public post(Ljava/lang/Runnable;)V
    .locals 1

    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/perf/monitor/c;->f:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/thread/d;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public postDelay(Ljava/lang/Runnable;J)V
    .locals 1

    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/perf/monitor/c;->f:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/apm/thread/d;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public removeCallbacks(Ljava/lang/Runnable;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/thread/d;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public removeControlledTimeTask(Lcom/bytedance/perf/monitor/c$b;)V
    .locals 1

    if-eqz p1, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->b:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/bytedance/perf/monitor/c;->b:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->i:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/thread/d;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public removeTimeTask(Lcom/bytedance/perf/monitor/c$b;)V
    .locals 1

    if-eqz p1, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public resumeTimer()V
    .locals 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/perf/monitor/c;->f:Z

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    iget-object v1, p0, Lcom/bytedance/perf/monitor/c;->h:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/d;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    iget-object v1, p0, Lcom/bytedance/perf/monitor/c;->h:Ljava/lang/Runnable;

    sget-wide v2, Lcom/bytedance/perf/monitor/c;->WAIT_INTERVAL_MS:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/apm/thread/d;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->b:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    iget-object v1, p0, Lcom/bytedance/perf/monitor/c;->i:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/d;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    iget-object v1, p0, Lcom/bytedance/perf/monitor/c;->i:Ljava/lang/Runnable;

    sget-wide v2, Lcom/bytedance/perf/monitor/c;->g:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/apm/thread/d;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method public sendMessage(Landroid/os/Message;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/thread/d;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public stopTimer()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/perf/monitor/c;->f:Z

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/bytedance/perf/monitor/c;->h:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/d;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->e:Lcom/bytedance/apm/thread/d;

    iget-object v1, p0, Lcom/bytedance/perf/monitor/c;->i:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/d;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public submitTask(Ljava/lang/Runnable;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->d:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->d:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_0

    new-instance v0, Lcom/bytedance/perf/monitor/c$3;

    invoke-direct {v0, p0}, Lcom/bytedance/perf/monitor/c$3;-><init>(Lcom/bytedance/perf/monitor/c;)V

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/perf/monitor/c;->d:Ljava/util/concurrent/ExecutorService;

    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/bytedance/perf/monitor/c;->d:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method
