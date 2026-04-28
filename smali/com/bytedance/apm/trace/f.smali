.class public Lcom/bytedance/apm/trace/f;
.super Ljava/lang/Object;
.source "TraceStats.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/trace/f$a;
    }
.end annotation


# static fields
.field public static final FLAG_EXTRA_INFO_IO:I = 0x10

.field public static final FLAG_EXTRA_INFO_NET:I = 0x1

.field public static final FLAG_EXTRA_INFO_NONE:I = 0x0

.field public static final FLAG_EXTRA_INFO_THREAD:I = 0x100

.field private static final a:Ljava/lang/String; = "AppStartStats"

.field private static volatile b:Z = true


# instance fields
.field private c:J

.field private d:J

.field private final e:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/entity/i;",
            ">;"
        }
    .end annotation
.end field

.field private final f:Ljava/lang/String;

.field private final g:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    iput-object v0, p0, Lcom/bytedance/apm/trace/f;->e:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v0, "start_trace"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "page_load_trace"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Please add TraceServiceName support on TraceState#reportAsync"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    iput-object p1, p0, Lcom/bytedance/apm/trace/f;->f:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/apm/trace/f;->g:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/trace/f;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/f;->d:J

    return-wide v0
.end method

.method private a(ILjava/lang/String;JJ)V
    .locals 13

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->getInstance()Lcom/bytedance/apm/block/trace/h;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/block/trace/h;->copyAllData()[J

    move-result-object v3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    if-eqz v3, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v12, Lcom/bytedance/apm/trace/f$3;

    move-object v1, v12

    move-object v2, p0

    move-wide/from16 v6, p5

    move-wide/from16 v8, p3

    move v10, p1

    move-object v11, p2

    invoke-direct/range {v1 .. v11}, Lcom/bytedance/apm/trace/f$3;-><init>(Lcom/bytedance/apm/trace/f;[JJJJILjava/lang/String;)V

    invoke-virtual {v0, v12}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private a(ILjava/lang/String;Ljava/lang/String;JJ)V
    .locals 11

    move-object v7, p0

    const/4 v0, -0x1

    move v8, p1

    if-ne v8, v0, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Launch mode is both none"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/bytedance/apm/trace/f;->a()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/bytedance/apm/launch/e;->createPerfData()Lcom/bytedance/apm/launch/h$a;

    move-result-object v0

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    move-object v9, v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, v7, Lcom/bytedance/apm/trace/f;->d:J

    const-wide/16 v0, 0x0

    cmp-long v2, p6, v0

    if-lez v2, :cond_3

    iget-wide v2, v7, Lcom/bytedance/apm/trace/f;->c:J

    add-long v2, v2, p6

    iput-wide v2, v7, Lcom/bytedance/apm/trace/f;->d:J

    :cond_3
    iget-wide v2, v7, Lcom/bytedance/apm/trace/f;->d:J

    iget-wide v4, v7, Lcom/bytedance/apm/trace/f;->c:J

    sub-long/2addr v2, v4

    cmp-long v4, p4, v0

    if-lez v4, :cond_4

    cmp-long v0, v2, p4

    if-lez v0, :cond_4

    return-void

    :cond_4
    invoke-direct {p0}, Lcom/bytedance/apm/trace/f;->a()Z

    move-result v0

    if-eqz v0, :cond_5

    sget-boolean v0, Lcom/bytedance/perf/monitor/d;->isEvilMethodTraceEnable:Z

    if-eqz v0, :cond_5

    sget-boolean v0, Lcom/bytedance/apm/trace/f;->b:Z

    if-eqz v0, :cond_5

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/apm/trace/f;->b:Z

    iget-wide v3, v7, Lcom/bytedance/apm/trace/f;->c:J

    iget-wide v5, v7, Lcom/bytedance/apm/trace/f;->d:J

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm/trace/f;->a(ILjava/lang/String;JJ)V

    :cond_5
    invoke-direct {p0}, Lcom/bytedance/apm/trace/f;->a()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/launch/b;->getMonitorConfig()Lcom/bytedance/apm/trace/b$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/b$a;->isDetectLock()Z

    move-result v0

    if-eqz v0, :cond_6

    const/16 v0, 0x8

    invoke-static {v0}, Lcom/bytedance/apm/internal/a;->getSwitch(I)Z

    move-result v0

    if-eqz v0, :cond_6

    new-instance v6, Lcom/bytedance/apm/trace/f$1;

    move-object v0, v6

    move-object v1, p0

    move-object v2, v9

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/trace/f$1;-><init>(Lcom/bytedance/apm/trace/f;Lcom/bytedance/apm/launch/h$a;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/launch/b;->getMonitorConfig()Lcom/bytedance/apm/trace/b$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/b$a;->isDetectOneMinLock()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "is_launch_lock"

    invoke-static {v6, v0, v1}, Lcom/bytedance/apm/launch/evil/c;->reportLockInfo(Lcom/bytedance/apm/trace/f$a;ZLjava/lang/String;)V

    goto :goto_2

    :cond_6
    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v6

    new-instance v10, Lcom/bytedance/apm/trace/f$2;

    move-object v0, v10

    move-object v1, p0

    move-object v2, v9

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/trace/f$2;-><init>(Lcom/bytedance/apm/trace/f;Lcom/bytedance/apm/launch/h$a;ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v10}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    :goto_2
    invoke-direct {p0}, Lcom/bytedance/apm/trace/f;->a()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {}, Lcom/bytedance/apm/launch/evil/d;->stopDetect()V

    :cond_7
    return-void
.end method

.method private a(ILjava/lang/String;Ljava/lang/String;JLcom/bytedance/apm/launch/h$a;)V
    .locals 19

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p3

    const-string v4, "end"

    const-string v5, "AppStartStats"

    const-string v6, "start"

    const-string v7, "name"

    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    const/4 v9, 0x2

    const/4 v11, 0x1

    :try_start_0
    sget-object v0, Lcom/bytedance/apm/agent/tracing/a;->sLauncherActivityName:Ljava/lang/String;

    invoke-static {v3, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/agent/tracing/a;->assemblySpan()Lorg/json/JSONArray;

    move-result-object v8

    :cond_0
    iget-object v0, v1, Lcom/bytedance/apm/trace/f;->e:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, v1, Lcom/bytedance/apm/trace/f;->e:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/bytedance/apm/entity/i;

    iget-wide v14, v12, Lcom/bytedance/apm/entity/i;->endTimestamp:J

    const-wide/16 v16, 0x0

    cmp-long v18, v14, v16

    if-nez v18, :cond_1

    goto :goto_0

    :cond_1
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    const-string v15, "#"

    invoke-virtual {v13, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    array-length v15, v13
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v10, "span_name"

    if-ne v15, v9, :cond_3

    :try_start_1
    const-string v15, "page_load_trace"

    iget-object v9, v1, Lcom/bytedance/apm/trace/f;->f:Ljava/lang/String;

    invoke-virtual {v15, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    aget-object v9, v13, v11

    invoke-virtual {v14, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    :cond_2
    const-string v9, "module_name"

    const/4 v15, 0x0

    aget-object v11, v13, v15

    invoke-virtual {v14, v9, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v9, 0x1

    aget-object v11, v13, v9

    invoke-virtual {v14, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    :cond_3
    array-length v9, v13

    const/4 v11, 0x1

    if-ne v9, v11, :cond_4

    const/4 v9, 0x0

    aget-object v11, v13, v9

    invoke-virtual {v14, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    :goto_1
    iget-wide v9, v12, Lcom/bytedance/apm/entity/i;->startTimestamp:J

    invoke-virtual {v14, v6, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v9, v12, Lcom/bytedance/apm/entity/i;->endTimestamp:J

    invoke-virtual {v14, v4, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v9, "thread"

    iget-object v10, v12, Lcom/bytedance/apm/entity/i;->threadName:Ljava/lang/String;

    invoke-virtual {v14, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v8, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v9, 0x2

    const/4 v11, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_5
    iget-object v0, v1, Lcom/bytedance/apm/trace/f;->e:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    :cond_6
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_2
    iget-object v9, v1, Lcom/bytedance/apm/trace/f;->g:Ljava/lang/String;

    invoke-virtual {v0, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "page_type"

    iget-object v9, v1, Lcom/bytedance/apm/trace/f;->g:Ljava/lang/String;

    invoke-virtual {v0, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-wide v9, v1, Lcom/bytedance/apm/trace/f;->c:J

    invoke-virtual {v0, v6, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-wide/from16 v6, p4

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v4, "spans"

    invoke-virtual {v0, v4, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "collect_from"

    const/4 v6, 0x2

    invoke-virtual {v0, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "page_name"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v3, -0x1

    if-eq v2, v3, :cond_7

    const-string v3, "launch_mode"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_7
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    const-string v2, "custom_launch_mode"

    move-object/from16 v3, p2

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_8
    invoke-static {}, Lcom/bytedance/apm/logging/a;->isFeedbackALogEnabled()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lcom/bytedance/apm/logging/a;->feedbackI(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    nop

    :cond_9
    :goto_2
    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm/trace/f;->a()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/apm/launch/b;->getConfig()Lcom/bytedance/apm/launch/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/apm/launch/f;->isNeedCollectDeviceInfo()Z

    move-result v2

    if-eqz v2, :cond_a

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-static {}, Lcom/bytedance/apm/util/g;->getInstance()Lcom/bytedance/apm/util/g;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v2, v4}, Lcom/bytedance/apm/util/g;->addRealTimeDeviceInfo(Lorg/json/JSONObject;Z)V

    invoke-static {}, Lcom/bytedance/apm/util/g;->getInstance()Lcom/bytedance/apm/util/g;

    move-result-object v3

    invoke-virtual {v3, v2, v4}, Lcom/bytedance/apm/util/g;->addConstantDeviceInfo(Lorg/json/JSONObject;Z)V

    :try_start_3
    const-string v3, "device_info_data"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    :cond_a
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_4
    const-string v3, "trace"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p6, :cond_b

    invoke-static/range {p6 .. p6}, Lcom/bytedance/apm/launch/e;->packagePerfData(Lcom/bytedance/apm/launch/h$a;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_b

    const-string v3, "perf_data"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_3

    :catch_2
    nop

    :cond_b
    :goto_3
    new-instance v0, Lcom/bytedance/apm/data/type/f;

    iget-object v3, v1, Lcom/bytedance/apm/trace/f;->f:Ljava/lang/String;

    const-string v4, ""

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 p1, v0

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move-object/from16 p4, v6

    move-object/from16 p5, v7

    move-object/from16 p6, v2

    invoke-direct/range {p1 .. p6}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lcom/bytedance/apm6/perf/base/c;->wrapFilters(Lcom/bytedance/apm/data/type/f;Z)V

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_c

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "reportAsync: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lcom/bytedance/apm/util/n;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/trace/f;ILjava/lang/String;Ljava/lang/String;JLcom/bytedance/apm/launch/h$a;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/bytedance/apm/trace/f;->a(ILjava/lang/String;Ljava/lang/String;JLcom/bytedance/apm/launch/h$a;)V

    return-void
.end method

.method private a()Z
    .locals 2

    const-string v0, "start_trace"

    iget-object v1, p0, Lcom/bytedance/apm/trace/f;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static synthetic b(Lcom/bytedance/apm/trace/f;)Z
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/trace/f;->a()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public cancelTrace()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/f;->e:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    return-void
.end method

.method public endSpan(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    iget-object v0, p0, Lcom/bytedance/apm/trace/f;->e:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/entity/i;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v4, v1}, Lcom/bytedance/apm/entity/i;->appendEndTimeAndThread(JLjava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm/trace/f;->e:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public endTrace(ILjava/lang/String;J)V
    .locals 7

    const-wide/16 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-wide v3, p3

    invoke-virtual/range {v0 .. v6}, Lcom/bytedance/apm/trace/f;->endTrace(ILjava/lang/String;JJ)V

    return-void
.end method

.method public endTrace(ILjava/lang/String;JJ)V
    .locals 8

    const-string v2, ""

    move-object v0, p0

    move v1, p1

    move-object v3, p2

    move-wide v4, p3

    move-wide v6, p5

    invoke-direct/range {v0 .. v7}, Lcom/bytedance/apm/trace/f;->a(ILjava/lang/String;Ljava/lang/String;JJ)V

    return-void
.end method

.method public endTrace(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 7

    const-wide/16 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    invoke-virtual/range {v0 .. v6}, Lcom/bytedance/apm/trace/f;->endTrace(Ljava/lang/String;Ljava/lang/String;JJ)V

    return-void
.end method

.method public endTrace(Ljava/lang/String;Ljava/lang/String;JJ)V
    .locals 8

    const/4 v1, -0x1

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-wide v6, p5

    invoke-direct/range {v0 .. v7}, Lcom/bytedance/apm/trace/f;->a(ILjava/lang/String;Ljava/lang/String;JJ)V

    return-void
.end method

.method public getTraceBeginTimestamp()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/f;->c:J

    return-wide v0
.end method

.method public recordSpan(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    new-instance v2, Lcom/bytedance/apm/entity/i;

    sub-long p3, v0, p3

    invoke-direct {v2, p3, p4}, Lcom/bytedance/apm/entity/i;-><init>(J)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, v0, v1, p3}, Lcom/bytedance/apm/entity/i;->appendEndTimeAndThread(JLjava/lang/String;)V

    iget-object p3, p0, Lcom/bytedance/apm/trace/f;->e:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "#"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public startSpan(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/bytedance/apm/trace/f;->startSpan(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public startSpan(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/trace/f;->e:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/entity/i;

    if-eqz v0, :cond_0

    if-eqz p3, :cond_1

    :cond_0
    new-instance p3, Lcom/bytedance/apm/entity/i;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {p3, v0, v1}, Lcom/bytedance/apm/entity/i;-><init>(J)V

    iget-object v0, p0, Lcom/bytedance/apm/trace/f;->e:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public startTrace()V
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/trace/f;->c:J

    return-void
.end method
