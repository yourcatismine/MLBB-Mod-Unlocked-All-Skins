.class Lcom/bytedance/apm/perf/traffic/g$2;
.super Ljava/lang/Object;
.source "TrafficCollector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/perf/traffic/g;->stopMetric(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/bytedance/apm/perf/traffic/g;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/perf/traffic/g;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/perf/traffic/g$2;->b:Lcom/bytedance/apm/perf/traffic/g;

    iput-object p2, p0, Lcom/bytedance/apm/perf/traffic/g$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/g$2;->b:Lcom/bytedance/apm/perf/traffic/g;

    invoke-static {v0}, Lcom/bytedance/apm/perf/traffic/g;->a(Lcom/bytedance/apm/perf/traffic/g;)Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/g$2;->b:Lcom/bytedance/apm/perf/traffic/g;

    invoke-static {v0}, Lcom/bytedance/apm/perf/traffic/g;->a(Lcom/bytedance/apm/perf/traffic/g;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/perf/traffic/g$2;->a:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/g$2;->b:Lcom/bytedance/apm/perf/traffic/g;

    invoke-static {v0}, Lcom/bytedance/apm/perf/traffic/g;->a(Lcom/bytedance/apm/perf/traffic/g;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/perf/traffic/g$2;->a:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/util/v;

    iget-object v0, v0, Lcom/bytedance/apm/util/v;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/g$2;->b:Lcom/bytedance/apm/perf/traffic/g;

    invoke-static {v2}, Lcom/bytedance/apm/perf/traffic/g;->b(Lcom/bytedance/apm/perf/traffic/g;)Lcom/bytedance/apm/perf/traffic/h;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/apm/perf/traffic/h;->getTotalBytes()J

    move-result-wide v2

    iget-object v4, p0, Lcom/bytedance/apm/perf/traffic/g$2;->b:Lcom/bytedance/apm/perf/traffic/g;

    invoke-static {v4}, Lcom/bytedance/apm/perf/traffic/g;->a(Lcom/bytedance/apm/perf/traffic/g;)Ljava/util/Map;

    move-result-object v4

    iget-object v5, p0, Lcom/bytedance/apm/perf/traffic/g$2;->a:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/apm/util/v;

    iget-object v4, v4, Lcom/bytedance/apm/util/v;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long/2addr v2, v4

    iget-object v4, p0, Lcom/bytedance/apm/perf/traffic/g$2;->b:Lcom/bytedance/apm/perf/traffic/g;

    invoke-static {v4}, Lcom/bytedance/apm/perf/traffic/g;->a(Lcom/bytedance/apm/perf/traffic/g;)Ljava/util/Map;

    move-result-object v4

    iget-object v5, p0, Lcom/bytedance/apm/perf/traffic/g$2;->a:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gez v6, :cond_1

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/b;->getInstance()Lcom/bytedance/apm/perf/traffic/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/perf/traffic/g$2;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/perf/traffic/b;->clearCustomMetricStats(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-static {}, Lcom/bytedance/apm/perf/traffic/b;->getInstance()Lcom/bytedance/apm/perf/traffic/b;

    move-result-object v4

    iget-object v5, p0, Lcom/bytedance/apm/perf/traffic/g$2;->a:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/bytedance/apm/perf/traffic/b;->getCustomMetricBizStats(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    :try_start_0
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "init_ts"

    invoke-virtual {v5, v6, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "usage_ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v5, v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    if-eqz v4, :cond_3

    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/bytedance/apm/perf/traffic/b$a;

    invoke-virtual {v6}, Lcom/bytedance/apm/perf/traffic/b$a;->toJSONObject()Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_2
    const-string v4, "usage"

    invoke-virtual {v0, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "detail"

    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_3
    :try_start_2
    invoke-static {}, Lcom/bytedance/apm/perf/traffic/b;->getInstance()Lcom/bytedance/apm/perf/traffic/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/perf/traffic/g$2;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/perf/traffic/b;->clearCustomMetricStats(Ljava/lang/String;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p0, Lcom/bytedance/apm/perf/traffic/g$2;->a:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v1, Lcom/bytedance/apm/data/type/f;

    invoke-direct {v1}, Lcom/bytedance/apm/data/type/f;-><init>()V

    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/g$2;->b:Lcom/bytedance/apm/perf/traffic/g;

    invoke-static {v2}, Lcom/bytedance/apm/perf/traffic/g;->c(Lcom/bytedance/apm/perf/traffic/g;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/data/type/f;->serviceName(Ljava/lang/String;)Lcom/bytedance/apm/data/type/f;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/bytedance/apm/data/type/f;->extraValues(Lorg/json/JSONObject;)Lcom/bytedance/apm/data/type/f;

    move-result-object v0

    invoke-virtual {v0, v5}, Lcom/bytedance/apm/data/type/f;->extraLog(Lorg/json/JSONObject;)Lcom/bytedance/apm/data/type/f;

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/g$2;->b:Lcom/bytedance/apm/perf/traffic/g;

    invoke-static {v0, v1}, Lcom/bytedance/apm/perf/traffic/g;->a(Lcom/bytedance/apm/perf/traffic/g;Lcom/bytedance/apm/data/type/f;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-static {}, Lcom/bytedance/apm/l;->getInstance()Lcom/bytedance/apm/l;

    move-result-object v1

    const-string v2, "apm_error"

    invoke-virtual {v1, v0, v2}, Lcom/bytedance/apm/l;->ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_4
    :goto_1
    return-void
.end method
