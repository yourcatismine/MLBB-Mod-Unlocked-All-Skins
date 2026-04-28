.class public Lcom/bytedance/apm6/cpu/collect/e;
.super Lcom/bytedance/apm6/perf/base/model/b;
.source "CpuReportEvent.java"


# static fields
.field public static final PERF_DATA_TYPE:Ljava/lang/String; = "data_type"

.field public static final VALUE_BACK:Ljava/lang/String; = "back"

.field public static final VALUE_FRONT:Ljava/lang/String; = "front"

.field public static final VALUE_MIX:Ljava/lang/String; = "mix"

.field private static final j:Ljava/lang/String; = "cpu"

.field private static final k:Ljava/lang/String; = "app_usage_rate"

.field private static final l:Ljava/lang/String; = "app_max_usage_rate"

.field private static final m:Ljava/lang/String; = "app_stat_speed"

.field private static final n:Ljava/lang/String; = "app_max_stat_speed"

.field private static final o:Ljava/lang/String; = "thread_cpu_usage"

.field private static final p:Ljava/lang/String; = "cpu_hardware"

.field private static final q:Ljava/lang/String; = "is_charging"

.field private static final r:Ljava/lang/String; = "battery_level"

.field private static final s:Ljava/lang/String; = "thermal_status"

.field private static final t:Ljava/lang/String; = "power_save_mode"

.field private static final u:Ljava/lang/String; = "network_type"

.field private static final v:Ljava/lang/String; = "battery_thermal"

.field private static final w:Ljava/lang/String; = "is_auto_sample"

.field private static final x:Ljava/lang/String; = "is_normal_sample_state"


# instance fields
.field private A:Ljava/lang/String;

.field private B:D

.field private C:D

.field private D:D

.field private E:D

.field private F:Z

.field private G:Z

.field private H:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/apm/util/v<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;>;"
        }
    .end annotation
.end field

.field private y:Lcom/bytedance/apm6/cpu/collect/a$a;

.field private z:Lcom/bytedance/watson/assist/api/c$a;


# direct methods
.method public constructor <init>(Lcom/bytedance/apm6/cpu/collect/a$a;Ljava/lang/String;DDDDLcom/bytedance/watson/assist/api/c$a;)V
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm6/perf/base/model/b;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm6/cpu/collect/e;->F:Z

    iput-boolean v0, p0, Lcom/bytedance/apm6/cpu/collect/e;->G:Z

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/collect/e;->y:Lcom/bytedance/apm6/cpu/collect/a$a;

    iput-object p2, p0, Lcom/bytedance/apm6/cpu/collect/e;->A:Ljava/lang/String;

    iput-wide p3, p0, Lcom/bytedance/apm6/cpu/collect/e;->B:D

    iput-wide p5, p0, Lcom/bytedance/apm6/cpu/collect/e;->C:D

    iput-wide p7, p0, Lcom/bytedance/apm6/cpu/collect/e;->D:D

    iput-wide p9, p0, Lcom/bytedance/apm6/cpu/collect/e;->E:D

    iput-object p11, p0, Lcom/bytedance/apm6/cpu/collect/e;->z:Lcom/bytedance/watson/assist/api/c$a;

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/apm6/cpu/collect/a$a;Ljava/lang/String;Ljava/util/List;Lcom/bytedance/watson/assist/api/c$a;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/apm6/cpu/collect/a$a;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/bytedance/apm/util/v<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;>;",
            "Lcom/bytedance/watson/assist/api/c$a;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/bytedance/apm6/perf/base/model/b;-><init>()V

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/e;->B:D

    iput-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/e;->C:D

    iput-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/e;->D:D

    iput-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/e;->E:D

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm6/cpu/collect/e;->F:Z

    iput-boolean v0, p0, Lcom/bytedance/apm6/cpu/collect/e;->G:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/collect/e;->H:Ljava/util/List;

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/collect/e;->y:Lcom/bytedance/apm6/cpu/collect/a$a;

    iput-object p2, p0, Lcom/bytedance/apm6/cpu/collect/e;->A:Ljava/lang/String;

    iput-object p4, p0, Lcom/bytedance/apm6/cpu/collect/e;->z:Lcom/bytedance/watson/assist/api/c$a;

    return-void
.end method


# virtual methods
.method protected a()Ljava/lang/String;
    .locals 1

    const-string v0, "cpu"

    return-object v0
.end method

