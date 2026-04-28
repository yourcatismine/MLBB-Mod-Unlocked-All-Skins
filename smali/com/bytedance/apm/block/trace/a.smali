.class public abstract Lcom/bytedance/apm/block/trace/a;
.super Lcom/bytedance/apm/block/a;
.source "AbsTracer.java"

# interfaces
.implements Lcom/bytedance/apm/block/trace/d;


# static fields
.field private static final b:Ljava/lang/String; = "Matrix.AbsTracer"


# instance fields
.field private volatile a:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/block/a;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/block/trace/a;->a:Z

    return-void
.end method


# virtual methods
.method protected a()V
    .locals 0

    return-void
.end method

.method protected b()V
    .locals 0

    return-void
.end method

.method public isAlive()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/block/trace/a;->a:Z

    return v0
.end method

.method public isForeground()Z
    .locals 1

    const-class v0, Lcom/bytedance/apm6/foundation/a;

    invoke-static {v0}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm6/foundation/a;

    invoke-virtual {v0}, Lcom/bytedance/apm6/foundation/a;->isForeground()Z

    move-result v0

    return v0
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityPause(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResume(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onBackground(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onChange(Landroid/app/Activity;Landroidx/fragment/app/Fragment;)V
    .locals 0

    return-void
.end method

.method public final declared-synchronized onCloseTrace()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm/block/trace/a;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/block/trace/a;->a:Z

    invoke-virtual {p0}, Lcom/bytedance/apm/block/trace/a;->b()V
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

.method public onFront(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public final declared-synchronized onStartTrace()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm/block/trace/a;->a:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/block/trace/a;->a:Z

    invoke-virtual {p0}, Lcom/bytedance/apm/block/trace/a;->a()V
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
