.class public Lcom/bytedance/monitor/collector/p;
.super Lcom/bytedance/monitor/collector/b;
.source "ProcMonitor.java"


# instance fields
.field f:Lcom/bytedance/monitor/util/thread/e;

.field private g:I

.field private h:I

.field private i:Z


# direct methods
.method constructor <init>(I)V
    .locals 1

    const-string v0, "proc_monitor"

    invoke-direct {p0, p1, v0}, Lcom/bytedance/monitor/collector/b;-><init>(ILjava/lang/String;)V

    const/16 p1, 0xc8

    iput p1, p0, Lcom/bytedance/monitor/collector/p;->g:I

    const/16 p1, 0x3e8

    iput p1, p0, Lcom/bytedance/monitor/collector/p;->h:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/monitor/collector/p;->i:Z

    new-instance p1, Lcom/bytedance/monitor/collector/p$1;

    invoke-direct {p1, p0}, Lcom/bytedance/monitor/collector/p$1;-><init>(Lcom/bytedance/monitor/collector/p;)V

    const-string v0, "collect-proc"

    invoke-static {v0, p1}, Lcom/bytedance/monitor/util/thread/c;->wrapLightWeightTask(Ljava/lang/String;Ljava/lang/Runnable;)Lcom/bytedance/monitor/util/thread/e;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/monitor/collector/p;->f:Lcom/bytedance/monitor/util/thread/e;

    return-void
.end method

.method public static getCpuTime(I)J
    .locals 4

    const-wide/16 v0, -0x1

    :try_start_0
    sget-boolean v2, Lcom/bytedance/monitor/collector/o;->a:Z

    if-nez v2, :cond_0

    return-wide v0

    :cond_0
    invoke-static {p0}, Lcom/bytedance/monitor/collector/MonitorJni;->doGetCpuTime(I)J

    move-result-wide v2

    invoke-static {}, Lcom/bytedance/monitor/collector/r;->getJiffyMills()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    mul-long v2, v2, v0

    return-wide v2

    :catchall_0
    return-wide v0
.end method

