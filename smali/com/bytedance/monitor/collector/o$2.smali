.class Lcom/bytedance/monitor/collector/o$2;
.super Ljava/lang/Object;
.source "PerfMonitorManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/monitor/collector/o;->dumpLockInfo(Lcom/bytedance/monitor/collector/o$b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/monitor/collector/o$b;

.field final synthetic b:Lcom/bytedance/monitor/collector/o;


# direct methods
.method constructor <init>(Lcom/bytedance/monitor/collector/o;Lcom/bytedance/monitor/collector/o$b;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/collector/o$2;->b:Lcom/bytedance/monitor/collector/o;

    iput-object p2, p0, Lcom/bytedance/monitor/collector/o$2;->a:Lcom/bytedance/monitor/collector/o$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/monitor/collector/o;->a:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/monitor/collector/o$2;->a:Lcom/bytedance/monitor/collector/o$b;

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/bytedance/monitor/collector/LockMonitorManager;->dumpLockInfo()Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/bytedance/monitor/collector/o$b;->onData(Ljava/util/List;)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/bytedance/monitor/collector/o$2;->a:Lcom/bytedance/monitor/collector/o$b;

    invoke-interface {v1, v0}, Lcom/bytedance/monitor/collector/o$b;->onData(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    iget-object v1, p0, Lcom/bytedance/monitor/collector/o$2;->a:Lcom/bytedance/monitor/collector/o$b;

    invoke-interface {v1, v0}, Lcom/bytedance/monitor/collector/o$b;->onData(Ljava/util/List;)V

    :goto_0
    return-void
.end method
