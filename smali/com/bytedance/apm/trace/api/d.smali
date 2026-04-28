.class public Lcom/bytedance/apm/trace/api/d;
.super Ljava/lang/Object;
.source "TracingContext.java"


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:J

.field private final c:Lcom/bytedance/apm/trace/api/e;

.field private d:Lcom/bytedance/apm/trace/model/a;

.field private final e:Z

.field private f:J

.field private g:Z

.field private h:Z

.field private i:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/bytedance/apm/trace/api/e;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/bytedance/apm/trace/api/d;-><init>(Ljava/lang/String;Lcom/bytedance/apm/trace/api/e;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/bytedance/apm/trace/api/e;Z)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/trace/api/d;->a:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/tracing/internal/utils/a;->uniqueId()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/trace/api/d;->b:J

    iput-object p2, p0, Lcom/bytedance/apm/trace/api/d;->c:Lcom/bytedance/apm/trace/api/e;

    iput-boolean p3, p0, Lcom/bytedance/apm/trace/api/d;->e:Z

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/trace/api/d;)Lcom/bytedance/apm/trace/model/a;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/api/d;->d:Lcom/bytedance/apm/trace/model/a;

    return-object p0
.end method

.method static synthetic a(Lcom/bytedance/apm/trace/api/d;Lcom/bytedance/apm/trace/model/a;)Lcom/bytedance/apm/trace/model/a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/api/d;->d:Lcom/bytedance/apm/trace/model/a;

    return-object p1
.end method

