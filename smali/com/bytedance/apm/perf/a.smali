.class public abstract Lcom/bytedance/apm/perf/a;
.super Ljava/lang/Object;
.source "AbstractPerfCollector.java"

# interfaces
.implements Lcom/bytedance/apm/thread/b$b;
.implements Lcom/bytedance/services/apm/api/IActivityLifeObserver;
.implements Lcom/bytedance/services/slardar/config/a;


# static fields
.field private static final c:Ljava/lang/String; = "AbstractPerfCollector"


# instance fields
.field protected a:Ljava/lang/String;

.field protected b:Z

.field private d:Z

.field private e:Z

.field private f:Z

.field private g:Z

.field private h:J


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/perf/a;->b:Z

    return-void
.end method

.method private final g()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/apm/perf/a;->g:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/perf/a;->g:Z

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/a;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/thread/b;->addTimeTask(Lcom/bytedance/apm/thread/b$b;)V

    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/apm/perf/a;->onStart()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/perf/a;->h:J

    return-void
.end method


# virtual methods
.method protected a(Lcom/bytedance/apm/data/type/f;)V
    .locals 1

    invoke-static {p1}, Lcom/bytedance/apm/perf/b;->wrapPerfStatus(Lcom/bytedance/apm/data/type/f;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/data/type/f;->isAddDeviceInfo()Z

    move-result v0

    invoke-static {p1, v0}, Lcom/bytedance/apm/perf/b;->wrapFilters(Lcom/bytedance/apm/data/type/f;Z)V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V

    return-void
.end method

.method protected a(Lorg/json/JSONObject;)V
    .locals 0

    return-void
.end method

.method protected abstract a()Z
.end method

.method protected abstract b()J
.end method

.method protected c()V
    .locals 0

    return-void
.end method

.method protected d()V
    .locals 0

    return-void
.end method

.method public final destroy()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/core/ActivityLifeObserver;->unregister(Lcom/bytedance/services/apm/api/IActivityLifeObserver;)V

    const-class v0, Lcom/bytedance/services/slardar/config/IConfigManager;

    invoke-static {v0}, Lcom/bytedance/news/common/service/manager/e;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/services/slardar/config/IConfigManager;

    invoke-interface {v0, p0}, Lcom/bytedance/services/slardar/config/IConfigManager;->unregisterConfigListener(Lcom/bytedance/services/slardar/config/a;)V

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/a;->d()V

    return-void
.end method

.method protected e()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/perf/a;->d:Z

    return v0
.end method

.method protected f()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/perf/a;->e:Z

    return v0
.end method

.method public final init()V
    .locals 3

    iget-boolean v0, p0, Lcom/bytedance/apm/perf/a;->f:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/a;->a:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/perf/a;->f:Z

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/bytedance/apm/core/ActivityLifeObserver;->register(Lcom/bytedance/services/apm/api/IActivityLifeObserver;)V

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/core/ActivityLifeObserver;->isForeground()Z

    move-result v1

    xor-int/2addr v1, v0

    iput-boolean v1, p0, Lcom/bytedance/apm/perf/a;->e:Z

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/a;->onInit()V

    const-class v1, Lcom/bytedance/services/slardar/config/IConfigManager;

    invoke-static {v1}, Lcom/bytedance/news/common/service/manager/e;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/services/slardar/config/IConfigManager;

    invoke-interface {v1, p0}, Lcom/bytedance/services/slardar/config/IConfigManager;->registerConfigListener(Lcom/bytedance/services/slardar/config/a;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_1

    new-array v0, v0, [Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "perf init: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/apm/perf/a;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "AbstractPerfCollector"

    invoke-static {v1, v0}, Lcom/bytedance/apm/logging/e;->d(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_1
    return-void

    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Must set collector Setting key, before init"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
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

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/apm/perf/a;->e:Z

    invoke-static {}, Lcom/bytedance/apm/c;->isStopWhenBackground()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/a;->stop()V

    :cond_0
    return-void
.end method

.method public onChange(Landroid/app/Activity;Landroidx/fragment/app/Fragment;)V
    .locals 0

    return-void
.end method

.method public onFront(Landroid/app/Activity;)V
    .locals 0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/apm/perf/a;->e:Z

    invoke-static {}, Lcom/bytedance/apm/c;->isStopWhenBackground()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/bytedance/apm/perf/a;->d:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/bytedance/apm/perf/a;->g()V

    :cond_0
    return-void
.end method

.method protected onInit()V
    .locals 0

    return-void
.end method

.method public onReady()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/perf/a;->d:Z

    invoke-direct {p0}, Lcom/bytedance/apm/perf/a;->g()V

    return-void
.end method

.method public onRefresh(Lorg/json/JSONObject;Z)V
    .locals 2

    const-string p2, "performance_modules"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object p2, p0, Lcom/bytedance/apm/perf/a;->a:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    const-string p2, "enable_upload"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    const/4 v1, 0x1

    if-ne p2, v1, :cond_2

    const/4 v0, 0x1

    :cond_2
    iput-boolean v0, p0, Lcom/bytedance/apm/perf/a;->b:Z

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/perf/a;->a(Lorg/json/JSONObject;)V

    return-void
.end method

.method protected onStart()V
    .locals 0

    return-void
.end method

.method public final onTimeEvent(J)V
    .locals 5

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/a;->b()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    iget-wide v2, p0, Lcom/bytedance/apm/perf/a;->h:J

    sub-long/2addr p1, v2

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    iget-boolean p1, p0, Lcom/bytedance/apm/perf/a;->d:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/a;->onStart()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/apm/perf/a;->h:J

    :cond_0
    return-void
.end method

.method public final stop()V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/perf/a;->g:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/perf/a;->g:Z

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/a;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/thread/b;->removeTimeTask(Lcom/bytedance/apm/thread/b$b;)V

    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/apm/perf/a;->c()V

    return-void
.end method
