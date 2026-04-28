.class public Lcom/bytedance/apm/block/k;
.super Ljava/lang/Object;
.source "StackThread.java"


# static fields
.field private static final a:Ljava/lang/String; = "StackThread"

.field private static final b:Ljava/lang/String; = "Invalid Stack\n"

.field private static final c:J = 0xea60L

.field private static final d:J = 0x3cL

.field private static i:J = 0x3e8L

.field private static j:Z = false

.field private static k:Z = false

.field private static final n:I = 0x28

.field private static volatile x:Lcom/bytedance/apm/block/k;


# instance fields
.field private final A:Ljava/lang/Runnable;

.field private e:Lcom/bytedance/apm/thread/d;

.field private volatile f:Z

.field private g:J

.field private h:J

.field private l:Z

.field private m:Z

.field private final o:Ljava/lang/String;

.field private final p:Ljava/lang/StringBuilder;

.field private final q:Ljava/lang/StringBuilder;

.field private r:Lcom/bytedance/apm/block/d;

.field private s:Lcom/bytedance/apm/block/d;

.field private volatile t:Z

.field private volatile u:Z

.field private v:Z

.field private w:Z

.field private y:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/apm/data/type/d;",
            ">;"
        }
    .end annotation
.end field

.field private final z:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/block/k;->f:Z

    const-wide/16 v1, 0x9c4

    iput-wide v1, p0, Lcom/bytedance/apm/block/k;->g:J

    const-wide/16 v1, 0x1388

    iput-wide v1, p0, Lcom/bytedance/apm/block/k;->h:J

    iput-boolean v0, p0, Lcom/bytedance/apm/block/k;->l:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/bytedance/apm/block/k;->m:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v3, 0x4b0

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v2, p0, Lcom/bytedance/apm/block/k;->p:Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v2, p0, Lcom/bytedance/apm/block/k;->q:Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/bytedance/apm/block/k;->s:Lcom/bytedance/apm/block/d;

    iput-boolean v0, p0, Lcom/bytedance/apm/block/k;->t:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/block/k;->u:Z

    iput-boolean v1, p0, Lcom/bytedance/apm/block/k;->v:Z

    iput-boolean v1, p0, Lcom/bytedance/apm/block/k;->w:Z

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/block/k;->y:Ljava/util/LinkedList;

    new-instance v0, Lcom/bytedance/apm/block/k$1;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/block/k$1;-><init>(Lcom/bytedance/apm/block/k;)V

    iput-object v0, p0, Lcom/bytedance/apm/block/k;->z:Ljava/lang/Runnable;

    new-instance v0, Lcom/bytedance/apm/block/k$2;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/block/k$2;-><init>(Lcom/bytedance/apm/block/k;)V

    iput-object v0, p0, Lcom/bytedance/apm/block/k;->A:Ljava/lang/Runnable;

    const-class v0, Lcom/bytedance/apm/block/k;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/block/k;->o:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/block/k;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/block/k;->g:J

    return-wide v0
.end method

.method static a()Lcom/bytedance/apm/block/k;
    .locals 2

    sget-object v0, Lcom/bytedance/apm/block/k;->x:Lcom/bytedance/apm/block/k;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/apm/block/k;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm/block/k;->x:Lcom/bytedance/apm/block/k;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/apm/block/k;

    invoke-direct {v1}, Lcom/bytedance/apm/block/k;-><init>()V

    sput-object v1, Lcom/bytedance/apm/block/k;->x:Lcom/bytedance/apm/block/k;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/apm/block/k;->x:Lcom/bytedance/apm/block/k;

    return-object v0
.end method

