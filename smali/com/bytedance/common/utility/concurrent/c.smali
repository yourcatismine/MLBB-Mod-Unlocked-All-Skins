.class public Lcom/bytedance/common/utility/concurrent/c;
.super Ljava/lang/Object;
.source "TTExecutors.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/common/utility/concurrent/c$a;,
        Lcom/bytedance/common/utility/concurrent/c$b;
    }
.end annotation


# static fields
.field public static final AVAILABLEPROCESSORS:I

.field public static final CORE_POOL_SIZE_CPU:I

.field public static final CORE_POOL_SIZE_NORMAL:I

.field public static final CORE_POOL_SIZE_SCHEDULED:I = 0x3

.field public static final CPU_COUNT:I

.field public static final DOWNLOAD_THREAD_COUNT:I = 0x2

.field public static final KEEP_ALIVE_SECONDS:I = 0x1e

.field public static final MAXIMUM_POOL_SIZE_CPU:I

.field public static final MAXIMUM_POOL_SIZE_NORMAL:I

.field public static final MAX_POOL_SIZE:I = 0x3

.field private static a:Ljava/util/concurrent/ExecutorService;

.field private static b:Ljava/util/concurrent/ExecutorService;

.field private static c:Ljava/util/concurrent/ExecutorService;

.field private static d:Ljava/util/concurrent/ScheduledExecutorService;

.field private static e:Ljava/util/concurrent/ExecutorService;

.field private static f:Ljava/util/concurrent/ExecutorService;

.field private static final g:Lcom/bytedance/common/utility/concurrent/c$b;

.field private static final h:Lcom/bytedance/common/utility/concurrent/c$b;

.field private static final i:Lcom/bytedance/common/utility/concurrent/c$b;

.field private static final j:Lcom/bytedance/common/utility/concurrent/c$b;

.field private static final k:Lcom/bytedance/common/utility/concurrent/c$b;

.field private static final l:Lcom/bytedance/common/utility/concurrent/c$a;

