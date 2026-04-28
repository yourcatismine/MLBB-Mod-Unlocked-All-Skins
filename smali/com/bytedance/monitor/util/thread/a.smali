.class public Lcom/bytedance/monitor/util/thread/a;
.super Ljava/lang/Object;
.source "AsyncTaskManager.java"

# interfaces
.implements Lcom/bytedance/monitor/util/thread/d;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/monitor/util/thread/a$a;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "AsyncTaskManager"

.field private static final a:Ljava/lang/Object;

.field private static final b:I = 0x1

.field private static final c:I = 0x1

.field private static final d:I = 0x1

.field private static final e:Ljava/lang/String; = "io-task"

.field private static final f:Ljava/lang/String; = "light-weight-task"

.field private static final g:Ljava/lang/String; = "time-sensitive-task"


# instance fields
.field private h:Lcom/bytedance/monitor/util/thread/inner/c;

.field private i:Lcom/bytedance/monitor/util/thread/inner/c;

.field private j:Lcom/bytedance/monitor/util/thread/inner/c;

.field private k:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/bytedance/monitor/util/thread/b;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private l:Lcom/bytedance/monitor/util/thread/f;

.field private m:Lcom/bytedance/monitor/util/thread/d$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/bytedance/monitor/util/thread/a;->a:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    iput-object v0, p0, Lcom/bytedance/monitor/util/thread/a;->k:Ljava/util/Map;

    invoke-direct {p0}, Lcom/bytedance/monitor/util/thread/a;->a()V

    return-void
.end method

.method private a(Lcom/bytedance/monitor/util/thread/e;)Lcom/bytedance/monitor/util/thread/inner/d;
    .locals 1

    invoke-interface {p1}, Lcom/bytedance/monitor/util/thread/e;->getTaskType()Lcom/bytedance/monitor/util/thread/b;

    move-result-object p1

    sget-object v0, Lcom/bytedance/monitor/util/thread/b;->IO:Lcom/bytedance/monitor/util/thread/b;

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/monitor/util/thread/a;->getIOTaskExecutor()Lcom/bytedance/monitor/util/thread/inner/c;

    move-result-object p1

    return-object p1

    :cond_0
    sget-object v0, Lcom/bytedance/monitor/util/thread/b;->TIME_SENSITIVE:Lcom/bytedance/monitor/util/thread/b;

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/monitor/util/thread/a;->getTimeSensitiveHandlerThread()Lcom/bytedance/monitor/util/thread/inner/c;

    move-result-object p1

    return-object p1

    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/monitor/util/thread/a;->getLightWeightHandlerThread()Lcom/bytedance/monitor/util/thread/inner/c;

    move-result-object p1

    return-object p1
.end method

