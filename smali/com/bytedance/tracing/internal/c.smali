.class public Lcom/bytedance/tracing/internal/c;
.super Ljava/lang/Object;
.source "TraceData.java"

# interfaces
.implements Lcom/bytedance/apm/data/b;


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:Lcom/bytedance/tracing/core/a;


# direct methods
.method public constructor <init>(Lcom/bytedance/tracing/core/a;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Lcom/bytedance/tracing/core/a;->getServiceName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/tracing/internal/c;->a:Ljava/lang/String;

    iput-object p1, p0, Lcom/bytedance/tracing/internal/c;->b:Lcom/bytedance/tracing/core/a;

    return-void
.end method


# virtual methods
.method public getSubTypeLabel()Ljava/lang/String;
    .locals 1

    const-string v0, "tracing"

    return-object v0
.end method

.method public getTypeLabel()Ljava/lang/String;
    .locals 1

    const-string v0, "tracing"

    return-object v0
.end method

.method public isSampled(Lorg/json/JSONObject;)Z
    .locals 2

    invoke-static {}, Lcom/bytedance/tracing/internal/d;->getInstance()Lcom/bytedance/tracing/internal/d;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/tracing/internal/c;->b:Lcom/bytedance/tracing/core/a;

    invoke-virtual {v0}, Lcom/bytedance/tracing/core/a;->isErrorTag()Z

    move-result v0

    iget-object v1, p0, Lcom/bytedance/tracing/internal/c;->a:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/tracing/internal/d;->isErrorOrSampleHit(ZLjava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isSaveImmediately()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isUploadImmediately()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public packLog()Lorg/json/JSONObject;
    .locals 6

    const-string v0, ""

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "log_type"

    const-string v3, "tracer_span"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "service"

    iget-object v3, p0, Lcom/bytedance/tracing/internal/c;->a:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "trace_id"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/bytedance/tracing/internal/c;->b:Lcom/bytedance/tracing/core/a;

    invoke-virtual {v4}, Lcom/bytedance/tracing/core/a;->getTraceId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "span_id"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/bytedance/tracing/internal/c;->b:Lcom/bytedance/tracing/core/a;

    invoke-virtual {v4}, Lcom/bytedance/tracing/core/a;->getSpanId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "operation_name"

    iget-object v3, p0, Lcom/bytedance/tracing/internal/c;->b:Lcom/bytedance/tracing/core/a;

    invoke-virtual {v3}, Lcom/bytedance/tracing/core/a;->getOperationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "parent_id"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/bytedance/tracing/internal/c;->b:Lcom/bytedance/tracing/core/a;

    invoke-virtual {v4}, Lcom/bytedance/tracing/core/a;->getParentId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "reference_id"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/bytedance/tracing/internal/c;->b:Lcom/bytedance/tracing/core/a;

    invoke-virtual {v4}, Lcom/bytedance/tracing/core/a;->getRefId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "start_timestamp"

    iget-object v2, p0, Lcom/bytedance/tracing/internal/c;->b:Lcom/bytedance/tracing/core/a;

    invoke-virtual {v2}, Lcom/bytedance/tracing/core/a;->getStartTs()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "finish_timestamp"

    iget-object v2, p0, Lcom/bytedance/tracing/internal/c;->b:Lcom/bytedance/tracing/core/a;

    invoke-virtual {v2}, Lcom/bytedance/tracing/core/a;->getFinishTs()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/tracing/internal/c;->b:Lcom/bytedance/tracing/core/a;

    invoke-virtual {v0}, Lcom/bytedance/tracing/core/a;->getTags()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "tags"

    new-instance v2, Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/bytedance/tracing/internal/c;->b:Lcom/bytedance/tracing/core/a;

    invoke-virtual {v3}, Lcom/bytedance/tracing/core/a;->getTags()Ljava/util/Map;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/tracing/internal/c;->b:Lcom/bytedance/tracing/core/a;

    invoke-virtual {v0}, Lcom/bytedance/tracing/core/a;->getLogs()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v2

    if-nez v2, :cond_2

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/tracing/internal/b;

    invoke-virtual {v3}, Lcom/bytedance/tracing/internal/b;->toJson()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_1
    const-string v0, "logs"

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    const-string v0, "thread_id"

    iget-object v2, p0, Lcom/bytedance/tracing/internal/c;->b:Lcom/bytedance/tracing/core/a;

    invoke-virtual {v2}, Lcom/bytedance/tracing/core/a;->getThreadName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "hit_rules"

    invoke-static {}, Lcom/bytedance/tracing/internal/d;->getInstance()Lcom/bytedance/tracing/internal/d;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/tracing/internal/c;->b:Lcom/bytedance/tracing/core/a;

    invoke-virtual {v3}, Lcom/bytedance/tracing/core/a;->isErrorTag()Z

    move-result v3

    iget-object v4, p0, Lcom/bytedance/tracing/internal/c;->a:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lcom/bytedance/tracing/internal/d;->isErrorOrSampleHit(ZLjava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "sample_rate"

    invoke-static {}, Lcom/bytedance/tracing/internal/d;->getInstance()Lcom/bytedance/tracing/internal/d;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/tracing/internal/c;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/bytedance/tracing/internal/d;->getSampleRate(Ljava/lang/String;)D

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v0, "is_finished"

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public supportFetch()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