.method private a(J)V
    .locals 5

    const-string v0, "anr"

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->getInstance()Lcom/bytedance/apm/block/trace/h;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-virtual {v1, v2, v3, p1, p2}, Lcom/bytedance/apm/block/trace/h;->getEvilMethod(JJ)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bytedance/monitor/collector/o;->dumpInfos()Lorg/json/JSONObject;

    move-result-object p2

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "is_main_process"

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "block_duration"

    const-wide/16 v3, 0x1388

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "stack"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "stack_key"

    const-string v2, "1048574\n"

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "scene"

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "cost_time"

    invoke-virtual {v1, p1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "method_time"

    invoke-virtual {v1, p1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "message"

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "event_type"

    const-string v0, "lag_drop_frame"

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/bytedance/apm6/perf/base/e;->getPerfFiltersJson(Z)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "crash_section"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/bytedance/apm/c;->getTimeRange(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "trace_type"

    const-string v2, "ANR"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "custom"

    invoke-virtual {v1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "filters"

    invoke-virtual {v1, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object p1

    new-instance p2, Lcom/bytedance/apm/data/type/d;

    const-string v0, "drop_frame_stack"

    invoke-direct {p2, v0, v1}, Lcom/bytedance/apm/data/type/d;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {p1, p2}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private a(Lcom/bytedance/apm/block/d;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p1, Lcom/bytedance/apm/block/d;->a:Z

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/bytedance/apm/block/d;->b()V

    :cond_1
    iget-wide v0, p1, Lcom/bytedance/apm/block/d;->h:J

    iget-wide v2, p1, Lcom/bytedance/apm/block/d;->g:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lcom/bytedance/apm/block/k;->h:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p1, Lcom/bytedance/apm/block/d;->j:Z

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/o;->getLastMessageItem()Lcom/bytedance/monitor/collector/i$e;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v1, p1, Lcom/bytedance/apm/block/d;->p:[Ljava/lang/StackTraceElement;

    invoke-direct {p0, v1}, Lcom/bytedance/apm/block/k;->a([Ljava/lang/StackTraceElement;)[Ljava/lang/StackTraceElement;

    move-result-object v1

    iget-boolean v2, p1, Lcom/bytedance/apm/block/d;->j:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    iget-object v2, p1, Lcom/bytedance/apm/block/d;->q:[Ljava/lang/StackTraceElement;

    invoke-direct {p0, v2}, Lcom/bytedance/apm/block/k;->a([Ljava/lang/StackTraceElement;)[Ljava/lang/StackTraceElement;

    move-result-object v2

    goto :goto_1

    :cond_3
    move-object v2, v3

    :goto_1
    const-string/jumbo v4, "uuid"

    invoke-virtual {v0, v4, v1, v2, v3}, Lcom/bytedance/monitor/collector/i$e;->updateBlockInfo(Ljava/lang/String;[Ljava/lang/StackTraceElement;[Ljava/lang/StackTraceElement;Ljava/lang/String;)V

    :cond_4
    iget-boolean v0, p1, Lcom/bytedance/apm/block/d;->k:Z

    if-eqz v0, :cond_5

    invoke-direct {p0, p1}, Lcom/bytedance/apm/block/k;->b(Lcom/bytedance/apm/block/d;)V

    goto :goto_2

    :cond_5
    iput-object p1, p0, Lcom/bytedance/apm/block/k;->s:Lcom/bytedance/apm/block/d;

    :goto_2
    return-void
.end method

.method private a(Lcom/bytedance/apm/block/d;Ljava/lang/String;)V
    .locals 4

    invoke-static {}, Lcom/bytedance/apm/PerfConfig;->isReportMessage()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/block/k;->c(Lcom/bytedance/apm/block/d;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/bytedance/apm6/perf/base/e;->getPerfFiltersJson(Z)Lorg/json/JSONObject;

    move-result-object v1

    iget-wide v2, p1, Lcom/bytedance/apm/block/d;->i:J

    invoke-static {v2, v3}, Lcom/bytedance/apm/c;->getTimeRange(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "crash_section"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-boolean v2, p1, Lcom/bytedance/apm/block/d;->d:Z

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    const-string v3, "belong_frame"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-boolean p1, p1, Lcom/bytedance/apm/block/d;->c:Z

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    const-string v2, "belong_dump"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "block_stack_type"

    const-string v2, "messageKey"

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "filters"

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "event_type"

    const-string v1, "lag"

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "at "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".*(a.java:-1)"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "stack"

    invoke-virtual {v0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance p1, Lcom/bytedance/apm/data/type/d;

    const-string p2, "block_monitor"

    invoke-direct {p1, p2, v0}, Lcom/bytedance/apm/data/type/d;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/data/type/d;->forceSample()V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V

    :cond_0
    return-void
.end method

.method private a(Lcom/bytedance/apm/block/d;Ljava/lang/String;Z)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-boolean v3, v0, Lcom/bytedance/apm/block/k;->w:Z

    if-nez v3, :cond_0

    return-void

    :cond_0
    iget-boolean v3, v1, Lcom/bytedance/apm/block/d;->d:Z

    invoke-direct {v0, v3, v1, v2}, Lcom/bytedance/apm/block/k;->b(ZLcom/bytedance/apm/block/d;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "empty"

    const-string v5, "sbuuid"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-direct/range {p0 .. p1}, Lcom/bytedance/apm/block/k;->c(Lcom/bytedance/apm/block/d;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v6, "message"

    invoke-virtual {v4, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v2, v1, Lcom/bytedance/apm/block/d;->p:[Ljava/lang/StackTraceElement;

    if-eqz v2, :cond_9

    iget-object v2, v1, Lcom/bytedance/apm/block/d;->q:[Ljava/lang/StackTraceElement;

    if-eqz v2, :cond_9

    iget-object v2, v1, Lcom/bytedance/apm/block/d;->p:[Ljava/lang/StackTraceElement;

    array-length v2, v2

    iget-object v6, v1, Lcom/bytedance/apm/block/d;->q:[Ljava/lang/StackTraceElement;

    array-length v6, v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_0
    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v10

    if-ge v8, v10, :cond_2

    iget-object v10, v1, Lcom/bytedance/apm/block/d;->p:[Ljava/lang/StackTraceElement;

    sub-int v11, v2, v8

    add-int/lit8 v11, v11, -0x1

    aget-object v10, v10, v11

    iget-object v12, v1, Lcom/bytedance/apm/block/d;->q:[Ljava/lang/StackTraceElement;

    sub-int v13, v6, v8

    add-int/lit8 v13, v13, -0x1

    aget-object v12, v12, v13

    invoke-virtual {v10, v12}, Ljava/lang/StackTraceElement;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1

    iget-object v8, v1, Lcom/bytedance/apm/block/d;->p:[Ljava/lang/StackTraceElement;

    aget-object v8, v8, v11

    iget-object v10, v1, Lcom/bytedance/apm/block/d;->q:[Ljava/lang/StackTraceElement;

    aget-object v10, v10, v13

    invoke-static {v8, v10}, Lcom/bytedance/apm/block/k;->a(Ljava/lang/StackTraceElement;Ljava/lang/StackTraceElement;)Z

    move-result v8

    if-eqz v8, :cond_2

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    const-string v8, ")\n"

    const-string v10, ":"

    const-string v11, "("

    const-string v12, "."

    const-string v13, "\tat "

    const-string v14, "serious_stack_coincide"

    if-nez v9, :cond_3

    const-string v6, "none"

    invoke-virtual {v3, v14, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_4

    :cond_3
    if-ne v9, v2, :cond_4

    if-ne v9, v6, :cond_4

    const-string v6, "full"

    invoke-virtual {v3, v14, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_4

    :cond_4
    const-string v15, "part"

    invoke-virtual {v3, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v14, v0, Lcom/bytedance/apm/block/k;->q:Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->setLength(I)V

    const/4 v14, 0x0

    :goto_2
    sub-int v15, v2, v9

    if-gt v14, v15, :cond_5

    iget-object v15, v0, Lcom/bytedance/apm/block/k;->q:Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/bytedance/apm/block/d;->p:[Ljava/lang/StackTraceElement;

    aget-object v7, v7, v14

    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/bytedance/apm/block/d;->p:[Ljava/lang/StackTraceElement;

    aget-object v7, v7, v14

    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/bytedance/apm/block/d;->p:[Ljava/lang/StackTraceElement;

    aget-object v7, v7, v14

    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/bytedance/apm/block/d;->p:[Ljava/lang/StackTraceElement;

    aget-object v7, v7, v14

    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v7

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v14, v14, 0x1

    const/4 v7, 0x0

    goto :goto_2

    :cond_5
    iget-object v7, v0, Lcom/bytedance/apm/block/k;->q:Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v14, "stack1"

    invoke-virtual {v4, v14, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v7, v0, Lcom/bytedance/apm/block/k;->q:Ljava/lang/StringBuilder;

    const/4 v14, 0x0

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->setLength(I)V

    const/4 v14, 0x0

    :goto_3
    sub-int v7, v6, v9

    if-gt v14, v7, :cond_6

    iget-object v7, v0, Lcom/bytedance/apm/block/k;->q:Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v1, Lcom/bytedance/apm/block/d;->q:[Ljava/lang/StackTraceElement;

    aget-object v15, v15, v14

    invoke-virtual {v15}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v1, Lcom/bytedance/apm/block/d;->q:[Ljava/lang/StackTraceElement;

    aget-object v15, v15, v14

    invoke-virtual {v15}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v1, Lcom/bytedance/apm/block/d;->q:[Ljava/lang/StackTraceElement;

    aget-object v15, v15, v14

    invoke-virtual {v15}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v1, Lcom/bytedance/apm/block/d;->q:[Ljava/lang/StackTraceElement;

    aget-object v15, v15, v14

    invoke-virtual {v15}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v15

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v14, v14, 0x1

    goto :goto_3

    :cond_6
    iget-object v6, v0, Lcom/bytedance/apm/block/k;->q:Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "stack2"

    invoke-virtual {v4, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_4
    iget-object v6, v0, Lcom/bytedance/apm/block/k;->q:Ljava/lang/StringBuilder;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->setLength(I)V

    :goto_5
    if-lez v9, :cond_7

    iget-object v6, v0, Lcom/bytedance/apm/block/k;->q:Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/bytedance/apm/block/d;->p:[Ljava/lang/StackTraceElement;

    sub-int v14, v2, v9

    aget-object v7, v7, v14

    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/bytedance/apm/block/d;->p:[Ljava/lang/StackTraceElement;

    aget-object v7, v7, v14

    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/bytedance/apm/block/d;->p:[Ljava/lang/StackTraceElement;

    aget-object v7, v7, v14

    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/bytedance/apm/block/d;->p:[Ljava/lang/StackTraceElement;

    aget-object v7, v7, v14

    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, -0x1

    goto :goto_5

    :cond_7
    iget-object v2, v0, Lcom/bytedance/apm/block/k;->q:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-nez v2, :cond_8

    iget-object v2, v1, Lcom/bytedance/apm/block/d;->r:Ljava/lang/String;

    goto :goto_6

    :cond_8
    iget-object v2, v0, Lcom/bytedance/apm/block/k;->q:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_6
    const-string v6, "stack"

    invoke-virtual {v4, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v2, v1, Lcom/bytedance/apm/block/d;->s:Ljava/lang/String;

    invoke-virtual {v3, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_9
    iget-wide v5, v1, Lcom/bytedance/apm/block/d;->o:J

    iget-wide v7, v1, Lcom/bytedance/apm/block/d;->n:J

    sub-long/2addr v5, v7

    const-string v2, "stack_cost"

    invoke-virtual {v4, v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "filters"

    invoke-virtual {v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "event_type"

    const-string v3, "serious_lag"

    invoke-virtual {v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "block_looper_info"

    iget-object v3, v1, Lcom/bytedance/apm/block/d;->u:Lorg/json/JSONObject;

    invoke-virtual {v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "block_cpu_info"

    iget-object v3, v1, Lcom/bytedance/apm/block/d;->v:Lorg/json/JSONObject;

    invoke-virtual {v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "block_memory_info"

    iget-object v3, v1, Lcom/bytedance/apm/block/d;->w:Lorg/json/JSONObject;

    invoke-virtual {v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "custom"

    iget-object v3, v1, Lcom/bytedance/apm/block/d;->x:Lorg/json/JSONObject;

    invoke-virtual {v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "block_error_info"

    move/from16 v3, p3

    invoke-virtual {v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    new-instance v2, Lcom/bytedance/apm/data/type/d;

    const-string v3, "serious_block_monitor"

    iget-wide v5, v1, Lcom/bytedance/apm/block/d;->g:J

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/bytedance/apm/data/type/d;-><init>(Ljava/lang/String;Lorg/json/JSONObject;J)V

    invoke-direct {v0, v2}, Lcom/bytedance/apm/block/k;->a(Lcom/bytedance/apm/data/type/d;)V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/block/k;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm/block/k;->a(J)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/block/k;Lcom/bytedance/apm/block/d;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm/block/k;->a(Lcom/bytedance/apm/block/d;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/block/k;Lcom/bytedance/apm/block/d;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/apm/block/k;->a(Lcom/bytedance/apm/block/d;Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/block/k;ZLcom/bytedance/apm/block/d;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/apm/block/k;->a(ZLcom/bytedance/apm/block/d;Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/bytedance/apm/data/type/d;)V
    .locals 5

    :goto_0
    iget-object v0, p0, Lcom/bytedance/apm/block/k;->y:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/bytedance/apm/data/type/d;->crashTime()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/apm/block/k;->y:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm/data/type/d;

    invoke-virtual {v2}, Lcom/bytedance/apm/data/type/d;->crashTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1

    invoke-virtual {p1}, Lcom/bytedance/apm/data/type/d;->crashTime()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/apm/block/k;->y:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm/data/type/d;

    invoke-virtual {v2}, Lcom/bytedance/apm/data/type/d;->crashTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xea60

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/block/k;->y:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, 0x3c

    cmp-long v4, v0, v2

    if-lez v4, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->y:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    goto :goto_0

    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/bytedance/apm/block/k;->y:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm/block/k;->y:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    return-void
.end method

.method private a(ZLcom/bytedance/apm/block/d;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/block/k$4;

    invoke-direct {v1, p0, p2, p1}, Lcom/bytedance/apm/block/k$4;-><init>(Lcom/bytedance/apm/block/k;Lcom/bytedance/apm/block/d;Z)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(ZLcom/bytedance/apm/block/d;Ljava/lang/String;)V
    .locals 3

    iget-boolean v0, p0, Lcom/bytedance/apm/block/k;->v:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p2}, Lcom/bytedance/apm/block/k;->c(Lcom/bytedance/apm/block/d;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "stack"

    iget-object v2, p2, Lcom/bytedance/apm/block/d;->r:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "message"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    iget-boolean v1, v1, Lcom/bytedance/apm/block/d;->m:Z

    const-string v2, "ignore_stack"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "event_type"

    const-string v2, "lag"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "filters"

    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/apm/block/k;->b(ZLcom/bytedance/apm/block/d;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance p1, Lcom/bytedance/apm/data/type/d;

    const-string p3, "block_monitor"

    iget-wide v1, p2, Lcom/bytedance/apm/block/d;->g:J

    invoke-direct {p1, p3, v0, v1, v2}, Lcom/bytedance/apm/data/type/d;-><init>(Ljava/lang/String;Lorg/json/JSONObject;J)V

    invoke-direct {p0, p1}, Lcom/bytedance/apm/block/k;->a(Lcom/bytedance/apm/data/type/d;)V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/block/k;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/block/k;->t:Z

    return p1
.end method

.method static a(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    if-eq p0, p1, :cond_1

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static a(Ljava/lang/StackTraceElement;Ljava/lang/StackTraceElement;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/bytedance/apm/block/k;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/bytedance/apm/block/k;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method private a([Ljava/lang/StackTraceElement;)[Ljava/lang/StackTraceElement;
    .locals 5

    if-eqz p1, :cond_0

    return-object p1

    :cond_0
    const/4 p1, 0x1

    new-array v0, p1, [Ljava/lang/StackTraceElement;

    new-instance v1, Ljava/lang/StackTraceElement;

    const-string v2, "a"

    const-string v3, "a.java"

    const-string v4, "Invalid Stack\n"

    invoke-direct {v1, v4, v2, v3, p1}, Ljava/lang/StackTraceElement;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 p1, 0x0

    aput-object v1, v0, p1

    return-object v0
.end method

.method static synthetic b(Lcom/bytedance/apm/block/k;)Lcom/bytedance/apm/block/d;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    return-object p0
.end method

.method private b(ZLcom/bytedance/apm/block/d;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/perf/base/e;->getPerfFiltersJson(Z)Lorg/json/JSONObject;

    move-result-object v0

    iget-wide v1, p2, Lcom/bytedance/apm/block/d;->i:J

    invoke-static {v1, v2}, Lcom/bytedance/apm/c;->getTimeRange(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "crash_section"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "belong_frame"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-boolean p1, p2, Lcom/bytedance/apm/block/d;->c:Z

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    const-string v1, "belong_dump"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-boolean p1, p2, Lcom/bytedance/apm/block/d;->e:Z

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    const-string v1, "block_input"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-boolean p1, p2, Lcom/bytedance/apm/block/d;->f:Z

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    const-string v1, "block_frame"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "block_message"

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "block_stack_type"

    const-string p3, "stack"

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "buuid"

    iget-object p3, p2, Lcom/bytedance/apm/block/d;->s:Ljava/lang/String;

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-boolean p1, p2, Lcom/bytedance/apm/block/d;->k:Z

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    const-string p2, "belong_poll_once"

    invoke-virtual {v0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method private b(Lcom/bytedance/apm/block/d;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/block/k$3;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/apm/block/k$3;-><init>(Lcom/bytedance/apm/block/k;Lcom/bytedance/apm/block/d;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic c(Lcom/bytedance/apm/block/k;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/block/k;->o:Ljava/lang/String;

    return-object p0
.end method

.method private c(Lcom/bytedance/apm/block/d;)Lorg/json/JSONObject;
    .locals 6

    iget-wide v0, p1, Lcom/bytedance/apm/block/d;->h:J

    iget-wide v2, p1, Lcom/bytedance/apm/block/d;->g:J

    sub-long/2addr v0, v2

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v3, "timestamp"

    iget-wide v4, p1, Lcom/bytedance/apm/block/d;->i:J

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v3, "crash_time"

    iget-wide v4, p1, Lcom/bytedance/apm/block/d;->i:J

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v3, "is_main_process"

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v3, "process_name"

    invoke-static {}, Lcom/bytedance/apm/c;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "block_duration"

    invoke-virtual {v2, v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "last_scene"

    iget-object p1, p1, Lcom/bytedance/apm/block/d;->t:Ljava/lang/String;

    invoke-virtual {v2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-object v2
.end method

.method static synthetic d(Lcom/bytedance/apm/block/k;)Ljava/lang/StringBuilder;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/block/k;->p:Ljava/lang/StringBuilder;

    return-object p0
.end method

.method private d(Lcom/bytedance/apm/block/d;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/trace/fps/FpsTracer;->getInjectScene()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getTopActivityClassName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/bytedance/apm/block/d;->t:Ljava/lang/String;

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getTopActivityClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/bytedance/apm/block/d;->t:Ljava/lang/String;

    :goto_0
    return-void
.end method

.method private e()Lorg/json/JSONObject;
    .locals 5

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "activity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    new-instance v2, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v2}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    invoke-virtual {v1, v2}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    const-string v1, "availMem"

    iget-wide v3, v2, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    invoke-virtual {v0, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "lowMemory"

    iget-boolean v3, v2, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "threshold"

    iget-wide v3, v2, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    invoke-virtual {v0, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "totalMem"

    invoke-static {v2}, Lcom/bytedance/common/util/g;->getTotalMem(Landroid/app/ActivityManager$MemoryInfo;)J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    const-string v2, "max_memory"

    invoke-virtual {v1}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "free_memory"

    invoke-virtual {v1}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "total_memory"

    invoke-virtual {v1}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method static synthetic e(Lcom/bytedance/apm/block/k;)Lorg/json/JSONObject;
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/block/k;->e()Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic f(Lcom/bytedance/apm/block/k;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/block/k;->h:J

    return-wide v0
.end method

.method private f()V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/apm/block/k;->h:J

    iget-wide v2, p0, Lcom/bytedance/apm/block/k;->g:J

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const-wide/16 v0, 0x32

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/bytedance/apm/block/k;->h:J

    :cond_0
    return-void
.end method

.method static synthetic g(Lcom/bytedance/apm/block/k;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/block/k;->m:Z

    return p0
.end method

.method static synthetic h(Lcom/bytedance/apm/block/k;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/block/k;->f:Z

    return p0
.end method

.method static synthetic i(Lcom/bytedance/apm/block/k;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/block/k;->y:Ljava/util/LinkedList;

    return-object p0
.end method

.method public static setEvilThresholdMs(J)V
    .locals 3

    const-wide/16 v0, 0x46

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    const-wide/16 p0, 0x3e8

    :cond_0
    sput-wide p0, Lcom/bytedance/apm/block/k;->i:J

    return-void
.end method

.method public static setIsSamplingStackEnable(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/block/k;->j:Z

    return-void
.end method


# virtual methods
.method b()V
    .locals 4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v2

    new-instance v3, Lcom/bytedance/apm/block/k$5;

    invoke-direct {v3, p0, v0, v1}, Lcom/bytedance/apm/block/k$5;-><init>(Lcom/bytedance/apm/block/k;J)V

    invoke-virtual {v2, v3}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method c()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/block/k$6;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/block/k$6;-><init>(Lcom/bytedance/apm/block/k;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method d()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/block/k$7;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/block/k$7;-><init>(Lcom/bytedance/apm/block/k;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public init()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/block/trace/g;->getThreadWithHandler()Lcom/bytedance/apm/thread/d;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/block/k;->e:Lcom/bytedance/apm/thread/d;

    return-void
.end method

.method public printEnd(Z)V
    .locals 9

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/block/k;->e:Lcom/bytedance/apm/thread/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/thread/d;->isReady()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->s:Lcom/bytedance/apm/block/d;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    iput-boolean v2, v0, Lcom/bytedance/apm/block/d;->f:Z

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/block/k;->s:Lcom/bytedance/apm/block/d;

    invoke-direct {p0, v0}, Lcom/bytedance/apm/block/k;->b(Lcom/bytedance/apm/block/d;)V

    iput-object v1, p0, Lcom/bytedance/apm/block/k;->s:Lcom/bytedance/apm/block/d;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    if-eqz v0, :cond_a

    iget-wide v3, v0, Lcom/bytedance/apm/block/d;->g:J

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-ltz v0, :cond_a

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    iget-wide v3, v0, Lcom/bytedance/apm/block/d;->h:J

    const-wide/16 v7, -0x1

    cmp-long v0, v3, v7

    if-eqz v0, :cond_2

    goto/16 :goto_0

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    sget-wide v3, Lcom/bytedance/monitor/collector/a;->uptime:J

    iput-wide v3, v0, Lcom/bytedance/apm/block/d;->h:J

    iget-boolean v0, p0, Lcom/bytedance/apm/block/k;->m:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->e:Lcom/bytedance/apm/thread/d;

    iget-object v3, p0, Lcom/bytedance/apm/block/k;->z:Ljava/lang/Runnable;

    invoke-virtual {v0, v3}, Lcom/bytedance/apm/thread/d;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->e:Lcom/bytedance/apm/thread/d;

    iget-object v3, p0, Lcom/bytedance/apm/block/k;->A:Ljava/lang/Runnable;

    invoke-virtual {v0, v3}, Lcom/bytedance/apm/thread/d;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_3
    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    iget-wide v3, v0, Lcom/bytedance/apm/block/d;->h:J

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    iget-wide v7, v0, Lcom/bytedance/apm/block/d;->g:J

    sub-long/2addr v3, v7

    iget-wide v7, p0, Lcom/bytedance/apm/block/k;->g:J

    cmp-long v0, v3, v7

    if-lez v0, :cond_5

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    invoke-direct {p0, v0}, Lcom/bytedance/apm/block/k;->d(Lcom/bytedance/apm/block/d;)V

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v0, Lcom/bytedance/apm/block/d;->i:J

    iget-boolean v0, p0, Lcom/bytedance/apm/block/k;->m:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    iput-boolean v2, v0, Lcom/bytedance/apm/block/d;->m:Z

    :cond_4
    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    iput-boolean p1, v0, Lcom/bytedance/apm/block/d;->d:Z

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    iget-boolean v3, p0, Lcom/bytedance/apm/block/k;->t:Z

    iput-boolean v3, v0, Lcom/bytedance/apm/block/d;->c:Z

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/block/d;->a()Lcom/bytedance/apm/block/d;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/block/k;->a(Lcom/bytedance/apm/block/d;)V

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    iget-wide v3, v0, Lcom/bytedance/apm/block/d;->h:J

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    iget-wide v7, v0, Lcom/bytedance/apm/block/d;->g:J

    sub-long/2addr v3, v7

    iget-wide v7, p0, Lcom/bytedance/apm/block/k;->h:J

    cmp-long v0, v3, v7

    if-lez v0, :cond_5

    if-eqz p1, :cond_5

    iget-boolean v0, p0, Lcom/bytedance/apm/block/k;->u:Z

    if-eqz v0, :cond_5

    invoke-static {}, Lcom/bytedance/apm/block/i;->getDisplayList()V

    :cond_5
    sget-boolean v0, Lcom/bytedance/apm/block/k;->j:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    iget-wide v3, v0, Lcom/bytedance/apm/block/d;->h:J

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    iget-wide v7, v0, Lcom/bytedance/apm/block/d;->g:J

    sub-long/2addr v3, v7

    sget-wide v7, Lcom/bytedance/apm/block/k;->i:J

    cmp-long v0, v3, v7

    if-lez v0, :cond_8

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    iget-object v0, v0, Lcom/bytedance/apm/block/d;->t:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    invoke-direct {p0, v0}, Lcom/bytedance/apm/block/k;->d(Lcom/bytedance/apm/block/d;)V

    :cond_6
    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    iget-wide v3, v0, Lcom/bytedance/apm/block/d;->i:J

    cmp-long v0, v3, v5

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v0, Lcom/bytedance/apm/block/d;->i:J

    :cond_7
    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/block/d;->a()Lcom/bytedance/apm/block/d;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/bytedance/apm/block/k;->a(ZLcom/bytedance/apm/block/d;)V

    :cond_8
    sget-boolean p1, Lcom/bytedance/apm/block/k;->k:Z

    if-eqz p1, :cond_a

    invoke-static {}, Lcom/bytedance/monitor/collector/l;->getMainMessageQueue()Landroid/os/MessageQueue;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/monitor/collector/l;->getMessageObject(Landroid/os/MessageQueue;)Landroid/os/Message;

    move-result-object p1

    if-nez p1, :cond_9

    return-void

    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    invoke-virtual {p1}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {p1}, Landroid/os/Message;->getWhen()J

    move-result-wide v5

    cmp-long p1, v5, v3

    if-gez p1, :cond_a

    iput-boolean v2, p0, Lcom/bytedance/apm/block/k;->l:Z

    iget-object p1, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    invoke-virtual {p1, v3, v4, v1}, Lcom/bytedance/apm/block/d;->a(JLjava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/apm/block/k;->e:Lcom/bytedance/apm/thread/d;

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->z:Ljava/lang/Runnable;

    iget-wide v1, p0, Lcom/bytedance/apm/block/k;->g:J

    invoke-virtual {p1, v0, v1, v2}, Lcom/bytedance/apm/thread/d;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    nop

    :catch_0
    :cond_a
    :goto_0
    return-void
.end method

.method public printStart(Ljava/lang/String;)V
    .locals 6

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/block/k;->e:Lcom/bytedance/apm/thread/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/thread/d;->isReady()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-boolean v0, Lcom/bytedance/apm/block/k;->k:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/bytedance/apm/block/k;->l:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    sget-wide v2, Lcom/bytedance/monitor/collector/a;->uptime:J

    iput-wide v2, v0, Lcom/bytedance/apm/block/d;->h:J

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    iget-wide v2, v0, Lcom/bytedance/apm/block/d;->h:J

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    iget-wide v4, v0, Lcom/bytedance/apm/block/d;->g:J

    sub-long/2addr v2, v4

    iget-wide v4, p0, Lcom/bytedance/apm/block/k;->g:J

    cmp-long v0, v2, v4

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    iput-boolean v1, v0, Lcom/bytedance/apm/block/d;->k:Z

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/bytedance/apm/block/d;->d:Z

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    iget-boolean v2, p0, Lcom/bytedance/apm/block/k;->t:Z

    iput-boolean v2, v0, Lcom/bytedance/apm/block/d;->c:Z

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/block/d;->a()Lcom/bytedance/apm/block/d;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/block/k;->a(Lcom/bytedance/apm/block/d;)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/block/k;->s:Lcom/bytedance/apm/block/d;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object v0

    iget-object v0, v0, Lcom/bytedance/apm/block/trace/g;->mainThreadInfo:Lcom/bytedance/apm/block/trace/f;

    invoke-virtual {v0}, Lcom/bytedance/apm/block/trace/f;->isInputDelayed()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->s:Lcom/bytedance/apm/block/d;

    iput-boolean v1, v0, Lcom/bytedance/apm/block/d;->e:Z

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    if-nez v0, :cond_2

    new-instance v0, Lcom/bytedance/apm/block/d;

    sget-wide v1, Lcom/bytedance/monitor/collector/a;->uptime:J

    invoke-direct {v0, v1, v2, p1}, Lcom/bytedance/apm/block/d;-><init>(JLjava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/apm/block/k;->r:Lcom/bytedance/apm/block/d;

    goto :goto_0

    :cond_2
    sget-wide v1, Lcom/bytedance/monitor/collector/a;->uptime:J

    invoke-virtual {v0, v1, v2, p1}, Lcom/bytedance/apm/block/d;->a(JLjava/lang/String;)V

    :goto_0
    iget-boolean p1, p0, Lcom/bytedance/apm/block/k;->m:Z

    if-eqz p1, :cond_3

    iget-boolean p1, p0, Lcom/bytedance/apm/block/k;->v:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/bytedance/apm/block/k;->e:Lcom/bytedance/apm/thread/d;

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->z:Ljava/lang/Runnable;

    iget-wide v1, p0, Lcom/bytedance/apm/block/k;->g:J

    invoke-virtual {p1, v0, v1, v2}, Lcom/bytedance/apm/thread/d;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-boolean p1, p0, Lcom/bytedance/apm/block/k;->f:Z

    if-eqz p1, :cond_3

    iget-boolean p1, p0, Lcom/bytedance/apm/block/k;->w:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/bytedance/apm/block/k;->e:Lcom/bytedance/apm/thread/d;

    iget-object v0, p0, Lcom/bytedance/apm/block/k;->A:Ljava/lang/Runnable;

    iget-wide v1, p0, Lcom/bytedance/apm/block/k;->h:J

    invoke-virtual {p1, v0, v1, v2}, Lcom/bytedance/apm/thread/d;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return-void
.end method

.method public setBlockInterval(J)V
    .locals 3

    const-wide/16 v0, 0x46

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    const-wide/16 p1, 0x9c4

    :cond_0
    iput-wide p1, p0, Lcom/bytedance/apm/block/k;->g:J

    invoke-direct {p0}, Lcom/bytedance/apm/block/k;->f()V

    return-void
.end method

.method public setEnableDumpStack(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/block/k;->m:Z

    return-void
.end method

.method public setEnableGfxMonitor(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/block/k;->u:Z

    return-void
.end method

.method public setNeedMonitorBlock(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/block/k;->v:Z

    return-void
.end method

.method public setNeedMonitorSeriousBlock(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/block/k;->w:Z

    return-void
.end method

.method public setSeriousBlockInterval(J)V
    .locals 3

    iget-wide v0, p0, Lcom/bytedance/apm/block/k;->g:J

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    const-wide/16 p1, 0x1388

    :cond_0
    iput-wide p1, p0, Lcom/bytedance/apm/block/k;->h:J

    invoke-direct {p0}, Lcom/bytedance/apm/block/k;->f()V

    return-void
.end method

.method public setWithSeriousBlock(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/block/k;->f:Z

    return-void
.end method
