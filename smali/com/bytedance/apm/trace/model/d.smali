.class public Lcom/bytedance/apm/trace/model/d;
.super Ljava/lang/Object;
.source "TracingSpan.java"

# interfaces
.implements Lcom/bytedance/apm/trace/api/a;
.implements Lcom/bytedance/apm/trace/api/c;


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:Ljava/lang/String;

.field private final c:J

.field private d:J

.field private e:J

.field private final f:Lcom/bytedance/apm/trace/model/a;

.field private g:Ljava/lang/String;

.field private h:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/tracing/internal/b;",
            ">;"
        }
    .end annotation
.end field

.field private j:Z

.field private k:J

.field private l:J


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/apm/trace/model/a;)V
    .locals 6

    invoke-static {}, Lcom/bytedance/tracing/internal/utils/a;->uniqueId()J

    move-result-wide v4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/trace/model/d;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/apm/trace/model/a;J)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/apm/trace/model/a;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/trace/model/d;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedance/apm/trace/model/d;->f:Lcom/bytedance/apm/trace/model/a;

    iput-object p2, p0, Lcom/bytedance/apm/trace/model/d;->b:Ljava/lang/String;

    iput-wide p4, p0, Lcom/bytedance/apm/trace/model/d;->c:J

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/trace/model/d;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/model/d;->c:J

    return-wide v0
.end method

.method private a()Lorg/json/JSONObject;
    .locals 8

    const-string v0, ""

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "log_type"

    iget-object v3, p0, Lcom/bytedance/apm/trace/model/d;->b:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "span_id"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v4, p0, Lcom/bytedance/apm/trace/model/d;->c:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "operation_name"

    iget-object v3, p0, Lcom/bytedance/apm/trace/model/d;->a:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-wide v2, p0, Lcom/bytedance/apm/trace/model/d;->d:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_0

    const-string v2, "parent_id"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v6, p0, Lcom/bytedance/apm/trace/model/d;->d:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    iget-wide v2, p0, Lcom/bytedance/apm/trace/model/d;->e:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_1

    const-string v2, "reference_id"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v4, p0, Lcom/bytedance/apm/trace/model/d;->e:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    const-string v0, "start_timestamp"

    iget-wide v2, p0, Lcom/bytedance/apm/trace/model/d;->k:J

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "finish_timestamp"

    iget-wide v2, p0, Lcom/bytedance/apm/trace/model/d;->l:J

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d;->h:Ljava/util/Map;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "tags"

    new-instance v2, Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/bytedance/apm/trace/model/d;->h:Ljava/util/Map;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d;->i:Ljava/util/List;

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_4

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iget-object v2, p0, Lcom/bytedance/apm/trace/model/d;->i:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/tracing/internal/b;

    invoke-virtual {v3}, Lcom/bytedance/tracing/internal/b;->toJson()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_3
    const-string v2, "logs"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    const-string v0, "thread_id"

    iget-object v2, p0, Lcom/bytedance/apm/trace/model/d;->g:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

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

.method static synthetic b(Lcom/bytedance/apm/trace/model/d;)Lorg/json/JSONObject;
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/trace/model/d;->a()Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic c(Lcom/bytedance/apm/trace/model/d;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/trace/model/d;->j:Z

    return p0
.end method

.method static synthetic d(Lcom/bytedance/apm/trace/model/d;)Lcom/bytedance/apm/trace/model/a;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/model/d;->f:Lcom/bytedance/apm/trace/model/a;

    return-object p0
.end method


# virtual methods
.method public addLog(Ljava/lang/String;)Lcom/bytedance/apm/trace/api/a;
    .locals 5

    if-nez p1, :cond_0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d;->i:Ljava/util/List;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/trace/model/d;->i:Ljava/util/List;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d;->i:Ljava/util/List;

    new-instance v1, Lcom/bytedance/tracing/internal/b;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, p1, v4}, Lcom/bytedance/tracing/internal/b;-><init>(JLjava/lang/String;Ljava/util/Map;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addLog(Ljava/lang/String;Ljava/util/Map;)Lcom/bytedance/apm/trace/api/a;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/apm/trace/api/a;"
        }
    .end annotation

    if-nez p1, :cond_0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d;->i:Ljava/util/List;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/trace/model/d;->i:Ljava/util/List;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d;->i:Ljava/util/List;

    new-instance v1, Lcom/bytedance/tracing/internal/b;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v1, v2, v3, p1, p2}, Lcom/bytedance/tracing/internal/b;-><init>(JLjava/lang/String;Ljava/util/Map;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addTag(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/apm/trace/api/a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d;->f:Lcom/bytedance/apm/trace/model/a;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/trace/model/a;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d;->h:Ljava/util/Map;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/trace/model/d;->h:Ljava/util/Map;

    :cond_0
    const-string v0, "error"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/model/d;->j:Z

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d;->h:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public endSpan()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d;->g:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/trace/model/d;->g:Ljava/lang/String;

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/trace/model/d;->l:J

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/trace/model/d$2;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/trace/model/d$2;-><init>(Lcom/bytedance/apm/trace/model/d;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public endWindowSpan(JJ)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d;->g:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/trace/model/d;->g:Ljava/lang/String;

    :cond_1
    iput-wide p1, p0, Lcom/bytedance/apm/trace/model/d;->k:J

    iput-wide p3, p0, Lcom/bytedance/apm/trace/model/d;->l:J

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object p1

    new-instance p2, Lcom/bytedance/apm/trace/model/d$1;

    invoke-direct {p2, p0}, Lcom/bytedance/apm/trace/model/d$1;-><init>(Lcom/bytedance/apm/trace/model/d;)V

    invoke-virtual {p1, p2}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getFinishTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/model/d;->l:J

    return-wide v0
.end method

.method public getLogs()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/tracing/internal/b;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d;->i:Ljava/util/List;

    return-object v0
.end method

.method public getParentId()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/model/d;->d:J

    return-wide v0
.end method

.method public getReferenceId()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/model/d;->e:J

    return-wide v0
.end method

.method public getSpanId()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/model/d;->c:J

    return-wide v0
.end method

.method public getSpanName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getStartTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/model/d;->k:J

    return-wide v0
.end method

.method public getTags()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d;->h:Ljava/util/Map;

    return-object v0
.end method

.method public getThreadName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d;->g:Ljava/lang/String;

    return-object v0
.end method

.method public getTracingContext()Lcom/bytedance/apm/trace/api/d;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d;->f:Lcom/bytedance/apm/trace/model/a;

    iget-object v0, v0, Lcom/bytedance/apm/trace/model/a;->c:Lcom/bytedance/apm/trace/api/d;

    return-object v0
.end method

.method public setErrorTag(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/model/d;->j:Z

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/d;->h:Ljava/util/Map;

    const-string v1, "error"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setParentId(J)Lcom/bytedance/apm/trace/api/a;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/trace/model/d;->d:J

    return-object p0
.end method

.method public setReferenceId(J)Lcom/bytedance/apm/trace/api/a;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/trace/model/d;->e:J

    return-object p0
.end method

.method public setThreadName(Ljava/lang/String;)Lcom/bytedance/apm/trace/api/a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/model/d;->g:Ljava/lang/String;

    return-object p0
.end method

.method public startSpan()V
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/trace/model/d;->k:J

    return-void
.end method
