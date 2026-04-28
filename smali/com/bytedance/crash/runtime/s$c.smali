.class Lcom/bytedance/crash/runtime/s$c;
.super Landroid/os/HandlerThread;
.source "ThreadWithHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/runtime/s;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "c"
.end annotation


# static fields
.field static final c:I = 0x5


# instance fields
.field volatile a:I

.field volatile b:Z

.field final synthetic d:Lcom/bytedance/crash/runtime/s;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/runtime/s;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/s$c;->d:Lcom/bytedance/crash/runtime/s;

    invoke-direct {p0, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/bytedance/crash/runtime/s;Ljava/lang/String;I)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/s$c;->d:Lcom/bytedance/crash/runtime/s;

    invoke-direct {p0, p2, p3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method protected onLooperPrepared()V
    .locals 4

    invoke-super {p0}, Landroid/os/HandlerThread;->onLooperPrepared()V

    iget-object v0, p0, Lcom/bytedance/crash/runtime/s$c;->d:Lcom/bytedance/crash/runtime/s;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/s;->a(Lcom/bytedance/crash/runtime/s;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/crash/runtime/s$c;->d:Lcom/bytedance/crash/runtime/s;

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    invoke-static {v1, v2}, Lcom/bytedance/crash/runtime/s;->a(Lcom/bytedance/crash/runtime/s;Landroid/os/Handler;)Landroid/os/Handler;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    iget-object v0, p0, Lcom/bytedance/crash/runtime/s$c;->d:Lcom/bytedance/crash/runtime/s;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/s;->b(Lcom/bytedance/crash/runtime/s;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/runtime/s$a;

    iget-object v2, p0, Lcom/bytedance/crash/runtime/s$c;->d:Lcom/bytedance/crash/runtime/s;

    invoke-direct {v1, v2}, Lcom/bytedance/crash/runtime/s$a;-><init>(Lcom/bytedance/crash/runtime/s;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :catchall_0
    :goto_0
    :try_start_1
    invoke-static {}, Landroid/os/Looper;->loop()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_2
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/anr/l;->getInstance(Landroid/content/Context;)Lcom/bytedance/crash/anr/l;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/anr/l;->getAnrManager()Lcom/bytedance/crash/anr/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/anr/c;->restartAnrWhenCrash()V

    iget v1, p0, Lcom/bytedance/crash/runtime/s$c;->a:I

    const/4 v2, 0x5

    const/4 v3, 0x1

    if-ge v1, v2, :cond_0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/crash/runtime/s$c;->b:Z

    if-nez v0, :cond_1

    iput-boolean v3, p0, Lcom/bytedance/crash/runtime/s$c;->b:Z

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "NPTH_ERR_MAX"

    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2}, Ljava/lang/RuntimeException;-><init>()V

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    iget v0, p0, Lcom/bytedance/crash/runtime/s$c;->a:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/bytedance/crash/runtime/s$c;->a:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_2
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method