.field private static final m:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private static final n:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private static final o:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private static final p:Ljava/util/concurrent/RejectedExecutionHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 27

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    sput v0, Lcom/bytedance/common/utility/concurrent/c;->AVAILABLEPROCESSORS:I

    const/4 v1, 0x1

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    sput v0, Lcom/bytedance/common/utility/concurrent/c;->CPU_COUNT:I

    add-int/lit8 v2, v0, -0x1

    const/4 v3, 0x6

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    mul-int/lit8 v5, v2, 0x2

    sput v5, Lcom/bytedance/common/utility/concurrent/c;->CORE_POOL_SIZE_NORMAL:I

    mul-int/lit8 v2, v5, 0x2

    add-int/lit8 v6, v2, 0x1

    sput v6, Lcom/bytedance/common/utility/concurrent/c;->MAXIMUM_POOL_SIZE_NORMAL:I

    add-int/lit8 v2, v0, -0x1

    const/4 v13, 0x3

    invoke-static {v2, v13}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v15

    sput v15, Lcom/bytedance/common/utility/concurrent/c;->CORE_POOL_SIZE_CPU:I

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v16, v0, 0x1

    sput v16, Lcom/bytedance/common/utility/concurrent/c;->MAXIMUM_POOL_SIZE_CPU:I

    new-instance v11, Lcom/bytedance/common/utility/concurrent/c$b;

    const-string v0, "TTDefaultExecutors"

    invoke-direct {v11, v0}, Lcom/bytedance/common/utility/concurrent/c$b;-><init>(Ljava/lang/String;)V

    sput-object v11, Lcom/bytedance/common/utility/concurrent/c;->g:Lcom/bytedance/common/utility/concurrent/c$b;

    new-instance v0, Lcom/bytedance/common/utility/concurrent/c$b;

    const-string v2, "TTCpuExecutors"

    invoke-direct {v0, v2}, Lcom/bytedance/common/utility/concurrent/c$b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/bytedance/common/utility/concurrent/c;->h:Lcom/bytedance/common/utility/concurrent/c$b;

    new-instance v2, Lcom/bytedance/common/utility/concurrent/c$b;

    const-string v3, "TTScheduledExecutors"

    invoke-direct {v2, v3}, Lcom/bytedance/common/utility/concurrent/c$b;-><init>(Ljava/lang/String;)V

    sput-object v2, Lcom/bytedance/common/utility/concurrent/c;->i:Lcom/bytedance/common/utility/concurrent/c$b;

    new-instance v3, Lcom/bytedance/common/utility/concurrent/c$b;

    const-string v4, "TTDownLoadExecutors"

    invoke-direct {v3, v4}, Lcom/bytedance/common/utility/concurrent/c$b;-><init>(Ljava/lang/String;)V

    sput-object v3, Lcom/bytedance/common/utility/concurrent/c;->j:Lcom/bytedance/common/utility/concurrent/c$b;

    new-instance v14, Lcom/bytedance/common/utility/concurrent/c$b;

    const-string v4, "TTSerialExecutors"

    invoke-direct {v14, v4}, Lcom/bytedance/common/utility/concurrent/c$b;-><init>(Ljava/lang/String;)V

    sput-object v14, Lcom/bytedance/common/utility/concurrent/c;->k:Lcom/bytedance/common/utility/concurrent/c$b;

    new-instance v12, Lcom/bytedance/common/utility/concurrent/c$a;

    const-string v4, "TTBackgroundExecutors"

    invoke-direct {v12, v4}, Lcom/bytedance/common/utility/concurrent/c$a;-><init>(Ljava/lang/String;)V

    sput-object v12, Lcom/bytedance/common/utility/concurrent/c;->l:Lcom/bytedance/common/utility/concurrent/c$a;

    new-instance v10, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v10}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    sput-object v10, Lcom/bytedance/common/utility/concurrent/c;->m:Ljava/util/concurrent/BlockingQueue;

    new-instance v20, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct/range {v20 .. v20}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    sput-object v20, Lcom/bytedance/common/utility/concurrent/c;->n:Ljava/util/concurrent/BlockingQueue;

    new-instance v23, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct/range {v23 .. v23}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    sput-object v23, Lcom/bytedance/common/utility/concurrent/c;->o:Ljava/util/concurrent/BlockingQueue;

    new-instance v25, Lcom/bytedance/common/utility/concurrent/c$1;

    invoke-direct/range {v25 .. v25}, Lcom/bytedance/common/utility/concurrent/c$1;-><init>()V

    sput-object v25, Lcom/bytedance/common/utility/concurrent/c;->p:Ljava/util/concurrent/RejectedExecutionHandler;

    new-instance v9, Lcom/bytedance/common/utility/concurrent/d;

    const-wide/16 v7, 0x1e

    sget-object v17, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    move-object v4, v9

    move-object v13, v9

    move-object/from16 v9, v17

    move-object/from16 v26, v12

    move-object/from16 v12, v25

    invoke-direct/range {v4 .. v12}, Lcom/bytedance/common/utility/concurrent/d;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    sput-object v13, Lcom/bytedance/common/utility/concurrent/c;->a:Ljava/util/concurrent/ExecutorService;

    move-object v9, v13

    check-cast v9, Lcom/bytedance/common/utility/concurrent/d;

    invoke-virtual {v13, v1}, Lcom/bytedance/common/utility/concurrent/d;->allowCoreThreadTimeOut(Z)V

    new-instance v4, Lcom/bytedance/common/utility/concurrent/d;

    const-wide/16 v17, 0x1e

    sget-object v19, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    move-object v5, v14

    move-object v14, v4

    move-object/from16 v21, v0

    move-object/from16 v22, v25

    invoke-direct/range {v14 .. v22}, Lcom/bytedance/common/utility/concurrent/d;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    sput-object v4, Lcom/bytedance/common/utility/concurrent/c;->b:Ljava/util/concurrent/ExecutorService;

    move-object v0, v4

    check-cast v0, Lcom/bytedance/common/utility/concurrent/d;

    invoke-virtual {v4, v1}, Lcom/bytedance/common/utility/concurrent/d;->allowCoreThreadTimeOut(Z)V

    const/4 v0, 0x3

    invoke-static {v0, v2}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    sput-object v0, Lcom/bytedance/common/utility/concurrent/c;->d:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v0, Lcom/bytedance/common/utility/concurrent/d;

    const/16 v18, 0x2

    const/16 v19, 0x2

    const-wide/16 v20, 0x1e

    sget-object v22, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    move-object/from16 v17, v0

    move-object/from16 v24, v3

    invoke-direct/range {v17 .. v25}, Lcom/bytedance/common/utility/concurrent/d;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    sput-object v0, Lcom/bytedance/common/utility/concurrent/c;->c:Ljava/util/concurrent/ExecutorService;

    move-object v2, v0

    check-cast v2, Lcom/bytedance/common/utility/concurrent/d;

    invoke-virtual {v0, v1}, Lcom/bytedance/common/utility/concurrent/d;->allowCoreThreadTimeOut(Z)V

    new-instance v0, Lcom/bytedance/common/utility/concurrent/d;

    const/16 v18, 0x1

    const/16 v19, 0x1

    sget-object v22, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v23, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct/range {v23 .. v23}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    move-object/from16 v17, v0

    move-object/from16 v24, v5

    invoke-direct/range {v17 .. v24}, Lcom/bytedance/common/utility/concurrent/d;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v0, Lcom/bytedance/common/utility/concurrent/c;->e:Ljava/util/concurrent/ExecutorService;

    move-object v2, v0

    check-cast v2, Lcom/bytedance/common/utility/concurrent/d;

    invoke-virtual {v0, v1}, Lcom/bytedance/common/utility/concurrent/d;->allowCoreThreadTimeOut(Z)V

    new-instance v0, Lcom/bytedance/common/utility/concurrent/d;

    const/16 v18, 0x0

    const/16 v19, 0x3

    sget-object v22, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v23, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct/range {v23 .. v23}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    move-object/from16 v17, v0

    move-object/from16 v24, v26

    invoke-direct/range {v17 .. v24}, Lcom/bytedance/common/utility/concurrent/d;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v0, Lcom/bytedance/common/utility/concurrent/c;->f:Ljava/util/concurrent/ExecutorService;

    move-object v2, v0

    check-cast v2, Lcom/bytedance/common/utility/concurrent/d;

    invoke-virtual {v0, v1}, Lcom/bytedance/common/utility/concurrent/d;->allowCoreThreadTimeOut(Z)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBackgroundThreadPool()Ljava/util/concurrent/ExecutorService;
    .locals 1

    sget-object v0, Lcom/bytedance/common/utility/concurrent/c;->f:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public static getCPUThreadPool()Ljava/util/concurrent/ExecutorService;
    .locals 1

    sget-object v0, Lcom/bytedance/common/utility/concurrent/c;->b:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public static getDownLoadThreadPool()Ljava/util/concurrent/ExecutorService;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lcom/bytedance/common/utility/concurrent/c;->c:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public static getIOThreadPool()Ljava/util/concurrent/ExecutorService;
    .locals 1

    sget-object v0, Lcom/bytedance/common/utility/concurrent/c;->c:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public static getNormalExecutor()Ljava/util/concurrent/ExecutorService;
    .locals 1

    sget-object v0, Lcom/bytedance/common/utility/concurrent/c;->a:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public static getScheduledThreadPool()Ljava/util/concurrent/ScheduledExecutorService;
    .locals 1

    sget-object v0, Lcom/bytedance/common/utility/concurrent/c;->d:Ljava/util/concurrent/ScheduledExecutorService;

    return-object v0
