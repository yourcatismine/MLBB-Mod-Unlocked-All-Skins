.class Lcom/bytedance/apm/perf/traffic/g$1;
.super Ljava/lang/Object;
.source "TrafficCollector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/perf/traffic/g;->startMetric(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Z

.field final synthetic c:Lcom/bytedance/apm/perf/traffic/g;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/perf/traffic/g;Ljava/lang/String;Z)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/perf/traffic/g$1;->c:Lcom/bytedance/apm/perf/traffic/g;

    iput-object p2, p0, Lcom/bytedance/apm/perf/traffic/g$1;->a:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/bytedance/apm/perf/traffic/g$1;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/g$1;->c:Lcom/bytedance/apm/perf/traffic/g;

    invoke-static {v0}, Lcom/bytedance/apm/perf/traffic/g;->a(Lcom/bytedance/apm/perf/traffic/g;)Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/g$1;->c:Lcom/bytedance/apm/perf/traffic/g;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0, v1}, Lcom/bytedance/apm/perf/traffic/g;->a(Lcom/bytedance/apm/perf/traffic/g;Ljava/util/Map;)Ljava/util/Map;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/g$1;->c:Lcom/bytedance/apm/perf/traffic/g;

    invoke-static {v0}, Lcom/bytedance/apm/perf/traffic/g;->a(Lcom/bytedance/apm/perf/traffic/g;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/perf/traffic/g$1;->a:Ljava/lang/String;

    new-instance v2, Lcom/bytedance/apm/util/v;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget-object v4, p0, Lcom/bytedance/apm/perf/traffic/g$1;->c:Lcom/bytedance/apm/perf/traffic/g;

    invoke-static {v4}, Lcom/bytedance/apm/perf/traffic/g;->b(Lcom/bytedance/apm/perf/traffic/g;)Lcom/bytedance/apm/perf/traffic/h;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/apm/perf/traffic/h;->getTotalBytes()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/bytedance/apm/util/v;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v0, p0, Lcom/bytedance/apm/perf/traffic/g$1;->b:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/b;->getInstance()Lcom/bytedance/apm/perf/traffic/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/perf/traffic/g$1;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/perf/traffic/b;->initCustomMetricBizTrafficStats(Ljava/lang/String;)V

    :cond_1
    return-void
.end method