.method public static getThreadSchedInfo(I)Ljava/lang/String;
    .locals 1

    sget-boolean v0, Lcom/bytedance/monitor/collector/o;->a:Z

    if-nez v0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    invoke-static {p0}, Lcom/bytedance/monitor/collector/MonitorJni;->doGetSchedInfo(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static init()V
    .locals 1

    :try_start_0
    sget-boolean v0, Lcom/bytedance/monitor/collector/o;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/monitor/collector/MonitorJni;->doInit()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method protected a(I)V
    .locals 2

    :try_start_0
    sget-boolean v0, Lcom/bytedance/monitor/collector/o;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/monitor/collector/p;->stop()V

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    const/16 v1, 0x3e8

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/16 p1, 0x190

    iput p1, p0, Lcom/bytedance/monitor/collector/p;->g:I

    iput v1, p0, Lcom/bytedance/monitor/collector/p;->h:I

    invoke-static {p1}, Lcom/bytedance/monitor/collector/MonitorJni;->setBufferSize(I)V

    goto :goto_0

    :cond_2
    const/16 p1, 0xc8

    iput p1, p0, Lcom/bytedance/monitor/collector/p;->g:I

    iput v1, p0, Lcom/bytedance/monitor/collector/p;->h:I

    invoke-static {p1}, Lcom/bytedance/monitor/collector/MonitorJni;->setBufferSize(I)V

    :goto_0
    invoke-virtual {p0}, Lcom/bytedance/monitor/collector/p;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_3
    return-void
.end method

.method a(JJJ)V
    .locals 1

    :try_start_0
    sget-boolean v0, Lcom/bytedance/monitor/collector/o;->a:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/p;->i:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sub-long/2addr p1, p5

    invoke-static {p1, p2, p3, p4}, Lcom/bytedance/monitor/collector/MonitorJni;->dumpProcInfoTimeRangeToALog(JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method public declared-synchronized collect()V
    .locals 1

    monitor-enter p0

    :try_start_0
    sget-boolean v0, Lcom/bytedance/monitor/collector/o;->a:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    invoke-static {}, Lcom/bytedance/monitor/collector/MonitorJni;->doCollect()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    monitor-exit p0

    return-void
.end method

.method public destroy()V
    .locals 1

    invoke-super {p0}, Lcom/bytedance/monitor/collector/b;->destroy()V

    :try_start_0
    sget-boolean v0, Lcom/bytedance/monitor/collector/o;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/monitor/collector/MonitorJni;->doDestroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public declared-synchronized dumpInfo()Landroid/util/Pair;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/monitor/collector/o;->a:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit p0

    return-object v0

    :cond_0
    :try_start_1
    new-instance v1, Landroid/util/Pair;

    iget-object v2, p0, Lcom/bytedance/monitor/collector/p;->a:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/monitor/collector/MonitorJni;->getProcInfos()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v1

    :catchall_0
    monitor-exit p0

    return-object v0
.end method

.method public declared-synchronized dumpInfosRange(JJ)Landroid/util/Pair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/monitor/collector/o;->a:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit p0

    return-object v0

    :cond_0
    :try_start_1
    new-instance v1, Landroid/util/Pair;

    iget-object v2, p0, Lcom/bytedance/monitor/collector/p;->a:Ljava/lang/String;

    invoke-static {p1, p2, p3, p4}, Lcom/bytedance/monitor/collector/MonitorJni;->getProcInfoTimeRange(JJ)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v1

    :catchall_0
    monitor-exit p0

    return-object v0
.end method

.method public setALogCollectMode(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/p;->i:Z

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lcom/bytedance/monitor/collector/p;->i:Z

    invoke-virtual {p0}, Lcom/bytedance/monitor/collector/p;->start()V

    return-void
.end method

.method public start()V
    .locals 7

    invoke-super {p0}, Lcom/bytedance/monitor/collector/b;->start()V

    :try_start_0
    sget-boolean v0, Lcom/bytedance/monitor/collector/o;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/p;->i:Z

    if-eqz v0, :cond_1

    const/16 v1, 0x1388

    iput v1, p0, Lcom/bytedance/monitor/collector/p;->h:I

    goto :goto_0

    :cond_1
    const/16 v1, 0x3e8

    iput v1, p0, Lcom/bytedance/monitor/collector/p;->h:I

    :goto_0
    invoke-static {v0}, Lcom/bytedance/monitor/collector/MonitorJni;->keepProcHyperOpen(Z)V

    invoke-static {}, Lcom/bytedance/monitor/collector/MonitorJni;->doStart()V

    iget-object v0, p0, Lcom/bytedance/monitor/collector/p;->e:Lcom/bytedance/monitor/util/thread/d;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/bytedance/monitor/collector/p;->e:Lcom/bytedance/monitor/util/thread/d;

    iget-object v2, p0, Lcom/bytedance/monitor/collector/p;->f:Lcom/bytedance/monitor/util/thread/e;

    const-wide/16 v3, 0x0

    iget v0, p0, Lcom/bytedance/monitor/collector/p;->h:I

    int-to-long v5, v0

    invoke-interface/range {v1 .. v6}, Lcom/bytedance/monitor/util/thread/d;->scheduleWithFixedDelay(Lcom/bytedance/monitor/util/thread/e;JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method public stop()V
    .locals 2

    invoke-super {p0}, Lcom/bytedance/monitor/collector/b;->stop()V

    :try_start_0
    sget-boolean v0, Lcom/bytedance/monitor/collector/o;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/monitor/collector/p;->e:Lcom/bytedance/monitor/util/thread/d;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/p;->e:Lcom/bytedance/monitor/util/thread/d;

    iget-object v1, p0, Lcom/bytedance/monitor/collector/p;->f:Lcom/bytedance/monitor/util/thread/e;

    invoke-interface {v0, v1}, Lcom/bytedance/monitor/util/thread/d;->removeTask(Lcom/bytedance/monitor/util/thread/e;)V

    :cond_1
    invoke-static {}, Lcom/bytedance/monitor/collector/MonitorJni;->doStop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
