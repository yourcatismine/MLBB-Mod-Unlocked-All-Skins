.class public Lcom/bytedance/apm6/cpu/collect/f;
.super Ljava/lang/Object;
.source "InitiativeCpuCollectManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm6/cpu/collect/f$a;
    }
.end annotation


# static fields
.field private static a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm6/cpu/collect/f$a;",
            ">;"
        }
    .end annotation
.end field

.field private static b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/cpu/collect/e;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile c:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/bytedance/apm6/cpu/collect/f;->a:Ljava/util/Map;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    sput-object v0, Lcom/bytedance/apm6/cpu/collect/f;->b:Ljava/util/List;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/apm6/cpu/collect/f;->c:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Ljava/lang/String;DDZ)V
    .locals 9

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    new-instance v8, Lcom/bytedance/apm6/cpu/collect/f$1;

    move-object v1, v8

    move v2, p5

    move-object v3, p0

    move-wide v4, p1

    move-wide v6, p3

    invoke-direct/range {v1 .. v7}, Lcom/bytedance/apm6/cpu/collect/f$1;-><init>(ZLjava/lang/String;DD)V

    invoke-virtual {v0, v8}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V

    return-void
.end method

.method static synthetic a()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm6/cpu/collect/f;->c:Z

    return v0
.end method

.method static synthetic b()Ljava/util/List;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/cpu/collect/f;->b:Ljava/util/List;

    return-object v0
.end method

.method public static declared-synchronized onConfigReady()V
    .locals 3

    const-class v0, Lcom/bytedance/apm6/cpu/collect/f;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_0
    sput-boolean v1, Lcom/bytedance/apm6/cpu/collect/f;->c:Z

    sget-object v1, Lcom/bytedance/apm6/cpu/collect/f;->b:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/bytedance/apm6/cpu/collect/f;->b:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm6/cpu/collect/e;

    invoke-static {v2}, Lcom/bytedance/apm6/monitor/b;->record(Lcom/bytedance/apm6/monitor/c;)V

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/bytedance/apm6/cpu/collect/f;->b:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method public static declared-synchronized startCollect(Ljava/lang/String;)V
    .locals 4

    const-class v0, Lcom/bytedance/apm6/cpu/collect/f;

    monitor-enter v0

    :try_start_0
    new-instance v1, Lcom/bytedance/apm6/cpu/collect/f$a;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/bytedance/apm6/cpu/collect/f$a;-><init>(Lcom/bytedance/apm6/cpu/collect/f$1;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/bytedance/apm6/cpu/collect/f$a;->startTime:J

    invoke-static {}, Lcom/bytedance/apm/util/d;->getAppCPUTime()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/bytedance/apm6/cpu/collect/f$a;->appCpuTime:J

    invoke-static {}, Lcom/bytedance/apm/util/d;->getTotalCPUTimeByTimeInStat()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/bytedance/apm6/cpu/collect/f$a;->totalCpuTime:J

    sget-object v2, Lcom/bytedance/apm6/cpu/collect/f;->a:Ljava/util/Map;

    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized stopCollect(Ljava/lang/String;Z)V
    .locals 12

    const-class v0, Lcom/bytedance/apm6/cpu/collect/f;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm6/cpu/collect/f;->a:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm6/cpu/collect/f$a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    iget-wide v2, v1, Lcom/bytedance/apm6/cpu/collect/f$a;->appCpuTime:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gez v6, :cond_1

    iget-wide v2, v1, Lcom/bytedance/apm6/cpu/collect/f$a;->totalCpuTime:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    cmp-long v6, v2, v4

    if-gez v6, :cond_1

    monitor-exit v0

    return-void

    :cond_1
    :try_start_2
    invoke-static {}, Lcom/bytedance/apm/util/d;->getAppCPUTime()J

    move-result-wide v2

    invoke-static {}, Lcom/bytedance/apm/util/d;->getTotalCPUTimeByTimeInStat()J

    move-result-wide v6

    iget-wide v8, v1, Lcom/bytedance/apm6/cpu/collect/f$a;->totalCpuTime:J

    sub-long v8, v6, v8

    cmp-long v10, v8, v4

    if-lez v10, :cond_2

    long-to-double v4, v2

    iget-wide v8, v1, Lcom/bytedance/apm6/cpu/collect/f$a;->appCpuTime:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    long-to-double v8, v8

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v4, v8

    :try_start_3
    iget-wide v8, v1, Lcom/bytedance/apm6/cpu/collect/f$a;->totalCpuTime:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    sub-long/2addr v6, v8

    long-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v6

    goto :goto_0

    :cond_2
    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    :goto_0
    move-wide v7, v4

    long-to-double v2, v2

    :try_start_4
    iget-wide v4, v1, Lcom/bytedance/apm6/cpu/collect/f$a;->appCpuTime:J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    long-to-double v4, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v2, v4

    const-wide v4, 0x408f400000000000L    # 1000.0

    mul-double v2, v2, v4

    :try_start_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v9, v1, Lcom/bytedance/apm6/cpu/collect/f$a;->startTime:J
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    sub-long/2addr v4, v9

    long-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v4

    const-wide/16 v4, 0x64

    :try_start_6
    invoke-static {v4, v5}, Lcom/bytedance/apm/util/d;->getScClkTck(J)J

    move-result-wide v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    long-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    div-double v9, v2, v4

    :try_start_7
    sget-object v1, Lcom/bytedance/apm6/cpu/collect/f;->a:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v6, p0

    move v11, p1

    invoke-static/range {v6 .. v11}, Lcom/bytedance/apm6/cpu/collect/f;->a(Ljava/lang/String;DDZ)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method
