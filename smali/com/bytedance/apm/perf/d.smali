.class public Lcom/bytedance/apm/perf/d;
.super Ljava/lang/Object;
.source "PerfCollectUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCpuRate()Lcom/bytedance/apm/perf/entity/a;
    .locals 14

    new-instance v0, Lcom/bytedance/apm/perf/entity/a;

    invoke-direct {v0}, Lcom/bytedance/apm/perf/entity/a;-><init>()V

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Lcom/bytedance/apm/util/d;->getAppCPUTime()J

    move-result-wide v3

    invoke-static {}, Lcom/bytedance/apm/util/d;->isProcStatCanRead()Z

    move-result v5

    const-wide/16 v6, 0x0

    if-eqz v5, :cond_0

    invoke-static {}, Lcom/bytedance/apm/util/d;->getTotalCPUTime()J

    move-result-wide v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    :cond_0
    move-wide v8, v6

    :goto_0
    const-wide/16 v10, 0x168

    :try_start_1
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_0
    :try_start_2
    invoke-static {}, Lcom/bytedance/apm/util/d;->getAppCPUTime()J

    move-result-wide v10

    if-eqz v5, :cond_1

    invoke-static {}, Lcom/bytedance/apm/util/d;->getTotalCPUTime()J

    move-result-wide v12
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    sub-long/2addr v12, v8

    cmp-long v5, v12, v6

    if-lez v5, :cond_1

    long-to-float v5, v10

    long-to-float v6, v3

    sub-float/2addr v5, v6

    long-to-float v6, v12

    div-float/2addr v5, v6

    float-to-double v5, v5

    goto :goto_1

    :cond_1
    const-wide/16 v5, 0x0

    :goto_1
    long-to-double v7, v10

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

