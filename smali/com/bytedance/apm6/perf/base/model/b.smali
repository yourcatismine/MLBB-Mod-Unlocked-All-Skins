.class public abstract Lcom/bytedance/apm6/perf/base/model/b;
.super Ljava/lang/Object;
.source "PerfBaseEvent.java"

# interfaces
.implements Lcom/bytedance/apm6/monitor/c;


# static fields
.field protected static final g:Ljava/lang/String; = "process_name"

.field protected static final h:Ljava/lang/String; = "is_main_process"

.field protected static final i:Ljava/lang/String; = "is_front"


# instance fields
.field protected final a:Ljava/lang/String;

.field protected final b:Ljava/lang/String;

.field protected final c:Ljava/lang/String;

.field protected final d:Ljava/lang/String;

.field protected final e:Ljava/lang/String;

.field protected final f:Ljava/lang/String;

.field private j:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "log_type"

    iput-object v0, p0, Lcom/bytedance/apm6/perf/base/model/b;->a:Ljava/lang/String;

    const-string v0, "extra_status"

    iput-object v0, p0, Lcom/bytedance/apm6/perf/base/model/b;->b:Ljava/lang/String;

    const-string v0, "extra_values"

    iput-object v0, p0, Lcom/bytedance/apm6/perf/base/model/b;->c:Ljava/lang/String;

    const-string v0, "filters"

    iput-object v0, p0, Lcom/bytedance/apm6/perf/base/model/b;->d:Ljava/lang/String;

    const-string v0, "service"

    iput-object v0, p0, Lcom/bytedance/apm6/perf/base/model/b;->e:Ljava/lang/String;

    const-string v0, "scene"

    iput-object v0, p0, Lcom/bytedance/apm6/perf/base/model/b;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected abstract a()Ljava/lang/String;
.end method

.method protected abstract b()Lorg/json/JSONObject;
.end method

.method protected c()Lorg/json/JSONObject;
    .locals 3

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "scene"

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/apm6/perf/base/e;->getSceneString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "process_name"

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "is_main_process"

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method protected d()Lorg/json/JSONObject;
    .locals 1

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0
.end method

.method protected abstract getFilters()Lorg/json/JSONObject;
.end method

.method public getLogType()Ljava/lang/String;
    .locals 1

    const-string v0, "performance_monitor"

    return-object v0
.end method

.method public toJsonObject()Lorg/json/JSONObject;
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm6/perf/base/model/b;->j:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/apm6/perf/base/model/b;->d()Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm6/perf/base/model/b;->j:Lorg/json/JSONObject;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/perf/base/model/b;->j:Lorg/json/JSONObject;

    const-string v1, "log_type"

    const-string v2, "performance_monitor"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm6/perf/base/model/b;->j:Lorg/json/JSONObject;

    const-string v1, "service"

    invoke-virtual {p0}, Lcom/bytedance/apm6/perf/base/model/b;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0}, Lcom/bytedance/apm6/perf/base/model/b;->b()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm6/util/f;->isEmpty(Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/apm6/perf/base/model/b;->j:Lorg/json/JSONObject;

    const-string v2, "extra_values"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/apm6/perf/base/model/b;->c()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm6/util/f;->isEmpty(Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/bytedance/apm6/perf/base/model/b;->j:Lorg/json/JSONObject;

    const-string v2, "extra_status"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/apm6/perf/base/model/b;->getFilters()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm6/util/f;->isEmpty(Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/bytedance/apm6/perf/base/model/b;->j:Lorg/json/JSONObject;

    const-string v2, "filters"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    iget-object v0, p0, Lcom/bytedance/apm6/perf/base/model/b;->j:Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method
