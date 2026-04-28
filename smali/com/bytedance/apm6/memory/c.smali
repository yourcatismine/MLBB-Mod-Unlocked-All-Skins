.class public Lcom/bytedance/apm6/memory/c;
.super Ljava/lang/Object;
.source "MemoryCollector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm6/memory/c$a;,
        Lcom/bytedance/apm6/memory/c$b;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "c"

.field private static final b:J = 0x7530L


# instance fields
.field private volatile c:Z

.field private volatile d:Lcom/bytedance/apm/listener/c;

.field private e:Lcom/bytedance/apm6/memory/config/a;

.field private f:Lcom/bytedance/apm6/util/timetask/a;

.field private volatile g:Z

.field private h:J

.field private i:Lcom/bytedance/apm6/memory/c$b;

.field private j:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private k:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/memory/listener/a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm6/memory/c;->h:J

    new-instance v0, Lcom/bytedance/apm6/memory/c$b;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/bytedance/apm6/memory/c$b;-><init>(Lcom/bytedance/apm6/memory/c;Lcom/bytedance/apm6/memory/c$1;)V

    iput-object v0, p0, Lcom/bytedance/apm6/memory/c;->i:Lcom/bytedance/apm6/memory/c$b;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm6/memory/c;->k:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm6/memory/c$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/memory/c;-><init>()V

    return-void
.end method

