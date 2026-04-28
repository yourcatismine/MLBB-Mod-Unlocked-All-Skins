.class public Lcom/bytedance/apm/battery/internal/a;
.super Ljava/lang/Object;
.source "BatteryDataManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/battery/internal/a$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "BatteryData"

.field private static final g:I = 0x64


# instance fields
.field private volatile b:Z

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Lcom/bytedance/apm/battery/dao/tmp/a;

.field private final f:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/apm/entity/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/battery/internal/a;->b:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/bytedance/apm/battery/internal/a;->c:Ljava/lang/String;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/battery/internal/a;->f:Ljava/util/LinkedList;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/battery/internal/a$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/battery/internal/a;-><init>()V

    return-void
.end method

.method private a(ZJ)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZJ)",
            "Ljava/util/List<",
            "Lcom/bytedance/apm/entity/b;",
            ">;"
        }
    .end annotation

    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/apm/battery/internal/a;->b()Lcom/bytedance/apm/battery/dao/tmp/a;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/apm/battery/dao/tmp/a;->getLogs(ZJ)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private a()V
    .locals 9

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/bytedance/apm/battery/internal/b;

    invoke-direct {v0}, Lcom/bytedance/apm/battery/internal/b;-><init>()V

    const-wide/16 v1, 0x0

    const/4 v3, 0x1

    invoke-direct {p0, v3, v1, v2}, Lcom/bytedance/apm/battery/internal/a;->a(ZJ)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x0

    :try_start_0
    invoke-direct {p0, v0, v1}, Lcom/bytedance/apm/battery/internal/a;->a(Lcom/bytedance/apm/battery/internal/b;Ljava/util/List;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    const/4 v4, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v3

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/entity/b;

    invoke-virtual {v1}, Lcom/bytedance/apm/entity/b;->getId()J

    move-result-wide v5

    invoke-virtual {v1}, Lcom/bytedance/apm/entity/b;->getTime()J

    move-result-wide v7

    if-nez v4, :cond_3

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    const-string v1, "report main process data failed, clean data and stop calc data of other process"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/apm/logging/e;->w(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_2
    invoke-direct {p0, v5, v6}, Lcom/bytedance/apm/battery/internal/a;->a(J)V

    return-void

    :cond_3
    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_4

    sget-object v1, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    const-string v3, "report main process data over, begin handle other process data"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_4
    invoke-direct {p0, v2, v7, v8}, Lcom/bytedance/apm/battery/internal/a;->a(ZJ)Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/util/HashMap;

    const/4 v3, 0x4

    invoke-direct {v2, v3}, Ljava/util/HashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm/entity/b;

    invoke-virtual {v3}, Lcom/bytedance/apm/entity/b;->getProcessName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    if-eqz v7, :cond_5

    invoke-interface {v7, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_5
    new-instance v7, Ljava/util/LinkedList;

    invoke-direct {v7}, Ljava/util/LinkedList;-><init>()V

    invoke-interface {v7, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v2, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_6
    :try_start_1
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-direct {p0, v0, v2}, Lcom/bytedance/apm/battery/internal/a;->a(Lcom/bytedance/apm/battery/internal/b;Ljava/util/List;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_7
    invoke-virtual {v0}, Lcom/bytedance/apm/battery/internal/b;->b()V

    invoke-direct {p0, v5, v6}, Lcom/bytedance/apm/battery/internal/a;->a(J)V

    return-void
.end method

.method private a(J)V
    .locals 1

    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/apm/battery/internal/a;->b()Lcom/bytedance/apm/battery/dao/tmp/a;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/battery/dao/tmp/a;->updateDeleteFlag(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/battery/internal/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/battery/internal/a;->a()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/battery/internal/a;Lcom/bytedance/apm/entity/b;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/battery/internal/a;->a(Lcom/bytedance/apm/entity/b;)V

    return-void
.end method

.method private a(Lcom/bytedance/apm/entity/b;)V
    .locals 4

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "record batteryLog: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " , mReportedInMainProcess: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/bytedance/apm/battery/internal/a;->b:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/apm/battery/internal/a;->b:Z

    if-nez v0, :cond_3

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/battery/internal/a;->c:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/entity/b;->setScene(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm/battery/internal/a;->f:Ljava/util/LinkedList;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/apm/battery/internal/a;->f:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    const/16 v2, 0x64

    if-le v1, v2, :cond_2

    iget-object v1, p0, Lcom/bytedance/apm/battery/internal/a;->f:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    :cond_2
    iget-object v1, p0, Lcom/bytedance/apm/battery/internal/a;->f:Ljava/util/LinkedList;

    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/internal/a;->d:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/battery/internal/a;->d:Ljava/lang/String;

    :cond_4
    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/entity/b;->setMainProcess(Z)V

    invoke-static {}, Lcom/bytedance/apm/c;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/entity/b;->setProcessName(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm/battery/internal/a;->d:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/entity/b;->setStartUuid(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->getScene()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/bytedance/apm/battery/internal/a;->c:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/entity/b;->setScene(Ljava/lang/String;)V

    :cond_5
    invoke-direct {p0, p1}, Lcom/bytedance/apm/battery/internal/a;->b(Lcom/bytedance/apm/entity/b;)V

    :goto_1
    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/battery/internal/a;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/battery/internal/a;->b:Z

    return p1
.end method

.method private a(Lcom/bytedance/apm/battery/internal/b;Ljava/util/List;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/apm/battery/internal/b;",
            "Ljava/util/List<",
            "Lcom/bytedance/apm/entity/b;",
            ">;)Z"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/apm/battery/a;->getInstance()Lcom/bytedance/apm/battery/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/battery/a;->getBatteryStatsMap()Ljava/util/Map;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/apm/entity/b;

    if-eqz v3, :cond_1

    invoke-virtual {v4}, Lcom/bytedance/apm/entity/b;->getStartUuid()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    :cond_1
    invoke-virtual {v4}, Lcom/bytedance/apm/entity/b;->getStartUuid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    const-string v5, "ground_record"

    iget-object v6, v4, Lcom/bytedance/apm/entity/b;->type:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {v4}, Lcom/bytedance/apm/entity/b;->isFront()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v4}, Lcom/bytedance/apm/entity/b;->getAccumulation()J

    move-result-wide v4

    invoke-virtual {p1, v4, v5}, Lcom/bytedance/apm/battery/internal/b;->b(J)V

    goto :goto_0

    :cond_3
    invoke-virtual {v4}, Lcom/bytedance/apm/entity/b;->getAccumulation()J

    move-result-wide v4

    invoke-virtual {p1, v4, v5}, Lcom/bytedance/apm/battery/internal/b;->a(J)V

    goto :goto_0

    :cond_4
    iget-object v5, v4, Lcom/bytedance/apm/entity/b;->type:Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bytedance/apm/battery/stats/h;

    if-eqz v5, :cond_0

    invoke-interface {v5, p1, v4}, Lcom/bytedance/apm/battery/stats/h;->updateStatsRet(Lcom/bytedance/apm/battery/internal/b;Lcom/bytedance/apm/entity/b;)V

    goto :goto_0

    :cond_5
    const/4 v0, 0x0

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/bytedance/apm/entity/b;

    invoke-virtual {p2}, Lcom/bytedance/apm/entity/b;->isMainProcess()Z

    move-result v2

    invoke-virtual {p1, v2}, Lcom/bytedance/apm/battery/internal/b;->a(Z)V

    invoke-virtual {p1}, Lcom/bytedance/apm/battery/internal/b;->isMainProcess()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_7

    invoke-virtual {p1}, Lcom/bytedance/apm/battery/internal/b;->c()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {p1}, Lcom/bytedance/apm/battery/internal/b;->d()Z

    move-result v2

    if-nez v2, :cond_7

    :cond_6
    const/4 v2, 0x1

    goto :goto_1

    :cond_7
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_9

    invoke-virtual {p1}, Lcom/bytedance/apm/battery/internal/b;->a()V

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_8

    sget-object p1, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    const-string p2, "main process front or back duration is not valid, stop report "

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/bytedance/apm/logging/e;->w(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_8
    return v0

    :cond_9
    invoke-virtual {p2}, Lcom/bytedance/apm/entity/b;->getProcessName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/apm/battery/internal/b;->a(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/apm/battery/internal/b;->b(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Lcom/bytedance/apm/battery/internal/b;->report(Z)Z

    move-result p1

    return p1
.end method

.method private b()Lcom/bytedance/apm/battery/dao/tmp/a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/battery/internal/a;->e:Lcom/bytedance/apm/battery/dao/tmp/a;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/battery/dao/tmp/a;->getInstance()Lcom/bytedance/apm/battery/dao/tmp/a;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/battery/internal/a;->e:Lcom/bytedance/apm/battery/dao/tmp/a;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/internal/a;->e:Lcom/bytedance/apm/battery/dao/tmp/a;

    return-object v0
.end method

.method static synthetic b(Lcom/bytedance/apm/battery/internal/a;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/battery/internal/a;->f:Ljava/util/LinkedList;

    return-object p0
.end method

.method private b(Lcom/bytedance/apm/entity/b;)V
    .locals 4

    const-string v0, "saveBatteryLog into db: "

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {v1, v2}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/apm/battery/internal/a;->b()Lcom/bytedance/apm/battery/dao/tmp/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/battery/dao/tmp/a;->saveLog(Lcom/bytedance/apm/entity/b;)J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private b(Lcom/bytedance/apm/battery/internal/b;Ljava/util/List;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/apm/battery/internal/b;",
            "Ljava/util/List<",
            "Lcom/bytedance/apm/entity/b;",
            ">;)Z"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/apm/battery/a;->getInstance()Lcom/bytedance/apm/battery/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/battery/a;->getBatteryStatsMap()Ljava/util/Map;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/apm/entity/b;

    if-eqz v3, :cond_1

    invoke-virtual {v4}, Lcom/bytedance/apm/entity/b;->getStartUuid()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    :cond_1
    invoke-virtual {v4}, Lcom/bytedance/apm/entity/b;->getStartUuid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    const-string v5, "ground_record"

    iget-object v6, v4, Lcom/bytedance/apm/entity/b;->type:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {v4}, Lcom/bytedance/apm/entity/b;->isFront()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v4}, Lcom/bytedance/apm/entity/b;->getAccumulation()J

    move-result-wide v4

    invoke-virtual {p1, v4, v5}, Lcom/bytedance/apm/battery/internal/b;->b(J)V

    goto :goto_0

    :cond_3
    invoke-virtual {v4}, Lcom/bytedance/apm/entity/b;->getAccumulation()J

    move-result-wide v4

    invoke-virtual {p1, v4, v5}, Lcom/bytedance/apm/battery/internal/b;->a(J)V

    goto :goto_0

    :cond_4
    iget-object v5, v4, Lcom/bytedance/apm/entity/b;->type:Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bytedance/apm/battery/stats/h;

    if-eqz v5, :cond_0

    invoke-interface {v5, p1, v4}, Lcom/bytedance/apm/battery/stats/h;->updateStatsRet(Lcom/bytedance/apm/battery/internal/b;Lcom/bytedance/apm/entity/b;)V

    goto :goto_0

    :cond_5
    const/4 v0, 0x0

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/bytedance/apm/entity/b;

    invoke-virtual {p2}, Lcom/bytedance/apm/entity/b;->isMainProcess()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/battery/internal/b;->a(Z)V

    invoke-virtual {p2}, Lcom/bytedance/apm/entity/b;->getProcessName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/apm/battery/internal/b;->a(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/apm/battery/internal/b;->b(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public static getInstance()Lcom/bytedance/apm/battery/internal/a;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/battery/internal/a$a;->a()Lcom/bytedance/apm/battery/internal/a;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getMainThreadBatteryData()Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-wide/16 v1, 0x0

    const/4 v3, 0x1

    invoke-direct {p0, v3, v1, v2}, Lcom/bytedance/apm/battery/internal/a;->a(ZJ)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v0

    :cond_0
    new-instance v2, Lcom/bytedance/apm/battery/internal/b;

    invoke-direct {v2}, Lcom/bytedance/apm/battery/internal/b;-><init>()V

    invoke-direct {p0, v2, v1}, Lcom/bytedance/apm/battery/internal/a;->b(Lcom/bytedance/apm/battery/internal/b;Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_1

    :try_start_0
    invoke-virtual {v2, v3}, Lcom/bytedance/apm/battery/internal/b;->computeAndReturnJSONObject(Z)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_1

    return-object v1

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    return-object v0
.end method

.method public handleReportAndHandleCache()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/battery/internal/a$2;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/battery/internal/a$2;-><init>(Lcom/bytedance/apm/battery/internal/a;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public record(Lcom/bytedance/apm/entity/b;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "record batteryLog: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_1
    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/battery/internal/a$1;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/apm/battery/internal/a$1;-><init>(Lcom/bytedance/apm/battery/internal/a;Lcom/bytedance/apm/entity/b;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setCurrentActivityName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/battery/internal/a;->c:Ljava/lang/String;

    return-void
.end method
