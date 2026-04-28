.class public Lcom/bytedance/ttgame/library/boot_manager/BootManager;
.super Ljava/lang/Object;
.source "BootManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BootManager"

.field private static volatile sInstance:Lcom/bytedance/ttgame/library/boot_manager/BootManager;


# instance fields
.field private final afterDidAndIidGetTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final afterDidGetTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final afterMainTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final afterModuleInitTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final attachBaseContextTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final bootTasks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/bytedance/ttgame/library/boot_manager/BootTask;",
            ">;"
        }
    .end annotation
.end field

.field private config:Lcom/bytedance/ttgame/library/boot_manager/BootConfig;

.field private moduleContext:Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;

.field private final sdkInitTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final sortedTasks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/ttgame/library/boot_manager/BootTask;",
            ">;"
        }
    .end annotation
.end field

.field private subProcessLimitFlag:Z

.field private subProcessName:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->config:Lcom/bytedance/ttgame/library/boot_manager/BootConfig;

    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->bootTasks:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->sortedTasks:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->sdkInitTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->afterMainTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->afterDidGetTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->attachBaseContextTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->afterDidAndIidGetTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->afterModuleInitTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->moduleContext:Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;

    iput-boolean v2, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->subProcessLimitFlag:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->subProcessName:Ljava/lang/String;

    return-void
.end method

