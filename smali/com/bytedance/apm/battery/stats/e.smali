.class public Lcom/bytedance/apm/battery/stats/e;
.super Lcom/bytedance/apm/battery/stats/b;
.source "BatteryCpuStatsImpl.java"


# instance fields
.field private b:J


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "cpu_active_time"

    invoke-direct {p0, v0}, Lcom/bytedance/apm/battery/stats/b;-><init>(Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/battery/stats/e;->b:J

    return-void
.end method

.method private b()J
    .locals 2

    const-wide/16 v0, 0x64

    invoke-static {v0, v1}, Lcom/bytedance/apm/util/d;->getScClkTck(J)J

    move-result-wide v0

    return-wide v0
.end method


# virtual methods
.method protected b(Z)V
    .locals 7

    invoke-static {}, Lcom/bytedance/apm/util/d;->getAppCpuActiveTime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm/battery/stats/e;->b:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    invoke-virtual {p0, p1, v2, v3}, Lcom/bytedance/apm/battery/stats/e;->a(ZJ)V

    iput-wide v0, p0, Lcom/bytedance/apm/battery/stats/e;->b:J

    :cond_0
    return-void
.end method

.method public onBack()V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/battery/stats/e;->a:Z

    invoke-virtual {p0, v0}, Lcom/bytedance/apm/battery/stats/e;->a(Z)V

    invoke-super {p0}, Lcom/bytedance/apm/battery/stats/b;->onBack()V

    return-void
.end method

.method public onFront()V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/battery/stats/e;->a:Z

    invoke-virtual {p0, v0}, Lcom/bytedance/apm/battery/stats/e;->a(Z)V

    invoke-super {p0}, Lcom/bytedance/apm/battery/stats/b;->onFront()V

    return-void
.end method

.method public updateStatsRet(Lcom/bytedance/apm/battery/internal/b;Lcom/bytedance/apm/entity/b;)V
    .locals 7

    invoke-virtual {p2}, Lcom/bytedance/apm/entity/b;->isFront()Z

    move-result v0

    const-wide v1, 0x408f400000000000L    # 1000.0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/bytedance/apm/entity/b;->getAccumulation()J

    move-result-wide v3

    long-to-double v3, v3

    invoke-direct {p0}, Lcom/bytedance/apm/battery/stats/e;->b()J

    move-result-wide v5

    long-to-double v5, v5

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v3, v5

    mul-double v3, v3, v1

    double-to-long v0, v3

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm/battery/internal/b;->addFrontCpuMs(J)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/bytedance/apm/entity/b;->getAccumulation()J

    move-result-wide v3

    long-to-double v3, v3

    invoke-direct {p0}, Lcom/bytedance/apm/battery/stats/e;->b()J

    move-result-wide v5

    long-to-double v5, v5

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v3, v5

    mul-double v3, v3, v1

    double-to-long v0, v3

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm/battery/internal/b;->addBackCpuMs(J)V

    :goto_0
    return-void
.end method
