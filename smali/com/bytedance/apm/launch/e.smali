.class public Lcom/bytedance/apm/launch/e;
.super Ljava/lang/Object;
.source "LaunchDataReport.java"


# static fields
.field private static a:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createPerfData()Lcom/bytedance/apm/launch/h$a;
    .locals 2

    sget-boolean v0, Lcom/bytedance/apm/launch/e;->a:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/apm/launch/e;->a:Z

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/launch/b;->getConfig()Lcom/bytedance/apm/launch/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/launch/f;->isNeedCollectPerfData()Z

    move-result v0

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    const/4 v0, 0x4

    invoke-static {v0}, Lcom/bytedance/apm/internal/a;->getSwitch(I)Z

    move-result v0

    if-nez v0, :cond_2

    return-object v1

    :cond_2
    invoke-static {}, Lcom/bytedance/apm/launch/h;->getLaunchTraceData()Lcom/bytedance/apm/launch/h$a;

    move-result-object v0

    return-object v0
.end method

.method public static packagePerfData(Lcom/bytedance/apm/launch/h$a;)Lorg/json/JSONObject;
    .locals 11

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getGcCount()J

    move-result-wide v3

    const-wide/16 v5, -0x1

    cmp-long v7, v3, v5

    if-eqz v7, :cond_1

    const-string v3, "launch_perf_gc_count"

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getGcCount()J

    move-result-wide v7

    invoke-virtual {v2, v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getGcTime()J

    move-result-wide v3

    cmp-long v7, v3, v5

    if-eqz v7, :cond_2

    const-string v3, "launch_perf_gc_time"

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getGcTime()J

    move-result-wide v7

    invoke-virtual {v2, v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getBlockGcCount()J

    move-result-wide v3

    cmp-long v7, v3, v5

    if-eqz v7, :cond_3

    const-string v3, "launch_perf_block_gc_count"

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getBlockGcCount()J

    move-result-wide v7

    invoke-virtual {v2, v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_3
    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getBlockGcTime()J

    move-result-wide v3

    cmp-long v7, v3, v5

    if-eqz v7, :cond_4

    const-string v3, "launch_perf_block_gc_time"

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getBlockGcTime()J

    move-result-wide v7

    invoke-virtual {v2, v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_4
    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getIowaitTime()D

    move-result-wide v3

    const-wide/high16 v7, -0x4010000000000000L    # -1.0

    cmpl-double v9, v3, v7

    if-eqz v9, :cond_5

    const-string v3, "launch_perf_iowait_time"

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getIowaitTime()D

    move-result-wide v9

    invoke-virtual {v2, v3, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    :cond_5
    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getRunnableTime()D

    move-result-wide v3

    cmpl-double v9, v3, v7

    if-eqz v9, :cond_6

    const-string v3, "launch_perf_runnable_time"

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getRunnableTime()D

    move-result-wide v9

    invoke-virtual {v2, v3, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    :cond_6
    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getSleepTime()D

    move-result-wide v3

    cmpl-double v9, v3, v7

    if-eqz v9, :cond_7

    const-string v3, "launch_perf_sleep_time"

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getSleepTime()D

    move-result-wide v9

    invoke-virtual {v2, v3, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    :cond_7
    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getMinorFault()J

    move-result-wide v3

    cmp-long v9, v3, v5

    if-eqz v9, :cond_8

    const-string v3, "launch_perf_minfor_fault"

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getMinorFault()J

    move-result-wide v9

    invoke-virtual {v2, v3, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_8
    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getMajorFault()J

    move-result-wide v3

    cmp-long v9, v3, v5

    if-eqz v9, :cond_9

    const-string v3, "launch_perf_major_fault"

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getMajorFault()J

    move-result-wide v9

    invoke-virtual {v2, v3, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_9
    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getCpuTime()D

    move-result-wide v3

    cmpl-double v9, v3, v7

    if-eqz v9, :cond_a

    const-string v3, "launch_perf_cpu_time"

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getCpuTime()D

    move-result-wide v7

    invoke-virtual {v2, v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    :cond_a
    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getVoluntarySwitches()J

    move-result-wide v3

    cmp-long v7, v3, v5

    if-eqz v7, :cond_b

    const-string v3, "launch_perf_voluntary_switches"

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getVoluntarySwitches()J

    move-result-wide v7

    invoke-virtual {v2, v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_b
    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getInVoluntarySwitches()J

    move-result-wide v3

    cmp-long v7, v3, v5

    if-eqz v7, :cond_c

    const-string v3, "launch_perf_involuntary_switches"

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getInVoluntarySwitches()J

    move-result-wide v7

    invoke-virtual {v2, v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_c
    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getAllThreadCount()J

    move-result-wide v3

    cmp-long v7, v3, v5

    if-eqz v7, :cond_d

    const-string v3, "launch_perf_all_thread_count"

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getAllThreadCount()J

    move-result-wide v7

    invoke-virtual {v2, v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_d
    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getLockTime()J

    move-result-wide v3

    cmp-long v7, v3, v5

    if-eqz v7, :cond_e

    const-string v3, "launch_perf_lock_time"

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getLockTime()J

    move-result-wide v7

    invoke-virtual {v2, v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_e
    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getBinderTime()J

    move-result-wide v3

    cmp-long v7, v3, v5

    if-eqz v7, :cond_f

    const-string v3, "launch_perf_binder_time"

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getBinderTime()J

    move-result-wide v4

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_f
    const-string v3, "list_data"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/h$a;->getJavaThreadNameList()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_11

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_11

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_10

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_10
    const-string p0, "current_thread_list"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_11
    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "perf data: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/bytedance/apm/launch/b;->logD(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bytedance/apm/launch/b;->logE(Ljava/lang/String;)V

    return-object v0
.end method