.method protected b()Lorg/json/JSONObject;
    .locals 9

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-wide v1, p0, Lcom/bytedance/apm6/cpu/collect/e;->B:D

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    cmpl-double v5, v1, v3

    if-lez v5, :cond_0

    iget-wide v5, p0, Lcom/bytedance/apm6/cpu/collect/e;->C:D

    cmpl-double v7, v5, v3

    if-lez v7, :cond_0

    const-string v5, "app_usage_rate"

    invoke-virtual {v0, v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "app_max_usage_rate"

    iget-wide v5, p0, Lcom/bytedance/apm6/cpu/collect/e;->C:D

    invoke-virtual {v0, v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    :cond_0
    iget-wide v1, p0, Lcom/bytedance/apm6/cpu/collect/e;->D:D

    cmpl-double v5, v1, v3

    if-lez v5, :cond_1

    iget-wide v5, p0, Lcom/bytedance/apm6/cpu/collect/e;->E:D

    cmpl-double v7, v5, v3

    if-lez v7, :cond_1

    const-string v3, "app_stat_speed"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "app_max_stat_speed"

    iget-wide v2, p0, Lcom/bytedance/apm6/cpu/collect/e;->E:D

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    :cond_1
    iget-object v1, p0, Lcom/bytedance/apm6/cpu/collect/e;->H:Ljava/util/List;

    if-eqz v1, :cond_5

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/collect/e;->H:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm/util/v;

    if-eqz v3, :cond_2

    iget-object v4, v3, Lcom/bytedance/apm/util/v;->first:Ljava/lang/Object;

    if-eqz v4, :cond_2

    iget-object v4, v3, Lcom/bytedance/apm/util/v;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, v3, Lcom/bytedance/apm/util/v;->second:Ljava/lang/Object;

    if-eqz v4, :cond_2

    iget-object v4, v3, Lcom/bytedance/apm/util/v;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Double;

    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmpg-double v8, v4, v6

    if-gez v8, :cond_3

    goto :goto_0

    :cond_3
    iget-object v4, v3, Lcom/bytedance/apm/util/v;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v3, v3, Lcom/bytedance/apm/util/v;->second:Ljava/lang/Object;

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_4
    const-string v2, "thread_cpu_usage"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    return-object v0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "APM-CPU"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method protected c()Lorg/json/JSONObject;
    .locals 4

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "process_name"

    invoke-static {}, Lcom/bytedance/apm/c;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "is_main_process"

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "scene"

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/collect/e;->A:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v1, Lcom/bytedance/apm6/cpu/collect/e$1;->a:[I

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/collect/e;->y:Lcom/bytedance/apm6/cpu/collect/a$a;

    invoke-virtual {v2}, Lcom/bytedance/apm6/cpu/collect/a$a;->ordinal()I

    move-result v2

    aget v1, v1, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    const-string v3, "data_type"

    if-eq v1, v2, :cond_2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    :try_start_1
    const-string v1, "front"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_1
    const-string v1, "back"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_2
    const-string v1, "mix"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    return-object v0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "APM-CPU"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method protected getFilters()Lorg/json/JSONObject;
    .locals 4

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "is_auto_sample"

    iget-boolean v2, p0, Lcom/bytedance/apm6/cpu/collect/e;->F:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/collect/e;->z:Lcom/bytedance/watson/assist/api/c$a;

    if-eqz v1, :cond_0

    const-string v1, "network_type"

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/common/utility/l;->getNetworkTypeFast(Landroid/content/Context;)Lcom/bytedance/common/utility/l$b;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "battery_level"

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/collect/e;->z:Lcom/bytedance/watson/assist/api/c$a;

    iget v2, v2, Lcom/bytedance/watson/assist/api/c$a;->batteryLevel:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "cpu_hardware"

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/collect/e;->z:Lcom/bytedance/watson/assist/api/c$a;

    iget-object v2, v2, Lcom/bytedance/watson/assist/api/c$a;->cpuHardware:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "is_charging"

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/collect/e;->z:Lcom/bytedance/watson/assist/api/c$a;

    iget-boolean v2, v2, Lcom/bytedance/watson/assist/api/c$a;->isCharging:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "power_save_mode"

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/collect/e;->z:Lcom/bytedance/watson/assist/api/c$a;

    iget v2, v2, Lcom/bytedance/watson/assist/api/c$a;->powerSaveMode:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "thermal_status"

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/collect/e;->z:Lcom/bytedance/watson/assist/api/c$a;

    iget v2, v2, Lcom/bytedance/watson/assist/api/c$a;->thermalStatus:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "battery_thermal"

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/collect/e;->z:Lcom/bytedance/watson/assist/api/c$a;

    iget v2, v2, Lcom/bytedance/watson/assist/api/c$a;->batteryThermal:F

    float-to-double v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "is_normal_sample_state"

    iget-boolean v2, p0, Lcom/bytedance/apm6/cpu/collect/e;->G:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object v0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "APM-CPU"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method public isValid()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public setIsAutoSample(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm6/cpu/collect/e;->F:Z

    return-void
.end method

.method public setNormalSampleState(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm6/cpu/collect/e;->G:Z

    return-void
.end method