.method private declared-synchronized a()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm6/memory/c;->g:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm6/memory/c;->g:Z

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "APM-Memory"

    const-string v1, "start"

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/apm6/memory/c;->d()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static synthetic a(Lcom/bytedance/apm6/memory/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/memory/c;->c()V

    return-void
.end method

.method private a(Lcom/bytedance/apm6/monitor/c;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lcom/bytedance/apm6/monitor/b;->record(Lcom/bytedance/apm6/monitor/c;)V

    return-void
.end method

.method private declared-synchronized b()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm6/memory/c;->g:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm6/memory/c;->g:Z

    invoke-direct {p0}, Lcom/bytedance/apm6/memory/c;->e()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static synthetic b(Lcom/bytedance/apm6/memory/c;)Z
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/memory/c;->f()Z

    move-result p0

    return p0
.end method

.method private c()V
    .locals 7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/bytedance/apm6/memory/e;->getInstance()Lcom/bytedance/apm6/memory/e;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/apm6/memory/c;->e:Lcom/bytedance/apm6/memory/config/a;

    invoke-virtual {v2, v3}, Lcom/bytedance/apm6/memory/e;->a(Lcom/bytedance/apm6/memory/config/a;)Lcom/bytedance/apm6/memory/monitorable/a;

    move-result-object v2

    const-string v3, "APM-Memory"

    if-nez v2, :cond_1

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "collectWithConfig return is null"

    invoke-static {v3, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    iget-object v4, p0, Lcom/bytedance/apm6/memory/c;->j:Ljava/util/Map;

    invoke-virtual {v2, v4}, Lcom/bytedance/apm6/memory/monitorable/a;->setMmapInfo(Ljava/util/Map;)V

    const/4 v4, 0x0

    iput-object v4, p0, Lcom/bytedance/apm6/memory/c;->j:Ljava/util/Map;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/bytedance/apm6/memory/c;->e:Lcom/bytedance/apm6/memory/config/a;

    invoke-virtual {v5}, Lcom/bytedance/apm6/memory/config/a;->isUploadEnable()Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v0

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, v4, v1

    invoke-virtual {v2}, Lcom/bytedance/apm6/memory/monitorable/a;->toJsonObject()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    aput-object v0, v4, v1

    const-string v0, "collect[isUploadEnable=%s cost=%s]: %s"

    invoke-static {v0, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm6/memory/c;->e:Lcom/bytedance/apm6/memory/config/a;

    invoke-virtual {v0}, Lcom/bytedance/apm6/memory/config/a;->isUploadEnable()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0, v2}, Lcom/bytedance/apm6/memory/c;->a(Lcom/bytedance/apm6/monitor/c;)V

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/bytedance/apm/logging/a;->isFeedbackALogEnabled()Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Lcom/bytedance/apm6/memory/c;->a:Ljava/lang/String;

    invoke-virtual {v2}, Lcom/bytedance/apm6/memory/monitorable/a;->toJsonObject()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/apm/logging/a;->feedbackI(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    invoke-virtual {v2}, Lcom/bytedance/apm6/memory/monitorable/a;->getJavaUsedMemoryRate()D

    move-result-wide v0

    iget-object v3, p0, Lcom/bytedance/apm6/memory/c;->e:Lcom/bytedance/apm6/memory/config/a;

    invoke-virtual {v3}, Lcom/bytedance/apm6/memory/config/a;->memoryTopCheckThreshold()D

    move-result-wide v3

    cmpl-double v5, v0, v3

    if-lez v5, :cond_5

    iget-object v0, p0, Lcom/bytedance/apm6/memory/c;->d:Lcom/bytedance/apm/listener/c;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/bytedance/apm6/memory/c;->d:Lcom/bytedance/apm/listener/c;

    const-string v1, "reach_top_java"

    invoke-interface {v0, v1}, Lcom/bytedance/apm/listener/c;->onReachTop(Ljava/lang/String;)V

    :cond_5
    iget-object v0, p0, Lcom/bytedance/apm6/memory/c;->k:Ljava/util/List;

    if-eqz v0, :cond_6

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_6

    :try_start_0
    invoke-virtual {v2}, Lcom/bytedance/apm6/memory/monitorable/a;->getMemoryCollectInfo()Lcom/bytedance/apm6/memory/bean/a;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/memory/c;->k:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm6/memory/listener/a;

    invoke-interface {v2, v0}, Lcom/bytedance/apm6/memory/listener/a;->onMemoryCallback(Lcom/bytedance/apm6/memory/bean/a;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    :cond_6
    return-void
.end method

.method static synthetic c(Lcom/bytedance/apm6/memory/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/memory/c;->a()V

    return-void
.end method

.method private d()V
    .locals 8

    iget-object v0, p0, Lcom/bytedance/apm6/memory/c;->f:Lcom/bytedance/apm6/util/timetask/a;

    if-nez v0, :cond_1

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "APM-Memory"

    const-string v1, "scheduleCollectMemory"

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    new-instance v0, Lcom/bytedance/apm6/memory/c$1;

    const-wide/16 v4, 0x0

    iget-wide v6, p0, Lcom/bytedance/apm6/memory/c;->h:J

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/bytedance/apm6/memory/c$1;-><init>(Lcom/bytedance/apm6/memory/c;JJ)V

    iput-object v0, p0, Lcom/bytedance/apm6/memory/c;->f:Lcom/bytedance/apm6/util/timetask/a;

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/memory/c;->f:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V

    :cond_1
    return-void
.end method

.method static synthetic d(Lcom/bytedance/apm6/memory/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/memory/c;->b()V

    return-void
.end method

.method private e()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "APM-Memory"

    const-string v1, "cancelCollectMemory"

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/memory/c;->f:Lcom/bytedance/apm6/util/timetask/a;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/memory/c;->f:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/timetask/b;->removeTask(Lcom/bytedance/apm6/util/timetask/a;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/apm6/memory/c;->f:Lcom/bytedance/apm6/util/timetask/a;

    :cond_1
    return-void
.end method

.method private f()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/memory/c;->e:Lcom/bytedance/apm6/memory/config/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm6/memory/config/a;->isStopWhenBackground()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static getInstance()Lcom/bytedance/apm6/memory/c;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/memory/c$a;->a()Lcom/bytedance/apm6/memory/c;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public addMapInfo(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm6/memory/c;->j:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-void
.end method

.method public addMemoryCallBackListener(Lcom/bytedance/apm6/memory/listener/a;)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm6/memory/c;->k:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public final declared-synchronized init()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm6/memory/c;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    :try_start_1
    iput-boolean v0, p0, Lcom/bytedance/apm6/memory/c;->c:Z

    const-class v0, Lcom/bytedance/apm6/memory/config/b;

    invoke-static {v0}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm6/memory/config/b;

    invoke-interface {v0}, Lcom/bytedance/apm6/memory/config/b;->getConfig()Lcom/bytedance/apm6/memory/config/a;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bytedance/apm6/memory/c;->updateConfig(Lcom/bytedance/apm6/memory/config/a;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public initGCInfo()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/memory/e;->getInstance()Lcom/bytedance/apm6/memory/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/memory/e;->a()V

    return-void
.end method

.method public registerReachTopListener(Lcom/bytedance/apm/listener/c;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/memory/c;->d:Lcom/bytedance/apm/listener/c;

    return-void
.end method

.method public removeMemoryCallBackListener(Lcom/bytedance/apm6/memory/listener/a;)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm6/memory/c;->k:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public unregisterReachTopListener()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/apm6/memory/c;->d:Lcom/bytedance/apm/listener/c;

    return-void
.end method

.method public declared-synchronized updateConfig(Lcom/bytedance/apm6/memory/config/a;)V
    .locals 8

    const-string v0, "pollingIntervalMillis: "

    const-string v1, "result pollingIntervalMillis: "

    const-string v2, "isApm6SampleEnable: "

    const-string v3, "updateConfig: "

    monitor-enter p0

    if-nez p1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_0
    iput-object p1, p0, Lcom/bytedance/apm6/memory/c;->e:Lcom/bytedance/apm6/memory/config/a;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "APM-Memory"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p1}, Lcom/bytedance/apm6/memory/config/a;->isApm6SampleEnable()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-direct {p0}, Lcom/bytedance/apm6/memory/c;->b()V

    const-class v0, Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-static {v0}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm6/service/lifecycle/a;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/bytedance/apm6/memory/c;->i:Lcom/bytedance/apm6/memory/c$b;

    invoke-interface {v0, v1}, Lcom/bytedance/apm6/service/lifecycle/a;->unregister(Lcom/bytedance/apm6/service/lifecycle/c;)V

    :cond_2
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "APM-Memory"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bytedance/apm6/memory/config/a;->isApm6SampleEnable()Z

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    monitor-exit p0

    return-void

    :cond_4
    :try_start_1
    const-class v2, Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-static {v2}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm6/service/lifecycle/a;

    if-eqz v2, :cond_6

    invoke-virtual {p1}, Lcom/bytedance/apm6/memory/config/a;->isStopWhenBackground()Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/bytedance/apm6/memory/c;->i:Lcom/bytedance/apm6/memory/c$b;

    invoke-interface {v2, v3}, Lcom/bytedance/apm6/service/lifecycle/a;->unregister(Lcom/bytedance/apm6/service/lifecycle/c;)V

    iget-object v3, p0, Lcom/bytedance/apm6/memory/c;->i:Lcom/bytedance/apm6/memory/c$b;

    invoke-interface {v2, v3}, Lcom/bytedance/apm6/service/lifecycle/a;->register(Lcom/bytedance/apm6/service/lifecycle/c;)V

    goto :goto_0

    :cond_5
    iget-object v3, p0, Lcom/bytedance/apm6/memory/c;->i:Lcom/bytedance/apm6/memory/c$b;

    invoke-interface {v2, v3}, Lcom/bytedance/apm6/service/lifecycle/a;->unregister(Lcom/bytedance/apm6/service/lifecycle/c;)V

    :cond_6
    :goto_0
    invoke-virtual {p1}, Lcom/bytedance/apm6/memory/config/a;->memoryCollectionInterval()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    iput-wide v2, p0, Lcom/bytedance/apm6/memory/c;->h:J

    const-wide/16 v4, 0x7530

    cmp-long p1, v2, v4

    if-gez p1, :cond_8

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "APM-Memory"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v6, p0, Lcom/bytedance/apm6/memory/c;->h:J

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    iput-wide v4, p0, Lcom/bytedance/apm6/memory/c;->h:J

    :cond_8
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_9

    const-string p1, "APM-Memory"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/c;->h:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    iget-object p1, p0, Lcom/bytedance/apm6/memory/c;->f:Lcom/bytedance/apm6/util/timetask/a;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lcom/bytedance/apm6/util/timetask/a;->getLoopInterval()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm6/memory/c;->h:J

    cmp-long p1, v0, v2

    if-eqz p1, :cond_a

    invoke-direct {p0}, Lcom/bytedance/apm6/memory/c;->b()V

    :cond_a
    invoke-direct {p0}, Lcom/bytedance/apm6/memory/c;->a()V

    const-class p1, Lcom/bytedance/apm6/memory/b;

    invoke-static {p1}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/apm6/memory/b;

    if-eqz p1, :cond_b

    invoke-interface {p1}, Lcom/bytedance/apm6/memory/b;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_b
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
