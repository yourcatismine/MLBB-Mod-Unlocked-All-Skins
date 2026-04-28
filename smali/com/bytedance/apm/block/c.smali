.class public Lcom/bytedance/apm/block/c;
.super Lcom/bytedance/apm/block/a;
.source "BlockDetector.java"

# interfaces
.implements Lcom/bytedance/apm/i;
.implements Lcom/bytedance/services/apm/api/IActivityLifeObserver;


# static fields
.field private static final a:Ljava/lang/String; = "BlockDetector"


# instance fields
.field private b:Z

.field private c:Z

.field private d:Lcom/bytedance/apm/block/k;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/block/a;-><init>()V

    invoke-static {}, Lcom/bytedance/apm/block/k;->a()Lcom/bytedance/apm/block/k;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/block/c;->d:Lcom/bytedance/apm/block/k;

    return-void
.end method


# virtual methods
.method public dispatchBegin(Ljava/lang/String;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/bytedance/apm/block/a;->dispatchBegin(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/bytedance/apm/block/c;->c:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/block/c;->d:Lcom/bytedance/apm/block/k;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/block/k;->printStart(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public dispatchEnd(JJJJZ)V
    .locals 0

    invoke-super/range {p0 .. p9}, Lcom/bytedance/apm/block/a;->dispatchEnd(JJJJZ)V

    iget-boolean p1, p0, Lcom/bytedance/apm/block/c;->c:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/apm/block/c;->d:Lcom/bytedance/apm/block/k;

    invoke-virtual {p1, p9}, Lcom/bytedance/apm/block/k;->printEnd(Z)V

    :cond_0
    return-void
.end method

.method public init()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/core/ActivityLifeObserver;->register(Lcom/bytedance/services/apm/api/IActivityLifeObserver;)V

    invoke-static {p0}, Lcom/bytedance/apm/j;->addListener(Lcom/bytedance/apm/i;)V

    iget-object v0, p0, Lcom/bytedance/apm/block/c;->d:Lcom/bytedance/apm/block/k;

    invoke-virtual {v0}, Lcom/bytedance/apm/block/k;->init()V

    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/block/trace/g;->addObserver(Lcom/bytedance/apm/block/a;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/block/c;->b:Z

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "BlockDetector init: "

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "BlockDetector"

    invoke-static {v1, v0}, Lcom/bytedance/apm/logging/e;->d(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    return-void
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

    invoke-virtual {p0}, Lcom/bytedance/apm/block/c;->stop()V

    return-void
.end method

.method public onChange(Landroid/app/Activity;Landroidx/fragment/app/Fragment;)V
    .locals 0

    return-void
.end method

.method public onFront(Landroid/app/Activity;)V
    .locals 0

    invoke-virtual {p0}, Lcom/bytedance/apm/block/c;->start()V

    return-void
.end method

.method public onRefresh(Lcom/bytedance/apm/config/g;)V
    .locals 7

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/apm/config/g;->getBlockThreshold()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/bytedance/apm/config/g;->getSeriousBlockThreshold()J

    move-result-wide v2

    invoke-virtual {p1}, Lcom/bytedance/apm/config/g;->isEnableGfxMonitor()Z

    move-result v4

    invoke-virtual {p1}, Lcom/bytedance/apm/config/g;->isBlockDumpStackEnable()Z

    move-result v5

    iget-object v6, p0, Lcom/bytedance/apm/block/c;->d:Lcom/bytedance/apm/block/k;

    invoke-virtual {v6, v4}, Lcom/bytedance/apm/block/k;->setEnableGfxMonitor(Z)V

    iget-object v4, p0, Lcom/bytedance/apm/block/c;->d:Lcom/bytedance/apm/block/k;

    invoke-virtual {v4, v0, v1}, Lcom/bytedance/apm/block/k;->setBlockInterval(J)V

    iget-object v0, p0, Lcom/bytedance/apm/block/c;->d:Lcom/bytedance/apm/block/k;

    invoke-virtual {v0, v2, v3}, Lcom/bytedance/apm/block/k;->setSeriousBlockInterval(J)V

    iget-object v0, p0, Lcom/bytedance/apm/block/c;->d:Lcom/bytedance/apm/block/k;

    invoke-virtual {v0, v5}, Lcom/bytedance/apm/block/k;->setEnableDumpStack(Z)V

    iget-object v0, p0, Lcom/bytedance/apm/block/c;->d:Lcom/bytedance/apm/block/k;

    invoke-static {}, Lcom/bytedance/apm/c;->isNeedSalvage()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_2

    invoke-virtual {p1}, Lcom/bytedance/apm/config/g;->isBlockEnableUpload()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x1

    :goto_1
    invoke-virtual {v0, v1}, Lcom/bytedance/apm/block/k;->setNeedMonitorBlock(Z)V

    iget-object v0, p0, Lcom/bytedance/apm/block/c;->d:Lcom/bytedance/apm/block/k;

    invoke-static {}, Lcom/bytedance/apm/c;->isNeedSalvage()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p1}, Lcom/bytedance/apm/config/g;->isSeriousBlockEnableUpload()Z

    move-result p1

    if-eqz p1, :cond_4

    :cond_3
    const/4 v2, 0x1

    :cond_4
    invoke-virtual {v0, v2}, Lcom/bytedance/apm/block/k;->setNeedMonitorSeriousBlock(Z)V

    return-void
.end method

.method public setBlockThresholdMs(J)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/block/c;->d:Lcom/bytedance/apm/block/k;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/block/k;->setBlockInterval(J)V

    return-void
.end method

.method public setWithSeriousBlockDetect(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/block/c;->d:Lcom/bytedance/apm/block/k;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/block/k;->setWithSeriousBlock(Z)V

    return-void
.end method

.method public start()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/apm/block/c;->b:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/apm/block/c;->c:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/block/c;->c:Z

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "BlockDetector start: "

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "BlockDetector"

    invoke-static {v1, v0}, Lcom/bytedance/apm/logging/e;->d(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public stop()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/apm/block/c;->c:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/block/c;->c:Z

    iget-object v1, p0, Lcom/bytedance/apm/block/c;->d:Lcom/bytedance/apm/block/k;

    invoke-virtual {v1, v0}, Lcom/bytedance/apm/block/k;->printEnd(Z)V

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "BlockDetector stop: "

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "BlockDetector"

    invoke-static {v1, v0}, Lcom/bytedance/apm/logging/e;->d(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_1
    return-void
.end method
