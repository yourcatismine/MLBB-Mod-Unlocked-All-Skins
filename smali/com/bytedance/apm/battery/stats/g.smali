.class public Lcom/bytedance/apm/battery/stats/g;
.super Lcom/bytedance/apm/battery/stats/a;
.source "BatteryWakeLockStatsImpl.java"

# interfaces
.implements Lcom/bytedance/apm/battery/hook/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bytedance/apm/battery/stats/a<",
        "Lcom/bytedance/apm/battery/stats/info/d;",
        ">;",
        "Lcom/bytedance/apm/battery/hook/d;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "power"

    invoke-direct {p0, v0}, Lcom/bytedance/apm/battery/stats/a;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private a([Ljava/lang/Object;)V
    .locals 4

    invoke-virtual {p0}, Lcom/bytedance/apm/battery/stats/g;->a()V

    invoke-static {}, Lcom/bytedance/apm/battery/a;->getInstance()Lcom/bytedance/apm/battery/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/battery/a;->isEnableTrace()Z

    move-result v0

    if-eqz v0, :cond_4

    array-length v0, p1

    const/4 v1, 0x6

    if-gt v0, v1, :cond_4

    array-length v0, p1

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 v0, 0x0

    aget-object v0, p1, v0

    if-eqz v0, :cond_4

    instance-of v1, v0, Landroid/os/IBinder;

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    iget-object v1, p0, Lcom/bytedance/apm/battery/stats/g;->c:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Lcom/bytedance/apm/battery/stats/info/d;

    invoke-direct {v1}, Lcom/bytedance/apm/battery/stats/info/d;-><init>()V

    const/4 v2, 0x1

    aget-object v2, p1, v2

    if-eqz v2, :cond_1

    instance-of v3, v2, Ljava/lang/Integer;

    if-eqz v3, :cond_1

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, v1, Lcom/bytedance/apm/battery/stats/info/d;->flags:I

    const/4 v2, 0x2

    aget-object p1, p1, v2

    if-eqz p1, :cond_1

    instance-of v2, p1, Ljava/lang/String;

    if-eqz v2, :cond_1

    check-cast p1, Ljava/lang/String;

    iput-object p1, v1, Lcom/bytedance/apm/battery/stats/info/d;->tag:Ljava/lang/String;

    const-wide/16 v2, -0x1

    iput-wide v2, v1, Lcom/bytedance/apm/battery/stats/info/d;->endTime:J

    goto :goto_0

    :cond_1
    return-void

    :cond_2
    iget-object p1, p0, Lcom/bytedance/apm/battery/stats/g;->c:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Lcom/bytedance/apm/battery/stats/info/d;

    if-nez v1, :cond_3

    return-void

    :cond_3
    :goto_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    iput-object p1, v1, Lcom/bytedance/apm/battery/stats/info/d;->elements:[Ljava/lang/StackTraceElement;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/bytedance/apm/battery/stats/info/d;->threadName:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/bytedance/apm/battery/stats/info/d;->startTime:J

    iget-object p1, p0, Lcom/bytedance/apm/battery/stats/g;->c:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    nop

    :cond_4
    :goto_1
    return-void
.end method

.method private b([Ljava/lang/Object;)V
    .locals 3

    invoke-virtual {p0}, Lcom/bytedance/apm/battery/stats/g;->b()V

    invoke-static {}, Lcom/bytedance/apm/battery/a;->getInstance()Lcom/bytedance/apm/battery/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/battery/a;->isEnableTrace()Z

    move-result v0

    if-eqz v0, :cond_1

    array-length v0, p1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    aget-object p1, p1, v0

    if-eqz p1, :cond_1

    instance-of v0, p1, Landroid/os/IBinder;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    iget-object v0, p0, Lcom/bytedance/apm/battery/stats/g;->c:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/battery/stats/info/d;

    if-eqz v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/bytedance/apm/battery/stats/info/d;->endTime:J

    iget-object v1, p0, Lcom/bytedance/apm/battery/stats/g;->c:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    nop

    :cond_1
    return-void
.end method


# virtual methods
.method protected a(DD)V
    .locals 5

    const-string v0, "battery_trace"

    invoke-static {}, Lcom/bytedance/apm/battery/config/a;->getMaxTotalWakeLockHoldTimeMs()J

    move-result-wide v1

    long-to-double v1, v1

    cmpl-double v3, p1, v1

    if-ltz v3, :cond_0

    const/16 v1, 0x11

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {}, Lcom/bytedance/apm/battery/config/a;->getMaxTotalWakeLockAcquireCount()J

    move-result-wide v2

    long-to-double v2, v2

    cmpl-double v4, p3, v2

    if-ltz v4, :cond_1

    or-int/lit8 v1, v1, 0x12

    :cond_1
    if-nez v1, :cond_2

    return-void

    :cond_2
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "issue_type"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "total_hold_time"

    invoke-virtual {v1, v3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "total_acquire_count"

    invoke-virtual {p1, p2, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/bytedance/apm/battery/stats/g;->c:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/bytedance/apm/battery/stats/g;->c:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result p1

    if-lez p1, :cond_4

    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    iget-object p2, p0, Lcom/bytedance/apm/battery/stats/g;->c:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/bytedance/apm/battery/stats/info/d;

    invoke-virtual {p3}, Lcom/bytedance/apm/battery/stats/info/d;->toJson()Lorg/json/JSONObject;

    move-result-object p3

    invoke-virtual {p1, p3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1

    :cond_3
    const-string p2, "detail"

    invoke-virtual {v2, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    invoke-static {v2, v0}, Lcom/bytedance/apm/perf/b;->wrapPerfException(Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object p1

    new-instance p2, Lcom/bytedance/apm/data/type/d;

    invoke-direct {p2, v0, v2}, Lcom/bytedance/apm/data/type/d;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {p1, p2}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method protected bridge synthetic a(Lcom/bytedance/apm/battery/stats/info/b;J)V
    .locals 0

    check-cast p1, Lcom/bytedance/apm/battery/stats/info/d;

    invoke-virtual {p0, p1, p2, p3}, Lcom/bytedance/apm/battery/stats/g;->a(Lcom/bytedance/apm/battery/stats/info/d;J)V

    return-void
.end method

.method protected a(Lcom/bytedance/apm/battery/stats/info/d;J)V
    .locals 4

    const-string v0, "battery_trace"

    invoke-static {}, Lcom/bytedance/apm/battery/config/a;->getMaxSingleWakeLockHoldTimeMs()J

    move-result-wide v1

    cmp-long v3, p2, v1

    if-gez v3, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "event_type"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "issue_type"

    const/16 v3, 0x10

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "single_hold_time"

    invoke-virtual {v2, v3, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p2

    const-string/jumbo p3, "wake_lock_info"

    invoke-virtual {p1}, Lcom/bytedance/apm/battery/stats/info/d;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {v1, v0}, Lcom/bytedance/apm/perf/b;->wrapPerfException(Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object p1

    new-instance p2, Lcom/bytedance/apm/data/type/d;

    invoke-direct {p2, v0, v1}, Lcom/bytedance/apm/data/type/d;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {p1, p2}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public getInterfaceName()Ljava/lang/String;
    .locals 1

    const-string v0, "android.os.IPowerManager"

    return-object v0
.end method

.method public declared-synchronized invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)V
    .locals 0

    monitor-enter p0

    :try_start_0
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "acquireWakeLock"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-direct {p0, p3}, Lcom/bytedance/apm/battery/stats/g;->a([Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    const-string p2, "releaseWakeLock"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0, p3}, Lcom/bytedance/apm/battery/stats/g;->b([Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    :catch_0
    :cond_1
    :goto_0
    monitor-exit p0

    return-void
.end method

.method public updateStatsRet(Lcom/bytedance/apm/battery/internal/b;Lcom/bytedance/apm/entity/b;)V
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/apm/battery/stats/g;->getType()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p2, Lcom/bytedance/apm/entity/b;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Lcom/bytedance/apm/entity/b;->isFront()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/bytedance/apm/entity/b;->getAccumulation()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm/battery/internal/b;->addFrontWakeLockMs(J)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/bytedance/apm/entity/b;->getAccumulation()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm/battery/internal/b;->addBackWakeLockMs(J)V

    :cond_1
    :goto_0
    return-void
.end method
