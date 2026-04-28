.class public Lcom/bytedance/apm/perf/c;
.super Ljava/lang/Object;
.source "DataAggregator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/perf/c$a;,
        Lcom/bytedance/apm/perf/c$b;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "DataAggregator"


# instance fields
.field private final b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/perf/c$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/perf/c;->b:Ljava/util/HashMap;

    return-void
.end method

.method private a(Ljava/lang/String;DDDD)V
    .locals 0

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/perf/c;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/perf/c$b;->a()Lcom/bytedance/apm/perf/c;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public enqueuePerfLog(DDDD)V
    .locals 15

    move-object v0, p0

    move-wide/from16 v5, p1

    move-wide/from16 v9, p5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bytedance/apm/perf/g;->getInstance()Lcom/bytedance/apm/perf/g;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/apm/perf/g;->getSceneString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    iget-object v1, v0, Lcom/bytedance/apm/perf/c;->b:Ljava/util/HashMap;

    invoke-virtual {v1, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/perf/c$a;

    if-nez v1, :cond_0

    new-instance v14, Lcom/bytedance/apm/perf/c$a;

    const-string v2, "cpu"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    move-object v1, v14

    move-wide/from16 v5, p1

    move-wide/from16 v7, p3

    move-wide/from16 v9, p5

    move-wide/from16 v11, p7

    invoke-direct/range {v1 .. v12}, Lcom/bytedance/apm/perf/c$a;-><init>(Ljava/lang/String;JDDDD)V

    invoke-static {}, Lcom/bytedance/apm/perf/g;->getInstance()Lcom/bytedance/apm/perf/g;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/perf/g;->getSceneString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Lcom/bytedance/apm/perf/c$a;->injectScene(Ljava/lang/String;)Lcom/bytedance/apm/perf/c$a;

    iget-object v1, v0, Lcom/bytedance/apm/perf/c;->b:Ljava/util/HashMap;

    invoke-virtual {v1, v13, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget v2, v1, Lcom/bytedance/apm/perf/c$a;->i:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/bytedance/apm/perf/c$a;->i:I

    iget-wide v2, v1, Lcom/bytedance/apm/perf/c$a;->d:D

    add-double/2addr v2, v9

    iput-wide v2, v1, Lcom/bytedance/apm/perf/c$a;->d:D

    iget-wide v2, v1, Lcom/bytedance/apm/perf/c$a;->b:D

    add-double/2addr v2, v5

    iput-wide v2, v1, Lcom/bytedance/apm/perf/c$a;->b:D

    iget-wide v2, v1, Lcom/bytedance/apm/perf/c$a;->b:D

    cmpg-double v4, v2, v5

    if-gez v4, :cond_1

    iput-wide v5, v1, Lcom/bytedance/apm/perf/c$a;->b:D

    :cond_1
    iget-wide v2, v1, Lcom/bytedance/apm/perf/c$a;->d:D

    cmpg-double v4, v2, v9

    if-gez v4, :cond_2

    iput-wide v9, v1, Lcom/bytedance/apm/perf/c$a;->d:D

    :cond_2
    iget-object v2, v0, Lcom/bytedance/apm/perf/c;->b:Ljava/util/HashMap;

    invoke-virtual {v2, v13, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public handleCpuTimer(J)V
    .locals 21

    move-object/from16 v11, p0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    iget-object v14, v11, Lcom/bytedance/apm/perf/c;->b:Ljava/util/HashMap;

    monitor-enter v14
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-object v0, v11, Lcom/bytedance/apm/perf/c;->b:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, v11, Lcom/bytedance/apm/perf/c;->b:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/perf/c$a;

    const-string v2, "CpuApm2"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "cache data: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {v2, v4}, Lcom/bytedance/apm/logging/e;->d(Ljava/lang/String;[Ljava/lang/String;)V

    iget-wide v4, v1, Lcom/bytedance/apm/perf/c$a;->h:J

    sub-long v4, v12, v4

    cmp-long v2, v4, p1

    if-lez v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    iget-wide v4, v1, Lcom/bytedance/apm/perf/c$a;->b:D

    iget v2, v1, Lcom/bytedance/apm/perf/c$a;->i:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-double v7, v2

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v7

    :try_start_2
    iget-wide v7, v1, Lcom/bytedance/apm/perf/c$a;->c:D

    iget v2, v1, Lcom/bytedance/apm/perf/c$a;->i:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    int-to-double v9, v2

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v7, v9

    :try_start_3
    iget-wide v9, v1, Lcom/bytedance/apm/perf/c$a;->d:D

    iget v2, v1, Lcom/bytedance/apm/perf/c$a;->i:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-wide/from16 v16, v7

    int-to-double v6, v2

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    div-double v7, v9, v6

    :try_start_4
    iget-wide v9, v1, Lcom/bytedance/apm/perf/c$a;->e:D

    iget v2, v1, Lcom/bytedance/apm/perf/c$a;->i:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-wide/from16 v18, v4

    int-to-double v3, v2

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v9, v3

    :try_start_5
    const-string v2, "CpuApm2"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "assemble cpu data, rate: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v5, v18

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v15, " maxRate: "

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v19, v12

    move-wide/from16 v11, v16

    invoke-virtual {v4, v11, v12}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v13, " speed: "

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v13, " maxSpeed: "

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v13, 0x0

    aput-object v4, v3, v13

    invoke-static {v2, v3}, Lcom/bytedance/apm/logging/e;->d(Ljava/lang/String;[Ljava/lang/String;)V

    iget-object v2, v1, Lcom/bytedance/apm/perf/c$a;->f:Ljava/lang/String;

    move-object/from16 v1, p0

    move-wide v3, v5

    move-wide v5, v11

    invoke-direct/range {v1 .. v10}, Lcom/bytedance/apm/perf/c;->a(Ljava/lang/String;DDDD)V

    goto :goto_1

    :cond_0
    move-wide/from16 v19, v12

    :goto_1
    move-object/from16 v11, p0

    move-wide/from16 v12, v19

    goto/16 :goto_0

    :cond_1
    monitor-exit v14

    goto :goto_2

    :catchall_0
    move-exception v0

    monitor-exit v14
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    move-exception v0

    const-string v1, "DataAggregator"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "handleLogToQueue function failed :"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    return-void
.end method

.method public init()V
    .locals 0

    return-void
.end method
