.class Lcom/bytedance/apm/trace/f$3;
.super Ljava/lang/Object;
.source "TraceStats.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/trace/f;->a(ILjava/lang/String;JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:[J

.field final synthetic b:J

.field final synthetic c:J

.field final synthetic d:J

.field final synthetic e:I

.field final synthetic f:Ljava/lang/String;

.field final synthetic g:Lcom/bytedance/apm/trace/f;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/trace/f;[JJJJILjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/f$3;->g:Lcom/bytedance/apm/trace/f;

    iput-object p2, p0, Lcom/bytedance/apm/trace/f$3;->a:[J

    iput-wide p3, p0, Lcom/bytedance/apm/trace/f$3;->b:J

    iput-wide p5, p0, Lcom/bytedance/apm/trace/f$3;->c:J

    iput-wide p7, p0, Lcom/bytedance/apm/trace/f$3;->d:J

    iput p9, p0, Lcom/bytedance/apm/trace/f$3;->e:I

    iput-object p10, p0, Lcom/bytedance/apm/trace/f$3;->f:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const-string v0, "launchTrace"

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->getInstance()Lcom/bytedance/apm/block/trace/h;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/apm/trace/f$3;->a:[J

    iget-wide v3, p0, Lcom/bytedance/apm/trace/f$3;->b:J

    invoke-virtual {v1, v2, v3, v4}, Lcom/bytedance/apm/block/trace/h;->evilMethodString([JJ)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    :cond_0
    iget-wide v2, p0, Lcom/bytedance/apm/trace/f$3;->c:J

    iget-wide v4, p0, Lcom/bytedance/apm/trace/f$3;->d:J

    sub-long/2addr v2, v4

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/monitor/collector/o;->dumpInfos()Lorg/json/JSONObject;

    move-result-object v4

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "is_main_process"

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v6, "block_duration"

    invoke-virtual {v5, v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v6, "stack"

    invoke-virtual {v5, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "stack_key"

    const-string v6, "1048574\n"

    invoke-virtual {v5, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "scene"

    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "cost_time"

    invoke-virtual {v5, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "method_time"

    invoke-virtual {v5, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "message"

    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "event_type"

    const-string v2, "lag_drop_frame"

    invoke-virtual {v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/bytedance/apm6/perf/base/e;->getPerfFiltersJson(Z)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "crash_section"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/bytedance/apm/c;->getTimeRange(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "trace_type"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "launchMode"

    iget v2, p0, Lcom/bytedance/apm/trace/f$3;->e:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "customLaunchMode"

    iget-object v2, p0, Lcom/bytedance/apm/trace/f$3;->f:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "custom"

    invoke-virtual {v5, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "filters"

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/data/type/d;

    const-string v2, "drop_frame_stack"

    invoke-direct {v1, v2, v5}, Lcom/bytedance/apm/data/type/d;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
