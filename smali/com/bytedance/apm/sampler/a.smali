.class public Lcom/bytedance/apm/sampler/a;
.super Ljava/lang/Object;
.source "DefaultSampler.java"

# interfaces
.implements Lcom/bytedance/apm/samplers/b;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getLogTypeSwitch(Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/internal/ApmDelegate;->getLogTypeSwitch(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getMetricSwitch(Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/internal/ApmDelegate;->getMetricsTypeSwitch(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getPerfAllowSwitch(Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/perf/e;->getInstance()Lcom/bytedance/apm/perf/e;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/perf/e;->getPerfAllowSwitch(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getPerfFpsAllowSwitch(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/perf/e;->getInstance()Lcom/bytedance/apm/perf/e;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/perf/e;->getPerfFpsAllowSwitch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getPerfSecondStageSwitch(Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/perf/e;->getInstance()Lcom/bytedance/apm/perf/e;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/perf/e;->getPerfSecondStageSwitch(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getServiceSwitch(Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/internal/ApmDelegate;->getServiceNameSwitch(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
