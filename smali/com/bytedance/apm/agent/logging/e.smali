.class public Lcom/bytedance/apm/agent/logging/e;
.super Ljava/lang/Object;
.source "DefaultAgentLog.java"

# interfaces
.implements Lcom/bytedance/apm/agent/logging/a;


# instance fields
.field private a:Lcom/bytedance/apm/agent/logging/a;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedance/apm/agent/logging/f;

    invoke-direct {v0}, Lcom/bytedance/apm/agent/logging/f;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/agent/logging/e;->a:Lcom/bytedance/apm/agent/logging/a;

    return-void
.end method


# virtual methods
.method public audit(Ljava/lang/String;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/logging/e;->a:Lcom/bytedance/apm/agent/logging/a;

    invoke-interface {v0, p1}, Lcom/bytedance/apm/agent/logging/a;->audit(Ljava/lang/String;)V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public debug(Ljava/lang/String;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/logging/e;->a:Lcom/bytedance/apm/agent/logging/a;

    invoke-interface {v0, p1}, Lcom/bytedance/apm/agent/logging/a;->debug(Ljava/lang/String;)V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public error(Ljava/lang/String;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/logging/e;->a:Lcom/bytedance/apm/agent/logging/a;

    invoke-interface {v0, p1}, Lcom/bytedance/apm/agent/logging/a;->error(Ljava/lang/String;)V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public error(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/logging/e;->a:Lcom/bytedance/apm/agent/logging/a;

    invoke-interface {v0, p1, p2}, Lcom/bytedance/apm/agent/logging/a;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public getLevel()I
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/logging/e;->a:Lcom/bytedance/apm/agent/logging/a;

    invoke-interface {v0}, Lcom/bytedance/apm/agent/logging/a;->getLevel()I

    move-result v0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public info(Ljava/lang/String;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/logging/e;->a:Lcom/bytedance/apm/agent/logging/a;

    invoke-interface {v0, p1}, Lcom/bytedance/apm/agent/logging/a;->info(Ljava/lang/String;)V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setImpl(Lcom/bytedance/apm/agent/logging/a;)V
    .locals 0

    monitor-enter p0

    :try_start_0
    iput-object p1, p0, Lcom/bytedance/apm/agent/logging/e;->a:Lcom/bytedance/apm/agent/logging/a;

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setLevel(I)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/logging/e;->a:Lcom/bytedance/apm/agent/logging/a;

    invoke-interface {v0, p1}, Lcom/bytedance/apm/agent/logging/a;->setLevel(I)V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public verbose(Ljava/lang/String;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/logging/e;->a:Lcom/bytedance/apm/agent/logging/a;

    invoke-interface {v0, p1}, Lcom/bytedance/apm/agent/logging/a;->verbose(Ljava/lang/String;)V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public warning(Ljava/lang/String;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/logging/e;->a:Lcom/bytedance/apm/agent/logging/a;

    invoke-interface {v0, p1}, Lcom/bytedance/apm/agent/logging/a;->warning(Ljava/lang/String;)V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