.method static synthetic a(Lcom/bytedance/monitor/util/thread/a;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/monitor/util/thread/a;->k:Ljava/util/Map;

    return-object p0
.end method

.method private a()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/bytedance/monitor/util/thread/a;->b(Lcom/bytedance/monitor/util/thread/f;)V

    invoke-direct {p0, v0}, Lcom/bytedance/monitor/util/thread/a;->a(Lcom/bytedance/monitor/util/thread/f;)V

    invoke-direct {p0, v0}, Lcom/bytedance/monitor/util/thread/a;->c(Lcom/bytedance/monitor/util/thread/f;)V

    return-void
.end method

.method private a(Lcom/bytedance/monitor/util/thread/f;)V
    .locals 4

    sget-object v0, Lcom/bytedance/monitor/util/thread/a;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/a;->h:Lcom/bytedance/monitor/util/thread/inner/c;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/monitor/util/thread/inner/b;

    const-string v2, "io-task"

    invoke-direct {v1, v2}, Lcom/bytedance/monitor/util/thread/inner/b;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Lcom/bytedance/monitor/util/thread/inner/b;->setLogListener(Lcom/bytedance/monitor/util/thread/f;)V

    new-instance v2, Lcom/bytedance/monitor/util/thread/a$1;

    invoke-direct {v2, p0}, Lcom/bytedance/monitor/util/thread/a$1;-><init>(Lcom/bytedance/monitor/util/thread/a;)V

    invoke-virtual {v1, v2}, Lcom/bytedance/monitor/util/thread/inner/b;->setThreadIdCallback(Lcom/bytedance/monitor/util/thread/inner/b$a;)V

    new-instance v2, Lcom/bytedance/monitor/util/thread/inner/c;

    const/4 v3, 0x1

    invoke-direct {v2, v3, v1}, Lcom/bytedance/monitor/util/thread/inner/c;-><init>(ILjava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v2, p1}, Lcom/bytedance/monitor/util/thread/inner/c;->setThreadLogListener(Lcom/bytedance/monitor/util/thread/f;)V

    iput-object v2, p0, Lcom/bytedance/monitor/util/thread/a;->h:Lcom/bytedance/monitor/util/thread/inner/c;

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private b(Lcom/bytedance/monitor/util/thread/f;)V
    .locals 4

    sget-object v0, Lcom/bytedance/monitor/util/thread/a;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/a;->i:Lcom/bytedance/monitor/util/thread/inner/c;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/monitor/util/thread/inner/b;

    const-string v2, "light-weight-task"

    invoke-direct {v1, v2}, Lcom/bytedance/monitor/util/thread/inner/b;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Lcom/bytedance/monitor/util/thread/inner/b;->setLogListener(Lcom/bytedance/monitor/util/thread/f;)V

    new-instance v2, Lcom/bytedance/monitor/util/thread/a$2;

    invoke-direct {v2, p0}, Lcom/bytedance/monitor/util/thread/a$2;-><init>(Lcom/bytedance/monitor/util/thread/a;)V

    invoke-virtual {v1, v2}, Lcom/bytedance/monitor/util/thread/inner/b;->setThreadIdCallback(Lcom/bytedance/monitor/util/thread/inner/b$a;)V

    new-instance v2, Lcom/bytedance/monitor/util/thread/inner/c;

    const/4 v3, 0x1

    invoke-direct {v2, v3, v1}, Lcom/bytedance/monitor/util/thread/inner/c;-><init>(ILjava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v2, p1}, Lcom/bytedance/monitor/util/thread/inner/c;->setThreadLogListener(Lcom/bytedance/monitor/util/thread/f;)V

    iput-object v2, p0, Lcom/bytedance/monitor/util/thread/a;->i:Lcom/bytedance/monitor/util/thread/inner/c;

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private c(Lcom/bytedance/monitor/util/thread/f;)V
    .locals 4

    sget-object v0, Lcom/bytedance/monitor/util/thread/a;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/a;->j:Lcom/bytedance/monitor/util/thread/inner/c;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/monitor/util/thread/inner/b;

    const-string v2, "time-sensitive-task"

    invoke-direct {v1, v2}, Lcom/bytedance/monitor/util/thread/inner/b;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Lcom/bytedance/monitor/util/thread/inner/b;->setLogListener(Lcom/bytedance/monitor/util/thread/f;)V

    new-instance v2, Lcom/bytedance/monitor/util/thread/a$3;

    invoke-direct {v2, p0}, Lcom/bytedance/monitor/util/thread/a$3;-><init>(Lcom/bytedance/monitor/util/thread/a;)V

    invoke-virtual {v1, v2}, Lcom/bytedance/monitor/util/thread/inner/b;->setThreadIdCallback(Lcom/bytedance/monitor/util/thread/inner/b$a;)V

    new-instance v2, Lcom/bytedance/monitor/util/thread/inner/c;

    const/4 v3, 0x1

    invoke-direct {v2, v3, v1}, Lcom/bytedance/monitor/util/thread/inner/c;-><init>(ILjava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v2, p1}, Lcom/bytedance/monitor/util/thread/inner/c;->setThreadLogListener(Lcom/bytedance/monitor/util/thread/f;)V

    iput-object v2, p0, Lcom/bytedance/monitor/util/thread/a;->j:Lcom/bytedance/monitor/util/thread/inner/c;

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public static getInstance()Lcom/bytedance/monitor/util/thread/a;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/util/thread/a$a;->a:Lcom/bytedance/monitor/util/thread/a;

    return-object v0
.end method


# virtual methods
.method public directReportError(Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/a;->m:Lcom/bytedance/monitor/util/thread/d$a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Lcom/bytedance/monitor/util/thread/d$a;->directReportError(Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public getIOExecutor()Ljava/util/concurrent/ExecutorService;
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/monitor/util/thread/a;->getIOTaskExecutor()Lcom/bytedance/monitor/util/thread/inner/c;

    move-result-object v0

    return-object v0
.end method

.method public getIOTaskExecutor()Lcom/bytedance/monitor/util/thread/inner/c;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/a;->h:Lcom/bytedance/monitor/util/thread/inner/c;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/a;->l:Lcom/bytedance/monitor/util/thread/f;

    invoke-direct {p0, v0}, Lcom/bytedance/monitor/util/thread/a;->a(Lcom/bytedance/monitor/util/thread/f;)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/a;->h:Lcom/bytedance/monitor/util/thread/inner/c;

    return-object v0
.end method

.method public getLightWeightHandlerThread()Lcom/bytedance/monitor/util/thread/inner/c;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/a;->i:Lcom/bytedance/monitor/util/thread/inner/c;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/a;->l:Lcom/bytedance/monitor/util/thread/f;

    invoke-direct {p0, v0}, Lcom/bytedance/monitor/util/thread/a;->b(Lcom/bytedance/monitor/util/thread/f;)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/a;->i:Lcom/bytedance/monitor/util/thread/inner/c;

    return-object v0
.end method

.method public getThreadLogListener()Lcom/bytedance/monitor/util/thread/f;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/a;->l:Lcom/bytedance/monitor/util/thread/f;

    return-object v0
.end method

.method public getTimeSensitiveHandlerThread()Lcom/bytedance/monitor/util/thread/inner/c;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/a;->j:Lcom/bytedance/monitor/util/thread/inner/c;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/a;->l:Lcom/bytedance/monitor/util/thread/f;

    invoke-direct {p0, v0}, Lcom/bytedance/monitor/util/thread/a;->c(Lcom/bytedance/monitor/util/thread/f;)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/a;->j:Lcom/bytedance/monitor/util/thread/inner/c;

    return-object v0
.end method

.method public getWorkThreadId(Lcom/bytedance/monitor/util/thread/b;)J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/a;->k:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public isPending(Lcom/bytedance/monitor/util/thread/e;)Z
    .locals 1

    :try_start_0
    invoke-direct {p0, p1}, Lcom/bytedance/monitor/util/thread/a;->a(Lcom/bytedance/monitor/util/thread/e;)Lcom/bytedance/monitor/util/thread/inner/d;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bytedance/monitor/util/thread/inner/d;->isPending(Lcom/bytedance/monitor/util/thread/e;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    const-string v0, "Apm-Async-task-isPending"

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/monitor/util/thread/a;->directReportError(Ljava/lang/Throwable;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public post(Lcom/bytedance/monitor/util/thread/e;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-direct {p0, p1}, Lcom/bytedance/monitor/util/thread/a;->a(Lcom/bytedance/monitor/util/thread/e;)Lcom/bytedance/monitor/util/thread/inner/d;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bytedance/monitor/util/thread/inner/d;->post(Lcom/bytedance/monitor/util/thread/e;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v0, "Apm-Async-task-post"

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/monitor/util/thread/a;->directReportError(Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public postDelayed(Lcom/bytedance/monitor/util/thread/e;J)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-direct {p0, p1}, Lcom/bytedance/monitor/util/thread/a;->a(Lcom/bytedance/monitor/util/thread/e;)Lcom/bytedance/monitor/util/thread/inner/d;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/bytedance/monitor/util/thread/inner/d;->postDelayed(Lcom/bytedance/monitor/util/thread/e;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string p2, "Apm-Async-task-postDelayed"

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/monitor/util/thread/a;->directReportError(Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public release()V
    .locals 2

    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/monitor/util/thread/a;->getIOTaskExecutor()Lcom/bytedance/monitor/util/thread/inner/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/monitor/util/thread/inner/c;->release()V

    invoke-virtual {p0}, Lcom/bytedance/monitor/util/thread/a;->getLightWeightHandlerThread()Lcom/bytedance/monitor/util/thread/inner/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/monitor/util/thread/inner/c;->release()V

    invoke-virtual {p0}, Lcom/bytedance/monitor/util/thread/a;->getTimeSensitiveHandlerThread()Lcom/bytedance/monitor/util/thread/inner/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/monitor/util/thread/inner/c;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "Apm-Async-task-release"

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/monitor/util/thread/a;->directReportError(Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public removeTask(Lcom/bytedance/monitor/util/thread/e;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-direct {p0, p1}, Lcom/bytedance/monitor/util/thread/a;->a(Lcom/bytedance/monitor/util/thread/e;)Lcom/bytedance/monitor/util/thread/inner/d;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bytedance/monitor/util/thread/inner/d;->removeTask(Lcom/bytedance/monitor/util/thread/e;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v0, "Apm-Async-task-removeTask"

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/monitor/util/thread/a;->directReportError(Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public scheduleWithFixedDelay(Lcom/bytedance/monitor/util/thread/e;JJ)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-direct {p0, p1}, Lcom/bytedance/monitor/util/thread/a;->a(Lcom/bytedance/monitor/util/thread/e;)Lcom/bytedance/monitor/util/thread/inner/d;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-interface/range {v0 .. v5}, Lcom/bytedance/monitor/util/thread/inner/d;->scheduleWithFixedDelay(Lcom/bytedance/monitor/util/thread/e;JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string p2, "Apm-Async-task-removeTask"

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/monitor/util/thread/a;->directReportError(Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setExceptionListener(Lcom/bytedance/monitor/util/thread/d$a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/util/thread/a;->m:Lcom/bytedance/monitor/util/thread/d$a;

    return-void
.end method

.method public setIOExecutor(Ljava/util/concurrent/ExecutorService;)V
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/monitor/util/thread/a;->getIOTaskExecutor()Lcom/bytedance/monitor/util/thread/inner/c;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/monitor/util/thread/inner/c;->setOuterExecutor(Ljava/util/concurrent/ExecutorService;)V

    return-void
.end method

.method public setTaskOverTime(Lcom/bytedance/monitor/util/thread/b;I)V
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/util/thread/b;->IO:Lcom/bytedance/monitor/util/thread/b;

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/monitor/util/thread/a;->getIOTaskExecutor()Lcom/bytedance/monitor/util/thread/inner/c;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bytedance/monitor/util/thread/inner/c;->setTaskOverTime(I)V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/bytedance/monitor/util/thread/b;->TIME_SENSITIVE:Lcom/bytedance/monitor/util/thread/b;

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/monitor/util/thread/a;->getTimeSensitiveHandlerThread()Lcom/bytedance/monitor/util/thread/inner/c;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bytedance/monitor/util/thread/inner/c;->setTaskOverTime(I)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/monitor/util/thread/a;->getLightWeightHandlerThread()Lcom/bytedance/monitor/util/thread/inner/c;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bytedance/monitor/util/thread/inner/c;->setTaskOverTime(I)V

    :goto_0
    return-void
.end method

.method public setThreadLogListener(Lcom/bytedance/monitor/util/thread/f;)V
    .locals 1

    iput-object p1, p0, Lcom/bytedance/monitor/util/thread/a;->l:Lcom/bytedance/monitor/util/thread/f;

    invoke-virtual {p0}, Lcom/bytedance/monitor/util/thread/a;->getIOTaskExecutor()Lcom/bytedance/monitor/util/thread/inner/c;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/monitor/util/thread/inner/c;->setThreadLogListener(Lcom/bytedance/monitor/util/thread/f;)V

    invoke-virtual {p0}, Lcom/bytedance/monitor/util/thread/a;->getLightWeightHandlerThread()Lcom/bytedance/monitor/util/thread/inner/c;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/monitor/util/thread/inner/c;->setThreadLogListener(Lcom/bytedance/monitor/util/thread/f;)V

    invoke-virtual {p0}, Lcom/bytedance/monitor/util/thread/a;->getTimeSensitiveHandlerThread()Lcom/bytedance/monitor/util/thread/inner/c;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/monitor/util/thread/inner/c;->setThreadLogListener(Lcom/bytedance/monitor/util/thread/f;)V

    return-void
.end method