.method private fillTasks(Ljava/lang/Class;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Class;

    const-class v2, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p1, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->moduleContext:Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;

    aput-object v2, v0, v3

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/ttgame/library/boot_manager/BootTask;

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->addTask(Ljava/lang/Class;Lcom/bytedance/ttgame/library/boot_manager/BootTask;)V

    invoke-virtual {v0}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->subTasks()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->subTasks()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/ttgame/library/boot_manager/BootTask;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->addTask(Ljava/lang/Class;Lcom/bytedance/ttgame/library/boot_manager/BootTask;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private getConfig()Lcom/bytedance/ttgame/library/boot_manager/BootConfig;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->config:Lcom/bytedance/ttgame/library/boot_manager/BootConfig;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "must set config before call getInstance"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getInstance()Lcom/bytedance/ttgame/library/boot_manager/BootManager;
    .locals 2

    sget-object v0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->sInstance:Lcom/bytedance/ttgame/library/boot_manager/BootManager;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->sInstance:Lcom/bytedance/ttgame/library/boot_manager/BootManager;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/ttgame/library/boot_manager/BootManager;

    invoke-direct {v1}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;-><init>()V

    sput-object v1, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->sInstance:Lcom/bytedance/ttgame/library/boot_manager/BootManager;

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
    :goto_0
    sget-object v0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->sInstance:Lcom/bytedance/ttgame/library/boot_manager/BootManager;

    return-object v0
.end method

.method private isDowngrade()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->config:Lcom/bytedance/ttgame/library/boot_manager/BootConfig;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->isDowngrade()Z

    move-result v0

    return v0
.end method

.method private loadBootTasksFormImpls(Lcom/bytedance/ttgame/library/module_manager/Component;)V
    .locals 3

    invoke-virtual {p1}, Lcom/bytedance/ttgame/library/module_manager/Component;->getImpls()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "com.bytedance.ttgame.module."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".Task"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->fillTasks(Ljava/lang/Class;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "load boot task from impls failed "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BootManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    return-void
.end method

.method private runTask(I)V
    .locals 6

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->sortedTasks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/ttgame/library/boot_manager/BootTask;

    invoke-virtual {v3}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->runOn()I

    move-result v4

    if-eqz v4, :cond_3

    if-eq v4, v2, :cond_2

    const/4 v5, 0x3

    if-eq v4, v5, :cond_1

    goto :goto_1

    :cond_1
    invoke-direct {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->getConfig()Lcom/bytedance/ttgame/library/boot_manager/BootConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->getIdleExecutor()Ljava/util/concurrent/Executor;

    move-result-object v4

    new-instance v5, Lcom/bytedance/ttgame/library/boot_manager/BootManager$3;

    invoke-direct {v5, p0, v3, p1}, Lcom/bytedance/ttgame/library/boot_manager/BootManager$3;-><init>(Lcom/bytedance/ttgame/library/boot_manager/BootManager;Lcom/bytedance/ttgame/library/boot_manager/BootTask;I)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_2
    invoke-direct {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->getConfig()Lcom/bytedance/ttgame/library/boot_manager/BootConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->getSerialExecutor()Ljava/util/concurrent/Executor;

    move-result-object v4

    new-instance v5, Lcom/bytedance/ttgame/library/boot_manager/BootManager$2;

    invoke-direct {v5, p0, v3, p1}, Lcom/bytedance/ttgame/library/boot_manager/BootManager$2;-><init>(Lcom/bytedance/ttgame/library/boot_manager/BootManager;Lcom/bytedance/ttgame/library/boot_manager/BootTask;I)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_3
    if-eqz v0, :cond_4

    invoke-virtual {v3, p1}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->clearFlagAndTryStart(I)V

    goto :goto_1

    :cond_4
    invoke-direct {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->getConfig()Lcom/bytedance/ttgame/library/boot_manager/BootConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v4

    new-instance v5, Lcom/bytedance/ttgame/library/boot_manager/BootManager$1;

    invoke-direct {v5, p0, v3, p1}, Lcom/bytedance/ttgame/library/boot_manager/BootManager$1;-><init>(Lcom/bytedance/ttgame/library/boot_manager/BootManager;Lcom/bytedance/ttgame/library/boot_manager/BootTask;I)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_5
    return-void
.end method

.method private sort()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->bootTasks:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_0

    :try_start_0
    new-instance v0, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;

    invoke-direct {v0}, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;-><init>()V

    iget-object v1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->bootTasks:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;->buildGraph(Ljava/util/Map;)V

    iget-object v1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->sortedTasks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/library/boot_manager/DirectedGraph;->topologicalSort()Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sorted tasks failed, "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BootManager"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method private tryTriggerMainActivityTasks()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->afterDidGetTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->afterMainTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->runTask(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addTask(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    :try_start_0
    invoke-direct {p0, p1}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->fillTasks(Ljava/lang/Class;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "add boot task failed "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BootManager"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method addTask(Ljava/lang/Class;Lcom/bytedance/ttgame/library/boot_manager/BootTask;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/bytedance/ttgame/library/boot_manager/BootTask;",
            ")V"
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->bootTasks:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "add task failed,"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "BootManager"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public config(Lcom/bytedance/ttgame/library/boot_manager/BootConfig;)V
    .locals 2

    iput-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->config:Lcom/bytedance/ttgame/library/boot_manager/BootConfig;

    new-instance v0, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;

    invoke-virtual {p1}, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->getSdkConfig()Lcom/bytedance/ttgame/core/SdkConfig;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;-><init>(Landroid/content/Context;Lcom/bytedance/ttgame/core/SdkConfig;)V

    iput-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->moduleContext:Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;

    return-void
.end method

.method getBootTaskMonitor()Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->config:Lcom/bytedance/ttgame/library/boot_manager/BootConfig;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->getTaskMonitor()Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSubProcessName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->subProcessName:Ljava/lang/String;

    return-object v0
.end method

.method public getTask(Ljava/lang/Class;)Lcom/bytedance/ttgame/library/boot_manager/BootTask;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/bytedance/ttgame/library/boot_manager/BootTask;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->bootTasks:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/ttgame/library/boot_manager/BootTask;

    return-object p1
.end method

.method public isSubProcessLimitFlag()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->subProcessLimitFlag:Z

    return v0
.end method

.method public loadBootTasks()V
    .locals 7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-object v2, Lcom/bytedance/ttgame/library/module_manager/ModuleManager;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/ModuleManager;

    invoke-virtual {v2}, Lcom/bytedance/ttgame/library/module_manager/ModuleManager;->getAllComponents()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const-string v4, "BootManager"

    if-nez v3, :cond_0

    const-string v2, "can not find any modules, please check !!"

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_0
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/ttgame/library/module_manager/Component;

    :try_start_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "com.bytedance.ttgame.module."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/bytedance/ttgame/library/module_manager/Component;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".Task"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->fillTasks(Ljava/lang/Class;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "load boot task failed "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/bytedance/ttgame/library/module_manager/Component;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v3}, Lcom/bytedance/ttgame/library/module_manager/Component;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "adattribution"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-direct {p0, v3}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->loadBootTasksFormImpls(Lcom/bytedance/ttgame/library/module_manager/Component;)V

    goto :goto_0

    :cond_2
    :goto_1
    invoke-direct {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->sort()V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "loadBootTasks finished and cost "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v0

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onRelease()V
    .locals 2

    const-string v0, "BootManager"

    const-string v1, "onRelease"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->sortedTasks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget-object v1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->bootTasks:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->sortedTasks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/ttgame/library/boot_manager/BootTask;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->release()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->bootTasks:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/ttgame/library/boot_manager/BootTask;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->release()V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public onTrigger(I)V
    .locals 3
    .param p1    # I
        .annotation runtime Lcom/bytedance/ttgame/library/boot_manager/TriggerType;
        .end annotation
    .end param

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onTrigger "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BootManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->isDowngrade()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-ne p1, v2, :cond_2

    const-string p1, "enter downgrade mode and init all tasks"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->sortedTasks:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->bootTasks:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->sortedTasks:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/ttgame/library/boot_manager/BootTask;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->doInit()V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->bootTasks:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/ttgame/library/boot_manager/BootTask;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->doInit()V

    goto :goto_1

    :cond_1
    return-void

    :cond_2
    const/4 v0, 0x4

    const/4 v1, 0x0

    if-ne p1, v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->afterMainTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->tryTriggerMainActivityTasks()V

    goto :goto_2

    :cond_3
    if-ne p1, v2, :cond_4

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->sdkInitTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-direct {p0, p1}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->runTask(I)V

    goto :goto_2

    :cond_4
    const/4 v0, 0x2

    if-ne p1, v0, :cond_5

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->afterDidGetTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-direct {p0, p1}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->runTask(I)V

    invoke-direct {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->tryTriggerMainActivityTasks()V

    goto :goto_2

    :cond_5
    const/16 v0, 0x8

    if-ne p1, v0, :cond_6

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->attachBaseContextTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-direct {p0, p1}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->runTask(I)V

    goto :goto_2

    :cond_6
    const/16 v0, 0x10

    if-ne p1, v0, :cond_7

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->afterDidAndIidGetTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-direct {p0, p1}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->runTask(I)V

    goto :goto_2

    :cond_7
    const/16 v0, 0x20

    if-ne p1, v0, :cond_8

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->afterModuleInitTrigger:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-direct {p0, p1}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->runTask(I)V

    :cond_8
    :goto_2
    return-void
.end method

.method public setLimitSubProcessName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->subProcessName:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->subProcessLimitFlag:Z

    return-void
.end method

.method public waitTasks(Lcom/bytedance/ttgame/library/boot_manager/BootTaskType;)V
    .locals 4

    :try_start_0
    invoke-interface {p1}, Lcom/bytedance/ttgame/library/boot_manager/BootTaskType;->value()[Ljava/lang/Class;

    move-result-object p1

    array-length v0, p1

    if-lez v0, :cond_0

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    invoke-static {}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->getInstance()Lcom/bytedance/ttgame/library/boot_manager/BootManager;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->getTask(Ljava/lang/Class;)Lcom/bytedance/ttgame/library/boot_manager/BootTask;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->waitInit()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u670d\u52a1\u65b9\u6cd5\u8c03\u7528\u65f6\uff0c\u786e\u4fdd\u521d\u59cb\u5316\u4efb\u52a1\u5b8c\u6210\u51fa\u9519 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BootManager"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method
