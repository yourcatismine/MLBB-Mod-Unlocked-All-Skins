.class Lcom/bytedance/apm6/cpu/collect/d;
.super Lcom/bytedance/apm6/service/lifecycle/b;
.source "CpuDataCollector.java"


# static fields
.field private static final a:Ljava/lang/String; = "MonitorCpu"

.field private static final b:J = 0x7530L


# instance fields
.field private c:Lcom/bytedance/apm6/cpu/collect/c;

.field private d:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private e:Lcom/bytedance/apm6/util/timetask/a;

.field private f:J

.field private g:J

.field private h:J

.field private i:J

.field private j:Lcom/bytedance/apm6/cpu/config/a;

.field private k:Lcom/bytedance/watson/assist/api/c;

.field private l:Z


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/cpu/collect/c;Lcom/bytedance/watson/assist/api/c;)V
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/apm6/service/lifecycle/b;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm6/cpu/collect/d;->l:Z

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/collect/d;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/collect/d;->c:Lcom/bytedance/apm6/cpu/collect/c;

    iput-object p2, p0, Lcom/bytedance/apm6/cpu/collect/d;->k:Lcom/bytedance/watson/assist/api/c;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/cpu/collect/d;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/d;->f:J

    return-wide v0
.end method

.method static synthetic a(Lcom/bytedance/apm6/cpu/collect/d;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/cpu/collect/d;->g:J

    return-wide p1
.end method

.method private a(FLjava/util/Map;Ljava/util/Map;Lcom/bytedance/watson/assist/api/c$a;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/bytedance/apm6/cpu/exception/j;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/bytedance/apm6/cpu/exception/j;",
            ">;",
            "Lcom/bytedance/watson/assist/api/c$a;",
            ")V"
        }
    .end annotation

    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    invoke-interface {p3}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm6/cpu/exception/j;

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm6/cpu/exception/j;

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {v2}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadCpuTime()J

    move-result-wide v4

    long-to-double v4, v4

    invoke-virtual {v3}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadCpuTime()J

    move-result-wide v6

    long-to-double v6, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v4, v6

    float-to-double v6, p1

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v6

    new-instance v3, Lcom/bytedance/apm/util/v;

    invoke-virtual {v2}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadName()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    new-array v8, v7, [Ljava/lang/Object;

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    const/4 v10, 0x0

    aput-object v9, v8, v10

    const-string v9, "%.2f"

    invoke-static {v9, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v8

    invoke-direct {v3, v6, v8}, Lcom/bytedance/apm/util/v;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v3, Lcom/bytedance/apm6/service/perf/a$a;

    invoke-virtual {v2}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadName()Ljava/lang/String;

    move-result-object v6

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v7, v10

    invoke-static {v9, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    invoke-virtual {v2}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadId()I

    move-result v2

    invoke-direct {v3, v6, v4, v5, v2}, Lcom/bytedance/apm6/service/perf/a$a;-><init>(Ljava/lang/String;DI)V

    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_4
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    return-void

    :cond_5
    new-instance p1, Lcom/bytedance/apm6/cpu/collect/d$2;

    invoke-direct {p1, p0}, Lcom/bytedance/apm6/cpu/collect/d$2;-><init>(Lcom/bytedance/apm6/cpu/collect/d;)V

    invoke-static {v1, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-static {}, Lcom/bytedance/apm6/cpu/service/a;->getInstance()Lcom/bytedance/apm6/cpu/service/a;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/bytedance/apm6/cpu/service/a;->refreshTopThreadData(Ljava/util/LinkedList;)V

    iget-object p1, p0, Lcom/bytedance/apm6/cpu/collect/d;->j:Lcom/bytedance/apm6/cpu/config/a;

    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/config/a;->isEnableUpload()Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-static {}, Lcom/bytedance/apm6/cpu/collect/b;->getInstance()Lcom/bytedance/apm6/cpu/collect/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/collect/b;->isFront()Z

    move-result p1

    if-eqz p1, :cond_6

    sget-object p1, Lcom/bytedance/apm6/cpu/collect/a$a;->FRONT:Lcom/bytedance/apm6/cpu/collect/a$a;

    goto :goto_1

    :cond_6
    sget-object p1, Lcom/bytedance/apm6/cpu/collect/a$a;->BACK:Lcom/bytedance/apm6/cpu/collect/a$a;

    :goto_1
    new-instance p2, Lcom/bytedance/apm6/cpu/collect/e;

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object p3

    invoke-virtual {p3}, Lcom/bytedance/apm6/perf/base/e;->getSceneString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p1, p3, v0, p4}, Lcom/bytedance/apm6/cpu/collect/e;-><init>(Lcom/bytedance/apm6/cpu/collect/a$a;Ljava/lang/String;Ljava/util/List;Lcom/bytedance/watson/assist/api/c$a;)V

    :try_start_0
    iget-object p1, p0, Lcom/bytedance/apm6/cpu/collect/d;->k:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {p1}, Lcom/bytedance/watson/assist/api/c;->isCpuSampleEnvironment()Z

    move-result p1

    invoke-virtual {p2, p1}, Lcom/bytedance/apm6/cpu/collect/e;->setNormalSampleState(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    invoke-static {p2}, Lcom/bytedance/apm6/monitor/b;->record(Lcom/bytedance/apm6/monitor/c;)V

    :cond_7
    :goto_2
    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/cpu/collect/d;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/cpu/collect/d;->a(Z)V

    return-void
.end method

.method private a(Z)V
    .locals 2

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/apm6/cpu/collect/d;->j:Lcom/bytedance/apm6/cpu/config/a;

    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/config/a;->getFrontCollectInterval()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/bytedance/apm6/cpu/collect/d;->j:Lcom/bytedance/apm6/cpu/config/a;

    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/config/a;->getBackCollectInterval()J

    move-result-wide v0

    :goto_0
    iput-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/d;->f:J

    iget-object p1, p0, Lcom/bytedance/apm6/cpu/collect/d;->j:Lcom/bytedance/apm6/cpu/config/a;

    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/config/a;->getMonitorInterval()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/d;->h:J

    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm6/cpu/collect/d;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/d;->g:J

    return-wide v0
.end method

.method private b()V
    .locals 7

    new-instance v6, Lcom/bytedance/apm6/cpu/collect/d$1;

    const-wide/16 v2, 0x7530

    const-wide/16 v4, 0x7530

    move-object v0, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm6/cpu/collect/d$1;-><init>(Lcom/bytedance/apm6/cpu/collect/d;JJ)V

    iput-object v6, p0, Lcom/bytedance/apm6/cpu/collect/d;->e:Lcom/bytedance/apm6/util/timetask/a;

    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm6/cpu/collect/d;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm6/cpu/collect/d;->l:Z

    return p1
.end method

.method private c()V
    .locals 23

    move-object/from16 v0, p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Lcom/bytedance/apm/util/d;->getAppCPUTime()J

    move-result-wide v3

    invoke-static {}, Lcom/bytedance/apm/util/d;->getTotalCPUTimeByTimeInStat()J

    move-result-wide v5

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    iget-wide v9, v0, Lcom/bytedance/apm6/cpu/collect/d;->i:J

    sub-long v9, v1, v9

    iget-wide v11, v0, Lcom/bytedance/apm6/cpu/collect/d;->h:J

    cmp-long v13, v9, v11

    if-lez v13, :cond_0

    iput-wide v1, v0, Lcom/bytedance/apm6/cpu/collect/d;->i:J

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v9

    invoke-static {v9, v7}, Lcom/bytedance/apm6/cpu/exception/i;->getThreadInfo(ILjava/util/Map;)V

    const/4 v9, 0x1

    goto :goto_0

    :cond_0
    const/4 v9, 0x0

    :goto_0
    const-wide/16 v10, 0x168

    :try_start_0
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    :goto_1
    if-eqz v9, :cond_1

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v10

    invoke-static {v10, v8}, Lcom/bytedance/apm6/cpu/exception/i;->getThreadInfo(ILjava/util/Map;)V

    :cond_1
    invoke-static {}, Lcom/bytedance/apm/util/d;->getAppCPUTime()J

    move-result-wide v10

    invoke-static {}, Lcom/bytedance/apm/util/d;->getTotalCPUTimeByTimeInStat()J

    move-result-wide v12

    sub-long/2addr v12, v5

    const-wide/16 v5, 0x0

    const-string v14, "MonitorCpu"

    cmp-long v15, v12, v5

    if-lez v15, :cond_2

    long-to-float v5, v10

    long-to-float v6, v3

    sub-float/2addr v5, v6

    long-to-float v6, v12

    div-float/2addr v5, v6

    float-to-double v5, v5

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "appCpuRate -> "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v14, v12}, Lcom/bytedance/apm/logging/a;->feedbackI(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    const-wide/high16 v5, -0x4010000000000000L    # -1.0

    :goto_2
    long-to-double v12, v10

    move-object v15, v7

    move-object/from16 v16, v8

    long-to-double v7, v3

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v12, v7

    const-wide v7, 0x408f400000000000L    # 1000.0

    mul-double v12, v12, v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v1

    long-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    div-double v7, v12, v7

    const-wide/16 v17, 0x64

    move-wide/from16 v19, v3

    invoke-static/range {v17 .. v18}, Lcom/bytedance/apm/util/d;->getScClkTck(J)J

    move-result-wide v3

    long-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double v3, v7, v3

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v7

    const-string v8, "APM-CPU"

    if-eqz v7, :cond_3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v12, v13}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " "

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v21

    sub-long v1, v21, v1

    invoke-virtual {v7, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v17 .. v18}, Lcom/bytedance/apm/util/d;->getScClkTck(J)J

    move-result-wide v1

    invoke-virtual {v7, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "appCpuSpeed -> "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v1}, Lcom/bytedance/apm/logging/a;->feedbackI(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "collect cpu data, rate: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, " speed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :try_start_1
    iget-object v1, v0, Lcom/bytedance/apm6/cpu/collect/d;->k:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {v1}, Lcom/bytedance/watson/assist/api/c;->refreshCpuStat()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :try_start_2
    iget-object v1, v0, Lcom/bytedance/apm6/cpu/collect/d;->k:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {v1}, Lcom/bytedance/watson/assist/api/c;->getCpuFactorTag()Lcom/bytedance/watson/assist/api/c$a;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    const/4 v1, 0x0

    :goto_3
    iget-object v2, v0, Lcom/bytedance/apm6/cpu/collect/d;->c:Lcom/bytedance/apm6/cpu/collect/c;

    invoke-virtual {v2}, Lcom/bytedance/apm6/cpu/collect/c;->b()Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, v0, Lcom/bytedance/apm6/cpu/collect/d;->c:Lcom/bytedance/apm6/cpu/collect/c;

    invoke-virtual {v2, v5, v6, v3, v4}, Lcom/bytedance/apm6/cpu/collect/c;->a(DD)V

    iget-object v2, v0, Lcom/bytedance/apm6/cpu/collect/d;->c:Lcom/bytedance/apm6/cpu/collect/c;

    invoke-virtual {v2, v1}, Lcom/bytedance/apm6/cpu/collect/c;->triggerAssemble(Lcom/bytedance/watson/assist/api/c$a;)V

    :cond_5
    invoke-static {}, Lcom/bytedance/apm6/cpu/service/a;->getInstance()Lcom/bytedance/apm6/cpu/service/a;

    move-result-object v2

    invoke-virtual {v2, v5, v6, v3, v4}, Lcom/bytedance/apm6/cpu/service/a;->refreshData(DD)V

    if-eqz v9, :cond_6

    long-to-float v2, v10

    move-wide/from16 v7, v19

    long-to-float v7, v7

    sub-float/2addr v2, v7

    move-object v7, v15

    move-object/from16 v8, v16

    invoke-direct {v0, v2, v7, v8, v1}, Lcom/bytedance/apm6/cpu/collect/d;->a(FLjava/util/Map;Ljava/util/Map;Lcom/bytedance/watson/assist/api/c$a;)V

    :cond_6
    invoke-static {}, Lcom/bytedance/apm6/cpu/collect/b;->getInstance()Lcom/bytedance/apm6/cpu/collect/b;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/apm6/cpu/collect/b;->getDataListener()Lcom/bytedance/apm6/cpu/a$a;

    move-result-object v15

    if-eqz v15, :cond_7

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/apm6/perf/base/e;->getSceneString()Ljava/lang/String;

    move-result-object v20

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/common/utility/l;->getNetworkTypeFast(Landroid/content/Context;)Lcom/bytedance/common/utility/l$b;

    move-result-object v22

    move-wide/from16 v16, v3

    move-wide/from16 v18, v5

    move-object/from16 v21, v1

    invoke-interface/range {v15 .. v22}, Lcom/bytedance/apm6/cpu/a$a;->onCpuData(DDLjava/lang/String;Lcom/bytedance/watson/assist/api/c$a;Lcom/bytedance/common/utility/l$b;)V

    :cond_7
    return-void
.end method

.method static synthetic c(Lcom/bytedance/apm6/cpu/collect/d;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm6/cpu/collect/d;->l:Z

    return p0
.end method

.method static synthetic d(Lcom/bytedance/apm6/cpu/collect/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/collect/d;->c()V

    return-void
.end method


# virtual methods
.method a()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/d;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/d;->e:Lcom/bytedance/apm6/util/timetask/a;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/collect/d;->e:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/timetask/b;->removeTask(Lcom/bytedance/apm6/util/timetask/a;)V

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/d;->k:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {v0}, Lcom/bytedance/watson/assist/api/c;->end()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method a(Lcom/bytedance/apm6/cpu/config/a;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/d;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/bytedance/apm6/cpu/collect/d;->j:Lcom/bytedance/apm6/cpu/config/a;

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/collect/d;->b()V

    iget-object p1, p0, Lcom/bytedance/apm6/cpu/collect/d;->e:Lcom/bytedance/apm6/util/timetask/a;

    if-eqz p1, :cond_1

    sget-object p1, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {p1}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/d;->e:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {p1, v0}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V

    :cond_1
    :try_start_0
    iget-object p1, p0, Lcom/bytedance/apm6/cpu/collect/d;->k:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {p1}, Lcom/bytedance/watson/assist/api/c;->start()Lcom/bytedance/watson/assist/api/c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
