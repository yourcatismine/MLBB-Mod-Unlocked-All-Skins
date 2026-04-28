.class public Lcom/moba/unityplugin/cpu/CPUFreqCollector;
.super Ljava/lang/Object;
.source "CPUFreqCollector.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CPUFreqCollector"

.field private static instance:Lcom/moba/unityplugin/cpu/CPUFreqCollector;


# instance fields
.field private coreCount:I

.field private data:[[D

.field private dataSize:I

.field private debug:Z

.field private mIntervalTimeMillis:J

.field private running:Z

.field private scheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method static bridge synthetic -$$Nest$fgetcoreCount(Lcom/moba/unityplugin/cpu/CPUFreqCollector;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->coreCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdata(Lcom/moba/unityplugin/cpu/CPUFreqCollector;)[[D
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->data:[[D

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdataSize(Lcom/moba/unityplugin/cpu/CPUFreqCollector;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->dataSize:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdebug(Lcom/moba/unityplugin/cpu/CPUFreqCollector;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->debug:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputdataSize(Lcom/moba/unityplugin/cpu/CPUFreqCollector;I)V
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->dataSize:I

    return-void
.end method

.method private constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->debug:Z

    iput-boolean v0, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->running:Z

    const-wide/16 v1, 0x3e8

    iput-wide v1, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->mIntervalTimeMillis:J

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->data:[[D

    iput v0, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->dataSize:I

    iput v0, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->coreCount:I

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(I)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v2

    iput-object v2, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->scheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-static {}, Lcom/moba/unityplugin/AndroidUtile;->getNumberOfCPUCores()I

    move-result v2

    iput v2, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->coreCount:I

    if-lez v2, :cond_0

    const/4 v3, 0x2

    new-array v3, v3, [I

    const/4 v4, 0x3

    aput v4, v3, v1

    aput v2, v3, v0

    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[D

    iput-object v0, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->data:[[D

    :cond_0
    return-void
.end method

.method private _start(J)V
    .locals 9

    iget-boolean v0, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->running:Z

    const-string v1, "CPUFreqCollector"

    if-eqz v0, :cond_1

    iget-boolean p1, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->debug:Z

    if-eqz p1, :cond_0

    const-string/jumbo p1, "start, already running"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->running:Z

    const-wide/16 v2, 0x0

    cmp-long v0, p1, v2

    if-lez v0, :cond_2

    iput-wide p1, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->mIntervalTimeMillis:J

    :cond_2
    :try_start_0
    iget-object v2, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->scheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/moba/unityplugin/cpu/CPUFreqCollector$1;

    invoke-direct {v3, p0}, Lcom/moba/unityplugin/cpu/CPUFreqCollector$1;-><init>(Lcom/moba/unityplugin/cpu/CPUFreqCollector;)V

    const-wide/16 v4, 0x0

    iget-wide v6, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->mIntervalTimeMillis:J

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    iget-boolean p2, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->debug:Z

    if-eqz p2, :cond_3

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "start, Exception: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    return-void
.end method

.method private _stop()Ljava/util/Map;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->scheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    iget-boolean v2, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->debug:Z

    if-eqz v2, :cond_0

    const-string v2, "CPUFreqCollector"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "stop, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    const/4 v1, 0x0

    :try_start_1
    iget-object v2, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->data:[[D

    if-eqz v2, :cond_2

    monitor-enter v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/4 v3, 0x0

    :goto_1
    :try_start_2
    iget v4, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->coreCount:I

    if-ge v3, v4, :cond_1

    iget-object v4, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->data:[[D

    aget-object v4, v4, v3

    aget-wide v5, v4, v1

    iget v4, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->dataSize:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    int-to-double v7, v4

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v5, v7

    :try_start_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "avgFreq_cpu"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "maxFreq_cpu"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->data:[[D

    aget-object v5, v5, v3

    const/4 v6, 0x1

    aget-wide v6, v5, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "minFreq_cpu"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->data:[[D

    aget-object v5, v5, v3

    const/4 v6, 0x2

    aget-wide v6, v5, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    monitor-exit v2

    goto :goto_2

    :catchall_1
    move-exception v3

    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw v3

    :cond_2
    :goto_2
    const-string v2, "cpunum"

    iget v3, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->coreCount:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v2

    iget-boolean v3, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->debug:Z

    if-eqz v3, :cond_3

    const-string v3, "CPUFreqCollector"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "stop, Throwable: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_3
    iput-boolean v1, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->running:Z

    return-object v0
.end method

.method private static getInstance()Lcom/moba/unityplugin/cpu/CPUFreqCollector;
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->instance:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-class v0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->instance:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    if-nez v1, :cond_1

    new-instance v1, Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    invoke-direct {v1}, Lcom/moba/unityplugin/cpu/CPUFreqCollector;-><init>()V

    sput-object v1, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->instance:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->instance:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    return-object v0

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static setDebug(Z)V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->getInstance()Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    move-result-object v0

    iput-boolean p0, v0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->debug:Z

    return-void
.end method

.method public static start(J)V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->getInstance()Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    move-result-object v0

    invoke-direct {v0, p0, p1}, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->_start(J)V

    return-void
.end method

.method public static stop()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->instance:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-direct {v0}, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->_stop()Ljava/util/Map;

    move-result-object v0

    sput-object v1, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->instance:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    return-object v0
.end method
