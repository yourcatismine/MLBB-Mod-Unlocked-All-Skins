.class public Lcom/bytedance/apm/battery/a;
.super Lcom/bytedance/apm/perf/a;
.source "BatteryCollector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/battery/a$a;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "BatteryCollector"

.field private static final h:J = 0xaL


# instance fields
.field private final c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/battery/stats/h;",
            ">;"
        }
    .end annotation
.end field

.field private d:J

.field private e:Z

.field private f:J

.field private g:Z


# direct methods
.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/apm/perf/a;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/battery/a;->c:Ljava/util/Map;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/apm/battery/a;->d:J

    const-string v0, "battery"

    iput-object v0, p0, Lcom/bytedance/apm/battery/a;->a:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/battery/a$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/battery/a;-><init>()V

    return-void
.end method

.method private g()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    const-string v1, "onChangeToFront, record data"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/apm/battery/a;->i()V

    iget-object v0, p0, Lcom/bytedance/apm/battery/a;->c:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/battery/stats/h;

    invoke-interface {v1}, Lcom/bytedance/apm/battery/stats/h;->onFront()V

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/battery/a;->e:Z

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/battery/a;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/battery/a$a;->a()Lcom/bytedance/apm/battery/a;

    move-result-object v0

    return-object v0
.end method

.method private h()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    const-string v1, "onChangeToBack, record data"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/apm/battery/a;->i()V

    iget-object v0, p0, Lcom/bytedance/apm/battery/a;->c:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/battery/stats/h;

    invoke-interface {v1}, Lcom/bytedance/apm/battery/stats/h;->onBack()V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/battery/a;->e:Z

    return-void
.end method

