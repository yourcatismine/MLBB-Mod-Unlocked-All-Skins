.class public Lcom/ss/bytertc/engine/adapter/VideoSinkTask;
.super Landroid/os/HandlerThread;
.source "VideoSinkTask.java"


# instance fields
.field private mHandler:Landroid/os/Handler;

.field private mLock:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "VideoSinkTaskManager"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkTask;->mLock:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public exit()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkTask;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0}, Lcom/ss/bytertc/engine/adapter/VideoSinkTask;->quitSafely()Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkTask;->mHandler:Landroid/os/Handler;

    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :catchall_0
    move-exception v1

    goto :goto_0
.end method

.method public init()V
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkTask;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0}, Lcom/ss/bytertc/engine/adapter/VideoSinkTask;->start()V

    new-instance v1, Landroid/os/Handler;

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/adapter/VideoSinkTask;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkTask;->mHandler:Landroid/os/Handler;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public post(Ljava/lang/Runnable;)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkTask;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkTask;->mHandler:Landroid/os/Handler;

    if-eqz v1, :cond_0

    invoke-virtual {v1, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public postDelayed(Ljava/lang/Runnable;J)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkTask;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkTask;->mHandler:Landroid/os/Handler;

    if-eqz v1, :cond_0

    invoke-virtual {v1, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
