.class public Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;
.super Ljava/lang/Object;
.source "TaskRunnerImpl.java"

# interfaces
.implements Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunner;


# annotations
.annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/JNINamespace;
    value = "base"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$Natives;,
        Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$TaskRunnerCleaner;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final sCleaners:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$TaskRunnerCleaner;",
            ">;"
        }
    .end annotation
.end field

.field private static final sQueue:Ljava/lang/ref/ReferenceQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/ReferenceQueue<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mDidOneTimeInitialization:Z

.field private volatile mNativeTaskRunnerAndroid:J

.field private mPreNativeDelayedTasks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/Runnable;",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mPreNativeTaskLock:Ljava/lang/Object;

.field private mPreNativeTasks:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field protected final mRunPreNativeTaskClosure:Ljava/lang/Runnable;

.field private final mTaskRunnerType:I

.field private final mTaskTraits:Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    sput-object v0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->sQueue:Ljava/lang/ref/ReferenceQueue;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->sCleaners:Ljava/util/Set;

    return-void
.end method

.method constructor <init>(Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;)V
    .locals 2

    const-string v0, "TaskRunnerImpl"

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;-><init>(Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;Ljava/lang/String;I)V

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->destroyGarbageCollectedTaskRunners()V

    return-void
.end method

.method protected constructor <init>(Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p2, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$$ExternalSyntheticLambda0;-><init>(Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;)V

    iput-object p2, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mRunPreNativeTaskClosure:Ljava/lang/Runnable;

    new-instance p2, Ljava/lang/Object;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTaskLock:Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;->withExplicitDestination()Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;

    move-result-object p1

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mTaskTraits:Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;

    iput p3, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mTaskRunnerType:I

    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/ReferenceQueue;
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->sQueue:Ljava/lang/ref/ReferenceQueue;

    return-object v0
.end method

.method static synthetic access$100(Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;)J
    .locals 2

    iget-wide v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mNativeTaskRunnerAndroid:J

    return-wide v0
.end method

.method private static destroyGarbageCollectedTaskRunners()V
    .locals 2

    :goto_0
    sget-object v0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->sQueue:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v0}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v0

    check-cast v0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$TaskRunnerCleaner;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$TaskRunnerCleaner;->destroy()V

    sget-object v1, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->sCleaners:Ljava/util/Set;

    monitor-enter v1

    :try_start_0
    invoke-interface {v1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method private oneTimeInitialization()V
    .locals 1

    iget-boolean v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mDidOneTimeInitialization:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mDidOneTimeInitialization:Z

    invoke-static {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/PostTask;->registerPreNativeTaskRunner(Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->initNativeTaskRunner()V

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTasks:Ljava/util/LinkedList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mPreNativeDelayedTasks:Ljava/util/List;

    :goto_0
    return-void
.end method


# virtual methods
.method protected belongsToCurrentThreadInternal()Ljava/lang/Boolean;
    .locals 5

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTaskLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->oneTimeInitialization()V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-wide v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mNativeTaskRunnerAndroid:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImplJni;->get()Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$Natives;

    move-result-object v0

    iget-wide v1, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mNativeTaskRunnerAndroid:J

    invoke-interface {v0, v1, v2}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$Natives;->belongsToCurrentThread(J)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method initNativeTaskRunner()V
    .locals 13

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImplJni;->get()Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$Natives;

    move-result-object v0

    iget v1, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mTaskRunnerType:I

    iget-object v2, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mTaskTraits:Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;

    iget v2, v2, Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;->mPriority:I

    iget-object v3, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mTaskTraits:Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;

    iget-boolean v3, v3, Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;->mMayBlock:Z

    iget-object v4, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mTaskTraits:Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;

    iget-boolean v4, v4, Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;->mUseThreadPool:Z

    iget-object v5, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mTaskTraits:Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;

    iget-byte v5, v5, Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;->mExtensionId:B

    iget-object v6, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mTaskTraits:Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;

    iget-object v6, v6, Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;->mExtensionData:[B

    invoke-interface/range {v0 .. v6}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$Natives;->init(IIZZB[B)J

    move-result-wide v0

    iget-object v2, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTaskLock:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v3, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTasks:Ljava/util/LinkedList;

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v10, v5

    check-cast v10, Ljava/lang/Runnable;

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImplJni;->get()Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$Natives;

    move-result-object v7

    const-wide/16 v11, 0x0

    move-wide v8, v0

    invoke-interface/range {v7 .. v12}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$Natives;->postDelayedTask(JLjava/lang/Runnable;J)V

    goto :goto_0

    :cond_0
    iput-object v4, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTasks:Ljava/util/LinkedList;

    :cond_1
    iget-object v3, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mPreNativeDelayedTasks:Ljava/util/List;

    if-eqz v3, :cond_3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/Pair;

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImplJni;->get()Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$Natives;

    move-result-object v7

    iget-object v6, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v10, v6

    check-cast v10, Ljava/lang/Runnable;

    iget-object v5, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    move-wide v8, v0

    invoke-interface/range {v7 .. v12}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$Natives;->postDelayedTask(JLjava/lang/Runnable;J)V

    goto :goto_1

    :cond_2
    iput-object v4, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mPreNativeDelayedTasks:Ljava/util/List;

    :cond_3
    iput-wide v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mNativeTaskRunnerAndroid:J

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->sCleaners:Ljava/util/Set;

    monitor-enter v0

    :try_start_1
    new-instance v1, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$TaskRunnerCleaner;

    invoke-direct {v1, p0}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$TaskRunnerCleaner;-><init>(Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->destroyGarbageCollectedTaskRunners()V

    return-void

    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method

.method public postDelayedTask(Ljava/lang/Runnable;J)V
    .locals 11

    iget-wide v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mNativeTaskRunnerAndroid:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImplJni;->get()Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$Natives;

    move-result-object v5

    iget-wide v6, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mNativeTaskRunnerAndroid:J

    move-object v8, p1

    move-wide v9, p2

    invoke-interface/range {v5 .. v10}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$Natives;->postDelayedTask(JLjava/lang/Runnable;J)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTaskLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->oneTimeInitialization()V

    iget-wide v4, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mNativeTaskRunnerAndroid:J

    cmp-long v1, v4, v2

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImplJni;->get()Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$Natives;

    move-result-object v4

    iget-wide v5, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mNativeTaskRunnerAndroid:J

    move-object v7, p1

    move-wide v8, p2

    invoke-interface/range {v4 .. v9}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl$Natives;->postDelayedTask(JLjava/lang/Runnable;J)V

    monitor-exit v0

    return-void

    :cond_1
    cmp-long v1, p2, v2

    if-nez v1, :cond_2

    iget-object p2, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTasks:Ljava/util/LinkedList;

    invoke-virtual {p2, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->schedulePreNativeTask()V

    goto :goto_0

    :cond_2
    new-instance v1, Landroid/util/Pair;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-direct {v1, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mPreNativeDelayedTasks:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public postTask(Ljava/lang/Runnable;)V
    .locals 2

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->postDelayedTask(Ljava/lang/Runnable;J)V

    return-void
.end method

.method protected runPreNativeTask()V
    .locals 3

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTaskLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTasks:Ljava/util/LinkedList;

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mTaskTraits:Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;

    iget v0, v0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;->mPriority:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/16 v0, 0xa

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    :goto_0
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method protected schedulePreNativeTask()V
    .locals 2

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/task/PostTask;->getPrenativeThreadPoolExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    iget-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->mRunPreNativeTaskClosure:Ljava/lang/Runnable;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
