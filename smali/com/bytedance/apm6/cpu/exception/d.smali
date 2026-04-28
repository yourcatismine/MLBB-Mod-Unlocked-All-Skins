.class public Lcom/bytedance/apm6/cpu/exception/d;
.super Ljava/lang/Object;
.source "CpuExceptionStateMachine.java"


# instance fields
.field private a:Z

.field private b:Z

.field private c:Z

.field private d:Lcom/bytedance/apm6/service/lifecycle/a;

.field private e:Lcom/bytedance/watson/assist/api/c;

.field private f:Lcom/bytedance/apm6/cpu/exception/g;

.field private g:Lcom/bytedance/apm6/cpu/config/c;

.field private h:Lcom/bytedance/apm6/cpu/exception/g;

.field private i:Lcom/bytedance/apm6/cpu/exception/g;

.field private j:Lcom/bytedance/apm6/cpu/exception/g;

.field private k:Lcom/bytedance/apm6/cpu/exception/g;

.field private l:Lcom/bytedance/apm6/cpu/exception/g;


# direct methods
.method public constructor <init>(Lcom/bytedance/apm6/service/lifecycle/a;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->a:Z

    iput-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->b:Z

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/d;->d:Lcom/bytedance/apm6/service/lifecycle/a;

    return-void
.end method

.method private a()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "change cpu exception detect state: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/d;->f:Lcom/bytedance/apm6/cpu/exception/g;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "APM-CPU"

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private a(Lcom/bytedance/apm6/cpu/exception/g;)V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->a:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->b:Z

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/d;->f:Lcom/bytedance/apm6/cpu/exception/g;

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->g:Lcom/bytedance/apm6/cpu/config/c;

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/d;->d:Lcom/bytedance/apm6/service/lifecycle/a;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Lcom/bytedance/apm6/service/lifecycle/a;->isForeground()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x1

    :goto_1
    invoke-interface {p1, v0, v1}, Lcom/bytedance/apm6/cpu/exception/g;->onEnterThisState(Lcom/bytedance/apm6/cpu/config/c;Z)V

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/exception/d;->a()V

    :cond_3
    :goto_2
    return-void
.end method


# virtual methods
.method public getAssistStat()Lcom/bytedance/watson/assist/api/c;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->e:Lcom/bytedance/watson/assist/api/c;

    return-object v0
.end method

.method public init(Lcom/bytedance/apm6/cpu/exception/g;Lcom/bytedance/apm6/cpu/exception/g;Lcom/bytedance/apm6/cpu/exception/g;Lcom/bytedance/apm6/cpu/exception/g;Lcom/bytedance/apm6/cpu/exception/g;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->b:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/d;->h:Lcom/bytedance/apm6/cpu/exception/g;

    iput-object p2, p0, Lcom/bytedance/apm6/cpu/exception/d;->i:Lcom/bytedance/apm6/cpu/exception/g;

    iput-object p3, p0, Lcom/bytedance/apm6/cpu/exception/d;->j:Lcom/bytedance/apm6/cpu/exception/g;

    iput-object p4, p0, Lcom/bytedance/apm6/cpu/exception/d;->k:Lcom/bytedance/apm6/cpu/exception/g;

    iput-object p5, p0, Lcom/bytedance/apm6/cpu/exception/d;->l:Lcom/bytedance/apm6/cpu/exception/g;

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/watson/assist/api/b;->create(Landroid/content/Context;)Lcom/bytedance/watson/assist/api/c;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/d;->e:Lcom/bytedance/watson/assist/api/c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/apm6/cpu/exception/d;->b:Z

    return-void
.end method

.method public declared-synchronized onCoolDown()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->k:Lcom/bytedance/apm6/cpu/exception/g;

    invoke-direct {p0, v0}, Lcom/bytedance/apm6/cpu/exception/d;->a(Lcom/bytedance/apm6/cpu/exception/g;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized onIdle()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->l:Lcom/bytedance/apm6/cpu/exception/g;

    invoke-direct {p0, v0}, Lcom/bytedance/apm6/cpu/exception/d;->a(Lcom/bytedance/apm6/cpu/exception/g;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized onLifeCycleChange(Z)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->f:Lcom/bytedance/apm6/cpu/exception/g;

    if-eqz v0, :cond_2

    iget-boolean v1, p0, Lcom/bytedance/apm6/cpu/exception/d;->a:Z

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v1, p0, Lcom/bytedance/apm6/cpu/exception/d;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v1, p1, :cond_1

    monitor-exit p0

    return-void

    :cond_1
    :try_start_1
    iput-boolean p1, p0, Lcom/bytedance/apm6/cpu/exception/d;->c:Z

    invoke-interface {v0, p1}, Lcom/bytedance/apm6/cpu/exception/g;->onLifeCycleChange(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized onProcessDetect()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->h:Lcom/bytedance/apm6/cpu/exception/g;

    invoke-direct {p0, v0}, Lcom/bytedance/apm6/cpu/exception/d;->a(Lcom/bytedance/apm6/cpu/exception/g;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized onProcessDoubleDetect()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->i:Lcom/bytedance/apm6/cpu/exception/g;

    invoke-direct {p0, v0}, Lcom/bytedance/apm6/cpu/exception/d;->a(Lcom/bytedance/apm6/cpu/exception/g;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized onThreadDetect()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->j:Lcom/bytedance/apm6/cpu/exception/g;

    invoke-direct {p0, v0}, Lcom/bytedance/apm6/cpu/exception/d;->a(Lcom/bytedance/apm6/cpu/exception/g;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized start(Lcom/bytedance/apm6/cpu/config/c;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->a:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->b:Z

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/d;->g:Lcom/bytedance/apm6/cpu/config/c;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/apm6/cpu/exception/d;->a:Z

    invoke-static {}, Lcom/bytedance/apm6/cpu/a;->getInstance()Lcom/bytedance/apm6/cpu/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/a;->getCpuSceneString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm6/cpu/exception/b;->initScene(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->d:Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-interface {v0}, Lcom/bytedance/apm6/service/lifecycle/a;->isForeground()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/bytedance/apm6/cpu/exception/d;->c:Z

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/exception/d;->onProcessDetect()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_2
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized stop()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->f:Lcom/bytedance/apm6/cpu/exception/g;

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/bytedance/apm6/cpu/exception/d;->a:Z

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Lcom/bytedance/apm6/cpu/exception/g;->onStopDetect()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/d;->a:Z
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
