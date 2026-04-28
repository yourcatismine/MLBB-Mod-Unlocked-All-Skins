.class public Lcom/bytedance/crash/runtime/c;
.super Ljava/lang/Object;
.source "CallbackCenter.java"


# instance fields
.field private final a:Lcom/bytedance/crash/util/t;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/crash/util/t<",
            "Lcom/bytedance/crash/CrashType;",
            "Lcom/bytedance/crash/ICrashCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final b:Lcom/bytedance/crash/util/t;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/crash/util/t<",
            "Lcom/bytedance/crash/CrashType;",
            "Lcom/bytedance/crash/CrashInfoCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/crash/IOOMCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/crash/IOOMCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final e:Lcom/bytedance/crash/util/t;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/crash/util/t<",
            "Lcom/bytedance/crash/CrashType;",
            "Lcom/bytedance/crash/CrashCallbackEx;",
            ">;"
        }
    .end annotation
.end field

.field private final f:Lcom/bytedance/crash/util/t;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/crash/util/t<",
            "Lcom/bytedance/crash/CrashType;",
            "Lcom/bytedance/crash/CrashCallbackEx;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedance/crash/util/t;

    invoke-direct {v0}, Lcom/bytedance/crash/util/t;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/c;->a:Lcom/bytedance/crash/util/t;

    new-instance v0, Lcom/bytedance/crash/util/t;

    invoke-direct {v0}, Lcom/bytedance/crash/util/t;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/c;->e:Lcom/bytedance/crash/util/t;

    new-instance v0, Lcom/bytedance/crash/util/t;

    invoke-direct {v0}, Lcom/bytedance/crash/util/t;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/c;->b:Lcom/bytedance/crash/util/t;

    new-instance v0, Lcom/bytedance/crash/util/t;

    invoke-direct {v0}, Lcom/bytedance/crash/util/t;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/c;->f:Lcom/bytedance/crash/util/t;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/c;->c:Ljava/util/List;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/c;->d:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public a(Lcom/bytedance/crash/CrashType;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/crash/CrashType;",
            ")",
            "Ljava/util/List<",
            "Lcom/bytedance/crash/CrashCallbackEx;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->e:Lcom/bytedance/crash/util/t;

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/util/t;->getList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/bytedance/crash/CrashCallbackEx;Lcom/bytedance/crash/CrashType;)V
    .locals 3

    sget-object v0, Lcom/bytedance/crash/CrashType;->ALL:Lcom/bytedance/crash/CrashType;

    if-ne p2, v0, :cond_0

    iget-object p2, p0, Lcom/bytedance/crash/runtime/c;->e:Lcom/bytedance/crash/util/t;

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/bytedance/crash/CrashType;

    const/4 v1, 0x0

    sget-object v2, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    aput-object v2, v0, v1

    invoke-virtual {p2, p1, v0}, Lcom/bytedance/crash/util/t;->addMulti(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->e:Lcom/bytedance/crash/util/t;

    invoke-virtual {v0, p2, p1}, Lcom/bytedance/crash/util/t;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public addCrashCallback(Lcom/bytedance/crash/ICrashCallback;Lcom/bytedance/crash/CrashType;)V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->a:Lcom/bytedance/crash/util/t;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/CrashType;->ALL:Lcom/bytedance/crash/CrashType;

    if-ne p2, v1, :cond_0

    iget-object p2, p0, Lcom/bytedance/crash/runtime/c;->a:Lcom/bytedance/crash/util/t;

    const/4 v1, 0x4

    new-array v1, v1, [Lcom/bytedance/crash/CrashType;

    sget-object v2, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    sget-object v2, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    const/4 v3, 0x2

    aput-object v2, v1, v3

    sget-object v2, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    const/4 v3, 0x3

    aput-object v2, v1, v3

    invoke-virtual {p2, p1, v1}, Lcom/bytedance/crash/util/t;->addMulti(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/bytedance/crash/runtime/c;->a:Lcom/bytedance/crash/util/t;

    invoke-virtual {v1, p2, p1}, Lcom/bytedance/crash/util/t;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public addCrashInfoCallback(Lcom/bytedance/crash/CrashInfoCallback;Lcom/bytedance/crash/CrashType;)V
    .locals 3

    sget-object v0, Lcom/bytedance/crash/CrashType;->ALL:Lcom/bytedance/crash/CrashType;

    if-ne p2, v0, :cond_0

    iget-object p2, p0, Lcom/bytedance/crash/runtime/c;->b:Lcom/bytedance/crash/util/t;

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/bytedance/crash/CrashType;

    const/4 v1, 0x0

    sget-object v2, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    aput-object v2, v0, v1

    invoke-virtual {p2, p1, v0}, Lcom/bytedance/crash/util/t;->addMulti(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->b:Lcom/bytedance/crash/util/t;

    invoke-virtual {v0, p2, p1}, Lcom/bytedance/crash/util/t;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public addHprofCallback(Lcom/bytedance/crash/IOOMCallback;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->d:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addOOMCallback(Lcom/bytedance/crash/IOOMCallback;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->c:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lcom/bytedance/crash/CrashType;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/crash/CrashType;",
            ")",
            "Ljava/util/List<",
            "Lcom/bytedance/crash/CrashCallbackEx;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->f:Lcom/bytedance/crash/util/t;

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/util/t;->getList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public b(Lcom/bytedance/crash/CrashCallbackEx;Lcom/bytedance/crash/CrashType;)V
    .locals 3

    sget-object v0, Lcom/bytedance/crash/CrashType;->ALL:Lcom/bytedance/crash/CrashType;

    if-ne p2, v0, :cond_0

    iget-object p2, p0, Lcom/bytedance/crash/runtime/c;->f:Lcom/bytedance/crash/util/t;

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/bytedance/crash/CrashType;

    const/4 v1, 0x0

    sget-object v2, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    aput-object v2, v0, v1

    invoke-virtual {p2, p1, v0}, Lcom/bytedance/crash/util/t;->addMulti(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->f:Lcom/bytedance/crash/util/t;

    invoke-virtual {v0, p2, p1}, Lcom/bytedance/crash/util/t;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public getANRCrashCallbackMap()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/crash/ICrashCallback;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->a:Lcom/bytedance/crash/util/t;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/crash/runtime/c;->a:Lcom/bytedance/crash/util/t;

    sget-object v2, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v1, v2}, Lcom/bytedance/crash/util/t;->getList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getCrashInfoCallback(Lcom/bytedance/crash/CrashType;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/crash/CrashType;",
            ")",
            "Ljava/util/List<",
            "Lcom/bytedance/crash/CrashInfoCallback;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->b:Lcom/bytedance/crash/util/t;

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/util/t;->getList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getHprofCallbackMap()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/crash/IOOMCallback;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->d:Ljava/util/List;

    return-object v0
.end method

.method public getJavaCrashCallbackMap()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/crash/ICrashCallback;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->a:Lcom/bytedance/crash/util/t;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/crash/runtime/c;->a:Lcom/bytedance/crash/util/t;

    sget-object v2, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v1, v2}, Lcom/bytedance/crash/util/t;->getList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getLaunchCrashCallbackMap()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/crash/ICrashCallback;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->a:Lcom/bytedance/crash/util/t;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/crash/runtime/c;->a:Lcom/bytedance/crash/util/t;

    sget-object v2, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v1, v2}, Lcom/bytedance/crash/util/t;->getList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getNativeCrashCallbackMap()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/crash/ICrashCallback;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->a:Lcom/bytedance/crash/util/t;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/crash/runtime/c;->a:Lcom/bytedance/crash/util/t;

    sget-object v2, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v1, v2}, Lcom/bytedance/crash/util/t;->getList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getOOMCallbackMap()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/crash/IOOMCallback;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->c:Ljava/util/List;

    return-object v0
.end method

.method public removeCrashCallback(Lcom/bytedance/crash/ICrashCallback;Lcom/bytedance/crash/CrashType;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->a:Lcom/bytedance/crash/util/t;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/CrashType;->ALL:Lcom/bytedance/crash/CrashType;

    if-ne p2, v1, :cond_0

    iget-object p2, p0, Lcom/bytedance/crash/runtime/c;->a:Lcom/bytedance/crash/util/t;

    invoke-virtual {p2, p1}, Lcom/bytedance/crash/util/t;->removeAll(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/bytedance/crash/runtime/c;->a:Lcom/bytedance/crash/util/t;

    invoke-virtual {v1, p2, p1}, Lcom/bytedance/crash/util/t;->removeInList(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public removeCrashInfoCallback(Lcom/bytedance/crash/CrashInfoCallback;Lcom/bytedance/crash/CrashType;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/CrashType;->ALL:Lcom/bytedance/crash/CrashType;

    if-ne p2, v0, :cond_0

    iget-object p2, p0, Lcom/bytedance/crash/runtime/c;->b:Lcom/bytedance/crash/util/t;

    invoke-virtual {p2, p1}, Lcom/bytedance/crash/util/t;->removeAll(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->b:Lcom/bytedance/crash/util/t;

    invoke-virtual {v0, p2, p1}, Lcom/bytedance/crash/util/t;->removeInList(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public removeHprofCallback(Lcom/bytedance/crash/IOOMCallback;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->d:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeOOMCallback(Lcom/bytedance/crash/IOOMCallback;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/c;->c:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method
