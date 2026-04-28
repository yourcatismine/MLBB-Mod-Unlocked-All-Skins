.class public Lcom/bytedance/apm6/cpu/a;
.super Ljava/lang/Object;
.source "ApmCpuManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm6/cpu/a$b;,
        Lcom/bytedance/apm6/cpu/a$a;,
        Lcom/bytedance/apm6/cpu/a$c;
    }
.end annotation


# static fields
.field private static volatile b:Lcom/bytedance/apm6/cpu/a;


# instance fields
.field private a:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/a;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm6/cpu/a;
    .locals 2

    sget-object v0, Lcom/bytedance/apm6/cpu/a;->b:Lcom/bytedance/apm6/cpu/a;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/apm6/cpu/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm6/cpu/a;->b:Lcom/bytedance/apm6/cpu/a;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/apm6/cpu/a;

    invoke-direct {v1}, Lcom/bytedance/apm6/cpu/a;-><init>()V

    sput-object v1, Lcom/bytedance/apm6/cpu/a;->b:Lcom/bytedance/apm6/cpu/a;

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
    sget-object v0, Lcom/bytedance/apm6/cpu/a;->b:Lcom/bytedance/apm6/cpu/a;

    return-object v0
.end method


# virtual methods
.method public getCpuRate()D
    .locals 2

    invoke-static {}, Lcom/bytedance/apm6/cpu/service/a;->getInstance()Lcom/bytedance/apm6/cpu/service/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/service/a;->getCpuRate()D

    move-result-wide v0

    return-wide v0
.end method

.method public getCpuSceneSet()Ljava/util/concurrent/CopyOnWriteArraySet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/a;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object v0
.end method

.method public getCpuSceneString()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/a;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->toArray()[Ljava/lang/Object;

    move-result-object v0

    const-string v1, "#"

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/g;->arrayToString([Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public getCpuSpeed()D
    .locals 2

    invoke-static {}, Lcom/bytedance/apm6/cpu/service/a;->getInstance()Lcom/bytedance/apm6/cpu/service/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/service/a;->getCpuSpeed()D

    move-result-wide v0

    return-wide v0
.end method

.method public getCurrentCpuRate()Lcom/bytedance/apm/perf/entity/a;
    .locals 12

    new-instance v0, Lcom/bytedance/apm/perf/entity/a;

    invoke-direct {v0}, Lcom/bytedance/apm/perf/entity/a;-><init>()V

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Lcom/bytedance/apm/util/d;->getAppCPUTime()J

    move-result-wide v3

    invoke-static {}, Lcom/bytedance/apm/util/d;->getTotalCPUTimeByTimeInStat()J

    move-result-wide v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const-wide/16 v7, 0x168

    :try_start_1
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_0
    :try_start_2
    invoke-static {}, Lcom/bytedance/apm/util/d;->getAppCPUTime()J

    move-result-wide v7

    invoke-static {}, Lcom/bytedance/apm/util/d;->getTotalCPUTimeByTimeInStat()J

    move-result-wide v9
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    sub-long/2addr v9, v5

    const-wide/16 v5, 0x0

    cmp-long v11, v9, v5

    if-lez v11, :cond_0

    long-to-float v5, v7

    long-to-float v6, v3

    sub-float/2addr v5, v6

    long-to-float v6, v9

    div-float/2addr v5, v6

    float-to-double v5, v5

    goto :goto_0

    :cond_0
    const-wide/high16 v5, -0x4010000000000000L    # -1.0

    :goto_0
    long-to-double v7, v7

    long-to-double v3, v3

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v7, v3

    const-wide v3, 0x408f400000000000L    # 1000.0

    mul-double v7, v7, v3

    :try_start_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    sub-long/2addr v3, v1

    long-to-double v1, v3

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v7, v1

    const-wide/16 v1, 0x64

    :try_start_4
    invoke-static {v1, v2}, Lcom/bytedance/apm/util/d;->getScClkTck(J)J

    move-result-wide v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    long-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v7, v1

    :try_start_5
    iput-wide v5, v0, Lcom/bytedance/apm/perf/entity/a;->cpuAppRate:D

    iput-wide v7, v0, Lcom/bytedance/apm/perf/entity/a;->cpuAppSpeed:D
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    :catch_1
    return-object v0
.end method

.method public getExceptionThreadList()Landroid/util/Pair;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/apm6/service/perf/a$a;",
            ">;>;"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/apm6/cpu/service/a;->getInstance()Lcom/bytedance/apm6/cpu/service/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/service/a;->getExceptionThreadList()Landroid/util/Pair;

    move-result-object v0

    return-object v0
.end method

.method public getLastCpuExceptionTimestamp()J
    .locals 2

    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/c;->getInstance()Lcom/bytedance/apm6/cpu/exception/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/exception/c;->getLastExceptionTimestamp()J

    move-result-wide v0

    return-wide v0
.end method

.method public getThreadList()Landroid/util/Pair;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/apm6/service/perf/a$a;",
            ">;>;"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/apm6/cpu/service/a;->getInstance()Lcom/bytedance/apm6/cpu/service/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/service/a;->getThreadList()Landroid/util/Pair;

    move-result-object v0

    return-object v0
.end method

.method public setCpuDataListener(Lcom/bytedance/apm6/cpu/a$a;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/cpu/collect/b;->getInstance()Lcom/bytedance/apm6/cpu/collect/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm6/cpu/collect/b;->setDataListener(Lcom/bytedance/apm6/cpu/a$a;)V

    return-void
.end method

.method public setCpuExceptionFilter(Lcom/bytedance/apm6/cpu/a$b;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/c;->getInstance()Lcom/bytedance/apm6/cpu/exception/c;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm6/cpu/exception/c;->setCpuFilterListener(Lcom/bytedance/apm6/cpu/a$b;)V

    return-void
.end method

.method public setExceptionListener(Lcom/bytedance/apm6/cpu/a$c;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/c;->getInstance()Lcom/bytedance/apm6/cpu/exception/c;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm6/cpu/exception/c;->setExceptionListener(Lcom/bytedance/apm6/cpu/a$c;)V

    return-void
.end method

.method public startExceptionDetectNoStack()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->isInitFinish()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/c;->getInstance()Lcom/bytedance/apm6/cpu/exception/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/exception/c;->forceOpenNoStack()V

    :cond_0
    return-void
.end method

.method public startScene(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/a;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm6/perf/base/e;->startScene(Ljava/lang/String;)V

    return-void
.end method

.method public startUsageDetect(Ljava/lang/String;)V
    .locals 0

    invoke-static {p1}, Lcom/bytedance/apm6/cpu/collect/f;->startCollect(Ljava/lang/String;)V

    return-void
.end method

.method public stopExceptionDetectNoStack()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->isInitFinish()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/c;->getInstance()Lcom/bytedance/apm6/cpu/exception/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/exception/c;->stopForceOpenNoStack()V

    :cond_0
    return-void
.end method

.method public stopScene(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/a;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm6/perf/base/e;->stopScene(Ljava/lang/String;)V

    return-void
.end method

.method public stopUsageDetect(Ljava/lang/String;Z)V
    .locals 0

    invoke-static {p1, p2}, Lcom/bytedance/apm6/cpu/collect/f;->stopCollect(Ljava/lang/String;Z)V

    return-void
.end method

.method public tmpStartExceptionDetect()V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/c;->getInstance()Lcom/bytedance/apm6/cpu/exception/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/exception/c;->forceOpen()V

    return-void
.end method
