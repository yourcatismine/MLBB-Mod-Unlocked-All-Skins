.class public Lcom/bytedance/apm/b;
.super Ljava/lang/Object;
.source "ApmAgent.java"


# static fields
.field public static final MSG_TIP_NOTHING_TO_DO_PLEASE_NOT_USE:Ljava/lang/String; = "nothing to do, implementation code has been removed in version 5+"

.field public static final TAG_DEPRECATED:Ljava/lang/String; = "Deprecated"

.field static a:Ljava/util/concurrent/atomic/AtomicLong; = null

.field private static final b:J = 0x200000L

.field private static final c:J = 0x40000L

.field private static final d:J = 0x40000000L

.field private static final e:J = 0x40000000L

.field private static final f:J = 0x36ee80L

.field private static g:Ljava/io/File; = null

.field private static h:J = -0x1L

.field private static final i:I = 0x3c

.field private static j:Ljava/nio/MappedByteBuffer; = null

.field private static final k:Ljava/lang/String; = "_debug_uuid"

.field private static final l:Ljava/lang/String; = "_debug_self"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lcom/bytedance/apm/b;->a:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Lcom/bytedance/apm/perf/entity/b;)Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "javaTotalMemory"

    iget-wide v2, p0, Lcom/bytedance/apm/perf/entity/b;->javaTotalMemory:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "javaFreeMemory"

    iget-wide v2, p0, Lcom/bytedance/apm/perf/entity/b;->javaFreeMemory:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "javaUsedMemory"

    iget-wide v2, p0, Lcom/bytedance/apm/perf/entity/b;->javaUsedMemory:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "pssDalvik"

    iget-wide v2, p0, Lcom/bytedance/apm/perf/entity/b;->pssDalvik:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "pssNative"

    iget-wide v2, p0, Lcom/bytedance/apm/perf/entity/b;->pssNative:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "pssTotal"

    iget-wide v2, p0, Lcom/bytedance/apm/perf/entity/b;->pssTotal:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "graphics"

    iget-wide v2, p0, Lcom/bytedance/apm/perf/entity/b;->graphics:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v1, "vmSize"

    iget-wide v2, p0, Lcom/bytedance/apm/perf/entity/b;->vmSize:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    return-object v0
.end method

