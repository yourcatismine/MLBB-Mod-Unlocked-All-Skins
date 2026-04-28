.class public Lcom/bytedance/apm/trace/model/c;
.super Lcom/bytedance/apm/trace/model/a;
.source "IndependentTracing.java"


# instance fields
.field private e:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>(Lcom/bytedance/apm/trace/api/d;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/bytedance/apm/trace/model/a;-><init>(Lcom/bytedance/apm/trace/api/d;)V

    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/bytedance/apm/trace/model/c;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method


# virtual methods
.method public cancelTrace()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/c;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public endTrace(J)V
    .locals 4

    iget-object p1, p0, Lcom/bytedance/apm/trace/model/c;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/bytedance/apm/trace/model/c;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "start_timestamp"

    iget-wide v1, p0, Lcom/bytedance/apm/trace/model/c;->a:J

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "finish_timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "is_finished"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p2, "report_mode"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p2, "log_type"

    const-string v1, "tracer"

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/apm/trace/model/c;->a(Lorg/json/JSONObject;Z)V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object p2

    new-instance v1, Lcom/bytedance/tracing/internal/f;

    iget-object v2, p0, Lcom/bytedance/apm/trace/model/c;->c:Lcom/bytedance/apm/trace/api/d;

    invoke-virtual {v2}, Lcom/bytedance/apm/trace/api/d;->getService()Ljava/lang/String;

    move-result-object v2

    const-string v3, "tracing"

    invoke-direct {v1, p1, v2, v0, v3}, Lcom/bytedance/tracing/internal/f;-><init>(Lorg/json/JSONObject;Ljava/lang/String;ZLjava/lang/String;)V

    invoke-virtual {p2, v1}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public finishSpan(JLorg/json/JSONObject;Z)V
    .locals 2

    if-nez p3, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/bytedance/apm/trace/model/c;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    :cond_1
    :try_start_0
    invoke-virtual {p0, p3, p4}, Lcom/bytedance/apm/trace/model/c;->a(Lorg/json/JSONObject;Z)V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object p1

    new-instance p2, Lcom/bytedance/tracing/internal/f;

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/c;->c:Lcom/bytedance/apm/trace/api/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/api/d;->getService()Ljava/lang/String;

    move-result-object v0

    const-string v1, "tracing"

    invoke-direct {p2, p3, v0, p4, v1}, Lcom/bytedance/tracing/internal/f;-><init>(Lorg/json/JSONObject;Ljava/lang/String;ZLjava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