.method public static getMemory(Landroid/content/Context;)Lcom/bytedance/apm/perf/entity/b;
    .locals 8

    new-instance v0, Lcom/bytedance/apm/perf/entity/b;

    invoke-direct {v0}, Lcom/bytedance/apm/perf/entity/b;-><init>()V

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v1

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v3

    sub-long v5, v1, v3

    iput-wide v1, v0, Lcom/bytedance/apm/perf/entity/b;->javaTotalMemory:J

    iput-wide v3, v0, Lcom/bytedance/apm/perf/entity/b;->javaFreeMemory:J

    iput-wide v5, v0, Lcom/bytedance/apm/perf/entity/b;->javaUsedMemory:J

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1, p0}, Lcom/bytedance/apm/util/d;->getPidMemoryInfo(ILandroid/content/Context;)Landroid/os/Debug$MemoryInfo;

    move-result-object p0

    const-wide/16 v1, 0x400

    if-eqz p0, :cond_1

    iget v3, p0, Landroid/os/Debug$MemoryInfo;->dalvikPss:I

    iget v4, p0, Landroid/os/Debug$MemoryInfo;->nativePss:I

    invoke-virtual {p0}, Landroid/os/Debug$MemoryInfo;->getTotalPss()I

    move-result v5

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/16 v7, 0x17

    if-lt v6, v7, :cond_0

    :try_start_1
    const-string v6, "summary.graphics"

    invoke-virtual {p0, v6}, Landroid/os/Debug$MemoryInfo;->getMemoryStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    int-to-long v6, v6

    mul-long v6, v6, v1

    iput-wide v6, v0, Lcom/bytedance/apm/perf/entity/b;->graphics:J

    const-string v6, "summary.java-heap"

    invoke-virtual {p0, v6}, Landroid/os/Debug$MemoryInfo;->getMemoryStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    int-to-long v6, v6

    mul-long v6, v6, v1

    iput-wide v6, v0, Lcom/bytedance/apm/perf/entity/b;->javaHeap:J

    const-string v6, "summary.native-heap"

    invoke-virtual {p0, v6}, Landroid/os/Debug$MemoryInfo;->getMemoryStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    int-to-long v6, v6

    mul-long v6, v6, v1

    iput-wide v6, v0, Lcom/bytedance/apm/perf/entity/b;->nativeHeap:J

    const-string v6, "summary.code"

    invoke-virtual {p0, v6}, Landroid/os/Debug$MemoryInfo;->getMemoryStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    int-to-long v6, v6

    mul-long v6, v6, v1

    iput-wide v6, v0, Lcom/bytedance/apm/perf/entity/b;->code:J

    const-string v6, "summary.stack"

    invoke-virtual {p0, v6}, Landroid/os/Debug$MemoryInfo;->getMemoryStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    int-to-long v6, v6

    mul-long v6, v6, v1

    iput-wide v6, v0, Lcom/bytedance/apm/perf/entity/b;->stack:J

    const-string v6, "summary.private-other"

    invoke-virtual {p0, v6}, Landroid/os/Debug$MemoryInfo;->getMemoryStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    int-to-long v6, v6

    mul-long v6, v6, v1

    iput-wide v6, v0, Lcom/bytedance/apm/perf/entity/b;->privateOther:J

    const-string v6, "summary.system"

    invoke-virtual {p0, v6}, Landroid/os/Debug$MemoryInfo;->getMemoryStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    int-to-long v6, v6

    mul-long v6, v6, v1

    iput-wide v6, v0, Lcom/bytedance/apm/perf/entity/b;->system:J

    const-string v6, "summary.total-pss"

    invoke-virtual {p0, v6}, Landroid/os/Debug$MemoryInfo;->getMemoryStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    int-to-long v6, v6

    mul-long v6, v6, v1

    iput-wide v6, v0, Lcom/bytedance/apm/perf/entity/b;->totalPss:J

    const-string v6, "summary.total-swap"

    invoke-virtual {p0, v6}, Landroid/os/Debug$MemoryInfo;->getMemoryStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    int-to-long v6, v6

    mul-long v6, v6, v1

    iput-wide v6, v0, Lcom/bytedance/apm/perf/entity/b;->totalSwap:J
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_0
    int-to-long v6, v3

    mul-long v6, v6, v1

    :try_start_2
    iput-wide v6, v0, Lcom/bytedance/apm/perf/entity/b;->pssDalvik:J

    int-to-long v3, v4

    mul-long v3, v3, v1

    iput-wide v3, v0, Lcom/bytedance/apm/perf/entity/b;->pssNative:J

    int-to-long v3, v5

    mul-long v3, v3, v1

    iput-wide v3, v0, Lcom/bytedance/apm/perf/entity/b;->pssTotal:J

    iget v3, p0, Landroid/os/Debug$MemoryInfo;->dalvikPrivateDirty:I

    int-to-long v3, v3

    mul-long v3, v3, v1

    iput-wide v3, v0, Lcom/bytedance/apm/perf/entity/b;->dalvikPrivateDirty:J

    iget v3, p0, Landroid/os/Debug$MemoryInfo;->dalvikSharedDirty:I

    int-to-long v3, v3

    mul-long v3, v3, v1

    iput-wide v3, v0, Lcom/bytedance/apm/perf/entity/b;->dalvikSharedDirty:J

    iget v3, p0, Landroid/os/Debug$MemoryInfo;->otherPss:I

    int-to-long v3, v3

    mul-long v3, v3, v1

    iput-wide v3, v0, Lcom/bytedance/apm/perf/entity/b;->otherPss:J

    iget v3, p0, Landroid/os/Debug$MemoryInfo;->otherPrivateDirty:I

    int-to-long v3, v3

    mul-long v3, v3, v1

    iput-wide v3, v0, Lcom/bytedance/apm/perf/entity/b;->otherPrivateDirty:J

    iget v3, p0, Landroid/os/Debug$MemoryInfo;->otherSharedDirty:I

    int-to-long v3, v3

    mul-long v3, v3, v1

    iput-wide v3, v0, Lcom/bytedance/apm/perf/entity/b;->otherSharedDirty:J

    invoke-virtual {p0}, Landroid/os/Debug$MemoryInfo;->getTotalSwappablePss()I

    move-result v3

    int-to-long v3, v3

    mul-long v3, v3, v1

    iput-wide v3, v0, Lcom/bytedance/apm/perf/entity/b;->totalSwappablePss:J

    invoke-virtual {p0}, Landroid/os/Debug$MemoryInfo;->getTotalPrivateDirty()I

    move-result v3

    int-to-long v3, v3

    mul-long v3, v3, v1

    iput-wide v3, v0, Lcom/bytedance/apm/perf/entity/b;->totalPrivateDirty:J

    invoke-virtual {p0}, Landroid/os/Debug$MemoryInfo;->getTotalSharedClean()I

    move-result p0

    int-to-long v3, p0

    mul-long v3, v3, v1

    iput-wide v3, v0, Lcom/bytedance/apm/perf/entity/b;->totalSharedClean:J

    :cond_1
    invoke-static {}, Lcom/bytedance/apm/util/d;->getVmSize()J

    move-result-wide v3

    mul-long v3, v3, v1

    iput-wide v3, v0, Lcom/bytedance/apm/perf/entity/b;->vmSize:J
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    return-object v0
.end method
