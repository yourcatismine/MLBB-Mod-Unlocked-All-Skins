.class Lcom/bytedance/apm6/cpu/collect/c;
.super Lcom/bytedance/apm6/service/lifecycle/b;
.source "CpuDataAssembler.java"


# instance fields
.field private a:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private b:Lcom/bytedance/apm6/cpu/config/a;

.field private c:Lcom/bytedance/watson/assist/api/c;

.field private d:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm6/cpu/collect/a;",
            ">;"
        }
    .end annotation
.end field

.field private e:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm6/cpu/collect/a;",
            ">;"
        }
    .end annotation
.end field

.field private f:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm6/cpu/collect/a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/bytedance/watson/assist/api/c;)V
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/apm6/service/lifecycle/b;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/collect/c;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/collect/c;->c:Lcom/bytedance/watson/assist/api/c;

    return-void
.end method

.method private a(Lcom/bytedance/apm6/cpu/collect/a$a;Lcom/bytedance/apm6/cpu/collect/a;DD)Lcom/bytedance/apm6/cpu/collect/a;
    .locals 2

    if-nez p2, :cond_0

    new-instance p2, Lcom/bytedance/apm6/cpu/collect/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {p2, p1, v0, v1}, Lcom/bytedance/apm6/cpu/collect/a;-><init>(Lcom/bytedance/apm6/cpu/collect/a$a;J)V

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/apm6/perf/base/e;->getSceneString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/bytedance/apm6/cpu/collect/a;->injectScene(Ljava/lang/String;)Lcom/bytedance/apm6/cpu/collect/a;

    :cond_0
    const-wide/16 v0, 0x0

    cmpl-double p1, p3, v0

    if-gez p1, :cond_1

    cmpl-double p1, p5, v0

    if-ltz p1, :cond_2

    :cond_1
    invoke-virtual {p2}, Lcom/bytedance/apm6/cpu/collect/a;->addTimes()V

    :cond_2
    invoke-virtual {p2, p5, p6}, Lcom/bytedance/apm6/cpu/collect/a;->addSpeed(D)V

    invoke-virtual {p2, p3, p4}, Lcom/bytedance/apm6/cpu/collect/a;->addRate(D)V

    invoke-virtual {p2, p3, p4}, Lcom/bytedance/apm6/cpu/collect/a;->refreshMaxRate(D)V

    invoke-virtual {p2, p5, p6}, Lcom/bytedance/apm6/cpu/collect/a;->refreshMaxSpeed(D)V

    return-object p2
.end method

