.class public abstract Lcom/bytedance/apm/trace/model/a;
.super Ljava/lang/Object;
.source "AbsTracing.java"


# instance fields
.field protected a:J

.field protected b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected c:Lcom/bytedance/apm/trace/api/d;

.field protected d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/bytedance/apm/trace/api/d;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/trace/model/a;->b:Ljava/util/Map;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/trace/model/a;->d:Ljava/util/List;

    iput-object p1, p0, Lcom/bytedance/apm/trace/model/a;->c:Lcom/bytedance/apm/trace/api/d;

    return-void
.end method


# virtual methods
.method protected a()V
    .locals 5

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/a;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/apm/trace/model/a;->b:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "span\'s tag key can\'t be same as trace\'s tag key: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/bytedance/apm/launch/b;->logE(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1}, Landroid/os/Process;->killProcess(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method a(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/a;->d:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/a;->d:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected a(Lorg/json/JSONObject;Z)V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/a;->c:Lcom/bytedance/apm/trace/api/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/api/d;->getService()Ljava/lang/String;

    move-result-object v0

    const-string v1, "service"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/bytedance/apm/trace/model/a;->c:Lcom/bytedance/apm/trace/api/d;

    invoke-virtual {v1}, Lcom/bytedance/apm/trace/api/d;->getTraceId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "trace_id"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/a;->c:Lcom/bytedance/apm/trace/api/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/api/d;->isForceTrace()Z

    move-result v0

    const-string v1, "sample_rate"

    const-string v2, "hit_rules"

    if-eqz v0, :cond_0

    const/4 p2, 0x1

    invoke-virtual {p1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/tracing/internal/d;->getInstance()Lcom/bytedance/tracing/internal/d;

    move-result-object v0

    iget-object v3, p0, Lcom/bytedance/apm/trace/model/a;->c:Lcom/bytedance/apm/trace/api/d;

    invoke-virtual {v3}, Lcom/bytedance/apm/trace/api/d;->getService()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, p2, v3}, Lcom/bytedance/tracing/internal/d;->isErrorOrSampleHit(ZLjava/lang/String;)I

    move-result p2

    invoke-virtual {p1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/tracing/internal/d;->getInstance()Lcom/bytedance/tracing/internal/d;

    move-result-object p2

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/a;->c:Lcom/bytedance/apm/trace/api/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/api/d;->getService()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/bytedance/tracing/internal/d;->getSampleRate(Ljava/lang/String;)D

    move-result-wide v2

    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    :goto_0
    return-void
.end method

.method public addTag(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/a;->b:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public abstract cancelTrace()V
.end method

.method public createSpan(Ljava/lang/String;)Lcom/bytedance/apm/trace/api/a;
    .locals 2

    new-instance v0, Lcom/bytedance/apm/trace/model/d;

    const-string v1, "tracer_span"

    invoke-direct {v0, p1, v1, p0}, Lcom/bytedance/apm/trace/model/d;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/apm/trace/model/a;)V

    return-object v0
.end method

.method public createSpan(Ljava/lang/String;J)Lcom/bytedance/apm/trace/api/a;
    .locals 7

    new-instance v6, Lcom/bytedance/apm/trace/model/d;

    const-string v2, "tracer_span"

    move-object v0, v6

    move-object v1, p1

    move-object v3, p0

    move-wide v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/trace/model/d;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/apm/trace/model/a;J)V

    return-object v6
.end method

.method public createWindowSpan(Ljava/lang/String;)Lcom/bytedance/apm/trace/api/c;
    .locals 2

    new-instance v0, Lcom/bytedance/apm/trace/model/d;

    const-string v1, "tracer_window_span"

    invoke-direct {v0, p1, v1, p0}, Lcom/bytedance/apm/trace/model/d;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/apm/trace/model/a;)V

    return-object v0
.end method

.method public createWindowSpan(Ljava/lang/String;J)Lcom/bytedance/apm/trace/api/c;
    .locals 7

    new-instance v6, Lcom/bytedance/apm/trace/model/d;

    const-string v2, "tracer_window_span"

    move-object v0, v6

    move-object v1, p1

    move-object v3, p0

    move-wide v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/trace/model/d;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/apm/trace/model/a;J)V

    return-object v6
.end method

.method public abstract endTrace(J)V
.end method

.method public abstract finishSpan(JLorg/json/JSONObject;Z)V
.end method

.method public startTrace(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/trace/model/a;->a:J

    return-void
.end method
