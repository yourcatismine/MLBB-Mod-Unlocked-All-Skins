.class Lcom/bytedance/framwork/core/sdklib/thread/d$b;
.super Landroid/os/HandlerThread;
.source "ThreadWithHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/framwork/core/sdklib/thread/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/framwork/core/sdklib/thread/d;


# direct methods
.method constructor <init>(Lcom/bytedance/framwork/core/sdklib/thread/d;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/thread/d$b;->a:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-direct {p0, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/bytedance/framwork/core/sdklib/thread/d;Ljava/lang/String;I)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/thread/d$b;->a:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-direct {p0, p2, p3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method protected onLooperPrepared()V
    .locals 3

    invoke-super {p0}, Landroid/os/HandlerThread;->onLooperPrepared()V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/d$b;->a:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/thread/d;->a(Lcom/bytedance/framwork/core/sdklib/thread/d;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklib/thread/d$b;->a:Lcom/bytedance/framwork/core/sdklib/thread/d;

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    invoke-static {v1, v2}, Lcom/bytedance/framwork/core/sdklib/thread/d;->a(Lcom/bytedance/framwork/core/sdklib/thread/d;Landroid/os/Handler;)Landroid/os/Handler;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/d$b;->a:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/thread/d;->b(Lcom/bytedance/framwork/core/sdklib/thread/d;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/bytedance/framwork/core/sdklib/thread/d$a;

    iget-object v2, p0, Lcom/bytedance/framwork/core/sdklib/thread/d$b;->a:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-direct {v1, v2}, Lcom/bytedance/framwork/core/sdklib/thread/d$a;-><init>(Lcom/bytedance/framwork/core/sdklib/thread/d;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :catchall_0
    :goto_0
    :try_start_1
    invoke-static {}, Landroid/os/Looper;->loop()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method
