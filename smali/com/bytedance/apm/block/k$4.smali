.class Lcom/bytedance/apm/block/k$4;
.super Ljava/lang/Object;
.source "StackThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/block/k;->a(ZLcom/bytedance/apm/block/d;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/block/d;

.field final synthetic b:Z

.field final synthetic c:Lcom/bytedance/apm/block/k;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/block/k;Lcom/bytedance/apm/block/d;Z)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/k$4;->c:Lcom/bytedance/apm/block/k;

    iput-object p2, p0, Lcom/bytedance/apm/block/k$4;->a:Lcom/bytedance/apm/block/d;

    iput-boolean p3, p0, Lcom/bytedance/apm/block/k$4;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const-string v0, "monitor_type"

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/apm/block/k$4;->a:Lcom/bytedance/apm/block/d;

    iget-wide v3, v3, Lcom/bytedance/apm/block/d;->g:J

    iget-object v5, p0, Lcom/bytedance/apm/block/k$4;->a:Lcom/bytedance/apm/block/d;

    iget-wide v5, v5, Lcom/bytedance/apm/block/d;->h:J

    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/bytedance/monitor/collector/o;->dumpStackTrace(JJ)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/bytedance/apm/block/k$4;->a:Lcom/bytedance/apm/block/d;

    iget-wide v4, v4, Lcom/bytedance/apm/block/d;->h:J

    iget-object v6, p0, Lcom/bytedance/apm/block/k$4;->a:Lcom/bytedance/apm/block/d;

    iget-wide v6, v6, Lcom/bytedance/apm/block/d;->g:J

    sub-long/2addr v4, v6

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_0

    return-void

    :cond_0
    const/16 v6, 0x3e8

    invoke-static {v2, v3, v6, v4, v5}, Lcom/bytedance/monitor/collector/q;->trimStack(Ljava/lang/String;Ljava/lang/StringBuilder;IJ)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_1

    new-array v7, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v2, v7, v9

    const-string v2, "StackThread"

    const-string v9, "%s"

    invoke-static {v2, v9, v7}, Lcom/bytedance/apm/logging/g;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    :try_start_0
    const-string v2, "stack"

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "stack_key"

    invoke-virtual {v1, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "scene"

    iget-object v3, p0, Lcom/bytedance/apm/block/k$4;->a:Lcom/bytedance/apm/block/d;

    iget-object v3, v3, Lcom/bytedance/apm/block/d;->t:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "cost_time"

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "method_time"

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "sampling"

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "message"

    iget-object v3, p0, Lcom/bytedance/apm/block/k$4;->a:Lcom/bytedance/apm/block/d;

    iget-object v3, v3, Lcom/bytedance/apm/block/d;->b:Ljava/lang/String;

    invoke-static {v3}, Lcom/bytedance/monitor/collector/s;->parseMessageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "event_type"

    const-string v3, "lag_drop_frame"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v2

    invoke-virtual {v2, v8}, Lcom/bytedance/apm6/perf/base/e;->getPerfFiltersJson(Z)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "crash_section"

    iget-object v4, p0, Lcom/bytedance/apm/block/k$4;->c:Lcom/bytedance/apm/block/k;

    invoke-static {v4}, Lcom/bytedance/apm/block/k;->b(Lcom/bytedance/apm/block/k;)Lcom/bytedance/apm/block/d;

    move-result-object v4

    iget-wide v4, v4, Lcom/bytedance/apm/block/d;->i:J

    invoke-static {v4, v5}, Lcom/bytedance/apm/c;->getTimeRange(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "belong_frame"

    iget-boolean v4, p0, Lcom/bytedance/apm/block/k$4;->b:Z

    invoke-static {v4}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "sample"

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "filters"

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v0

    new-instance v2, Lcom/bytedance/apm/data/type/d;

    const-string v3, "drop_frame_stack"

    invoke-direct {v2, v3, v1}, Lcom/bytedance/apm/data/type/d;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v2}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-void
.end method
