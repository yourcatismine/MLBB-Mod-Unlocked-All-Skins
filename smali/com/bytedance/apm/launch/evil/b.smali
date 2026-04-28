.class public Lcom/bytedance/apm/launch/evil/b;
.super Ljava/lang/Object;
.source "LaunchEvilMethodManager.java"


# static fields
.field private static final a:J = 0x2710L

.field private static final b:Ljava/lang/String; = "app_launch_evil_method_scene_apm_2"

.field private static c:Z

.field private static d:Z

.field private static e:Lcom/bytedance/perf/monitor/d;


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

.method public static declared-synchronized registerEvilMethodConfig()V
    .locals 2

    const-class v0, Lcom/bytedance/apm/launch/evil/b;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/block/evil/EvilMethodSwitcher;->isOpenLaunchEvilMethod()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/bytedance/apm/launch/evil/b;->e:Lcom/bytedance/perf/monitor/d;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/bytedance/perf/monitor/d;->registerConfig()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized startMonitorEvilMethod()V
    .locals 5

    const-class v0, Lcom/bytedance/apm/launch/evil/b;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/apm/launch/evil/b;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    :try_start_1
    sput-boolean v1, Lcom/bytedance/apm/launch/evil/b;->c:Z

    sget-boolean v2, Lcom/bytedance/apm/launch/evil/b;->d:Z

    if-nez v2, :cond_2

    sput-boolean v1, Lcom/bytedance/apm/launch/evil/b;->d:Z

    invoke-static {}, Lcom/bytedance/apm/block/evil/EvilMethodSwitcher;->getLaunchEvilThresholdMs()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/bytedance/perf/monitor/d;->setEvilThresholdMs(J)V

    invoke-static {v1}, Lcom/bytedance/perf/monitor/d;->setIsEvilMethodTraceEnable(Z)V

    invoke-static {}, Lcom/bytedance/apm/block/evil/EvilMethodSwitcher;->isMessageKeyEnable()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {}, Lcom/bytedance/apm/PerfConfig;->setReportMessage()V

    :cond_1
    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/apm/block/trace/g;->init()V

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->getInstance()Lcom/bytedance/apm/block/trace/h;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/apm/block/trace/h;->onStart()V

    sput-boolean v1, Lcom/bytedance/perf/monitor/d;->isMethodTraced:Z

    new-instance v2, Lcom/bytedance/perf/monitor/d;

    invoke-static {}, Lcom/bytedance/apm/block/evil/EvilMethodSwitcher;->isLaunchLimitEvilMethodDepth()Z

    move-result v3

    invoke-direct {v2, v3, v1}, Lcom/bytedance/perf/monitor/d;-><init>(ZZ)V

    sput-object v2, Lcom/bytedance/apm/launch/evil/b;->e:Lcom/bytedance/perf/monitor/d;

    invoke-virtual {v2}, Lcom/bytedance/perf/monitor/d;->startTrace()V

    const-string v2, "launch"

    invoke-static {v1, v2}, Lcom/bytedance/monitor/collector/j;->dispatch(ZLjava/lang/String;)V

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    new-instance v2, Lcom/bytedance/apm/launch/evil/b$1;

    invoke-direct {v2}, Lcom/bytedance/apm/launch/evil/b$1;-><init>()V

    const-wide/16 v3, 0x2710

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    const-string v1, "app_launch_evil_method_scene_apm_2"

    invoke-static {v1}, Lcom/bytedance/apm/trace/fps/FpsTracer;->addScene(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized stopMonitorEvilMethod()V
    .locals 3

    const-class v0, Lcom/bytedance/apm/launch/evil/b;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/apm/launch/evil/b;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x0

    :try_start_1
    sput-boolean v1, Lcom/bytedance/apm/launch/evil/b;->c:Z

    sget-object v1, Lcom/bytedance/apm/launch/evil/b;->e:Lcom/bytedance/perf/monitor/d;

    invoke-static {}, Lcom/bytedance/apm/block/evil/EvilMethodSwitcher;->isLimitEvilMethodDepth()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/bytedance/perf/monitor/d;->setLimitDepth(Z)V

    invoke-static {}, Lcom/bytedance/apm/block/evil/EvilMethodSwitcher;->getEvilThresholdMs()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/bytedance/perf/monitor/d;->setEvilThresholdMs(J)V

    const-string v1, "app_launch_evil_method_scene_apm_2"

    invoke-static {v1}, Lcom/bytedance/apm/trace/fps/FpsTracer;->removeScene(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method