.method private a(Lcom/bytedance/apm6/cpu/collect/a$a;Ljava/lang/String;)Lcom/bytedance/apm6/cpu/collect/a;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/cpu/collect/c$1;->a:[I

    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/collect/a$a;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iget-object p1, p0, Lcom/bytedance/apm6/cpu/collect/c;->e:Ljava/util/HashMap;

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/apm6/cpu/collect/a;

    return-object p1

    :cond_1
    iget-object p1, p0, Lcom/bytedance/apm6/cpu/collect/c;->f:Ljava/util/HashMap;

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/apm6/cpu/collect/a;

    return-object p1

    :cond_2
    iget-object p1, p0, Lcom/bytedance/apm6/cpu/collect/c;->d:Ljava/util/HashMap;

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/apm6/cpu/collect/a;

    return-object p1
.end method

.method private a(Lcom/bytedance/apm6/cpu/collect/a$a;Lcom/bytedance/watson/assist/api/c$a;)V
    .locals 16

    move-object/from16 v12, p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-object v0, Lcom/bytedance/apm6/cpu/collect/c$1;->a:[I

    invoke-virtual/range {p1 .. p1}, Lcom/bytedance/apm6/cpu/collect/a$a;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    move-object v15, v0

    goto :goto_1

    :cond_0
    iget-object v0, v12, Lcom/bytedance/apm6/cpu/collect/c;->e:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, v12, Lcom/bytedance/apm6/cpu/collect/c;->f:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    goto :goto_0

    :cond_2
    iget-object v0, v12, Lcom/bytedance/apm6/cpu/collect/c;->d:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    goto :goto_0

    :goto_1
    if-nez v15, :cond_3

    return-void

    :cond_3
    :goto_2
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm6/cpu/collect/a;

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/collect/a;->getFirstTs()J

    move-result-wide v1

    sub-long v1, v13, v1

    iget-object v3, v12, Lcom/bytedance/apm6/cpu/collect/c;->b:Lcom/bytedance/apm6/cpu/config/a;

    invoke-virtual {v3}, Lcom/bytedance/apm6/cpu/config/a;->getMonitorInterval()J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-gtz v5, :cond_4

    goto :goto_2

    :cond_4
    invoke-interface {v15}, Ljava/util/Iterator;->remove()V

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/collect/a;->getMetricRate()D

    move-result-wide v1

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/collect/a;->getTimes()I

    move-result v3

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double v3, v1, v3

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/collect/a;->getMetricMaxRate()D

    move-result-wide v5

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/collect/a;->getMetricCpuSpeed()D

    move-result-wide v1

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/collect/a;->getTimes()I

    move-result v7

    int-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    div-double v7, v1, v7

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/collect/a;->getMetricMaxCpuSpeed()D

    move-result-wide v9

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cpu cache item: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "APM-CPU"

    invoke-static {v2, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v11, "assemble cpu data, type: "

    invoke-direct {v1, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v11, p1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, " rate: "

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v11, " maxRate: "

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v11, " speed: "

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v11, " maxSpeed: "

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/collect/a;->getSceneString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v11, p2

    invoke-direct/range {v0 .. v11}, Lcom/bytedance/apm6/cpu/collect/c;->a(Lcom/bytedance/apm6/cpu/collect/a$a;Ljava/lang/String;DDDDLcom/bytedance/watson/assist/api/c$a;)V

    goto/16 :goto_2

    :cond_6
    return-void
.end method

.method private a(Lcom/bytedance/apm6/cpu/collect/a$a;Ljava/lang/String;DDDDLcom/bytedance/watson/assist/api/c$a;)V
    .locals 13

    new-instance v12, Lcom/bytedance/apm6/cpu/collect/e;

    move-object v0, v12

    move-object v1, p1

    move-object v2, p2

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    move-wide/from16 v7, p7

    move-wide/from16 v9, p9

    move-object/from16 v11, p11

    invoke-direct/range {v0 .. v11}, Lcom/bytedance/apm6/cpu/collect/e;-><init>(Lcom/bytedance/apm6/cpu/collect/a$a;Ljava/lang/String;DDDDLcom/bytedance/watson/assist/api/c$a;)V

    move-object v0, p0

    :try_start_0
    iget-object v1, v0, Lcom/bytedance/apm6/cpu/collect/c;->c:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {v1}, Lcom/bytedance/watson/assist/api/c;->isCpuSampleEnvironment()Z

    move-result v1

    invoke-virtual {v12, v1}, Lcom/bytedance/apm6/cpu/collect/e;->setNormalSampleState(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    invoke-static {v12}, Lcom/bytedance/apm6/monitor/b;->record(Lcom/bytedance/apm6/monitor/c;)V

    return-void
.end method

.method private a(Lcom/bytedance/apm6/cpu/collect/a$a;Ljava/lang/String;Lcom/bytedance/apm6/cpu/collect/a;)V
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/cpu/collect/c$1;->a:[I

    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/collect/a$a;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/bytedance/apm6/cpu/collect/c;->e:Ljava/util/HashMap;

    invoke-virtual {p1, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/bytedance/apm6/cpu/collect/c;->f:Ljava/util/HashMap;

    invoke-virtual {p1, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/bytedance/apm6/cpu/collect/c;->d:Ljava/util/HashMap;

    invoke-virtual {p1, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method


# virtual methods
.method a()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/c;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-class v0, Lcom/bytedance/apm6/cpu/collect/c;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/apm6/cpu/collect/c;->e:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/collect/c;->f:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/collect/c;->d:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method a(DD)V
    .locals 11

    const-string v0, "after add cache data: "

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/collect/c;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/apm6/perf/base/e;->getSceneString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "APM-CPU"

    invoke-static {v2, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-class v2, Lcom/bytedance/apm6/cpu/collect/c;

    monitor-enter v2

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm6/cpu/collect/b;->getInstance()Lcom/bytedance/apm6/cpu/collect/b;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/apm6/cpu/collect/b;->isFront()Z

    move-result v3

    if-eqz v3, :cond_2

    sget-object v3, Lcom/bytedance/apm6/cpu/collect/a$a;->FRONT:Lcom/bytedance/apm6/cpu/collect/a$a;

    goto :goto_0

    :cond_2
    sget-object v3, Lcom/bytedance/apm6/cpu/collect/a$a;->BACK:Lcom/bytedance/apm6/cpu/collect/a$a;

    :goto_0
    invoke-direct {p0, v3, v1}, Lcom/bytedance/apm6/cpu/collect/c;->a(Lcom/bytedance/apm6/cpu/collect/a$a;Ljava/lang/String;)Lcom/bytedance/apm6/cpu/collect/a;

    move-result-object v6

    move-object v4, p0

    move-object v5, v3

    move-wide v7, p1

    move-wide v9, p3

    invoke-direct/range {v4 .. v10}, Lcom/bytedance/apm6/cpu/collect/c;->a(Lcom/bytedance/apm6/cpu/collect/a$a;Lcom/bytedance/apm6/cpu/collect/a;DD)Lcom/bytedance/apm6/cpu/collect/a;

    move-result-object v4

    invoke-direct {p0, v3, v1, v4}, Lcom/bytedance/apm6/cpu/collect/c;->a(Lcom/bytedance/apm6/cpu/collect/a$a;Ljava/lang/String;Lcom/bytedance/apm6/cpu/collect/a;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "APM-CPU"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    sget-object v0, Lcom/bytedance/apm6/cpu/collect/a$a;->MIX:Lcom/bytedance/apm6/cpu/collect/a$a;

    invoke-direct {p0, v0, v1}, Lcom/bytedance/apm6/cpu/collect/c;->a(Lcom/bytedance/apm6/cpu/collect/a$a;Ljava/lang/String;)Lcom/bytedance/apm6/cpu/collect/a;

    move-result-object v5

    sget-object v4, Lcom/bytedance/apm6/cpu/collect/a$a;->MIX:Lcom/bytedance/apm6/cpu/collect/a$a;

    move-object v3, p0

    move-wide v6, p1

    move-wide v8, p3

    invoke-direct/range {v3 .. v9}, Lcom/bytedance/apm6/cpu/collect/c;->a(Lcom/bytedance/apm6/cpu/collect/a$a;Lcom/bytedance/apm6/cpu/collect/a;DD)Lcom/bytedance/apm6/cpu/collect/a;

    move-result-object p1

    sget-object p2, Lcom/bytedance/apm6/cpu/collect/a$a;->MIX:Lcom/bytedance/apm6/cpu/collect/a$a;

    invoke-direct {p0, p2, v1, p1}, Lcom/bytedance/apm6/cpu/collect/c;->a(Lcom/bytedance/apm6/cpu/collect/a$a;Ljava/lang/String;Lcom/bytedance/apm6/cpu/collect/a;)V

    monitor-exit v2

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method a(Lcom/bytedance/apm6/cpu/config/a;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/c;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/collect/c;->d:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/collect/c;->e:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/collect/c;->f:Ljava/util/HashMap;

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/collect/c;->b:Lcom/bytedance/apm6/cpu/config/a;

    return-void
.end method

.method b()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/c;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public triggerAssemble(Lcom/bytedance/watson/assist/api/c$a;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/c;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-class v0, Lcom/bytedance/apm6/cpu/collect/c;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm6/cpu/collect/a$a;->FRONT:Lcom/bytedance/apm6/cpu/collect/a$a;

    invoke-direct {p0, v1, p1}, Lcom/bytedance/apm6/cpu/collect/c;->a(Lcom/bytedance/apm6/cpu/collect/a$a;Lcom/bytedance/watson/assist/api/c$a;)V

    sget-object v1, Lcom/bytedance/apm6/cpu/collect/a$a;->BACK:Lcom/bytedance/apm6/cpu/collect/a$a;

    invoke-direct {p0, v1, p1}, Lcom/bytedance/apm6/cpu/collect/c;->a(Lcom/bytedance/apm6/cpu/collect/a$a;Lcom/bytedance/watson/assist/api/c$a;)V

    sget-object v1, Lcom/bytedance/apm6/cpu/collect/a$a;->MIX:Lcom/bytedance/apm6/cpu/collect/a$a;

    invoke-direct {p0, v1, p1}, Lcom/bytedance/apm6/cpu/collect/c;->a(Lcom/bytedance/apm6/cpu/collect/a$a;Lcom/bytedance/watson/assist/api/c$a;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
