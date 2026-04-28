.class Lcom/bytedance/tracing/core/d$1;
.super Ljava/lang/Object;
.source "Tracer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/tracing/core/d;->finish()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/tracing/core/d;


# direct methods
.method constructor <init>(Lcom/bytedance/tracing/core/d;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/tracing/core/d$1;->a:Lcom/bytedance/tracing/core/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "service"

    iget-object v2, p0, Lcom/bytedance/tracing/core/d$1;->a:Lcom/bytedance/tracing/core/d;

    invoke-static {v2}, Lcom/bytedance/tracing/core/d;->a(Lcom/bytedance/tracing/core/d;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "trace_id"

    iget-object v2, p0, Lcom/bytedance/tracing/core/d$1;->a:Lcom/bytedance/tracing/core/d;

    invoke-static {v2}, Lcom/bytedance/tracing/core/d;->b(Lcom/bytedance/tracing/core/d;)J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "start_timestamp"

    iget-object v2, p0, Lcom/bytedance/tracing/core/d$1;->a:Lcom/bytedance/tracing/core/d;

    invoke-static {v2}, Lcom/bytedance/tracing/core/d;->c(Lcom/bytedance/tracing/core/d;)J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "finish_timestamp"

    iget-object v2, p0, Lcom/bytedance/tracing/core/d$1;->a:Lcom/bytedance/tracing/core/d;

    invoke-static {v2}, Lcom/bytedance/tracing/core/d;->d(Lcom/bytedance/tracing/core/d;)J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "sample_rate"

    invoke-static {}, Lcom/bytedance/tracing/internal/d;->getInstance()Lcom/bytedance/tracing/internal/d;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/tracing/core/d$1;->a:Lcom/bytedance/tracing/core/d;

    invoke-static {v3}, Lcom/bytedance/tracing/core/d;->a(Lcom/bytedance/tracing/core/d;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bytedance/tracing/internal/d;->getSampleRate(Ljava/lang/String;)D

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "is_finished"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "report_mode"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v1

    new-instance v2, Lcom/bytedance/apm/data/type/d;

    const-string v3, "tracer"

    invoke-direct {v2, v3, v0}, Lcom/bytedance/apm/data/type/d;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