.end method

.method public static getSerialThreadPool()Ljava/util/concurrent/ExecutorService;
    .locals 1

    sget-object v0, Lcom/bytedance/common/utility/concurrent/c;->e:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public static setBackgroundThreadPool(Ljava/util/concurrent/ExecutorService;)V
    .locals 0

    sput-object p0, Lcom/bytedance/common/utility/concurrent/c;->f:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public static setCPUThreadPool(Ljava/util/concurrent/ExecutorService;)V
    .locals 0

    sput-object p0, Lcom/bytedance/common/utility/concurrent/c;->b:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public static setIOThreadPool(Ljava/util/concurrent/ExecutorService;)V
    .locals 0

    sput-object p0, Lcom/bytedance/common/utility/concurrent/c;->c:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public static setNormalThreadPool(Ljava/util/concurrent/ExecutorService;)V
    .locals 0

    sput-object p0, Lcom/bytedance/common/utility/concurrent/c;->a:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public static setScheduledThreadPool(Ljava/util/concurrent/ScheduledExecutorService;)V
    .locals 0

    sput-object p0, Lcom/bytedance/common/utility/concurrent/c;->d:Ljava/util/concurrent/ScheduledExecutorService;

    return-void
.end method

.method public static setSerialThreadPool(Ljava/util/concurrent/ExecutorService;)V
    .locals 0

    sput-object p0, Lcom/bytedance/common/utility/concurrent/c;->e:Ljava/util/concurrent/ExecutorService;

    return-void
.end method
