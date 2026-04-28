.class public Lcom/bytedance/apm/perf/f;
.super Ljava/lang/Object;
.source "PerfDataCenter.java"


# static fields
.field private static volatile a:Lcom/bytedance/apm/perf/f;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/perf/f;
    .locals 2

    sget-object v0, Lcom/bytedance/apm/perf/f;->a:Lcom/bytedance/apm/perf/f;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/apm/perf/f;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm/perf/f;->a:Lcom/bytedance/apm/perf/f;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/apm/perf/f;

    invoke-direct {v1}, Lcom/bytedance/apm/perf/f;-><init>()V

    sput-object v1, Lcom/bytedance/apm/perf/f;->a:Lcom/bytedance/apm/perf/f;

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
    sget-object v0, Lcom/bytedance/apm/perf/f;->a:Lcom/bytedance/apm/perf/f;

    return-object v0
.end method


# virtual methods
.method public getCpuInfo()Lorg/json/JSONObject;
    .locals 5

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-class v1, Lcom/bytedance/apm6/service/perf/a;

    invoke-static {v1}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm6/service/perf/a;

    const-string v2, "process_usage"

    invoke-interface {v1}, Lcom/bytedance/apm6/service/perf/a;->getCpuRate()D

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "stat_speed"

    invoke-interface {v1}, Lcom/bytedance/apm6/service/perf/a;->getCpuSpeed()D

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0
.end method
