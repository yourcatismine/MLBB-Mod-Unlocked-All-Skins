.class Lcom/bytedance/apm/internal/ApmDelegate$1;
.super Ljava/lang/Object;
.source "ApmDelegate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/internal/ApmDelegate;->init(Landroid/content/Context;Lcom/bytedance/apm/config/c;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/bytedance/apm/config/c;

.field final synthetic c:Lcom/bytedance/apm/internal/ApmDelegate;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/internal/ApmDelegate;Landroid/content/Context;Lcom/bytedance/apm/config/c;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/internal/ApmDelegate$1;->c:Lcom/bytedance/apm/internal/ApmDelegate;

    iput-object p2, p0, Lcom/bytedance/apm/internal/ApmDelegate$1;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/bytedance/apm/internal/ApmDelegate$1;->b:Lcom/bytedance/apm/config/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/apm/internal/a;->init(Landroid/content/Context;)V

    invoke-static {}, Lcom/bytedance/apm/c;->getProgressListener()Lcom/bytedance/apm/e;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/e;->functionSwitcherInited()V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate$1;->c:Lcom/bytedance/apm/internal/ApmDelegate;

    invoke-static {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->a(Lcom/bytedance/apm/internal/ApmDelegate;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Lcom/bytedance/monitor/collector/m$a;

    invoke-direct {v0}, Lcom/bytedance/monitor/collector/m$a;-><init>()V

    invoke-static {}, Lcom/bytedance/apm/internal/a;->getAtraceFlags()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/monitor/collector/m$a;->atraceTag(J)Lcom/bytedance/monitor/collector/m$a;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/apm/internal/a;->getAtraceFlags()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    cmp-long v9, v2, v4

    if-eqz v9, :cond_1

    invoke-static {v6}, Lcom/bytedance/apm/internal/a;->getSwitch(I)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1, v2}, Lcom/bytedance/monitor/collector/m$a;->enableAtrace(Z)Lcom/bytedance/monitor/collector/m$a;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/apm/internal/ApmDelegate$1;->b:Lcom/bytedance/apm/config/c;

    invoke-virtual {v2}, Lcom/bytedance/apm/config/c;->isEnableBinderMonitor()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {v6}, Lcom/bytedance/apm/internal/a;->getSwitch(I)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v1, v2}, Lcom/bytedance/monitor/collector/m$a;->enableBinder(Z)Lcom/bytedance/monitor/collector/m$a;

    move-result-object v1

    const/16 v2, 0x40

    invoke-static {v2}, Lcom/bytedance/apm/internal/a;->getSwitch(I)Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/bytedance/monitor/collector/m$a;->enableStackSampling(Z)Lcom/bytedance/monitor/collector/m$a;

    move-result-object v1

    invoke-virtual {v1, v8}, Lcom/bytedance/monitor/collector/m$a;->enableLock(Z)Lcom/bytedance/monitor/collector/m$a;

    move-result-object v1

    invoke-virtual {v1, v7}, Lcom/bytedance/monitor/collector/m$a;->enableLooperMonitor(Z)Lcom/bytedance/monitor/collector/m$a;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/apm/internal/a;->getMonitorRunMode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/bytedance/monitor/collector/m$a;->runMode(I)Lcom/bytedance/monitor/collector/m$a;

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/m$a;->build()Lcom/bytedance/monitor/collector/m;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/monitor/collector/o;->init(Landroid/content/Context;Lcom/bytedance/monitor/collector/m;)V

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/o;->start()V

    :cond_3
    return-void
.end method