.method private i()V
    .locals 11

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-wide v0, p0, Lcom/bytedance/apm/battery/a;->d:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {}, Lcom/bytedance/apm/battery/internal/a;->getInstance()Lcom/bytedance/apm/battery/internal/a;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getTopActivityClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/battery/internal/a;->setCurrentActivityName(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/battery/internal/a;->getInstance()Lcom/bytedance/apm/battery/internal/a;

    move-result-object v9

    new-instance v10, Lcom/bytedance/apm/entity/b;

    iget-boolean v1, p0, Lcom/bytedance/apm/battery/a;->e:Z

    const-string v4, "ground_record"

    iget-wide v2, p0, Lcom/bytedance/apm/battery/a;->d:J

    sub-long v5, v7, v2

    move-object v0, v10

    move-wide v2, v7

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm/entity/b;-><init>(ZJLjava/lang/String;J)V

    invoke-virtual {v9, v10}, Lcom/bytedance/apm/battery/internal/a;->record(Lcom/bytedance/apm/entity/b;)V

    :cond_0
    iput-wide v7, p0, Lcom/bytedance/apm/battery/a;->d:J

    return-void
.end method


# virtual methods
.method protected a(Lorg/json/JSONObject;)V
    .locals 11

    const-string v0, "battery_record_interval"

    const-wide/16 v1, 0xa

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/battery/a;->f:J

    const-string v0, "enable_upload"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    sget-object v2, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    new-array v4, v3, [Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "mRecordInterval:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v6, p0, Lcom/bytedance/apm/battery/a;->f:J

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ",mBatteryCollectEnabled"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-static {v2, v4}, Lcom/bytedance/apm/logging/e;->e(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    if-lez v0, :cond_1

    iget-wide v4, p0, Lcom/bytedance/apm/battery/a;->f:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-gtz v0, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/battery/a;->c:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/core/ActivityLifeObserver;->unregister(Lcom/bytedance/services/apm/api/IActivityLifeObserver;)V

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/thread/b;->removeTimeTask(Lcom/bytedance/apm/thread/b$b;)V

    :cond_2
    const-string v0, "trace_enable"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v3, :cond_3

    const/4 v1, 0x1

    :cond_3
    iput-boolean v1, p0, Lcom/bytedance/apm/battery/a;->g:Z

    if-eqz v1, :cond_4

    const-string v0, "max_single_wake_lock_hold_time_second"

    const-wide/16 v1, 0x78

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    mul-long v3, v3, v5

    invoke-static {v3, v4}, Lcom/bytedance/apm/battery/config/a;->setMaxSingleWakeLockHoldTimeMs(J)V

    const-string v0, "max_total_wake_lock_acquire_count"

    const/4 v3, 0x5

    invoke-virtual {p1, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lcom/bytedance/apm/battery/config/a;->setMaxTotalWakeLockAcquireCount(I)V

    const-string v0, "max_total_wake_lock_hold_time_second"

    const-wide/16 v7, 0xf0

    invoke-virtual {p1, v0, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    mul-long v9, v9, v5

    invoke-static {v9, v10}, Lcom/bytedance/apm/battery/config/a;->setMaxTotalWakeLockHoldTimeMs(J)V

    const-string v0, "max_wake_up_alarm_invoke_count"

    invoke-virtual {p1, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lcom/bytedance/apm/battery/config/a;->setMaxWakeUpAlarmInvokeCount(I)V

    const-string v0, "max_normal_alarm_invoke_count"

    const/16 v4, 0xa

    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lcom/bytedance/apm/battery/config/a;->setMaxNormalAlarmInvokeCount(I)V

    const-string v0, "max_single_loc_request_time_second"

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    mul-long v0, v0, v5

    invoke-static {v0, v1}, Lcom/bytedance/apm/battery/config/a;->setMaxSingleLocRequestTimeMs(J)V

    const-string v0, "max_total_loc_request_count"

    invoke-virtual {p1, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lcom/bytedance/apm/battery/config/a;->setMaxTotalLocRequestCount(I)V

    const-string v0, "max_total_loc_request_time_second"

    invoke-virtual {p1, v0, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    mul-long v0, v0, v5

    invoke-static {v0, v1}, Lcom/bytedance/apm/battery/config/a;->setMaxTotalLocRequestTimeMs(J)V

    :cond_4
    return-void
.end method

.method protected a()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected b()J
    .locals 4

    const-wide/32 v0, 0xea60

    iget-wide v2, p0, Lcom/bytedance/apm/battery/a;->f:J

    mul-long v2, v2, v0

    return-wide v2
.end method

.method public getBatteryStatsMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/battery/stats/h;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/battery/a;->c:Ljava/util/Map;

    return-object v0
.end method

.method public isEnableTrace()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/battery/a;->g:Z

    return v0
.end method

.method public onBackground(Landroid/app/Activity;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/bytedance/apm/perf/a;->onBackground(Landroid/app/Activity;)V

    invoke-direct {p0}, Lcom/bytedance/apm/battery/a;->h()V

    return-void
.end method

.method public onFront(Landroid/app/Activity;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/bytedance/apm/perf/a;->onFront(Landroid/app/Activity;)V

    invoke-direct {p0}, Lcom/bytedance/apm/battery/a;->g()V

    return-void
.end method

.method public onInit()V
    .locals 7

    const-string v0, "power"

    const-string v1, "alarm"

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x15

    if-lt v2, v3, :cond_3

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-le v2, v3, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/apm/core/ActivityLifeObserver;->isForeground()Z

    move-result v2

    iput-boolean v2, p0, Lcom/bytedance/apm/battery/a;->e:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/bytedance/apm/battery/a;->d:J

    new-instance v2, Lcom/bytedance/apm/battery/stats/d;

    invoke-direct {v2}, Lcom/bytedance/apm/battery/stats/d;-><init>()V

    new-instance v3, Lcom/bytedance/apm/battery/stats/g;

    invoke-direct {v3}, Lcom/bytedance/apm/battery/stats/g;-><init>()V

    :try_start_0
    new-instance v4, Lcom/bytedance/apm/battery/hook/b;

    invoke-direct {v4}, Lcom/bytedance/apm/battery/hook/b;-><init>()V

    invoke-virtual {v4, v1, v2}, Lcom/bytedance/apm/battery/hook/b;->addHook(Ljava/lang/String;Lcom/bytedance/apm/battery/hook/d;)V

    invoke-virtual {v4, v0, v3}, Lcom/bytedance/apm/battery/hook/b;->addHook(Ljava/lang/String;Lcom/bytedance/apm/battery/hook/d;)V

    invoke-virtual {v4}, Lcom/bytedance/apm/battery/hook/b;->hookService()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    new-instance v4, Lcom/bytedance/apm/battery/stats/e;

    invoke-direct {v4}, Lcom/bytedance/apm/battery/stats/e;-><init>()V

    new-instance v5, Lcom/bytedance/apm/battery/stats/f;

    invoke-direct {v5}, Lcom/bytedance/apm/battery/stats/f;-><init>()V

    iget-object v6, p0, Lcom/bytedance/apm/battery/a;->c:Ljava/util/Map;

    invoke-interface {v6, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/bytedance/apm/battery/a;->c:Ljava/util/Map;

    const-string v2, "cpu_active_time"

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/bytedance/apm/battery/a;->c:Ljava/util/Map;

    const-string v2, "traffic"

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/bytedance/apm/battery/a;->c:Ljava/util/Map;

    invoke-interface {v1, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/thread/b;->addTimeTask(Lcom/bytedance/apm/thread/b$b;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/apm/battery/a;->e()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/apm/battery/internal/a;->getInstance()Lcom/bytedance/apm/battery/internal/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/battery/internal/a;->handleReportAndHandleCache()V

    :cond_1
    return-void

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "hook failed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {v1, v2}, Lcom/bytedance/apm/logging/e;->e(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_2
    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/core/ActivityLifeObserver;->unregister(Lcom/bytedance/services/apm/api/IActivityLifeObserver;)V

    const-class v0, Lcom/bytedance/services/slardar/config/IConfigManager;

    invoke-static {v0}, Lcom/bytedance/news/common/service/manager/e;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/services/slardar/config/IConfigManager;

    invoke-interface {v0, p0}, Lcom/bytedance/services/slardar/config/IConfigManager;->unregisterConfigListener(Lcom/bytedance/services/slardar/config/a;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public onReady()V
    .locals 1

    invoke-super {p0}, Lcom/bytedance/apm/perf/a;->onReady()V

    invoke-static {}, Lcom/bytedance/apm/battery/internal/a;->getInstance()Lcom/bytedance/apm/battery/internal/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/battery/internal/a;->handleReportAndHandleCache()V

    return-void
.end method

.method public onStart()V
    .locals 4

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onTimer record, current is background? : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/apm/core/ActivityLifeObserver;->isForeground()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/apm/battery/a;->i()V

    iget-object v0, p0, Lcom/bytedance/apm/battery/a;->c:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/battery/stats/h;

    invoke-interface {v1}, Lcom/bytedance/apm/battery/stats/h;->onTimer()V

    goto :goto_0

    :cond_1
    return-void
.end method
