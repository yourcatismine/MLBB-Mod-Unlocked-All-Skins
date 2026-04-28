.class public Lcom/bytedance/crash/runtime/n;
.super Ljava/lang/Object;
.source "NpthHandlerThread.java"


# static fields
.field private static final a:Ljava/lang/String; = "default_npth_thread"

.field private static volatile b:Lcom/bytedance/crash/runtime/s;

.field private static volatile c:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDefaultHandler()Lcom/bytedance/crash/runtime/s;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/runtime/n;->b:Lcom/bytedance/crash/runtime/s;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandlerThread()Landroid/os/HandlerThread;

    :cond_0
    sget-object v0, Lcom/bytedance/crash/runtime/n;->b:Lcom/bytedance/crash/runtime/s;

    return-object v0
.end method

.method public static getDefaultHandlerThread()Landroid/os/HandlerThread;
    .locals 3

    sget-object v0, Lcom/bytedance/crash/runtime/n;->b:Lcom/bytedance/crash/runtime/s;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/crash/runtime/n;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/runtime/n;->b:Lcom/bytedance/crash/runtime/s;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/crash/runtime/s;

    const-string v2, "default_npth_thread"

    invoke-direct {v1, v2}, Lcom/bytedance/crash/runtime/s;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/bytedance/crash/runtime/n;->b:Lcom/bytedance/crash/runtime/s;

    sget-object v1, Lcom/bytedance/crash/runtime/n;->b:Lcom/bytedance/crash/runtime/s;

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/s;->start()V

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/crash/runtime/n;->b:Lcom/bytedance/crash/runtime/s;

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/s;->getThread()Landroid/os/HandlerThread;

    move-result-object v0

    return-object v0
.end method

.method public static getMainThreadHandler()Landroid/os/Handler;
    .locals 2

    sget-object v0, Lcom/bytedance/crash/runtime/n;->c:Landroid/os/Handler;

    if-nez v0, :cond_0

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/bytedance/crash/runtime/n;->c:Landroid/os/Handler;

    :cond_0
    sget-object v0, Lcom/bytedance/crash/runtime/n;->c:Landroid/os/Handler;

    return-object v0
.end method

.method public static stopOtherTask()V
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/runtime/k;->getInstance()Lcom/bytedance/crash/runtime/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/k;->stop()V

    invoke-static {}, Lcom/bytedance/crash/anr/m;->stopMainLooperMonitor()V

    return-void
.end method
