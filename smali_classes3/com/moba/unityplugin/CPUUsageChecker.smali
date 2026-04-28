.class public Lcom/moba/unityplugin/CPUUsageChecker;
.super Ljava/lang/Object;
.source "CPUUsageChecker.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CPUUsageChecker"

.field private static mInstance:Lcom/moba/unityplugin/CPUUsageChecker;


# instance fields
.field private mCPURates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/cpu/CPURate;",
            ">;"
        }
    .end annotation
.end field

.field private mCheckProcessId:J

.field private mCheckThreadId:J

.field private mCurrentProcessRateTotal:F

.field private mDebug:Z

.field private mIntervalTimeMillis:J

.field private mIsRunning:Z

.field private mTotalRateTotal:F

.field private scheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCPURates(Lcom/moba/unityplugin/CPUUsageChecker;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mCPURates:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCheckThreadId(Lcom/moba/unityplugin/CPUUsageChecker;)J
    .locals 2

    iget-wide v0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mCheckThreadId:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentProcessRateTotal(Lcom/moba/unityplugin/CPUUsageChecker;)F
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mCurrentProcessRateTotal:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDebug(Lcom/moba/unityplugin/CPUUsageChecker;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mDebug:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIntervalTimeMillis(Lcom/moba/unityplugin/CPUUsageChecker;)J
    .locals 2

    iget-wide v0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mIntervalTimeMillis:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmTotalRateTotal(Lcom/moba/unityplugin/CPUUsageChecker;)F
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mTotalRateTotal:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmCheckThreadId(Lcom/moba/unityplugin/CPUUsageChecker;J)V
    .locals 0

    iput-wide p1, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mCheckThreadId:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCurrentProcessRateTotal(Lcom/moba/unityplugin/CPUUsageChecker;F)V
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mCurrentProcessRateTotal:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTotalRateTotal(Lcom/moba/unityplugin/CPUUsageChecker;F)V
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mTotalRateTotal:F

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mDebug:Z

    iput-boolean v0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mIsRunning:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mCheckThreadId:J

    iput-wide v0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mCheckProcessId:J

    const-wide/16 v0, 0x3e8

    iput-wide v0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mIntervalTimeMillis:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mCPURates:Ljava/util/List;

    const/4 v0, 0x0

    iput v0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mCurrentProcessRateTotal:F

    iput v0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mTotalRateTotal:F

    return-void
.end method

.method public static getInstance()Lcom/moba/unityplugin/CPUUsageChecker;
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/CPUUsageChecker;->mInstance:Lcom/moba/unityplugin/CPUUsageChecker;

    if-nez v0, :cond_1

    const-class v0, Lcom/moba/unityplugin/CPUUsageChecker;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/moba/unityplugin/CPUUsageChecker;->mInstance:Lcom/moba/unityplugin/CPUUsageChecker;

    if-nez v1, :cond_0

    new-instance v1, Lcom/moba/unityplugin/CPUUsageChecker;

    invoke-direct {v1}, Lcom/moba/unityplugin/CPUUsageChecker;-><init>()V

    sput-object v1, Lcom/moba/unityplugin/CPUUsageChecker;->mInstance:Lcom/moba/unityplugin/CPUUsageChecker;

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
    sget-object v0, Lcom/moba/unityplugin/CPUUsageChecker;->mInstance:Lcom/moba/unityplugin/CPUUsageChecker;

    return-object v0
.end method


# virtual methods
.method public isRunning()Z
    .locals 1

    iget-boolean v0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mIsRunning:Z

    return v0
.end method

.method public setDebug(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mDebug:Z

    return-void
.end method

.method public start(J)V
    .locals 11

    iget-boolean v0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mIsRunning:Z

    const-string v1, ", processId: "

    const-string v2, "CPUUsageChecker"

    const-string/jumbo v3, "start, threadId: "

    if-eqz v0, :cond_1

    iget-boolean p1, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mDebug:Z

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mCheckThreadId:J

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mCheckProcessId:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, ", is running..."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mIsRunning:Z

    iput-wide p1, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mIntervalTimeMillis:J

    const-wide/16 v4, 0x0

    cmp-long v6, p1, v4

    if-gtz v6, :cond_2

    const-wide/16 p1, 0x3e8

    iput-wide p1, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mIntervalTimeMillis:J

    :cond_2
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    int-to-long p1, p1

    iput-wide p1, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mCheckProcessId:J

    const/4 p1, 0x0

    iput p1, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mCurrentProcessRateTotal:F

    iput p1, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mTotalRateTotal:F

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(I)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/unityplugin/CPUUsageChecker;->scheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    :try_start_0
    iget-object p1, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mCPURates:Ljava/util/List;

    if-nez p1, :cond_3

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mCPURates:Ljava/util/List;

    goto :goto_0

    :cond_3
    invoke-interface {p1}, Ljava/util/List;->clear()V

    :goto_0
    iget-object v4, p0, Lcom/moba/unityplugin/CPUUsageChecker;->scheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v5, Lcom/moba/unityplugin/CPUUsageChecker$1;

    invoke-direct {v5, p0}, Lcom/moba/unityplugin/CPUUsageChecker$1;-><init>(Lcom/moba/unityplugin/CPUUsageChecker;)V

    const-wide/16 v6, 0x0

    iget-wide v8, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mIntervalTimeMillis:J

    sget-object v10, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface/range {v4 .. v10}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    iget-boolean p1, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mDebug:Z

    if-eqz p1, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mCheckThreadId:J

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mCheckProcessId:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, ", check stoped"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    iget-boolean p2, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mDebug:Z

    if-eqz p2, :cond_4

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "start, Exception: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/moba/unityplugin/CPUUsageChecker;->mIsRunning:Z

    :cond_5
    :goto_1
    return-void
.end method

.method public stop()Ljava/util/Map;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/moba/unityplugin/CPUUsageChecker;->scheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v2, v0

    iget-boolean v0, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mDebug:Z

    if-eqz v0, :cond_0

    const-string v0, "CPUUsageChecker"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "stop, Throwable 1: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mIsRunning:Z

    :try_start_1
    iget-object v4, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mCPURates:Ljava/util/List;

    if-eqz v4, :cond_d

    monitor-enter v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    :try_start_2
    iget-object v5, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mCPURates:Ljava/util/List;

    if-eqz v5, :cond_b

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    iget v6, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mCurrentProcessRateTotal:F

    int-to-float v7, v5

    div-float/2addr v6, v7

    iget v8, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mTotalRateTotal:F

    div-float/2addr v8, v7

    if-lez v5, :cond_1

    iget-object v9, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mCPURates:Ljava/util/List;

    invoke-interface {v9, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_1

    iget-object v9, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mCPURates:Ljava/util/List;

    invoke-interface {v9, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/moba/unityplugin/cpu/CPURate;

    invoke-virtual {v9}, Lcom/moba/unityplugin/cpu/CPURate;->getCpus()Ljava/util/List;

    move-result-object v9

    if-eqz v9, :cond_1

    iget-object v9, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mCPURates:Ljava/util/List;

    invoke-interface {v9, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/moba/unityplugin/cpu/CPURate;

    invoke-virtual {v9}, Lcom/moba/unityplugin/cpu/CPURate;->getCpus()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    goto :goto_1

    :cond_1
    const/4 v9, 0x0

    :goto_1
    const/4 v10, 0x2

    const/4 v11, 0x1

    if-lez v9, :cond_2

    new-array v12, v10, [I

    const/4 v13, 0x3

    aput v13, v12, v11

    aput v9, v12, v0

    sget-object v13, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v13, v12}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [[F

    goto :goto_2

    :cond_2
    const/4 v12, 0x0

    :goto_2
    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    :goto_3
    if-ge v13, v5, :cond_9

    iget-object v3, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mCPURates:Ljava/util/List;

    invoke-interface {v3, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/moba/unityplugin/cpu/CPURate;

    if-nez v3, :cond_3

    iget-boolean v3, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mDebug:Z

    if-eqz v3, :cond_8

    const-string v3, "CPUUsageChecker"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "stop, i: "

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ", tempCPUUsageInfo is null"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    :cond_3
    invoke-virtual {v3}, Lcom/moba/unityplugin/cpu/CPURate;->getApp()F

    move-result v2

    sub-float/2addr v2, v6

    mul-float v2, v2, v2

    add-float/2addr v14, v2

    invoke-virtual {v3}, Lcom/moba/unityplugin/cpu/CPURate;->getSys()F

    move-result v2

    sub-float/2addr v2, v8

    mul-float v2, v2, v2

    add-float/2addr v15, v2

    invoke-virtual {v3}, Lcom/moba/unityplugin/cpu/CPURate;->getSys()F

    move-result v2

    cmpl-float v10, v2, v16

    if-lez v10, :cond_4

    move/from16 v16, v2

    :cond_4
    cmpg-float v10, v2, v17

    if-gez v10, :cond_5

    move/from16 v17, v2

    :cond_5
    invoke-virtual {v3}, Lcom/moba/unityplugin/cpu/CPURate;->getCpus()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_8

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ne v9, v3, :cond_8

    if-eqz v12, :cond_8

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v9, :cond_8

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Float;

    invoke-virtual {v10}, Ljava/lang/Float;->floatValue()F

    move-result v10

    aget-object v19, v12, v3

    aget v20, v19, v0

    add-float v20, v20, v10

    aput v20, v19, v0

    aget v20, v19, v11

    cmpg-float v20, v20, v10

    if-gez v20, :cond_6

    aput v10, v19, v11

    :cond_6
    const/16 v18, 0x2

    aget v20, v19, v18

    cmpl-float v20, v20, v10

    if-lez v20, :cond_7

    aput v10, v19, v18

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_8
    :goto_5
    add-int/lit8 v13, v13, 0x1

    const/4 v10, 0x2

    goto/16 :goto_3

    :cond_9
    iget-boolean v2, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mDebug:Z

    if-eqz v2, :cond_a

    const-string v2, "CPUUsageChecker"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "stop, currentProcessRateAVG: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, ", currentProcessRateVariance: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, ", totalRateAVG: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, ", totalRateVariance: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, ", count: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mCPURates:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    :cond_a
    :try_start_3
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    const-string v3, "currentProcessRateAVG"

    invoke-static {v6}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "currentProcessRateVariance"

    invoke-static {v14}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v3, "totalRateAVG"

    invoke-static {v8}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v3, "totalRateVariance"

    invoke-static {v15}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v3, "totalRateMax"

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v3, "totalRateMin"

    invoke-static/range {v17 .. v17}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "count"

    iget-object v5, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mCPURates:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v3, "threadId"

    iget-wide v5, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mCheckThreadId:J

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "processId"

    iget-wide v5, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mCheckProcessId:J

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "cpuCount"

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v9, :cond_c

    :try_start_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "cpu"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "RateAVG"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aget-object v6, v12, v3

    aget v6, v6, v0

    div-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "cpu"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "RateMax"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aget-object v6, v12, v3

    aget v6, v6, v11

    invoke-static {v6}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "cpu"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "RateMin"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aget-object v6, v12, v3
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    const/4 v8, 0x2

    :try_start_6
    aget v6, v6, v8

    invoke-static {v6}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_7

    :catch_0
    const/4 v8, 0x2

    :catch_1
    :goto_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :catchall_1
    move-exception v0

    goto :goto_8

    :catchall_2
    move-exception v0

    const/4 v2, 0x0

    :goto_8
    :try_start_7
    iget-boolean v3, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mDebug:Z

    if-eqz v3, :cond_c

    const-string v3, "CPUUsageChecker"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "stop, Throwable 2: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9

    :cond_b
    const/4 v2, 0x0

    :cond_c
    :goto_9
    monitor-exit v4

    goto :goto_c

    :catchall_3
    move-exception v0

    const/4 v2, 0x0

    :goto_a
    monitor-exit v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    :try_start_8
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception v0

    goto :goto_b

    :catchall_5
    move-exception v0

    goto :goto_a

    :cond_d
    const/4 v2, 0x0

    goto :goto_c

    :catchall_6
    move-exception v0

    const/4 v2, 0x0

    :goto_b
    iget-boolean v3, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mDebug:Z

    if-eqz v3, :cond_e

    const-string v3, "CPUUsageChecker"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "stop, Throwable: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e
    :goto_c
    iget-object v0, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mCPURates:Ljava/util/List;

    if-eqz v0, :cond_f

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v3, 0x0

    iput-object v3, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mCPURates:Ljava/util/List;

    :cond_f
    const/4 v3, 0x0

    iput v3, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mCurrentProcessRateTotal:F

    iput v3, v1, Lcom/moba/unityplugin/CPUUsageChecker;->mTotalRateTotal:F

    return-object v2
.end method
