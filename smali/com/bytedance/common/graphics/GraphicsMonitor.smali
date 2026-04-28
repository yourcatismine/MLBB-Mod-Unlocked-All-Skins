.class public Lcom/bytedance/common/graphics/GraphicsMonitor;
.super Ljava/lang/Object;
.source "GraphicsMonitor.java"


# static fields
.field private static final COLLECT_WINDOWS:J = 0x64L

.field private static final MTK:Ljava/lang/String; = "mt"

.field private static final POLL_INTERVAL:J = 0x3a98L

.field private static gpuFuture:Ljava/util/concurrent/ScheduledFuture; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;"
        }
    .end annotation
.end field

.field private static gpuLoadDataOnce:D = -1.0

.field private static gpuScheduleService:Ljava/util/concurrent/ScheduledExecutorService;

.field private static isInit:Z

.field private static isInitGraphicsLoad:Z

.field private static volatile isPause:Z

.field private static lifecycleService:Lcom/bytedance/apm6/service/lifecycle/a;

.field private static sCollectInterval:J

.field private static sCollectWindow:J

.field private static startTime:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/common/graphics/GraphicsMonitor;->isPause:Z

    return v0
.end method

.method static synthetic access$002(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedance/common/graphics/GraphicsMonitor;->isPause:Z

    return p0
.end method

.method static synthetic access$100()V
    .locals 0

    invoke-static {}, Lcom/bytedance/common/graphics/GraphicsMonitor;->openStatistical()V

    return-void
.end method

.method static synthetic access$200()J
    .locals 2

    sget-wide v0, Lcom/bytedance/common/graphics/GraphicsMonitor;->sCollectWindow:J

    return-wide v0
.end method

.method static synthetic access$300()V
    .locals 0

    invoke-static {}, Lcom/bytedance/common/graphics/GraphicsMonitor;->closeStatistical()V

    return-void
.end method

.method static synthetic access$400()D
    .locals 2

    sget-wide v0, Lcom/bytedance/common/graphics/GraphicsMonitor;->gpuLoadDataOnce:D

    return-wide v0
.end method

.method static synthetic access$402(D)D
    .locals 0

    sput-wide p0, Lcom/bytedance/common/graphics/GraphicsMonitor;->gpuLoadDataOnce:D

    return-wide p0
.end method

.method static synthetic access$500()D
    .locals 2

    invoke-static {}, Lcom/bytedance/common/graphics/GraphicsMonitor;->getStatisticOnceData()D

    move-result-wide v0

    return-wide v0
.end method

.method private static native closeStatistical()V
.end method

.method public static declared-synchronized getByteGpu()D
    .locals 3

    const-class v0, Lcom/bytedance/common/graphics/GraphicsMonitor;

    monitor-enter v0

    :try_start_0
    sget-wide v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->gpuLoadDataOnce:D
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-wide v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static native getStatisticOnceData()D
.end method

.method public static declared-synchronized init()V
    .locals 3

    const-class v0, Lcom/bytedance/common/graphics/GraphicsMonitor;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->isInit:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    :try_start_1
    sput-boolean v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->isInit:Z

    const-wide/16 v1, 0x3a98

    sput-wide v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->sCollectInterval:J

    const-wide/16 v1, 0x64

    sput-wide v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->sCollectWindow:J

    const-class v1, Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-static {v1}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm6/service/lifecycle/a;

    sput-object v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->lifecycleService:Lcom/bytedance/apm6/service/lifecycle/a;

    new-instance v2, Lcom/bytedance/common/graphics/GraphicsMonitor$1;

    invoke-direct {v2}, Lcom/bytedance/common/graphics/GraphicsMonitor$1;-><init>()V

    invoke-interface {v1, v2}, Lcom/bytedance/apm6/service/lifecycle/a;->register(Lcom/bytedance/apm6/service/lifecycle/c;)V

    sget-object v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->lifecycleService:Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-interface {v1}, Lcom/bytedance/apm6/service/lifecycle/a;->isForeground()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    sput-boolean v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->isPause:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static initGraphicsLoad()V
    .locals 2

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/common/graphics/GraphicsMonitor;->isInitGraphicsLoad:Z

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm6/util/a;->getContext()Landroid/app/Application;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/monitor/collector/o;->loadLibrary(Landroid/content/Context;)Z

    invoke-static {}, Lcom/bytedance/common/graphics/GraphicsMonitor;->startHook()Z

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(I)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v1

    sput-object v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->gpuScheduleService:Ljava/util/concurrent/ScheduledExecutorService;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    sput-boolean v0, Lcom/bytedance/common/graphics/GraphicsMonitor;->isInitGraphicsLoad:Z

    :goto_0
    return-void
.end method

.method public static declared-synchronized isStart()Z
    .locals 2

    const-class v0, Lcom/bytedance/common/graphics/GraphicsMonitor;

    monitor-enter v0

    :try_start_0
    sget v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->startTime:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static native openStatistical()V
.end method

.method public static declared-synchronized start()V
    .locals 9

    const-class v0, Lcom/bytedance/common/graphics/GraphicsMonitor;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->isInit:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    sget-boolean v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->isInitGraphicsLoad:Z

    if-nez v1, :cond_1

    invoke-static {}, Lcom/bytedance/common/graphics/GraphicsMonitor;->initGraphicsLoad()V

    :cond_1
    sget-object v2, Lcom/bytedance/common/graphics/GraphicsMonitor;->gpuScheduleService:Ljava/util/concurrent/ScheduledExecutorService;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_2

    monitor-exit v0

    return-void

    :cond_2
    :try_start_2
    sget v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->startTime:I

    const/4 v3, 0x1

    add-int/2addr v1, v3

    sput v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->startTime:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-le v1, v3, :cond_3

    monitor-exit v0

    return-void

    :cond_3
    :try_start_3
    new-instance v3, Lcom/bytedance/common/graphics/GraphicsMonitor$2;

    invoke-direct {v3}, Lcom/bytedance/common/graphics/GraphicsMonitor$2;-><init>()V

    sget-wide v6, Lcom/bytedance/common/graphics/GraphicsMonitor;->sCollectInterval:J

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    move-wide v4, v6

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v1

    sput-object v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->gpuFuture:Ljava/util/concurrent/ScheduledFuture;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static native startHook()Z
.end method

.method public static declared-synchronized stop()V
    .locals 3

    const-class v0, Lcom/bytedance/common/graphics/GraphicsMonitor;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->isInit:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    sget v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->startTime:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    sput v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->startTime:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-lez v1, :cond_1

    monitor-exit v0

    return-void

    :cond_1
    :try_start_2
    sget-object v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->gpuFuture:Ljava/util/concurrent/ScheduledFuture;

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    sput-wide v1, Lcom/bytedance/common/graphics/GraphicsMonitor;->gpuLoadDataOnce:D
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method
