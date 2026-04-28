.class public Lcom/bytedance/apm6/cpu/exception/normal/b;
.super Ljava/lang/Object;
.source "CpuNormalExceptionEvent.java"

# interfaces
.implements Lcom/bytedance/apm6/monitor/c;


# static fields
.field public static final KEY_MAX_BACKGROUND:Ljava/lang/String; = "apm_max_background"

.field public static final KEY_MAX_FOREGROUND:Ljava/lang/String; = "apm_max_foreground"

.field private static final a:Ljava/lang/String; = "cpu_exception_trace"

.field private static final b:Ljava/lang/String; = "process_speed_avg"

.field private static final c:Ljava/lang/String; = "process_speed_max"

.field private static final d:Ljava/lang/String; = "battery_temperature"

.field private static final e:Ljava/lang/String; = "battery_recharge_state"

.field private static final f:Ljava/lang/String; = "threads_info"

.field private static final g:Ljava/lang/String; = "weight"

.field private static final h:Ljava/lang/String; = "cpu_usage"

.field private static final i:Ljava/lang/String; = "nice"

.field private static final j:Ljava/lang/String; = "thread_name"

.field private static final k:Ljava/lang/String; = "thread_back_trace"

.field private static final l:Ljava/lang/String; = "thread_id"


# instance fields
.field private m:D

.field private n:D

.field private o:Ljava/lang/String;

.field private p:Z

.field private q:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/cpu/exception/j;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(DDLjava/util/List;Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(DD",
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/cpu/exception/j;",
            ">;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/b;->m:D

    iput-wide p3, p0, Lcom/bytedance/apm6/cpu/exception/normal/b;->n:D

    iput-object p6, p0, Lcom/bytedance/apm6/cpu/exception/normal/b;->o:Ljava/lang/String;

    iput-boolean p7, p0, Lcom/bytedance/apm6/cpu/exception/normal/b;->p:Z

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/b;->q:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getLogType()Ljava/lang/String;
    .locals 1

    const-string v0, "cpu_exception_trace"

    return-object v0
.end method

.method public isValid()Z
    .locals 5

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/b;->q:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/b;->m:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/b;->n:D

    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public toJsonObject()Lorg/json/JSONObject;
    .locals 9

    const-string v0, "APM-CPU"

    const-string v1, "cpu_exception_trace"

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v3, "event_type"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "log_type"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "crash_time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "is_main_process"

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v3

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "process_name"

    invoke-static {}, Lcom/bytedance/apm/c;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-boolean v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/b;->p:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, "data_type"

    if-eqz v1, :cond_0

    :try_start_1
    const-string v1, "back"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    const-string v1, "front"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_0
    const-string v1, "scene"

    iget-object v3, p0, Lcom/bytedance/apm6/cpu/exception/normal/b;->o:Ljava/lang/String;

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "report_scene"

    iget-object v3, p0, Lcom/bytedance/apm6/cpu/exception/normal/b;->o:Ljava/lang/String;

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/c;->getAppLaunchStartTimestamp()J

    move-result-wide v3

    invoke-static {}, Lcom/bytedance/apm/c;->getStartId()J

    move-result-wide v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v1, "app_launch_start_time"

    cmp-long v7, v3, v5

    if-gtz v7, :cond_1

    :try_start_2
    invoke-static {}, Lcom/bytedance/apm/c;->getAppLaunchStartTimestamp()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-eqz v7, :cond_1

    invoke-static {}, Lcom/bytedance/apm/c;->getAppLaunchStartTimestamp()J

    move-result-wide v3

    invoke-virtual {v2, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/bytedance/apm/c;->getStartId()J

    move-result-wide v3

    invoke-virtual {v2, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :goto_1
    const-string v1, "process_speed_avg"

    iget-wide v3, p0, Lcom/bytedance/apm6/cpu/exception/normal/b;->m:D

    invoke-virtual {v2, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "process_speed_max"

    iget-wide v3, p0, Lcom/bytedance/apm6/cpu/exception/normal/b;->n:D

    invoke-virtual {v2, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "battery_temperature"

    invoke-static {}, Lcom/bytedance/apm/perf/i;->getInstance()Lcom/bytedance/apm/perf/i;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/apm/perf/i;->getTemperature()F

    move-result v3

    float-to-double v3, v3

    invoke-virtual {v2, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "battery_recharge_state"

    invoke-static {}, Lcom/bytedance/apm/perf/i;->getInstance()Lcom/bytedance/apm/perf/i;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/apm/perf/i;->getStatus()I

    move-result v3

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iget-object v3, p0, Lcom/bytedance/apm6/cpu/exception/normal/b;->q:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/apm6/cpu/exception/j;

    if-nez v4, :cond_2

    goto :goto_2

    :cond_2
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "nice"

    invoke-virtual {v4}, Lcom/bytedance/apm6/cpu/exception/j;->getPriority()I

    move-result v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v6, "weight"

    invoke-virtual {v4}, Lcom/bytedance/apm6/cpu/exception/j;->getWeight()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "cpu_usage"

    invoke-virtual {v4}, Lcom/bytedance/apm6/cpu/exception/j;->getCpuUsage()D

    move-result-wide v7

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v6, "thread_name"

    invoke-virtual {v4}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "thread_back_trace"

    invoke-virtual {v4}, Lcom/bytedance/apm6/cpu/exception/j;->getStack()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "thread_id"

    invoke-virtual {v4}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadId()I

    move-result v4

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_2

    :cond_3
    const-string v3, "threads_info"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v1

    const-string v3, "cpu_exception_data_assemble"

    invoke-static {v0, v3, v1}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :try_start_3
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "exception"

    invoke-virtual {v1}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "cpu_exception_no_stack"

    const/4 v4, 0x0

    invoke-static {v1, v3, v4}, Lcom/bytedance/apm6/commonevent/b;->monitorDuration(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :goto_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "exception data: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method
