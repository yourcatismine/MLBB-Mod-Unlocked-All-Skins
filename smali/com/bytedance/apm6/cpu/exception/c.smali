.class public Lcom/bytedance/apm6/cpu/exception/c;
.super Ljava/lang/Object;
.source "CpuExceptionManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm6/cpu/exception/c$a;
    }
.end annotation


# instance fields
.field private a:Z

.field private b:Lcom/bytedance/apm6/cpu/exception/f;

.field private c:Lcom/bytedance/apm6/cpu/config/c;

.field private d:Z

.field private e:J

.field private f:Lcom/bytedance/apm6/cpu/a$c;

.field private g:Lcom/bytedance/apm6/cpu/a$b;

.field private h:Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedance/apm6/cpu/exception/normal/d;

    invoke-direct {v0}, Lcom/bytedance/apm6/cpu/exception/normal/d;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/exception/c;->b:Lcom/bytedance/apm6/cpu/exception/f;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm6/cpu/exception/c$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/exception/c;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm6/cpu/exception/c;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/c$a;->a()Lcom/bytedance/apm6/cpu/exception/c;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public declared-synchronized forceOpen()V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/c;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized forceOpenNoStack()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/c;->a:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/c;->c:Lcom/bytedance/apm6/cpu/config/c;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/bytedance/apm6/cpu/exception/c;->a:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/bytedance/apm6/cpu/exception/c;->d:Z

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/c;->b:Lcom/bytedance/apm6/cpu/exception/f;

    invoke-interface {v1, v0}, Lcom/bytedance/apm6/cpu/exception/f;->startDetect(Lcom/bytedance/apm6/cpu/config/c;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getExceptionFilter()Lcom/bytedance/apm6/cpu/a$b;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/c;->g:Lcom/bytedance/apm6/cpu/a$b;

    return-object v0
.end method

.method public getExceptionListener()Lcom/bytedance/apm6/cpu/a$c;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/c;->f:Lcom/bytedance/apm6/cpu/a$c;

    return-object v0
.end method

.method public getLastExceptionTimestamp()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/exception/c;->e:J

    return-wide v0
.end method

.method public declared-synchronized needFetchStack()Z
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/c;->d:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public setCpuFilterListener(Lcom/bytedance/apm6/cpu/a$b;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/c;->g:Lcom/bytedance/apm6/cpu/a$b;

    return-void
.end method

.method public setExceptionListener(Lcom/bytedance/apm6/cpu/a$c;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/c;->f:Lcom/bytedance/apm6/cpu/a$c;

    return-void
.end method

.method public setLastExceptionTimestamp(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/cpu/exception/c;->e:J

    return-void
.end method

.method public declared-synchronized stopForceOpenNoStack()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/c;->a:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/c;->d:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/c;->a:Z

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/c;->b:Lcom/bytedance/apm6/cpu/exception/f;

    invoke-interface {v0}, Lcom/bytedance/apm6/cpu/exception/f;->stopDetect()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized updateConfig(Lcom/bytedance/apm6/cpu/config/c;)V
    .locals 2

    monitor-enter p0

    if-nez p1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/config/c;->isCollectAllProcess()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    monitor-exit p0

    return-void

    :cond_1
    :try_start_1
    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/c;->c:Lcom/bytedance/apm6/cpu/config/c;

    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/c;->h:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/c;->a:Z

    if-nez v0, :cond_2

    iput-boolean v1, p0, Lcom/bytedance/apm6/cpu/exception/c;->a:Z

    iput-boolean v1, p0, Lcom/bytedance/apm6/cpu/exception/c;->d:Z

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/c;->b:Lcom/bytedance/apm6/cpu/exception/f;

    invoke-interface {v0, p1}, Lcom/bytedance/apm6/cpu/exception/f;->startDetect(Lcom/bytedance/apm6/cpu/config/c;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_2
    monitor-exit p0

    return-void

    :cond_3
    :try_start_2
    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/config/c;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_4

    iput-boolean v1, p0, Lcom/bytedance/apm6/cpu/exception/c;->a:Z

    iput-boolean v1, p0, Lcom/bytedance/apm6/cpu/exception/c;->d:Z

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/c;->b:Lcom/bytedance/apm6/cpu/exception/f;

    invoke-interface {v0, p1}, Lcom/bytedance/apm6/cpu/exception/f;->startDetect(Lcom/bytedance/apm6/cpu/config/c;)V

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/apm6/cpu/exception/c;->a:Z

    iget-object p1, p0, Lcom/bytedance/apm6/cpu/exception/c;->b:Lcom/bytedance/apm6/cpu/exception/f;

    invoke-interface {p1}, Lcom/bytedance/apm6/cpu/exception/f;->stopDetect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
