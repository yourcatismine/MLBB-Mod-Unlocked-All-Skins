.class public Lcom/bytedance/apm/perf/memory/a;
.super Ljava/lang/Object;
.source "DetectActivityLeakTask.java"


# static fields
.field private static final a:Ljava/lang/String; = "DetectActivityLeakTask"

.field private static final b:Ljava/lang/String; = "LeakCheck-Thread"

.field private static final c:Ljava/lang/String; = "activity_leak_switch"

.field private static final d:J = 0xea60L

.field private static h:Lcom/bytedance/apm/perf/memory/a;

.field private static i:Z


# instance fields
.field private e:Landroid/os/Handler;

.field private f:Ljava/lang/ref/ReferenceQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/ReferenceQueue<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private g:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private j:Lcom/bytedance/apm/config/b;

.field private k:J

.field private volatile l:Lcom/bytedance/monitor/util/thread/d;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm/perf/memory/a;

    invoke-direct {v0}, Lcom/bytedance/apm/perf/memory/a;-><init>()V

    sput-object v0, Lcom/bytedance/apm/perf/memory/a;->h:Lcom/bytedance/apm/perf/memory/a;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/apm/perf/memory/a;->i:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a()J
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/apm/perf/memory/a;->k:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    const-wide/32 v0, 0xea60

    iput-wide v0, p0, Lcom/bytedance/apm/perf/memory/a;->k:J

    :cond_0
    iget-wide v0, p0, Lcom/bytedance/apm/perf/memory/a;->k:J

    return-wide v0
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/memory/a;Landroid/app/Activity;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/perf/memory/a;->d(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/memory/a;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/perf/memory/a;->g:Ljava/util/Set;

    return-object p0
.end method

.method private a(Landroid/app/Activity;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/perf/memory/a;->e:Landroid/os/Handler;

    new-instance v1, Lcom/bytedance/apm/perf/memory/a$3;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/apm/perf/memory/a$3;-><init>(Lcom/bytedance/apm/perf/memory/a;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private a(Landroid/app/Application;)V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/bytedance/apm/perf/memory/a;->e:Landroid/os/Handler;

    new-instance v0, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/perf/memory/a;->f:Ljava/lang/ref/ReferenceQueue;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/perf/memory/a;->g:Ljava/util/Set;

    invoke-static {}, Lcom/bytedance/monitor/util/thread/c;->getAsyncTaskManagerInstance()Lcom/bytedance/monitor/util/thread/d;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/perf/memory/a;->l:Lcom/bytedance/monitor/util/thread/d;

    new-instance v0, Lcom/bytedance/apm/perf/memory/a$1;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/perf/memory/a$1;-><init>(Lcom/bytedance/apm/perf/memory/a;)V

    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/memory/a;Lcom/bytedance/apm/perf/memory/utils/b;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm/perf/memory/a;->a(Lcom/bytedance/apm/perf/memory/utils/b;Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/bytedance/apm/perf/memory/utils/b;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/perf/memory/a;->l:Lcom/bytedance/monitor/util/thread/d;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/memory/a;->l:Lcom/bytedance/monitor/util/thread/d;

    new-instance v1, Lcom/bytedance/apm/perf/memory/a$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/bytedance/apm/perf/memory/a$2;-><init>(Lcom/bytedance/apm/perf/memory/a;Lcom/bytedance/apm/perf/memory/utils/b;Ljava/lang/String;)V

    const-string p1, "LeakCheck-Thread"

    invoke-static {p1, v1}, Lcom/bytedance/monitor/util/thread/c;->wrapLightWeightTask(Ljava/lang/String;Ljava/lang/Runnable;)Lcom/bytedance/monitor/util/thread/e;

    move-result-object p1

    invoke-direct {p0}, Lcom/bytedance/apm/perf/memory/a;->a()J

    move-result-wide v1

    invoke-interface {v0, p1, v1, v2}, Lcom/bytedance/monitor/util/thread/d;->postDelayed(Lcom/bytedance/monitor/util/thread/e;J)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/memory/a;Lcom/bytedance/apm/perf/memory/utils/b;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/perf/memory/a;->a(Lcom/bytedance/apm/perf/memory/utils/b;)Z

    move-result p0

    return p0
.end method

.method private a(Lcom/bytedance/apm/perf/memory/utils/b;)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/perf/memory/a;->g:Ljava/util/Set;

    iget-object p1, p1, Lcom/bytedance/apm/perf/memory/utils/b;->key:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method static synthetic b(Lcom/bytedance/apm/perf/memory/a;)Ljava/lang/ref/ReferenceQueue;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/perf/memory/a;->f:Ljava/lang/ref/ReferenceQueue;

    return-object p0
.end method

.method private b()V
    .locals 2

    const-wide/16 v0, 0x64

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method private b(Landroid/app/Activity;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/perf/memory/utils/a;->uploadLeakEvent(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "upload leak activity:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/app/Activity;->getLocalClassName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "DetectActivityLeakTask"

    invoke-static {p1, v0}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm/perf/memory/a;Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/perf/memory/a;->c(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm/perf/memory/a;Lcom/bytedance/apm/perf/memory/utils/b;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm/perf/memory/a;->b(Lcom/bytedance/apm/perf/memory/utils/b;Ljava/lang/String;)V

    return-void
.end method

.method private b(Lcom/bytedance/apm/perf/memory/utils/b;Ljava/lang/String;)V
    .locals 3

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Leak:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "DetectActivityLeakTask"

    invoke-static {p2, v0}, Lcom/bytedance/apm/logging/e;->e(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/apm/perf/memory/utils/b;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/Activity;

    if-nez p2, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/perf/memory/a;->j:Lcom/bytedance/apm/config/b;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/b;->isUnbindActivityLeak()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0, p2}, Lcom/bytedance/apm/perf/memory/a;->a(Landroid/app/Activity;)V

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm/perf/memory/a;->j:Lcom/bytedance/apm/config/b;

    invoke-virtual {v0}, Lcom/bytedance/apm/config/b;->isReportActivityLeakEvent()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0, p2}, Lcom/bytedance/apm/perf/memory/a;->b(Landroid/app/Activity;)V

    :cond_3
    iget-object v0, p0, Lcom/bytedance/apm/perf/memory/a;->g:Ljava/util/Set;

    iget-object p1, p1, Lcom/bytedance/apm/perf/memory/utils/b;->key:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/bytedance/apm/perf/memory/a;->j:Lcom/bytedance/apm/config/b;

    invoke-virtual {p1}, Lcom/bytedance/apm/config/b;->getActivityLeakListener()Lcom/bytedance/apm/perf/memory/b;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-interface {p1, p2}, Lcom/bytedance/apm/perf/memory/b;->onActivityLeaked(Landroid/app/Activity;)V

    :cond_4
    return-void
.end method

.method private c()V
    .locals 6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Runtime;->gc()V

    invoke-direct {p0}, Lcom/bytedance/apm/perf/memory/a;->b()V

    invoke-static {}, Ljava/lang/System;->runFinalization()V

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "GC time done, cost: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ms."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, v2, v1

    const-string v0, "DetectActivityLeakTask"

    invoke-static {v0, v2}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private c(Landroid/app/Activity;)V
    .locals 2

    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/perf/memory/a$4;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/apm/perf/memory/a$4;-><init>(Lcom/bytedance/apm/perf/memory/a;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/os/MessageQueue;->addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    return-void
.end method

.method static synthetic c(Lcom/bytedance/apm/perf/memory/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/perf/memory/a;->d()V

    return-void
.end method

.method static synthetic d(Lcom/bytedance/apm/perf/memory/a;)Lcom/bytedance/apm/config/b;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/perf/memory/a;->j:Lcom/bytedance/apm/config/b;

    return-object p0
.end method

.method private d(Landroid/app/Activity;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p1}, Landroid/app/Activity;->getLocalClassName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private d()V
    .locals 2

    :goto_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/memory/a;->f:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v0}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/perf/memory/utils/b;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/bytedance/apm/perf/memory/a;->g:Ljava/util/Set;

    iget-object v0, v0, Lcom/bytedance/apm/perf/memory/utils/b;->key:Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic e(Lcom/bytedance/apm/perf/memory/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/perf/memory/a;->c()V

    return-void
.end method

.method public static init(Landroid/app/Application;Lcom/bytedance/apm/config/b;)V
    .locals 1

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    sget-boolean v0, Lcom/bytedance/apm/perf/memory/a;->i:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/apm/perf/memory/a;->i:Z

    sget-object v0, Lcom/bytedance/apm/perf/memory/a;->h:Lcom/bytedance/apm/perf/memory/a;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/apm/perf/memory/a;->run(Landroid/app/Application;Lcom/bytedance/apm/config/b;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public run(Landroid/app/Application;Lcom/bytedance/apm/config/b;)V
    .locals 4

    iput-object p2, p0, Lcom/bytedance/apm/perf/memory/a;->j:Lcom/bytedance/apm/config/b;

    invoke-virtual {p2}, Lcom/bytedance/apm/config/b;->getWaitDetectActivityTimeMs()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/perf/memory/a;->k:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/perf/memory/a;->a(Landroid/app/Application;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "initActivityLeakCheck done, cost: "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    invoke-virtual {p2, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ms."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    aput-object p2, p1, v0

    const-string p2, "DetectActivityLeakTask"

    invoke-static {p2, p1}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    return-void
.end method
