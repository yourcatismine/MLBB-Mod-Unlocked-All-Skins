.class public Lcom/bytedance/apm/launch/d;
.super Ljava/lang/Object;
.source "LaunchDataDetector.java"


# static fields
.field private static volatile a:Z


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

.method public static startDetect(Landroid/content/Context;Lcom/bytedance/apm/trace/b$a;)V
    .locals 10

    sget-boolean v0, Lcom/bytedance/apm/launch/d;->a:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/apm/launch/d;->a:Z

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/bytedance/apm/launch/b;->setMonitorConfig(Lcom/bytedance/apm/trace/b$a;)V

    invoke-static {p0}, Lcom/bytedance/apm/internal/a;->init(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/trace/b$a;->isDetectLongSleep()Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x10

    invoke-static {v1}, Lcom/bytedance/apm/internal/a;->getSwitch(I)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/bytedance/apm/launch/evil/d;->startDetect()V

    :cond_1
    new-instance v1, Lcom/bytedance/monitor/collector/m$a;

    invoke-direct {v1}, Lcom/bytedance/monitor/collector/m$a;-><init>()V

    invoke-static {}, Lcom/bytedance/apm/internal/a;->getAtraceFlags()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/bytedance/monitor/collector/m$a;->atraceTag(J)Lcom/bytedance/monitor/collector/m$a;

    move-result-object v2

    invoke-static {}, Lcom/bytedance/apm/internal/a;->getAtraceFlags()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    cmp-long v9, v3, v5

    if-eqz v9, :cond_2

    invoke-static {v7}, Lcom/bytedance/apm/internal/a;->getSwitch(I)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v2, v3}, Lcom/bytedance/monitor/collector/m$a;->enableAtrace(Z)Lcom/bytedance/monitor/collector/m$a;

    move-result-object v2

    invoke-virtual {p1}, Lcom/bytedance/apm/trace/b$a;->isDetectBinder()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-static {v7}, Lcom/bytedance/apm/internal/a;->getSwitch(I)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x1

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v2, v3}, Lcom/bytedance/monitor/collector/m$a;->enableBinder(Z)Lcom/bytedance/monitor/collector/m$a;

    move-result-object v2

    invoke-virtual {p1}, Lcom/bytedance/apm/trace/b$a;->isDetectLock()Z

    move-result v3

    const/16 v4, 0x8

    if-eqz v3, :cond_4

    invoke-static {v4}, Lcom/bytedance/apm/internal/a;->getSwitch(I)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v8, 0x1

    :cond_4
    invoke-virtual {v2, v8}, Lcom/bytedance/monitor/collector/m$a;->enableLock(Z)Lcom/bytedance/monitor/collector/m$a;

    move-result-object v2

    const/16 v3, 0x40

    invoke-static {v3}, Lcom/bytedance/apm/internal/a;->getSwitch(I)Z

    move-result v3

    invoke-virtual {v2, v3}, Lcom/bytedance/monitor/collector/m$a;->enableStackSampling(Z)Lcom/bytedance/monitor/collector/m$a;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/bytedance/monitor/collector/m$a;->enableLooperMonitor(Z)Lcom/bytedance/monitor/collector/m$a;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm/internal/a;->getMonitorRunMode()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/bytedance/monitor/collector/m$a;->runMode(I)Lcom/bytedance/monitor/collector/m$a;

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v0

    invoke-virtual {v1}, Lcom/bytedance/monitor/collector/m$a;->build()Lcom/bytedance/monitor/collector/m;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lcom/bytedance/monitor/collector/o;->init(Landroid/content/Context;Lcom/bytedance/monitor/collector/m;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/trace/b$a;->isDetectLock()Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-static {v4}, Lcom/bytedance/apm/internal/a;->getSwitch(I)Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/monitor/collector/o;->openLockStackFetch()V

    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p1, Lcom/bytedance/apm/launch/d$1;

    invoke-direct {p1}, Lcom/bytedance/apm/launch/d$1;-><init>()V

    const-wide/16 v0, 0x7530

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5
    return-void
.end method
