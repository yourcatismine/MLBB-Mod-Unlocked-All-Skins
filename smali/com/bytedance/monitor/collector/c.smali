.class public Lcom/bytedance/monitor/collector/c;
.super Lcom/bytedance/monitor/collector/b;
.source "AtraceMonitor.java"


# direct methods
.method public constructor <init>(I)V
    .locals 1

    const-string v0, "atrace_event"

    invoke-direct {p0, p1, v0}, Lcom/bytedance/monitor/collector/b;-><init>(ILjava/lang/String;)V

    return-void
.end method

.method private a(JJ)Ljava/lang/String;
    .locals 1

    sget-boolean v0, Lcom/bytedance/monitor/collector/o;->a:Z

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    invoke-static {p1, p2, p3, p4}, Lcom/bytedance/monitor/collector/MonitorJni;->doDumpAtraceRange(JJ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private c()Ljava/lang/String;
    .locals 1

    sget-boolean v0, Lcom/bytedance/monitor/collector/o;->a:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-static {}, Lcom/bytedance/monitor/collector/MonitorJni;->doDumpAtrace()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method protected a(I)V
    .locals 0

    return-void
.end method

.method a(JJJ)V
    .locals 3

    :try_start_0
    sget-boolean p5, Lcom/bytedance/monitor/collector/o;->a:Z

    if-nez p5, :cond_0

    return-void

    :cond_0
    sub-long p5, p3, p1

    const-wide/16 v0, 0xfa

    cmp-long v2, p5, v0

    if-lez v2, :cond_1

    add-long p3, p1, v0

    :cond_1
    invoke-static {p1, p2, p3, p4}, Lcom/bytedance/monitor/collector/MonitorJni;->doDumpAtraceRangeToALog(JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public disableAtrace()V
    .locals 1

    :try_start_0
    sget-boolean v0, Lcom/bytedance/monitor/collector/o;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/monitor/collector/MonitorJni;->doDisableAtrace()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method dumpInfo()Landroid/util/Pair;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "*>;"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/monitor/collector/o;->a:Z

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    new-instance v1, Landroid/util/Pair;

    iget-object v2, p0, Lcom/bytedance/monitor/collector/c;->a:Ljava/lang/String;

    invoke-direct {p0}, Lcom/bytedance/monitor/collector/c;->c()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    return-object v0
.end method

.method dumpInfosRange(JJ)Landroid/util/Pair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "*>;"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/monitor/collector/o;->a:Z

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    new-instance v1, Landroid/util/Pair;

    iget-object v2, p0, Lcom/bytedance/monitor/collector/c;->a:Ljava/lang/String;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/monitor/collector/c;->a(JJ)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    return-object v0
.end method

.method public enableAtrace(J)V
    .locals 1

    :try_start_0
    sget-boolean v0, Lcom/bytedance/monitor/collector/o;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/bytedance/monitor/collector/c;->c:I

    invoke-static {v0, p1, p2}, Lcom/bytedance/monitor/collector/MonitorJni;->doEnableAtrace(IJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public enableLock()V
    .locals 1

    :try_start_0
    sget-boolean v0, Lcom/bytedance/monitor/collector/o;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/monitor/collector/MonitorJni;->doEnableLock()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
