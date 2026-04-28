.class public Lcom/bytedance/framwork/core/sdklib/e;
.super Ljava/lang/Object;
.source "MonitorManager.java"

# interfaces
.implements Lcom/bytedance/framwork/core/sdklib/thread/b;


# static fields
.field private static final a:Ljava/lang/String; = "MonitorManager"

.field private static final d:I = 0xc8


# instance fields
.field private b:Lcom/bytedance/framwork/core/sdklib/c;

.field private final c:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/framwork/core/sdklib/model/a;",
            ">;"
        }
    .end annotation
.end field

.field private final e:I

.field private f:J

.field private final g:I

.field private h:Ljava/lang/String;

.field private i:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/framwork/core/sdklib/e;->c:Ljava/util/LinkedList;

    const/4 v0, 0x5

    iput v0, p0, Lcom/bytedance/framwork/core/sdklib/e;->e:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/framwork/core/sdklib/e;->f:J

    const v0, 0x1d4c0

    iput v0, p0, Lcom/bytedance/framwork/core/sdklib/e;->g:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/e;->i:Z

    invoke-static {p1}, Lcom/bytedance/framwork/core/sdklib/c;->getInstance(Landroid/content/Context;)Lcom/bytedance/framwork/core/sdklib/c;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/e;->b:Lcom/bytedance/framwork/core/sdklib/c;

    iput-object p2, p0, Lcom/bytedance/framwork/core/sdklib/e;->h:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected a(Lcom/bytedance/framwork/core/sdklib/model/a;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/e;->c:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/bytedance/framwork/core/sdklib/e;->processPendingQueue(JZ)Z

    :cond_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/e;->c:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public clearBufferQueue()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/e;->c:Ljava/util/LinkedList;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklib/e;->c:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public init()V
    .locals 1

    invoke-static {}, Lcom/bytedance/framwork/core/sdklib/thread/a;->getInstance()Lcom/bytedance/framwork/core/sdklib/thread/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/framwork/core/sdklib/thread/a;->addTimeTask(Lcom/bytedance/framwork/core/sdklib/thread/b;)V

    return-void
.end method

.method public logSend(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 8

    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/e;->i:Z

    if-nez v0, :cond_1

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/bytedance/framwork/core/sdklib/model/a;

    iget-object v2, p0, Lcom/bytedance/framwork/core/sdklib/e;->h:Ljava/lang/String;

    invoke-virtual {p3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    move-object v1, v0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v7}, Lcom/bytedance/framwork/core/sdklib/model/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    invoke-virtual {p0, v0}, Lcom/bytedance/framwork/core/sdklib/e;->a(Lcom/bytedance/framwork/core/sdklib/model/a;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onTimeEvent(J)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/e;->i:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/bytedance/framwork/core/sdklib/e;->processPendingQueue(JZ)Z

    :cond_0
    return-void
.end method

.method public processPendingQueue(JZ)Z
    .locals 4

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/e;->c:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-lez v0, :cond_2

    if-nez p3, :cond_0

    const/4 p3, 0x5

    if-ge v0, p3, :cond_0

    iget-wide v0, p0, Lcom/bytedance/framwork/core/sdklib/e;->f:J

    sub-long v0, p1, v0

    const-wide/32 v2, 0x1d4c0

    cmp-long p3, v0, v2

    if-lez p3, :cond_2

    :cond_0
    iput-wide p1, p0, Lcom/bytedance/framwork/core/sdklib/e;->f:J

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdklib/e;->c:Ljava/util/LinkedList;

    monitor-enter p1

    :try_start_0
    new-instance p2, Ljava/util/LinkedList;

    iget-object p3, p0, Lcom/bytedance/framwork/core/sdklib/e;->c:Ljava/util/LinkedList;

    invoke-direct {p2, p3}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    iget-object p3, p0, Lcom/bytedance/framwork/core/sdklib/e;->c:Ljava/util/LinkedList;

    invoke-virtual {p3}, Ljava/util/LinkedList;->clear()V

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {p2}, Lcom/bytedance/framwork/core/sdklib/util/d;->isEmpty(Ljava/util/List;)Z

    move-result p1

    if-nez p1, :cond_1

    :try_start_1
    iget-object p1, p0, Lcom/bytedance/framwork/core/sdklib/e;->b:Lcom/bytedance/framwork/core/sdklib/c;

    iget-object p3, p0, Lcom/bytedance/framwork/core/sdklib/e;->h:Ljava/lang/String;

    invoke-virtual {p1, p3, p2}, Lcom/bytedance/framwork/core/sdklib/c;->insertLocalLogBatch(Ljava/lang/String;Ljava/util/List;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_1
    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p2

    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public setStopCollect(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/framwork/core/sdklib/e;->i:Z

    return-void
.end method
