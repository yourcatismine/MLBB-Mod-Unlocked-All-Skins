.class public Lcom/bytedance/apm/battery/stats/f;
.super Lcom/bytedance/apm/battery/stats/b;
.source "BatteryTrafficStatsImpl.java"


# instance fields
.field private volatile b:Z

.field private c:J

.field private d:J

.field private e:Lcom/bytedance/apm/perf/traffic/h;


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "traffic"

    invoke-direct {p0, v0}, Lcom/bytedance/apm/battery/stats/b;-><init>(Ljava/lang/String;)V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/apm/battery/stats/f;->c:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/stats/f;->d:J

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/h;->getInstance()Lcom/bytedance/apm/perf/traffic/h;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/battery/stats/f;->e:Lcom/bytedance/apm/perf/traffic/h;

    return-void
.end method

.method private b()V
    .locals 10

    iget-boolean v0, p0, Lcom/bytedance/apm/battery/stats/f;->b:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iput-boolean v1, p0, Lcom/bytedance/apm/battery/stats/f;->b:Z

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/stats/f;->e:Lcom/bytedance/apm/perf/traffic/h;

    invoke-virtual {v0}, Lcom/bytedance/apm/perf/traffic/h;->getFrontBytes()J

    move-result-wide v2

    iget-object v0, p0, Lcom/bytedance/apm/battery/stats/f;->e:Lcom/bytedance/apm/perf/traffic/h;

    invoke-virtual {v0}, Lcom/bytedance/apm/perf/traffic/h;->getBackBytes()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/bytedance/apm/battery/stats/f;->d:J

    const-wide/16 v8, -0x1

    cmp-long v0, v6, v8

    if-lez v0, :cond_1

    iget-wide v6, p0, Lcom/bytedance/apm/battery/stats/f;->c:J

    cmp-long v0, v6, v8

    if-lez v0, :cond_1

    sub-long v6, v2, v6

    invoke-virtual {p0, v1, v6, v7}, Lcom/bytedance/apm/battery/stats/f;->a(ZJ)V

    iget-wide v0, p0, Lcom/bytedance/apm/battery/stats/f;->d:J

    sub-long v0, v4, v0

    const/4 v6, 0x0

    invoke-virtual {p0, v6, v0, v1}, Lcom/bytedance/apm/battery/stats/f;->a(ZJ)V

    :cond_1
    iput-wide v2, p0, Lcom/bytedance/apm/battery/stats/f;->c:J

    iput-wide v4, p0, Lcom/bytedance/apm/battery/stats/f;->d:J

    return-void
.end method


# virtual methods
.method protected b(Z)V
    .locals 0

    invoke-virtual {p0}, Lcom/bytedance/apm/battery/stats/f;->a()Z

    move-result p1

    if-eqz p1, :cond_0

    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/apm/battery/stats/f;->b()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public updateStatsRet(Lcom/bytedance/apm/battery/internal/b;Lcom/bytedance/apm/entity/b;)V
    .locals 2

    invoke-virtual {p2}, Lcom/bytedance/apm/entity/b;->isFront()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/bytedance/apm/entity/b;->getAccumulation()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm/battery/internal/b;->addFrontTrafficBytes(J)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/bytedance/apm/entity/b;->getAccumulation()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm/battery/internal/b;->addBackTrafficBytes(J)V

    :goto_0
    return-void
.end method
