.class Lcom/bytedance/perf/monitor/d$a;
.super Ljava/lang/Object;
.source "EvilMethodTracer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/perf/monitor/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field a:[J

.field b:[J

.field c:J

.field d:J

.field e:J

.field f:Ljava/lang/String;

.field g:Z

.field h:Ljava/lang/String;

.field i:Ljava/lang/String;

.field j:J

.field k:Lcom/bytedance/monitor/collector/i$e;

.field final synthetic l:Lcom/bytedance/perf/monitor/d;

.field private m:Z

.field private n:Z


# direct methods
.method constructor <init>(Lcom/bytedance/perf/monitor/d;ZLjava/lang/String;[J[JJJJLjava/lang/String;JLjava/lang/String;Lcom/bytedance/monitor/collector/i$e;)V
    .locals 3

    move-object v0, p0

    move-object v1, p1

    iput-object v1, v0, Lcom/bytedance/perf/monitor/d$a;->l:Lcom/bytedance/perf/monitor/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move v1, p2

    iput-boolean v1, v0, Lcom/bytedance/perf/monitor/d$a;->g:Z

    move-object v1, p3

    iput-object v1, v0, Lcom/bytedance/perf/monitor/d$a;->f:Ljava/lang/String;

    move-wide v1, p8

    iput-wide v1, v0, Lcom/bytedance/perf/monitor/d$a;->d:J

    move-wide v1, p6

    iput-wide v1, v0, Lcom/bytedance/perf/monitor/d$a;->c:J

    move-object v1, p4

    iput-object v1, v0, Lcom/bytedance/perf/monitor/d$a;->b:[J

    move-object v1, p5

    iput-object v1, v0, Lcom/bytedance/perf/monitor/d$a;->a:[J

    move-wide v1, p10

    iput-wide v1, v0, Lcom/bytedance/perf/monitor/d$a;->e:J

    move-object v1, p12

    iput-object v1, v0, Lcom/bytedance/perf/monitor/d$a;->h:Ljava/lang/String;

    move-wide/from16 v1, p13

    iput-wide v1, v0, Lcom/bytedance/perf/monitor/d$a;->j:J

    move-object/from16 v1, p15

    iput-object v1, v0, Lcom/bytedance/perf/monitor/d$a;->i:Ljava/lang/String;

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/bytedance/perf/monitor/d$a;->k:Lcom/bytedance/monitor/collector/i$e;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/perf/monitor/d$a;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/perf/monitor/d$a;->n:Z

    return p1
.end method

.method static synthetic b(Lcom/bytedance/perf/monitor/d$a;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/perf/monitor/d$a;->m:Z

    return p1
.end method


# virtual methods
.method a()V
    .locals 9

    const-string v0, "message"

    :try_start_0
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iget-object v2, p0, Lcom/bytedance/perf/monitor/d$a;->b:[J

    array-length v3, v2

    if-lez v3, :cond_0

    iget-wide v3, p0, Lcom/bytedance/perf/monitor/d$a;->e:J

    const/4 v5, 0x1

    invoke-static {v2, v1, v5, v3, v4}, Lcom/bytedance/perf/collector/a;->structuredDataToStack([JLjava/util/LinkedList;ZJ)V

    new-instance v2, Lcom/bytedance/perf/monitor/d$a$1;

    invoke-direct {v2, p0}, Lcom/bytedance/perf/monitor/d$a$1;-><init>(Lcom/bytedance/perf/monitor/d$a;)V

    const/16 v3, 0x1e

    invoke-static {v1, v3, v2}, Lcom/bytedance/perf/collector/a;->trimStack(Ljava/util/List;ILcom/bytedance/perf/collector/a$a;)V

    :cond_0
    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v2

    const/4 v3, 0x2

    if-gt v2, v3, :cond_1

    return-void

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v3, p0, Lcom/bytedance/perf/monitor/d$a;->d:J

    invoke-static {v1, v2}, Lcom/bytedance/perf/collector/a;->stackToString(Ljava/util/LinkedList;Ljava/lang/StringBuilder;)J

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    invoke-static {v1, v3, v4}, Lcom/bytedance/perf/collector/a;->getTreeKey(Ljava/util/List;J)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v6, p0, Lcom/bytedance/perf/monitor/d$a;->k:Lcom/bytedance/monitor/collector/i$e;

    if-eqz v6, :cond_2

    iget-object v7, p0, Lcom/bytedance/perf/monitor/d$a;->i:Ljava/lang/String;

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8, v8, v2}, Lcom/bytedance/monitor/collector/i$e;->updateBlockInfo(Ljava/lang/String;[Ljava/lang/StackTraceElement;[Ljava/lang/StackTraceElement;Ljava/lang/String;)V

    :cond_2
    const-string v6, "stack"

    invoke-virtual {v5, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "stack_key"

    invoke-virtual {v5, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "scene"

    iget-object v2, p0, Lcom/bytedance/perf/monitor/d$a;->f:Ljava/lang/String;

    invoke-virtual {v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "cost_time"

    invoke-virtual {v5, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "cpu_cost"

    iget-wide v6, p0, Lcom/bytedance/perf/monitor/d$a;->c:J

    invoke-virtual {v5, v1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "method_time"

    invoke-virtual {v5, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v1

    iget-wide v2, p0, Lcom/bytedance/perf/monitor/d$a;->e:J

    iget-wide v6, p0, Lcom/bytedance/perf/monitor/d$a;->d:J

    sub-long v6, v2, v6

    invoke-virtual {v1, v6, v7, v2, v3}, Lcom/bytedance/monitor/collector/o;->dumpInfos(JJ)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->getInstance()Lcom/bytedance/apm/block/trace/h;

    move-result-object v2

    iget-wide v3, p0, Lcom/bytedance/perf/monitor/d$a;->e:J

    iget-wide v6, p0, Lcom/bytedance/perf/monitor/d$a;->d:J

    sub-long v6, v3, v6

    invoke-virtual {v2, v6, v7, v3, v4}, Lcom/bytedance/apm/block/trace/h;->getEvilMethod(JJ)Ljava/lang/String;

    move-result-object v2

    const-string v3, "evil_method"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "custom"

    invoke-virtual {v5, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/bytedance/perf/monitor/d$a;->h:Ljava/lang/String;

    invoke-static {v1}, Lcom/bytedance/monitor/collector/s;->parseMessageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "timestamp"

    iget-wide v2, p0, Lcom/bytedance/perf/monitor/d$a;->e:J

    invoke-virtual {v5, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "event_type"

    const-string v2, "lag_drop_frame"

    invoke-virtual {v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "crash_section"

    iget-wide v3, p0, Lcom/bytedance/perf/monitor/d$a;->j:J

    invoke-static {v3, v4}, Lcom/bytedance/apm/c;->getTimeRange(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "block_frame"

    iget-boolean v3, p0, Lcom/bytedance/perf/monitor/d$a;->n:Z

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "block_input"

    iget-boolean v3, p0, Lcom/bytedance/perf/monitor/d$a;->m:Z

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "trace_type"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "filters"

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/data/type/d;

    const-string v2, "drop_frame_stack"

    invoke-direct {v1, v2, v5}, Lcom/bytedance/apm/data/type/d;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V

    const-string v0, "evil_method_end"

    invoke-static {v0}, Lcom/bytedance/perf/monitor/d;->a(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "evil_method_analyse_exception"

    invoke-static {v0}, Lcom/bytedance/perf/monitor/d;->a(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public run()V
    .locals 0

    invoke-virtual {p0}, Lcom/bytedance/perf/monitor/d$a;->a()V

    return-void
.end method
