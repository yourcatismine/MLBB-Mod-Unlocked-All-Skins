.class public Lcom/bytedance/apm6/hub/config/b;
.super Ljava/lang/Object;
.source "CpuOnlineConfigManager.java"

# interfaces
.implements Lcom/bytedance/apm6/cpu/config/b;


# static fields
.field private static final a:Ljava/lang/String; = "cpu"

.field private static final b:Ljava/lang/String; = "enable_upload"

.field private static final c:Ljava/lang/String; = "front_collect_interval"

.field private static final d:Ljava/lang/String; = "back_collect_interval"

.field private static final e:Ljava/lang/String; = "monitor_interval"

.field private static final f:Ljava/lang/String; = "main_thread_collect_enabled"

.field private static final g:Ljava/lang/String; = "exception_collect_all_process"

.field private static final h:Ljava/lang/String; = "exception_process_back_max_speed"

.field private static final i:Ljava/lang/String; = "exception_process_fore_max_speed"

.field private static final j:Ljava/lang/String; = "exception_thread_max_usage"

.field private static final k:Ljava/lang/String; = "exception_switch"

.field private static final l:Ljava/lang/String; = "exception_fore_max_speed_scene"

.field private static final m:Ljava/lang/String; = "exception_back_max_speed_scene"


# instance fields
.field private n:Lcom/bytedance/apm6/cpu/config/a;

