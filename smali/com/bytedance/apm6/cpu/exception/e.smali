.class public Lcom/bytedance/apm6/cpu/exception/e;
.super Ljava/lang/Object;
.source "CpuLoadCollector.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static collectRate()D
    .locals 9

    invoke-static {}, Lcom/bytedance/apm/util/d;->getTotalCPUTime()J

    move-result-wide v0

    invoke-static {}, Lcom/bytedance/apm/util/d;->getAppCPUTime()J

    move-result-wide v2

    const-wide/16 v4, 0x168

    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :goto_0
    invoke-static {}, Lcom/bytedance/apm/util/d;->getAppCPUTime()J

    move-result-wide v4

    invoke-static {}, Lcom/bytedance/apm/util/d;->getTotalCPUTime()J

    move-result-wide v6

    sub-long/2addr v6, v0

    const-wide/16 v0, 0x0

    cmp-long v8, v6, v0

    if-lez v8, :cond_0

    long-to-float v0, v4

    long-to-float v1, v2

    sub-float/2addr v0, v1

    long-to-float v1, v6

    div-float/2addr v0, v1

    float-to-double v0, v0

    goto :goto_1

    :cond_0
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    :goto_1
    return-wide v0
.end method

.method public static collectSpeed()D
    .locals 6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/bytedance/apm/util/d;->getAppCPUTime()J

    move-result-wide v2

    const-wide/16 v4, 0x168

    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lcom/bytedance/apm/util/d;->getAppCPUTime()J

    move-result-wide v4

    long-to-double v4, v4

    long-to-double v2, v2

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v4, v2

    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double v4, v4, v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    long-to-double v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v0

    const-wide/16 v0, 0x64

    invoke-static {v0, v1}, Lcom/bytedance/apm/util/d;->getScClkTck(J)J

    move-result-wide v0

    long-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v0

    return-wide v4
.end method
