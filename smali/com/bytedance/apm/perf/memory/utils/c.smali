.class public Lcom/bytedance/apm/perf/memory/utils/c;
.super Landroid/os/HandlerThread;
.source "PreparedHandlerThread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/perf/memory/utils/c$a;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private a:Lcom/bytedance/apm/perf/memory/utils/c$a;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method protected onLooperPrepared()V
    .locals 2

    invoke-super {p0}, Landroid/os/HandlerThread;->onLooperPrepared()V

    const-class v0, Lcom/bytedance/apm/perf/memory/utils/c;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/apm/perf/memory/utils/c;->a:Lcom/bytedance/apm/perf/memory/utils/c$a;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lcom/bytedance/apm/perf/memory/utils/c$a;->onLooperPrepared()V

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public setPreparedCallBack(Lcom/bytedance/apm/perf/memory/utils/c$a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/perf/memory/utils/c;->a:Lcom/bytedance/apm/perf/memory/utils/c$a;

    return-void
.end method