.method private static a(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 3

    if-nez p0, :cond_0

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    :cond_0
    const-string v0, "timestamp"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p0, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1
    :goto_0
    return-object p0
.end method

.method private static a()V
    .locals 8

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/perf/i;->getInstance()Lcom/bytedance/apm/perf/i;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/perf/i;->isRegistered()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/perf/i;->getInstance()Lcom/bytedance/apm/perf/i;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/perf/i;->registerTemperatureReceiver()V

    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {}, Lcom/bytedance/apm/perf/g;->getInstance()Lcom/bytedance/apm/perf/g;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/perf/g;->getPerfFiltersJson(Z)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "crash_section"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/bytedance/apm/c;->getTimeRange(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "crash_type"

    const-string v3, "feedback"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/monitor/collector/o;->dumpInfos()Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "activity_track"

    invoke-static {}, Lcom/bytedance/crash/util/a;->getActivityTrack()Lorg/json/JSONArray;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "cpu_info"

    invoke-static {}, Lcom/bytedance/apm/perf/f;->getInstance()Lcom/bytedance/apm/perf/f;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/apm/perf/f;->getCpuInfo()Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "memory_info"

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/apm/perf/d;->getMemory(Landroid/content/Context;)Lcom/bytedance/apm/perf/entity/b;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/apm/b;->a(Lcom/bytedance/apm/perf/entity/b;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "temperature"

    invoke-static {}, Lcom/bytedance/apm/perf/i;->getInstance()Lcom/bytedance/apm/perf/i;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/apm/perf/i;->getTemperature()F

    move-result v4

    float-to-double v4, v4

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->getInstance()Lcom/bytedance/apm/block/trace/h;

    move-result-object v3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    invoke-virtual {v3, v6, v7, v4, v5}, Lcom/bytedance/apm/block/trace/h;->getEvilMethod(JJ)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "evil_method"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v3, "with_evil_method"

    const-string v4, "true"

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v6, v7, v4, v5}, Lcom/bytedance/monitor/collector/o;->dumpSortedStackTrace(JJ)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0xa

    if-le v4, v5, :cond_2

    const-string v4, "profiler_monitor"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    const-string v3, "battery"

    invoke-static {}, Lcom/bytedance/apm/b;->b()Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "battery_current"

    invoke-static {}, Lcom/bytedance/apm/b;->c()Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "custom"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "filters"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "stack"

    const-string v2, "at feedback.*(a.java:-1)"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "event_type"

    const-string v2, "serious_lag"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v1, Lcom/bytedance/apm/data/type/d;

    const-string v2, "serious_block_monitor"

    invoke-direct {v1, v2, v0}, Lcom/bytedance/apm/data/type/d;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v1}, Lcom/bytedance/apm/data/type/d;->forceSample()V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;)V
    .locals 9

    sget-object v0, Lcom/bytedance/apm/constant/n;->REPORT_URL_LIST:Ljava/util/List;

    invoke-static {v0}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p6, :cond_0

    const-string p0, "need host"

    invoke-interface {p6, p0}, Lcom/bytedance/services/apm/api/f;->onFail(Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    :try_start_0
    new-instance v0, Ljava/net/URL;

    sget-object v1, Lcom/bytedance/apm/constant/n;->REPORT_URL_LIST:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/report/b;->setMappingFileUploadHost(Ljava/lang/String;)V

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p0

    move-object v7, p5

    move-object v8, p6

    invoke-static/range {v1 .. v8}, Lcom/bytedance/apm/report/b;->uploadMappingFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;)V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    if-eqz p6, :cond_2

    const-string p0, "MalformedURLException"

    invoke-interface {p6, p0}, Lcom/bytedance/services/apm/api/f;->onFail(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static activeUploadAlog(JJLjava/lang/String;Lcom/bytedance/apm/alog/e;)V
    .locals 7

    const-string v0, ""

    move-wide v1, p0

    move-wide v3, p2

    move-object v5, p4

    move-object v6, p5

    invoke-static/range {v0 .. v6}, Lcom/bytedance/apm/b;->activeUploadAlog(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/e;)V

    return-void
.end method

.method public static activeUploadAlog(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/e;)V
    .locals 8

    const/4 v7, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    invoke-static/range {v0 .. v7}, Lcom/bytedance/apm/b;->activeUploadAlog(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/e;Lcom/bytedance/apm/alog/d;)V

    return-void
.end method

.method public static activeUploadAlog(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/e;Lcom/bytedance/apm/alog/d;)V
    .locals 9

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p5

    move-object v7, p6

    move-object/from16 v8, p7

    invoke-virtual/range {v0 .. v8}, Lcom/bytedance/apm/internal/ApmDelegate;->activeUploadAlog(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/e;Lcom/bytedance/apm/alog/d;)V

    return-void
.end method

.method public static addBlockFilter(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public static addFpsFilter(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public static addPerfTag(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/perf/g;->getInstance()Lcom/bytedance/apm/perf/g;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/apm/perf/g;->addPerfTag(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/apm6/perf/base/e;->addPerfTag(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static b()Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "battery_percent"

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/ss/thor/d;->getCapacity(Landroid/content/Context;)J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/battery/internal/a;->getInstance()Lcom/bytedance/apm/battery/internal/a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/battery/internal/a;->getMainThreadBatteryData()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONObject;->length()I

    move-result v2
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "more"

    if-nez v2, :cond_0

    :try_start_1
    const-string v1, "no-more-info"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method private static b(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 4

    const-string v0, "timestamp"

    :try_start_0
    invoke-static {p0}, Lcom/bytedance/apm/util/l;->copyJson2(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :cond_0
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-object v1

    :catch_0
    return-object p0
.end method

.method private static c()Lorg/json/JSONObject;
    .locals 5

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/ss/thor/d;->getGalvanicNow(Landroid/content/Context;)F

    move-result v1

    const-string v2, "battery_current"

    float-to-double v3, v1

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "scene"

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getTopActivityClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method private static c(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 4

    const-string v0, "timestamp"

    :try_start_0
    invoke-static {p0}, Lcom/bytedance/apm6/util/f;->safeCopyJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :cond_0
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-object v1

    :catch_0
    return-object p0
.end method

.method private static d()V
    .locals 4

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/bytedance/apm/b;->g:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    sget-object v0, Lcom/bytedance/apm/b;->g:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/b$26;

    invoke-direct {v1}, Lcom/bytedance/apm/b$26;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    array-length v1, v0

    const/16 v2, 0x3c

    if-le v1, v2, :cond_2

    goto :goto_0

    :cond_2
    array-length v2, v0

    :goto_0
    const/4 v1, 0x0

    :goto_1
    if-ge v1, v2, :cond_3

    aget-object v3, v0, v1

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method private static d(Lorg/json/JSONObject;)V
    .locals 6

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "_debug_uuid"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bytedance/apm/c;->getStartId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/bytedance/apm/b;->a:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v4, 0x1

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/atomic/AtomicLong;->getAndAdd(J)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "_debug_self"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static feedbackReport(JJZ)V
    .locals 8

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v7, Lcom/bytedance/apm/b$25;

    move-object v1, v7

    move-wide v2, p0

    move-wide v4, p2

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/apm/b$25;-><init>(JJZ)V

    invoke-virtual {v0, v7}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static getLogTypeSwitch(Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/internal/ApmDelegate;->getLogTypeSwitch(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static getMetricsSwitch(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/internal/ApmDelegate;->getMetricsTypeSwitch(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static getServiceSwitch(Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/internal/ApmDelegate;->getServiceNameSwitch(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isConfigReady()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->isConfigReady()Z

    move-result v0

    return v0
.end method

.method public static monitorApiError(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 13

    invoke-static/range {p8 .. p8}, Lcom/bytedance/apm/b;->b(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v10

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v11

    new-instance v12, Lcom/bytedance/apm/b$23;

    move-object v0, v12

    move-wide v1, p0

    move-wide v3, p2

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object v9, v10

    invoke-direct/range {v0 .. v9}, Lcom/bytedance/apm/b$23;-><init>(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-virtual {v11, v12}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object v11

    new-instance v12, Lcom/bytedance/apm/b$27;

    move-object v0, v12

    move-wide v1, p0

    move-wide v3, p2

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object v9, v10

    invoke-direct/range {v0 .. v9}, Lcom/bytedance/apm/b$27;-><init>(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-virtual {v11, v12}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public static monitorApiError(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;Lcom/bytedance/ttnet/http/b;Ljava/lang/Throwable;)V
    .locals 13

    invoke-static/range {p8 .. p8}, Lcom/bytedance/apm/b;->b(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v10

    move-object/from16 v0, p9

    move-object/from16 v1, p10

    invoke-static {v0, v1, v10}, Lcom/bytedance/apm/ttnet/b;->updateNetErrorExtraInfo(Lcom/bytedance/ttnet/http/b;Ljava/lang/Throwable;Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v11

    new-instance v12, Lcom/bytedance/apm/b$30;

    move-object v0, v12

    move-wide v1, p0

    move-wide v3, p2

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object v9, v10

    invoke-direct/range {v0 .. v9}, Lcom/bytedance/apm/b$30;-><init>(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-virtual {v11, v12}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object v11

    new-instance v12, Lcom/bytedance/apm/b$31;

    move-object v0, v12

    move-wide v1, p0

    move-wide v3, p2

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object v9, v10

    invoke-direct/range {v0 .. v9}, Lcom/bytedance/apm/b$31;-><init>(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-virtual {v11, v12}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public static monitorCommonLog(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/bytedance/apm/b;->monitorCommonLog(Ljava/lang/String;Lorg/json/JSONObject;Z)V

    return-void
.end method

.method public static monitorCommonLog(Ljava/lang/String;Lorg/json/JSONObject;Z)V
    .locals 2

    invoke-static {p1}, Lcom/bytedance/apm/b;->b(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/apm/b;->d(Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/b$14;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/apm/b$14;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/b$15;

    invoke-direct {v1, p0, p1, p2}, Lcom/bytedance/apm/b$15;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Z)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public static monitorDirectOnTimer(Ljava/lang/String;Ljava/lang/String;F)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/b$20;

    invoke-direct {v1, p0, p1, p2}, Lcom/bytedance/apm/b$20;-><init>(Ljava/lang/String;Ljava/lang/String;F)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/b$21;

    invoke-direct {v1, p0, p1, p2}, Lcom/bytedance/apm/b$21;-><init>(Ljava/lang/String;Ljava/lang/String;F)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public static monitorDuration(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p2}, Lcom/bytedance/apm/b;->c(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p2}, Lcom/bytedance/apm/b;->d(Lorg/json/JSONObject;)V

    invoke-static {p1}, Lcom/bytedance/apm6/util/f;->safeCopyJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p0, v0, p2}, Lcom/bytedance/apm6/commonevent/b;->monitorDuration(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p2}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/b$7;

    invoke-direct {v1, p0, p1, p2}, Lcom/bytedance/apm/b$7;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public static monitorDuration(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;J)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p2, :cond_0

    :try_start_0
    const-string v0, "timestamp"

    invoke-virtual {p2, v0, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p3

    invoke-virtual {p3}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    :goto_0
    invoke-static {p2}, Lcom/bytedance/apm/b;->b(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p2}, Lcom/bytedance/apm/b;->d(Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object p3

    new-instance p4, Lcom/bytedance/apm/b$8;

    invoke-direct {p4, p0, p1, p2}, Lcom/bytedance/apm/b$8;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {p3, p4}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-static {p1}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p2}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object p3

    new-instance p4, Lcom/bytedance/apm/b$9;

    invoke-direct {p4, p0, p1, p2}, Lcom/bytedance/apm/b$9;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {p3, p4}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public static monitorEvent(Lcom/bytedance/apm/config/f;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/apm/config/f;->getExtraLog()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/b;->a(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/b;->d(Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v1

    new-instance v2, Lcom/bytedance/apm/b$2;

    invoke-direct {v2, p0, v0}, Lcom/bytedance/apm/b$2;-><init>(Lcom/bytedance/apm/config/f;Lorg/json/JSONObject;)V

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/apm/config/f;->getCategory()Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {p0}, Lcom/bytedance/apm/config/f;->getMetric()Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v0}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object v3

    new-instance v4, Lcom/bytedance/apm/b$3;

    invoke-direct {v4, p0, v1, v2, v0}, Lcom/bytedance/apm/b$3;-><init>(Lcom/bytedance/apm/config/f;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v3, v4}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public static monitorEvent(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 2

    invoke-static {p3}, Lcom/bytedance/apm/b;->b(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p3

    invoke-static {p3}, Lcom/bytedance/apm/b;->d(Lorg/json/JSONObject;)V

    invoke-static {p1}, Lcom/bytedance/apm/util/l;->safeCopyJson2(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p2}, Lcom/bytedance/apm/util/l;->safeCopyJson2(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {p0, v0, v1, p3}, Lcom/bytedance/apm6/commonevent/b;->monitorEvent(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p2}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p3}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p3

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/b$32;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/bytedance/apm/b$32;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public static monitorExceptionLog(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 2

    invoke-static {p1}, Lcom/bytedance/apm/b;->b(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/b$11;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/apm/b$11;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/b$13;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/apm/b$13;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public static monitorImageSample(Ljava/lang/String;ILjava/lang/String;JLorg/json/JSONObject;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public static monitorPageLoad(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 2

    const-string v0, "page_load"

    const/4 v1, 0x0

    :try_start_0
    invoke-static {v0, v0, p0, p1, v1}, Lcom/bytedance/apm/b;->monitorPerformance(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static monitorPerformance(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 8

    :try_start_0
    invoke-static {p3}, Lcom/bytedance/apm/util/l;->copyJson2(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p3

    invoke-static {p2}, Lcom/bytedance/apm/util/l;->copyJson2(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p4}, Lcom/bytedance/apm/b;->b(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p4

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v6

    new-instance v7, Lcom/bytedance/apm/b$18;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/b$18;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v6, v7}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object v6

    new-instance v7, Lcom/bytedance/apm/b$19;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/b$19;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v6, v7}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public static monitorPerformance(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 1

    const-string v0, ""

    invoke-static {p0, v0, p1, p2, p3}, Lcom/bytedance/apm/b;->monitorPerformance(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static monitorSLA(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 13

    invoke-static/range {p8 .. p8}, Lcom/bytedance/apm/b;->b(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v10

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v11

    new-instance v12, Lcom/bytedance/apm/b$1;

    move-object v0, v12

    move-wide v1, p0

    move-wide v3, p2

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object v9, v10

    invoke-direct/range {v0 .. v9}, Lcom/bytedance/apm/b$1;-><init>(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-virtual {v11, v12}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object v11

    new-instance v12, Lcom/bytedance/apm/b$12;

    move-object v0, v12

    move-wide v1, p0

    move-wide v3, p2

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object v9, v10

    invoke-direct/range {v0 .. v9}, Lcom/bytedance/apm/b$12;-><init>(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-virtual {v11, v12}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public static monitorSLA(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;Lcom/bytedance/ttnet/http/b;)V
    .locals 13

    invoke-static/range {p8 .. p8}, Lcom/bytedance/apm/b;->b(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v10

    move-object/from16 v0, p9

    invoke-static {v0, v10}, Lcom/bytedance/apm/ttnet/b;->updateNetAllExtraInfo(Lcom/bytedance/ttnet/http/b;Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v11

    new-instance v12, Lcom/bytedance/apm/b$28;

    move-object v0, v12

    move-wide v1, p0

    move-wide v3, p2

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object v9, v10

    invoke-direct/range {v0 .. v9}, Lcom/bytedance/apm/b$28;-><init>(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-virtual {v11, v12}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object v11

    new-instance v12, Lcom/bytedance/apm/b$29;

    move-object v0, v12

    move-wide v1, p0

    move-wide v3, p2

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object v9, v10

    invoke-direct/range {v0 .. v9}, Lcom/bytedance/apm/b$29;-><init>(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-virtual {v11, v12}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public static monitorStatusAndDuration(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p3}, Lcom/bytedance/apm/b;->b(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p3

    invoke-static {p3}, Lcom/bytedance/apm/b;->d(Lorg/json/JSONObject;)V

    invoke-static {p2}, Lcom/bytedance/apm/util/l;->safeCopyJson2(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p3}, Lcom/bytedance/apm/util/l;->safeCopyJson2(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {p0, p1, v0, v1}, Lcom/bytedance/apm6/commonevent/b;->monitorStatusAndDuration(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p3}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p3

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/b$10;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/bytedance/apm/b$10;-><init>(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public static monitorStatusAndEvent(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 8

    invoke-static {p4}, Lcom/bytedance/apm/b;->b(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p4

    invoke-static {p4}, Lcom/bytedance/apm/b;->d(Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v6

    new-instance v7, Lcom/bytedance/apm/b$4;

    move-object v0, v7

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/b$4;-><init>(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v6, v7}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {p3}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {p4}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object p2

    new-instance p3, Lcom/bytedance/apm/b$5;

    move-object v1, p3

    move-object v2, p0

    move v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/apm/b$5;-><init>(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {p2, p3}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public static monitorStatusRate(Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 2

    invoke-static {p2}, Lcom/bytedance/apm/b;->b(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p2}, Lcom/bytedance/apm/b;->d(Lorg/json/JSONObject;)V

    invoke-static {p0, p1, p2}, Lcom/bytedance/apm6/commonevent/b;->monitorStatusRate(Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/b$6;

    invoke-direct {v1, p0, p1, p2}, Lcom/bytedance/apm/b$6;-><init>(Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public static monitorUIAction(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/bytedance/apm/b;->monitorUIAction(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static monitorUIAction(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 2

    :try_start_0
    invoke-static {p2}, Lcom/bytedance/apm/util/l;->copyJson2(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p3}, Lcom/bytedance/apm/b;->b(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p3

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/b$16;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/bytedance/apm/b$16;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/b$17;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/bytedance/apm/b$17;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public static removePerfTag(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/perf/g;->getInstance()Lcom/bytedance/apm/perf/g;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/apm/perf/g;->removePerfTag(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/apm6/perf/base/e;->removePerfTag(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static reportLegacyMonitorLog(Landroid/content/Context;JJZ)V
    .locals 0

    return-void
.end method

.method public static reportThreadCount(Ljava/lang/String;)I
    .locals 1

    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0, v0}, Lcom/bytedance/apm/perf/j;->reportThreadCount(Ljava/lang/String;Z)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static setReportMode(Lcom/bytedance/apm/config/d;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/internal/ApmDelegate;->setReportConfig(Lcom/bytedance/apm/config/d;)V

    return-void
.end method

.method public static startCollectCurrent(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/b$22;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/b$22;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    const-string p0, "apm_debug"

    const-string v0, "ApmAgent#startCollectCurrent  apm do not be init"

    invoke-static {p0, v0}, Lcom/bytedance/apm/logging/a;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static startScene(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/perf/g;->getInstance()Lcom/bytedance/apm/perf/g;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/perf/g;->startScene(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm6/perf/base/e;->startScene(Ljava/lang/String;)V

    return-void
.end method

.method public static startTrafficStats(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/g;->getInstance()Lcom/bytedance/apm/perf/traffic/g;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lcom/bytedance/apm/perf/traffic/g;->startMetric(Ljava/lang/String;Z)V

    return-void
.end method

.method public static startTrafficStats(Ljava/lang/String;Z)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/g;->getInstance()Lcom/bytedance/apm/perf/traffic/g;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/apm/perf/traffic/g;->startMetric(Ljava/lang/String;Z)V

    return-void
.end method

.method public static stopCollectCurrent(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/b$24;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/b$24;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    const-string p0, "apm_debug"

    const-string v0, "ApmAgent#stopCollectCurrent  apm do not be init"

    invoke-static {p0, v0}, Lcom/bytedance/apm/logging/a;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static stopScene(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/perf/g;->getInstance()Lcom/bytedance/apm/perf/g;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/perf/g;->stopScene(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm6/perf/base/e;->stopScene(Ljava/lang/String;)V

    return-void
.end method

.method public static stopTrafficStats(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/g;->getInstance()Lcom/bytedance/apm/perf/traffic/g;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/perf/traffic/g;->stopMetric(Ljava/lang/String;)V

    return-void
.end method

.method public static storeLogBypass(Ljava/lang/String;Ljava/lang/String;)V
    .locals 18

    :try_start_0
    const-class v1, Lcom/bytedance/apm/b;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {}, Lcom/bytedance/apm/c;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {}, Lcom/bytedance/apm/util/aj;->getCurrentFormatTime()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v8, p0

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v9, "#"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8, v2, v3}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, "#"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, "#"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    move-object/from16 v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/bytedance/apm/b;->j:Ljava/nio/MappedByteBuffer;

    const-wide/32 v7, 0x200000

    const-wide/32 v9, 0x40000

    if-nez v4, :cond_3

    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "/logs"

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "/logs/proc: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v5, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v5, Lcom/bytedance/apm/b;->g:Ljava/io/File;

    new-instance v5, Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "/logs/proc: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v5, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v11

    if-nez v11, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    :cond_0
    sget-object v4, Lcom/bytedance/apm/b;->g:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    sget-object v4, Lcom/bytedance/apm/b;->g:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    :cond_1
    invoke-virtual {v5}, Ljava/io/File;->createNewFile()Z

    new-instance v4, Ljava/io/RandomAccessFile;

    const-string v11, "rw"

    invoke-direct {v4, v5, v11}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v12

    sget-object v13, Ljava/nio/channels/FileChannel$MapMode;->READ_WRITE:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v14, 0x0

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v4

    if-eqz v4, :cond_2

    move-wide/from16 v16, v7

    goto :goto_0

    :cond_2
    move-wide/from16 v16, v9

    :goto_0
    invoke-virtual/range {v12 .. v17}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v4

    sput-object v4, Lcom/bytedance/apm/b;->j:Ljava/nio/MappedByteBuffer;

    :cond_3
    sget-object v4, Lcom/bytedance/apm/b;->j:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v4}, Ljava/nio/MappedByteBuffer;->remaining()I

    move-result v4

    array-length v5, v2

    if-ge v4, v5, :cond_5

    sget-object v4, Lcom/bytedance/apm/b;->j:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v4}, Ljava/nio/MappedByteBuffer;->force()Ljava/nio/MappedByteBuffer;

    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/logs/proc: "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v3, "rw"

    invoke-direct {v0, v4, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v11

    sget-object v12, Ljava/nio/channels/FileChannel$MapMode;->READ_WRITE:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v13, 0x0

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v0

    if-eqz v0, :cond_4

    move-wide v15, v7

    goto :goto_1

    :cond_4
    move-wide v15, v9

    :goto_1
    invoke-virtual/range {v11 .. v16}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/b;->j:Ljava/nio/MappedByteBuffer;

    :cond_5
    sget-object v0, Lcom/bytedance/apm/b;->j:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/MappedByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    sget-wide v2, Lcom/bytedance/apm/b;->h:J

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-eqz v0, :cond_6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lcom/bytedance/apm/b;->h:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x36ee80

    cmp-long v0, v2, v4

    if-lez v0, :cond_9

    :cond_6
    sget-object v0, Lcom/bytedance/apm/b;->g:Ljava/io/File;

    invoke-static {v0}, Lcom/bytedance/apm/util/i;->getSize(Ljava/io/File;)J

    move-result-wide v2

    const-wide/32 v4, 0x40000000

    cmp-long v0, v2, v4

    if-gtz v0, :cond_7

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/util/i;->getExternalRootDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getFreeSpace()J

    move-result-wide v2

    cmp-long v0, v2, v4

    if-gez v0, :cond_8

    :cond_7
    invoke-static {}, Lcom/bytedance/apm/b;->d()V

    :cond_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/bytedance/apm/b;->h:J

    :cond_9
    monitor-exit v1

    goto :goto_2

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :goto_2
    return-void
.end method

.method public static trafficStats(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 8

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/b;->getInstance()Lcom/bytedance/apm/perf/traffic/b;

    move-result-object v0

    move-wide v1, p0

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-virtual/range {v0 .. v7}, Lcom/bytedance/apm/perf/traffic/b;->trafficStats(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static uploadMappingFile(Ljava/lang/String;Lcom/bytedance/services/apm/api/f;)V
    .locals 10

    invoke-static {}, Lcom/bytedance/apm/c;->getHeader()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "aid"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/bytedance/apm/c;->getHeader()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "update_version_code"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/bytedance/apm/c;->getHeader()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "channel"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lcom/bytedance/apm/c;->getHeader()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "release_build"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Lcom/bytedance/apm/c;->getHeader()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "device_id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    move-object v6, p0

    move-object v9, p1

    invoke-static/range {v2 .. v9}, Lcom/bytedance/apm/report/b;->uploadMappingFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;)V

    return-void

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    const-string p0, "Missing required parameters"

    invoke-interface {p1, p0}, Lcom/bytedance/services/apm/api/f;->onFail(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public static uploadMappingFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;)V
    .locals 8

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v7, p5

    invoke-static/range {v1 .. v7}, Lcom/bytedance/apm/b;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;)V

    return-void

    :cond_1
    :goto_0
    if-eqz p5, :cond_2

    const-string p0, "Missing required parameters"

    invoke-interface {p5, p0}, Lcom/bytedance/services/apm/api/f;->onFail(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public static uploadMappingFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;Ljava/lang/String;)V
    .locals 8

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p6}, Lcom/bytedance/apm/report/b;->setMappingFileUploadHost(Ljava/lang/String;)V

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p0

    move-object v7, p5

    invoke-static/range {v1 .. v7}, Lcom/bytedance/apm/report/b;->uploadMappingFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/services/apm/api/f;)V

    return-void

    :cond_1
    :goto_0
    if-eqz p5, :cond_2

    const-string p0, "Missing required parameters"

    invoke-interface {p5, p0}, Lcom/bytedance/services/apm/api/f;->onFail(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public static uploadMappingFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p6}, Lcom/bytedance/apm/report/b;->setMappingFileUploadHost(Ljava/lang/String;)V

    const/4 v5, 0x0

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p0

    move-object v6, p7

    move-object v7, p5

    invoke-static/range {v0 .. v7}, Lcom/bytedance/apm/report/b;->uploadMappingFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;)V

    return-void

    :cond_1
    :goto_0
    if-eqz p5, :cond_2

    const-string v0, "Missing required parameters"

    invoke-interface {p5, v0}, Lcom/bytedance/services/apm/api/f;->onFail(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public static uploadMappingFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;)V
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static/range {p0 .. p6}, Lcom/bytedance/apm/b;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;)V

    return-void

    :cond_1
    :goto_0
    if-eqz p6, :cond_2

    const-string p0, "Missing required parameters"

    invoke-interface {p6, p0}, Lcom/bytedance/services/apm/api/f;->onFail(Ljava/lang/String;)V

    :cond_2
    return-void
.end method
