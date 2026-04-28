.class public Lcom/bytedance/apm/perf/traffic/d;
.super Ljava/lang/Object;
.source "LruKhighFreqHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/perf/traffic/d$a;
    }
.end annotation


# instance fields
.field private a:I

.field public highFreqThreshold:I

.field public history:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/traffic/i;",
            ">;"
        }
    .end annotation
.end field

.field public historyFreqThreshold:I

.field public historyLimitSize:I

.field public intervalStartTs:J

.field public storeLimitSize:I

.field public usageStore:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/traffic/i;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x32

    iput v0, p0, Lcom/bytedance/apm/perf/traffic/d;->historyLimitSize:I

    const/16 v1, 0x14

    iput v1, p0, Lcom/bytedance/apm/perf/traffic/d;->storeLimitSize:I

    iput v0, p0, Lcom/bytedance/apm/perf/traffic/d;->highFreqThreshold:I

    div-int/lit8 v0, v0, 0x2

    const/4 v1, 0x3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/bytedance/apm/perf/traffic/d;->historyFreqThreshold:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/apm/perf/traffic/d;->a:I

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/perf/traffic/d;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/d$a;->a()Lcom/bytedance/apm/perf/traffic/d;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public declared-synchronized add(JLjava/lang/String;Ljava/lang/String;)V
    .locals 10

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/d;->usageStore:Ljava/util/Map;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/perf/traffic/d;->usageStore:Ljava/util/Map;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/d;->usageStore:Ljava/util/Map;

    invoke-interface {v0, p3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/bytedance/apm/perf/traffic/d;->usageStore:Ljava/util/Map;

    invoke-interface {p1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/apm/perf/traffic/i;

    iget p2, p1, Lcom/bytedance/apm/perf/traffic/i;->requestCount:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p1, Lcom/bytedance/apm/perf/traffic/i;->requestCount:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    iput-wide p2, p1, Lcom/bytedance/apm/perf/traffic/i;->requestTs:J

    iget p2, p1, Lcom/bytedance/apm/perf/traffic/i;->requestCount:I

    iget p3, p0, Lcom/bytedance/apm/perf/traffic/d;->a:I

    if-le p2, p3, :cond_a

    iget p1, p1, Lcom/bytedance/apm/perf/traffic/i;->requestCount:I

    iput p1, p0, Lcom/bytedance/apm/perf/traffic/d;->a:I

    goto/16 :goto_2

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/d;->history:Ljava/util/Map;

    if-eqz v0, :cond_9

    invoke-interface {v0, p3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-wide v1, 0x7fffffffffffffffL

    const/4 v3, 0x0

    if-eqz v0, :cond_5

    iget-object p1, p0, Lcom/bytedance/apm/perf/traffic/d;->history:Ljava/util/Map;

    invoke-interface {p1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/apm/perf/traffic/i;

    iget p2, p1, Lcom/bytedance/apm/perf/traffic/i;->requestCount:I

    add-int/lit8 p4, p2, 0x1

    iput p4, p1, Lcom/bytedance/apm/perf/traffic/i;->requestCount:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, p1, Lcom/bytedance/apm/perf/traffic/i;->requestTs:J

    iget p4, p0, Lcom/bytedance/apm/perf/traffic/d;->historyFreqThreshold:I

    if-le p2, p4, :cond_a

    iget-object p2, p0, Lcom/bytedance/apm/perf/traffic/d;->history:Ljava/util/Map;

    invoke-interface {p2, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lcom/bytedance/apm/perf/traffic/d;->usageStore:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result p2

    iget p4, p0, Lcom/bytedance/apm/perf/traffic/d;->storeLimitSize:I

    if-lt p2, p4, :cond_4

    iget-wide v4, p0, Lcom/bytedance/apm/perf/traffic/d;->intervalStartTs:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/bytedance/apm/perf/traffic/d;->intervalStartTs:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x2

    div-long/2addr v6, v8

    add-long/2addr v4, v6

    iget-object p2, p0, Lcom/bytedance/apm/perf/traffic/d;->usageStore:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/util/Map$Entry;

    invoke-interface {p4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/perf/traffic/i;

    iget-wide v6, v0, Lcom/bytedance/apm/perf/traffic/i;->requestTs:J

    cmp-long v0, v6, v4

    if-gez v0, :cond_2

    invoke-interface {p4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/perf/traffic/i;

    iget v0, v0, Lcom/bytedance/apm/perf/traffic/i;->requestCount:I

    int-to-long v6, v0

    cmp-long v0, v6, v1

    if-gez v0, :cond_2

    invoke-interface {p4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/perf/traffic/i;

    iget v0, v0, Lcom/bytedance/apm/perf/traffic/i;->requestCount:I

    int-to-long v0, v0

    invoke-interface {p4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/bytedance/apm/perf/traffic/i;

    iget-object p4, p4, Lcom/bytedance/apm/perf/traffic/i;->path:Ljava/lang/String;

    move-object v3, p4

    move-wide v1, v0

    goto :goto_0

    :cond_3
    if-eqz v3, :cond_4

    iget-object p2, p0, Lcom/bytedance/apm/perf/traffic/d;->usageStore:Ljava/util/Map;

    invoke-interface {p2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    iget-object p2, p0, Lcom/bytedance/apm/perf/traffic/d;->usageStore:Ljava/util/Map;

    invoke-interface {p2, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_5
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/d;->history:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    iget v4, p0, Lcom/bytedance/apm/perf/traffic/d;->historyLimitSize:I

    if-lt v0, v4, :cond_8

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/d;->history:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bytedance/apm/perf/traffic/i;

    iget-wide v5, v5, Lcom/bytedance/apm/perf/traffic/i;->requestTs:J

    cmp-long v7, v5, v1

    if-gez v7, :cond_6

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/perf/traffic/i;

    iget-wide v1, v1, Lcom/bytedance/apm/perf/traffic/i;->requestTs:J

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm/perf/traffic/i;

    iget-object v3, v3, Lcom/bytedance/apm/perf/traffic/i;->path:Ljava/lang/String;

    goto :goto_1

    :cond_7
    if-eqz v3, :cond_8

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/d;->history:Ljava/util/Map;

    invoke-interface {v0, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    new-instance v0, Lcom/bytedance/apm/perf/traffic/i;

    invoke-direct {v0, p3, p1, p2, p4}, Lcom/bytedance/apm/perf/traffic/i;-><init>(Ljava/lang/String;JLjava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/apm/perf/traffic/d;->history:Ljava/util/Map;

    invoke-interface {p1, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_9
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/perf/traffic/d;->history:Ljava/util/Map;

    new-instance v1, Lcom/bytedance/apm/perf/traffic/i;

    invoke-direct {v1, p3, p1, p2, p4}, Lcom/bytedance/apm/perf/traffic/i;-><init>(Ljava/lang/String;JLjava/lang/String;)V

    invoke-interface {v0, p3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_a
    :goto_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method public clear()V
    .locals 2

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/d;->intervalStartTs:J

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/apm/perf/traffic/d;->a:I

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/d;->history:Ljava/util/Map;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iput-object v1, p0, Lcom/bytedance/apm/perf/traffic/d;->history:Ljava/util/Map;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/d;->usageStore:Ljava/util/Map;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iput-object v1, p0, Lcom/bytedance/apm/perf/traffic/d;->usageStore:Ljava/util/Map;

    :cond_1
    return-void
.end method

.method public declared-synchronized getHighFreqMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/traffic/i;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/d;->usageStore:Ljava/util/Map;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getMaxFreq()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/perf/traffic/d;->a:I

    return v0
.end method

.method public start()V
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/perf/traffic/d;->intervalStartTs:J

    return-void
.end method
