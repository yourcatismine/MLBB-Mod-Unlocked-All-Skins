.class public Lcom/bytedance/apm/battery/stats/d;
.super Lcom/bytedance/apm/battery/stats/c;
.source "BatteryAlarmStatsImpl.java"

# interfaces
.implements Lcom/bytedance/apm/battery/hook/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bytedance/apm/battery/stats/c<",
        "Lcom/bytedance/apm/battery/stats/info/a;",
        ">;",
        "Lcom/bytedance/apm/battery/hook/d;"
    }
.end annotation


# instance fields
.field private d:[I

.field private e:I

.field private f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private g:I

.field private final h:Ljava/lang/Object;

.field private final i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "alarm"

    invoke-direct {p0, v0}, Lcom/bytedance/apm/battery/stats/c;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/battery/stats/d;->f:Ljava/util/List;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/battery/stats/d;->h:Ljava/lang/Object;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/battery/stats/d;->i:Ljava/util/List;

    return-void
.end method

.method private a()V
    .locals 15

    const-string v0, "battery_trace"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v3, p0, Lcom/bytedance/apm/battery/stats/d;->d:[I

    const/4 v4, 0x0

    aget v5, v3, v4

    int-to-double v5, v5

    const/4 v7, 0x1

    aget v3, v3, v7

    int-to-double v7, v3

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v5, v7

    iget-wide v7, p0, Lcom/bytedance/apm/battery/stats/d;->a:J

    sub-long v7, v1, v7

    long-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v5, v7

    const-wide v7, 0x40ed4c0000000000L    # 60000.0

    mul-double v5, v5, v7

    const-wide/high16 v9, 0x4024000000000000L    # 10.0

    mul-double v5, v5, v9

    iget v3, p0, Lcom/bytedance/apm/battery/stats/d;->e:I

    int-to-double v11, v3

    iget-wide v13, p0, Lcom/bytedance/apm/battery/stats/d;->a:J

    sub-long/2addr v1, v13

    long-to-double v1, v1

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v11, v1

    mul-double v11, v11, v7

    mul-double v11, v11, v9

    invoke-static {}, Lcom/bytedance/apm/battery/config/a;->getMaxWakeUpAlarmInvokeCount()I

    move-result v1

    int-to-double v1, v1

    cmpl-double v3, v5, v1

    if-ltz v3, :cond_0

    const/16 v4, 0x31

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/battery/config/a;->getMaxNormalAlarmInvokeCount()I

    move-result v1

    int-to-double v1, v1

    cmpl-double v3, v11, v1

    if-ltz v3, :cond_1

    or-int/lit8 v4, v4, 0x32

    :cond_1
    if-nez v4, :cond_2

    return-void

    :cond_2
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "issue_type"

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    const-string/jumbo v3, "wake_up_count"

    invoke-virtual {v2, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "normal_count"

    invoke-virtual {v2, v3, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/bytedance/apm/battery/stats/d;->c:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/bytedance/apm/battery/stats/d;->c:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v2

    if-lez v2, :cond_4

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    iget-object v3, p0, Lcom/bytedance/apm/battery/stats/d;->c:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/apm/battery/stats/info/a;

    invoke-virtual {v4}, Lcom/bytedance/apm/battery/stats/info/a;->toJson()Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_3
    const-string v3, "detail"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    invoke-static {v1, v0}, Lcom/bytedance/apm/perf/b;->wrapPerfException(Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v2

    new-instance v3, Lcom/bytedance/apm/data/type/d;

    invoke-direct {v3, v0, v1}, Lcom/bytedance/apm/data/type/d;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v2, v3}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private a([II)V
    .locals 11

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-boolean v0, p0, Lcom/bytedance/apm/battery/stats/d;->b:Z

    const/4 v1, 0x0

    const/4 v9, 0x1

    if-eqz v0, :cond_0

    rem-int/lit8 v0, p2, 0x2

    if-eqz v0, :cond_1

    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/apm/battery/stats/d;->b:Z

    if-nez v0, :cond_2

    rem-int/lit8 p2, p2, 0x2

    if-ne p2, v9, :cond_2

    :cond_1
    invoke-static {}, Lcom/bytedance/apm/battery/internal/a;->getInstance()Lcom/bytedance/apm/battery/internal/a;

    move-result-object p2

    new-instance v10, Lcom/bytedance/apm/entity/b;

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/bytedance/apm/battery/stats/d;->getType()Ljava/lang/String;

    move-result-object v4

    aget v0, p1, v1

    int-to-long v5, v0

    move-object v0, v10

    move v1, v2

    move-wide v2, v7

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm/entity/b;-><init>(ZJLjava/lang/String;J)V

    invoke-virtual {p2, v10}, Lcom/bytedance/apm/battery/internal/a;->record(Lcom/bytedance/apm/entity/b;)V

    invoke-static {}, Lcom/bytedance/apm/battery/internal/a;->getInstance()Lcom/bytedance/apm/battery/internal/a;

    move-result-object p2

    new-instance v10, Lcom/bytedance/apm/entity/b;

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcom/bytedance/apm/battery/stats/d;->getType()Ljava/lang/String;

    move-result-object v4

    aget p1, p1, v9

    int-to-long v5, p1

    move-object v0, v10

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm/entity/b;-><init>(ZJLjava/lang/String;J)V

    invoke-virtual {p2, v10}, Lcom/bytedance/apm/battery/internal/a;->record(Lcom/bytedance/apm/entity/b;)V

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/bytedance/apm/battery/internal/a;->getInstance()Lcom/bytedance/apm/battery/internal/a;

    move-result-object p2

    new-instance v10, Lcom/bytedance/apm/entity/b;

    const/4 v2, 0x1

    invoke-virtual {p0}, Lcom/bytedance/apm/battery/stats/d;->getType()Ljava/lang/String;

    move-result-object v4

    aget v0, p1, v1

    int-to-long v5, v0

    move-object v0, v10

    move v1, v2

    move-wide v2, v7

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm/entity/b;-><init>(ZJLjava/lang/String;J)V

    invoke-virtual {p2, v10}, Lcom/bytedance/apm/battery/internal/a;->record(Lcom/bytedance/apm/entity/b;)V

    invoke-static {}, Lcom/bytedance/apm/battery/internal/a;->getInstance()Lcom/bytedance/apm/battery/internal/a;

    move-result-object p2

    new-instance v10, Lcom/bytedance/apm/entity/b;

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/bytedance/apm/battery/stats/d;->getType()Ljava/lang/String;

    move-result-object v4

    aget p1, p1, v9

    int-to-long v5, p1

    move-object v0, v10

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm/entity/b;-><init>(ZJLjava/lang/String;J)V

    invoke-virtual {p2, v10}, Lcom/bytedance/apm/battery/internal/a;->record(Lcom/bytedance/apm/entity/b;)V

    :goto_0
    return-void
.end method

.method private a([Ljava/lang/Object;)V
    .locals 9

    new-instance v0, Lcom/bytedance/apm/battery/stats/info/a;

    invoke-direct {v0}, Lcom/bytedance/apm/battery/stats/info/a;-><init>()V

    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, -0x1

    :goto_0
    if-ge v2, v1, :cond_5

    aget-object v7, p1, v2

    instance-of v8, v7, Ljava/lang/Integer;

    if-eqz v8, :cond_0

    if-nez v4, :cond_0

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iput v4, v0, Lcom/bytedance/apm/battery/stats/info/a;->type:I

    const/4 v4, 0x1

    goto :goto_2

    :cond_0
    instance-of v8, v7, Ljava/lang/Long;

    if-eqz v8, :cond_3

    if-nez v5, :cond_1

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, v0, Lcom/bytedance/apm/battery/stats/info/a;->startTime:J

    invoke-virtual {v0}, Lcom/bytedance/apm/battery/stats/info/a;->getUTCTriggerAtMillis()J

    move-result-wide v7

    iput-wide v7, v0, Lcom/bytedance/apm/battery/stats/info/a;->startTime:J

    goto :goto_1

    :cond_1
    const/4 v8, 0x2

    if-ne v5, v8, :cond_2

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, v0, Lcom/bytedance/apm/battery/stats/info/a;->interval:J

    :cond_2
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_3
    instance-of v8, v7, Landroid/app/PendingIntent;

    if-eqz v8, :cond_4

    check-cast v7, Landroid/app/PendingIntent;

    invoke-static {v7}, Lcom/bytedance/apm/util/k;->parsePendingIntent(Landroid/app/PendingIntent;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v0, Lcom/bytedance/apm/battery/stats/info/a;->intentInfo:Ljava/lang/String;

    invoke-virtual {v7}, Landroid/app/PendingIntent;->hashCode()I

    move-result v6

    :cond_4
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    if-eq v6, v3, :cond_8

    iget-wide v1, v0, Lcom/bytedance/apm/battery/stats/info/a;->interval:J

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-nez p1, :cond_6

    iget-wide v1, v0, Lcom/bytedance/apm/battery/stats/info/a;->startTime:J

    goto :goto_3

    :cond_6
    const-wide/16 v1, -0x1

    :goto_3
    iput-wide v1, v0, Lcom/bytedance/apm/battery/stats/info/a;->endTime:J

    invoke-static {}, Lcom/bytedance/apm/battery/a;->getInstance()Lcom/bytedance/apm/battery/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/apm/battery/a;->isEnableTrace()Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/bytedance/apm/battery/stats/info/a;->threadName:Ljava/lang/String;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    iput-object p1, v0, Lcom/bytedance/apm/battery/stats/info/a;->elements:[Ljava/lang/StackTraceElement;

    :cond_7
    iget-object p1, p0, Lcom/bytedance/apm/battery/stats/d;->c:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    return-void
.end method

.method private b([Ljava/lang/Object;)V
    .locals 6

    const/4 v0, 0x0

    aget-object p1, p1, v0

    if-eqz p1, :cond_0

    instance-of v0, p1, Landroid/app/PendingIntent;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/stats/d;->c:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/battery/stats/info/a;

    if-eqz v0, :cond_1

    iget-wide v1, v0, Lcom/bytedance/apm/battery/stats/info/a;->interval:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/bytedance/apm/battery/stats/info/a;->endTime:J

    iget-object v1, p0, Lcom/bytedance/apm/battery/stats/d;->c:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method


# virtual methods
.method protected a(JJ)V
    .locals 3

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/apm/battery/stats/d;->e:I

    const/4 v1, 0x2

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/bytedance/apm/battery/stats/d;->d:[I

    iget-object v1, p0, Lcom/bytedance/apm/battery/stats/d;->i:Ljava/util/List;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/bytedance/apm/battery/stats/d;->h:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    iget-object p2, p0, Lcom/bytedance/apm/battery/stats/d;->i:Ljava/util/List;

    iget-object v1, p0, Lcom/bytedance/apm/battery/stats/d;->f:Ljava/util/List;

    invoke-interface {p2, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object p2, p0, Lcom/bytedance/apm/battery/stats/d;->f:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->clear()V

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, p0, Lcom/bytedance/apm/battery/stats/d;->i:Ljava/util/List;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    iput p1, p0, Lcom/bytedance/apm/battery/stats/d;->g:I

    :goto_0
    iget p2, p0, Lcom/bytedance/apm/battery/stats/d;->g:I

    iget-object p3, p0, Lcom/bytedance/apm/battery/stats/d;->i:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-ge p2, p3, :cond_0

    iget-object p2, p0, Lcom/bytedance/apm/battery/stats/d;->i:Ljava/util/List;

    iget p3, p0, Lcom/bytedance/apm/battery/stats/d;->g:I

    sub-int/2addr p3, p1

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    iget-object p4, p0, Lcom/bytedance/apm/battery/stats/d;->i:Ljava/util/List;

    iget v1, p0, Lcom/bytedance/apm/battery/stats/d;->g:I

    invoke-interface {p4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Long;

    invoke-virtual {p4}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-super {p0, p2, p3, v1, v2}, Lcom/bytedance/apm/battery/stats/c;->a(JJ)V

    iget p2, p0, Lcom/bytedance/apm/battery/stats/d;->g:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/bytedance/apm/battery/stats/d;->g:I

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/bytedance/apm/battery/stats/d;->d:[I

    aget p3, p2, v0

    aget p1, p2, p1

    add-int/2addr p3, p1

    if-eqz p3, :cond_1

    iget-object p1, p0, Lcom/bytedance/apm/battery/stats/d;->i:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-direct {p0, p2, p1}, Lcom/bytedance/apm/battery/stats/d;->a([II)V

    :cond_1
    iget-object p1, p0, Lcom/bytedance/apm/battery/stats/d;->i:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    invoke-direct {p0}, Lcom/bytedance/apm/battery/stats/d;->a()V

    return-void

    :catchall_0
    move-exception p2

    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :goto_1
    throw p2

    :goto_2
    goto :goto_1
.end method

.method protected a(Lcom/bytedance/apm/battery/stats/info/a;JJ)V
    .locals 8

    iget-wide v0, p1, Lcom/bytedance/apm/battery/stats/info/a;->interval:J

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_1

    iget-wide v0, p1, Lcom/bytedance/apm/battery/stats/info/a;->startTime:J

    cmp-long v3, p2, v0

    if-gtz v3, :cond_0

    iget-wide p2, p1, Lcom/bytedance/apm/battery/stats/info/a;->startTime:J

    cmp-long v0, p2, p4

    if-gtz v0, :cond_0

    goto :goto_1

    :cond_0
    return-void

    :cond_1
    iget-wide v0, p1, Lcom/bytedance/apm/battery/stats/info/a;->startTime:J

    cmp-long v5, v0, p2

    if-gez v5, :cond_2

    iget-wide v0, p1, Lcom/bytedance/apm/battery/stats/info/a;->interval:J

    add-long/2addr v0, p2

    iget-wide v5, p1, Lcom/bytedance/apm/battery/stats/info/a;->startTime:J

    sub-long/2addr p2, v5

    iget-wide v5, p1, Lcom/bytedance/apm/battery/stats/info/a;->interval:J

    rem-long/2addr p2, v5

    sub-long/2addr v0, p2

    :cond_2
    iget-wide p2, p1, Lcom/bytedance/apm/battery/stats/info/a;->endTime:J

    cmp-long v5, p2, p4

    if-gtz v5, :cond_4

    iget-wide v5, p1, Lcom/bytedance/apm/battery/stats/info/a;->endTime:J

    cmp-long v7, v5, v3

    if-gtz v7, :cond_3

    goto :goto_0

    :cond_3
    move-wide p4, p2

    :cond_4
    :goto_0
    sub-long/2addr p4, v0

    cmp-long p2, p4, v3

    if-lez p2, :cond_6

    iget-wide p2, p1, Lcom/bytedance/apm/battery/stats/info/a;->interval:J

    div-long/2addr p4, p2

    long-to-int p2, p4

    add-int/2addr v2, p2

    :goto_1
    invoke-virtual {p1}, Lcom/bytedance/apm/battery/stats/info/a;->isWakeUpAlarm()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/bytedance/apm/battery/stats/d;->d:[I

    iget p2, p0, Lcom/bytedance/apm/battery/stats/d;->g:I

    rem-int/lit8 p2, p2, 0x2

    aget p3, p1, p2

    add-int/2addr p3, v2

    aput p3, p1, p2

    goto :goto_2

    :cond_5
    iget p1, p0, Lcom/bytedance/apm/battery/stats/d;->e:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/bytedance/apm/battery/stats/d;->e:I

    :cond_6
    :goto_2
    return-void
.end method

.method protected bridge synthetic a(Lcom/bytedance/apm/battery/stats/info/b;JJ)V
    .locals 0

    check-cast p1, Lcom/bytedance/apm/battery/stats/info/a;

    invoke-virtual/range {p0 .. p5}, Lcom/bytedance/apm/battery/stats/d;->a(Lcom/bytedance/apm/battery/stats/info/a;JJ)V

    return-void
.end method

.method public getInterfaceName()Ljava/lang/String;
    .locals 1

    const-string v0, "android.app.IAlarmManager"

    return-object v0
.end method

.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)V
    .locals 0

    :try_start_0
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "set"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-direct {p0, p3}, Lcom/bytedance/apm/battery/stats/d;->a([Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    const-string p2, "remove"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0, p3}, Lcom/bytedance/apm/battery/stats/d;->b([Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method

.method public onBack()V
    .locals 4

    invoke-super {p0}, Lcom/bytedance/apm/battery/stats/c;->onBack()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/apm/battery/stats/d;->h:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v3, p0, Lcom/bytedance/apm/battery/stats/d;->f:Ljava/util/List;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    monitor-exit v2

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public onFront()V
    .locals 4

    invoke-super {p0}, Lcom/bytedance/apm/battery/stats/c;->onFront()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/apm/battery/stats/d;->h:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v3, p0, Lcom/bytedance/apm/battery/stats/d;->f:Ljava/util/List;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    monitor-exit v2

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public updateStatsRet(Lcom/bytedance/apm/battery/internal/b;Lcom/bytedance/apm/entity/b;)V
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/apm/battery/stats/d;->getType()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p2, Lcom/bytedance/apm/entity/b;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p2}, Lcom/bytedance/apm/entity/b;->isBack()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Lcom/bytedance/apm/entity/b;->getAccumulation()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm/battery/internal/b;->addBackWakeUpAlarmCount(J)V

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Lcom/bytedance/apm/entity/b;->getAccumulation()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm/battery/internal/b;->addFrontWakeUpAlarmCount(J)V

    :goto_0
    return-void
.end method