.method private a(Lcom/bytedance/apm/trace/api/e;)Lcom/bytedance/apm/trace/model/a;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/trace/api/d$3;->a:[I

    invoke-virtual {p1}, Lcom/bytedance/apm/trace/api/e;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    new-instance p1, Lcom/bytedance/apm/trace/model/b;

    invoke-direct {p1, p0}, Lcom/bytedance/apm/trace/model/b;-><init>(Lcom/bytedance/apm/trace/api/d;)V

    return-object p1
.end method

.method private a(Z)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/trace/api/d;->c:Lcom/bytedance/apm/trace/api/e;

    invoke-direct {p0, v0}, Lcom/bytedance/apm/trace/api/d;->a(Lcom/bytedance/apm/trace/api/e;)Lcom/bytedance/apm/trace/model/a;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/trace/api/d;->d:Lcom/bytedance/apm/trace/model/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/trace/api/d;->f:J

    iget-object v2, p0, Lcom/bytedance/apm/trace/api/d;->d:Lcom/bytedance/apm/trace/model/a;

    invoke-virtual {v2, v0, v1}, Lcom/bytedance/apm/trace/model/a;->startTrace(J)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->g:Z

    if-eqz p1, :cond_0

    iget-wide v0, p0, Lcom/bytedance/apm/trace/api/d;->b:J

    invoke-static {v0, v1, p0}, Lcom/bytedance/apm/trace/model/cross/TracingCrossManager;->registerCross(JLcom/bytedance/apm/trace/api/d;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public declared-synchronized addTracingTag(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->h:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->g:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/api/d;->d:Lcom/bytedance/apm/trace/model/a;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/trace/model/a;->addTag(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized assembleAsChild(Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/apm/trace/model/cross/NativeSpan;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->h:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->g:Z

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x1

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/trace/model/cross/NativeSpan;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/bytedance/apm/trace/api/d;->d:Lcom/bytedance/apm/trace/model/a;

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->parseToSpan(Lcom/bytedance/apm/trace/model/a;)Lcom/bytedance/apm/trace/api/c;

    move-result-object v2

    if-eqz v0, :cond_2

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-interface {v2, v3, v4}, Lcom/bytedance/apm/trace/api/c;->setParentId(J)Lcom/bytedance/apm/trace/api/a;

    :cond_2
    invoke-virtual {v1}, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->getStartTime()J

    move-result-wide v3

    invoke-virtual {v1}, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->getFinishTime()J

    move-result-wide v0

    invoke-interface {v2, v3, v4, v0, v1}, Lcom/bytedance/apm/trace/api/c;->endWindowSpan(JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_3
    monitor-exit p0

    return-void

    :cond_4
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public declared-synchronized assembleAsReference(Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/apm/trace/model/cross/NativeSpan;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->h:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->g:Z

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x1

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/trace/model/cross/NativeSpan;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/bytedance/apm/trace/api/d;->d:Lcom/bytedance/apm/trace/model/a;

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->parseToSpan(Lcom/bytedance/apm/trace/model/a;)Lcom/bytedance/apm/trace/api/c;

    move-result-object v2

    if-eqz v0, :cond_2

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-interface {v2, v3, v4}, Lcom/bytedance/apm/trace/api/c;->setReferenceId(J)Lcom/bytedance/apm/trace/api/a;

    :cond_2
    invoke-virtual {v1}, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->getStartTime()J

    move-result-wide v3

    invoke-virtual {v1}, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->getFinishTime()J

    move-result-wide v0

    invoke-interface {v2, v3, v4, v0, v1}, Lcom/bytedance/apm/trace/api/c;->endWindowSpan(JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_3
    monitor-exit p0

    return-void

    :cond_4
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public declared-synchronized cancel()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->h:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->g:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/api/d;->d:Lcom/bytedance/apm/trace/model/a;

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/model/a;->cancelTrace()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/apm/trace/api/d;->d:Lcom/bytedance/apm/trace/model/a;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->h:Z

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->i:Z

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lcom/bytedance/apm/trace/api/d;->b:J

    invoke-static {v0, v1}, Lcom/bytedance/apm/trace/model/cross/TracingCrossManager;->unRegisterCross(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized createSpan(Ljava/lang/String;)Lcom/bytedance/apm/trace/api/a;
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->h:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->g:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/api/d;->d:Lcom/bytedance/apm/trace/model/a;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/trace/model/a;->createSpan(Ljava/lang/String;)Lcom/bytedance/apm/trace/api/a;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :cond_1
    :goto_0
    :try_start_1
    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is start after Trace finish or before Trace begin, it will be ignore!!!!"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/launch/b;->logE(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized createWindowSpan(Ljava/lang/String;)Lcom/bytedance/apm/trace/api/c;
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->h:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->g:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/api/d;->d:Lcom/bytedance/apm/trace/model/a;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/trace/model/a;->createWindowSpan(Ljava/lang/String;)Lcom/bytedance/apm/trace/api/c;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :cond_1
    :goto_0
    :try_start_1
    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is start after Trace finish or before Trace begin, it will be ignore!!!!"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/launch/b;->logE(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized end()V
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->h:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->g:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v2

    new-instance v3, Lcom/bytedance/apm/trace/api/d$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/bytedance/apm/trace/api/d$1;-><init>(Lcom/bytedance/apm/trace/api/d;J)V

    invoke-virtual {v2, v3}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->h:Z

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->i:Z

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lcom/bytedance/apm/trace/api/d;->b:J

    invoke-static {v0, v1}, Lcom/bytedance/apm/trace/model/cross/TracingCrossManager;->unRegisterCross(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized end(J)V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->h:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->g:Z

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm/trace/api/d;->f:J

    sub-long v2, v0, v2

    cmp-long v4, v2, p1

    if-lez v4, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/apm/trace/api/d;->cancel()V

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object p1

    new-instance p2, Lcom/bytedance/apm/trace/api/d$2;

    invoke-direct {p2, p0, v0, v1}, Lcom/bytedance/apm/trace/api/d$2;-><init>(Lcom/bytedance/apm/trace/api/d;J)V

    invoke-virtual {p1, p2}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    :goto_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/apm/trace/api/d;->h:Z

    iget-boolean p1, p0, Lcom/bytedance/apm/trace/api/d;->i:Z

    if-eqz p1, :cond_2

    iget-wide p1, p0, Lcom/bytedance/apm/trace/api/d;->b:J

    invoke-static {p1, p2}, Lcom/bytedance/apm/trace/model/cross/TracingCrossManager;->unRegisterCross(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    monitor-exit p0

    return-void

    :cond_3
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getService()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/api/d;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getTraceId()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/api/d;->b:J

    return-wide v0
.end method

.method public isForceTrace()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->e:Z

    return v0
.end method

.method public declared-synchronized start()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->g:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x0

    :try_start_1
    invoke-direct {p0, v0}, Lcom/bytedance/apm/trace/api/d;->a(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized startWithCross()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->g:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    :try_start_1
    iput-boolean v0, p0, Lcom/bytedance/apm/trace/api/d;->i:Z

    invoke-direct {p0, v0}, Lcom/bytedance/apm/trace/api/d;->a(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
