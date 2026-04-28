.class public Lcom/bytedance/apm/a;
.super Ljava/lang/Object;
.source "Apm.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/a$a;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/a$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/a;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/a;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/a$a;->a()Lcom/bytedance/apm/a;

    move-result-object v0

    return-object v0
.end method

.method public static setReportMode(Lcom/bytedance/apm/config/d;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/internal/ApmDelegate;->setReportConfig(Lcom/bytedance/apm/config/d;)V

    return-void
.end method


# virtual methods
.method public clearAllLogSync()V
    .locals 3

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->clearBufferLogSync()V

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    const-wide/16 v1, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/internal/ApmDelegate;->clearLegacyLogSync(J)V

    return-void
.end method

.method public clearBufferLog()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->clearBufferLog()V

    return-void
.end method

.method public clearLegacyLog(J)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/internal/ApmDelegate;->clearLegacyLog(J)V

    return-void
.end method

.method public destroyAllPlugins()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->destroyAllPlugins()V

    return-void
.end method

.method public init(Landroid/content/Context;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/internal/ApmDelegate;->init(Landroid/content/Context;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object p1

    new-instance v0, Lcom/bytedance/apm/a$1;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/a$1;-><init>(Lcom/bytedance/apm/a;)V

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public init(Landroid/content/Context;Lcom/bytedance/apm/config/c;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/internal/ApmDelegate;->init(Landroid/content/Context;Lcom/bytedance/apm/config/c;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object p1

    new-instance p2, Lcom/bytedance/apm/a$2;

    invoke-direct {p2, p0}, Lcom/bytedance/apm/a$2;-><init>(Lcom/bytedance/apm/a;)V

    invoke-virtual {p1, p2}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public newStartConfigBuilder()Lcom/bytedance/apm/config/e$a;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->newStartConfigBuilder()Lcom/bytedance/apm/config/e$a;

    move-result-object v0

    return-object v0
.end method

.method public pause()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->pause()V

    return-void
.end method

.method public restart(Lcom/bytedance/apm/config/e;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/internal/ApmDelegate;->restart(Lcom/bytedance/apm/config/e;)V

    return-void
.end method

.method public resume()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->resume()V

    return-void
.end method

.method public start(Lcom/bytedance/apm/config/e;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/internal/ApmDelegate;->start(Lcom/bytedance/apm/config/e;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/c;->getInstance()Lcom/bytedance/apm/thread/c;

    move-result-object p1

    new-instance v0, Lcom/bytedance/apm/a$3;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/a$3;-><init>(Lcom/bytedance/apm/a;)V

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/thread/c;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public startAllPlugins()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->startAllPlugins()V

    return-void
.end method

.method public stop()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->stop()V

    return-void
.end method

.method public stopAllPlugins()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->stopAllPlugins()V

    return-void
.end method

.method public traceConfig(Lcom/bytedance/apm/trace/e;)Lcom/bytedance/apm/a;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/internal/ApmDelegate;->setTraceConfig(Lcom/bytedance/apm/trace/e;)V

    return-object p0
.end method

.method public traceListener(Lcom/bytedance/apm/trace/a;)Lcom/bytedance/apm/a;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/internal/ApmDelegate;->setTraceListener(Lcom/bytedance/apm/trace/a;)V

    return-object p0
.end method