.field private o:Lcom/bytedance/apm6/cpu/config/c;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/bytedance/apm6/hub/config/internal/b;->getInstance()Lcom/bytedance/apm6/hub/config/internal/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/hub/config/internal/b;->init()V

    invoke-static {}, Lcom/bytedance/apm6/hub/config/internal/b;->getInstance()Lcom/bytedance/apm6/hub/config/internal/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm6/hub/config/b$1;

    invoke-direct {v1, p0}, Lcom/bytedance/apm6/hub/config/b$1;-><init>(Lcom/bytedance/apm6/hub/config/b;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/hub/config/internal/b;->registerConfigListener(Lcom/bytedance/apm6/hub/config/internal/c;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/hub/config/b;Lorg/json/JSONObject;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm6/hub/config/b;->a(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method private a(Lorg/json/JSONObject;Z)V
    .locals 8

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string p2, "cpu"

    invoke-static {p1, p2}, Lcom/bytedance/apm6/perf/base/a;->parseData(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_f

    new-instance p2, Lcom/bytedance/apm6/cpu/config/a;

    invoke-direct {p2}, Lcom/bytedance/apm6/cpu/config/a;-><init>()V

    iput-object p2, p0, Lcom/bytedance/apm6/hub/config/b;->n:Lcom/bytedance/apm6/cpu/config/a;

    const-string p2, "enable_upload"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    const/4 v1, 0x1

    if-ne p2, v1, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    iget-object v2, p0, Lcom/bytedance/apm6/hub/config/b;->n:Lcom/bytedance/apm6/cpu/config/a;

    invoke-virtual {v2, p2}, Lcom/bytedance/apm6/cpu/config/a;->setEnableUpload(Z)V

    const-string p2, "front_collect_interval"

    const-wide/16 v2, 0x0

    invoke-virtual {p1, p2, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long p2, v4, v2

    if-lez p2, :cond_2

    iget-object p2, p0, Lcom/bytedance/apm6/hub/config/b;->n:Lcom/bytedance/apm6/cpu/config/a;

    invoke-virtual {p2, v4, v5}, Lcom/bytedance/apm6/cpu/config/a;->setFrontCollectInterval(J)V

    :cond_2
    const-string p2, "back_collect_interval"

    invoke-virtual {p1, p2, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long p2, v4, v2

    if-lez p2, :cond_3

    iget-object p2, p0, Lcom/bytedance/apm6/hub/config/b;->n:Lcom/bytedance/apm6/cpu/config/a;

    invoke-virtual {p2, v4, v5}, Lcom/bytedance/apm6/cpu/config/a;->setBackCollectInterval(J)V

    :cond_3
    const-string p2, "monitor_interval"

    invoke-virtual {p1, p2, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long p2, v4, v2

    if-lez p2, :cond_4

    iget-object p2, p0, Lcom/bytedance/apm6/hub/config/b;->n:Lcom/bytedance/apm6/cpu/config/a;

    invoke-virtual {p2, v4, v5}, Lcom/bytedance/apm6/cpu/config/a;->setMonitorInterval(J)V

    :cond_4
    new-instance p2, Lcom/bytedance/apm6/cpu/config/c;

    invoke-direct {p2}, Lcom/bytedance/apm6/cpu/config/c;-><init>()V

    iput-object p2, p0, Lcom/bytedance/apm6/hub/config/b;->o:Lcom/bytedance/apm6/cpu/config/c;

    const-string p2, "exception_switch"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    if-ne p2, v1, :cond_5

    const/4 p2, 0x1

    goto :goto_1

    :cond_5
    const/4 p2, 0x0

    :goto_1
    iget-object v2, p0, Lcom/bytedance/apm6/hub/config/b;->o:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v2, p2}, Lcom/bytedance/apm6/cpu/config/c;->setOpen(Z)V

    const-string p2, "exception_process_back_max_speed"

    const-wide/16 v2, 0x0

    invoke-virtual {p1, p2, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    cmpl-double p2, v4, v2

    if-lez p2, :cond_6

    iget-object p2, p0, Lcom/bytedance/apm6/hub/config/b;->o:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {p2, v4, v5}, Lcom/bytedance/apm6/cpu/config/c;->setMaxProcessBackCpuSpeed(D)V

    :cond_6
    const-string p2, "exception_process_fore_max_speed"

    invoke-virtual {p1, p2, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    cmpl-double p2, v4, v2

    if-lez p2, :cond_7

    iget-object p2, p0, Lcom/bytedance/apm6/hub/config/b;->o:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {p2, v4, v5}, Lcom/bytedance/apm6/cpu/config/c;->setMaxProcessForeCpuSpeed(D)V

    :cond_7
    const-string p2, "main_thread_collect_enabled"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    if-ne p2, v1, :cond_8

    const/4 p2, 0x1

    goto :goto_2

    :cond_8
    const/4 p2, 0x0

    :goto_2
    iget-object v4, p0, Lcom/bytedance/apm6/hub/config/b;->o:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v4, p2}, Lcom/bytedance/apm6/cpu/config/c;->setCollectMainThread(Z)V

    const-string p2, "exception_collect_all_process"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    if-ne p2, v1, :cond_9

    const/4 v0, 0x1

    :cond_9
    iget-object p2, p0, Lcom/bytedance/apm6/hub/config/b;->o:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {p2, v0}, Lcom/bytedance/apm6/cpu/config/c;->setCollectAllProcess(Z)V

    const-string p2, "exception_thread_max_usage"

    invoke-virtual {p1, p2, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    cmpl-double p2, v0, v2

    if-lez p2, :cond_a

    iget-object p2, p0, Lcom/bytedance/apm6/hub/config/b;->o:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {p2, v0, v1}, Lcom/bytedance/apm6/cpu/config/c;->setMaxThreadCpuRate(D)V

    :cond_a
    const-string p2, "exception_fore_max_speed_scene"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-eqz p2, :cond_c

    invoke-virtual {p2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p2, v4, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    cmpl-double v7, v5, v2

    if-lez v7, :cond_b

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_c
    iget-object p2, p0, Lcom/bytedance/apm6/hub/config/b;->o:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {p2, v0}, Lcom/bytedance/apm6/cpu/config/c;->setForeSceneMaxSpeedMap(Ljava/util/Map;)V

    const-string p2, "exception_back_max_speed_scene"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    cmpl-double v6, v4, v2

    if-lez v6, :cond_d

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-interface {p2, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_e
    iget-object p1, p0, Lcom/bytedance/apm6/hub/config/b;->o:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {p1, p2}, Lcom/bytedance/apm6/cpu/config/c;->setBackSceneMaxSpeedMap(Ljava/util/Map;)V

    :cond_f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/bytedance/apm6/hub/config/b;->getConfig()Lcom/bytedance/apm6/cpu/config/a;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/bytedance/apm6/hub/config/b;->getExceptionConfig()Lcom/bytedance/apm6/cpu/config/c;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "APM-CPU"

    invoke-static {p2, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/cpu/collect/b;->getInstance()Lcom/bytedance/apm6/cpu/collect/b;

    move-result-object p1

    invoke-virtual {p0}, Lcom/bytedance/apm6/hub/config/b;->getConfig()Lcom/bytedance/apm6/cpu/config/a;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/apm6/cpu/collect/b;->updateConfig(Lcom/bytedance/apm6/cpu/config/a;)V

    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/c;->getInstance()Lcom/bytedance/apm6/cpu/exception/c;

    move-result-object p1

    invoke-virtual {p0}, Lcom/bytedance/apm6/hub/config/b;->getExceptionConfig()Lcom/bytedance/apm6/cpu/config/c;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/apm6/cpu/exception/c;->updateConfig(Lcom/bytedance/apm6/cpu/config/c;)V

    return-void
.end method


# virtual methods
.method public getConfig()Lcom/bytedance/apm6/cpu/config/a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/b;->n:Lcom/bytedance/apm6/cpu/config/a;

    return-object v0
.end method

.method public getExceptionConfig()Lcom/bytedance/apm6/cpu/config/c;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/b;->o:Lcom/bytedance/apm6/cpu/config/c;

    return-object v0
.end method
