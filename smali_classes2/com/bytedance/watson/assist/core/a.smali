.class public Lcom/bytedance/watson/assist/core/a;
.super Ljava/lang/Object;
.source "AssistStatImp.java"

# interfaces
.implements Lcom/bytedance/watson/assist/api/c;


# static fields
.field private static volatile a:Lcom/bytedance/watson/assist/core/a;


# instance fields
.field private b:Landroid/content/Context;

.field private c:Lcom/bytedance/watson/assist/core/battery/a;

.field private d:Lcom/bytedance/watson/assist/core/thermal/a;

.field private e:Lcom/bytedance/watson/assist/core/cpu/a;

.field private f:Lcom/bytedance/watson/assist/core/abnormal/a;

.field private g:Lcom/bytedance/watson/assist/api/a;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    sget-object v0, Lcom/bytedance/watson/assist/api/a;->DEFAULT:Lcom/bytedance/watson/assist/api/a;

    invoke-direct {p0, p1, v0}, Lcom/bytedance/watson/assist/core/a;-><init>(Landroid/content/Context;Lcom/bytedance/watson/assist/api/a;)V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/bytedance/watson/assist/api/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/a;->b:Landroid/content/Context;

    if-nez p2, :cond_0

    sget-object p2, Lcom/bytedance/watson/assist/api/a;->DEFAULT:Lcom/bytedance/watson/assist/api/a;

    :cond_0
    iput-object p2, p0, Lcom/bytedance/watson/assist/core/a;->g:Lcom/bytedance/watson/assist/api/a;

    new-instance p1, Lcom/bytedance/watson/assist/core/battery/a;

    iget-object p2, p0, Lcom/bytedance/watson/assist/core/a;->b:Landroid/content/Context;

    invoke-direct {p1, p2, p0}, Lcom/bytedance/watson/assist/core/battery/a;-><init>(Landroid/content/Context;Lcom/bytedance/watson/assist/api/c;)V

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/a;->c:Lcom/bytedance/watson/assist/core/battery/a;

    new-instance p1, Lcom/bytedance/watson/assist/core/thermal/a;

    iget-object p2, p0, Lcom/bytedance/watson/assist/core/a;->b:Landroid/content/Context;

    invoke-direct {p1, p2, p0}, Lcom/bytedance/watson/assist/core/thermal/a;-><init>(Landroid/content/Context;Lcom/bytedance/watson/assist/api/c;)V

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/a;->d:Lcom/bytedance/watson/assist/core/thermal/a;

    new-instance p1, Lcom/bytedance/watson/assist/core/cpu/a;

    iget-object p2, p0, Lcom/bytedance/watson/assist/core/a;->b:Landroid/content/Context;

    invoke-direct {p1, p2, p0}, Lcom/bytedance/watson/assist/core/cpu/a;-><init>(Landroid/content/Context;Lcom/bytedance/watson/assist/api/c;)V

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/a;->e:Lcom/bytedance/watson/assist/core/cpu/a;

    new-instance p1, Lcom/bytedance/watson/assist/core/abnormal/a;

    invoke-direct {p1, p0}, Lcom/bytedance/watson/assist/core/abnormal/a;-><init>(Lcom/bytedance/watson/assist/api/c;)V

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/a;->f:Lcom/bytedance/watson/assist/core/abnormal/a;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/bytedance/watson/assist/core/a;
    .locals 2

    sget-object v0, Lcom/bytedance/watson/assist/core/a;->a:Lcom/bytedance/watson/assist/core/a;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/watson/assist/core/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/watson/assist/core/a;->a:Lcom/bytedance/watson/assist/core/a;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/watson/assist/core/a;

    invoke-direct {v1, p0}, Lcom/bytedance/watson/assist/core/a;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/bytedance/watson/assist/core/a;->a:Lcom/bytedance/watson/assist/core/a;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    sget-object p0, Lcom/bytedance/watson/assist/core/a;->a:Lcom/bytedance/watson/assist/core/a;

    return-object p0
.end method


# virtual methods
.method public end()V
    .locals 1

    const-string v0, "end"

    invoke-static {v0}, Lcom/bytedance/watson/assist/utils/b;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->c:Lcom/bytedance/watson/assist/core/battery/a;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/battery/a;->end()V

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->d:Lcom/bytedance/watson/assist/core/thermal/a;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/thermal/a;->end()V

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->e:Lcom/bytedance/watson/assist/core/cpu/a;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/cpu/a;->end()V

    return-void
.end method

.method public getBatteryLevel()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->c:Lcom/bytedance/watson/assist/core/battery/a;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/battery/a;->getBatteryLevel()I

    move-result v0

    return v0
.end method

.method public getBatteryTemperature()F
    .locals 1

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->c:Lcom/bytedance/watson/assist/core/battery/a;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/battery/a;->getBatteryTemperature()F

    move-result v0

    return v0
.end method

.method public getConfig()Lcom/bytedance/watson/assist/api/a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->g:Lcom/bytedance/watson/assist/api/a;

    return-object v0
.end method

.method public getCpuFactorTag()Lcom/bytedance/watson/assist/api/c$a;
    .locals 2

    new-instance v0, Lcom/bytedance/watson/assist/api/c$a;

    invoke-direct {v0}, Lcom/bytedance/watson/assist/api/c$a;-><init>()V

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->getCpuHardware()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/watson/assist/api/c$a;->cpuHardware:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->isCharging()Z

    move-result v1

    iput-boolean v1, v0, Lcom/bytedance/watson/assist/api/c$a;->isCharging:Z

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->getBatteryLevel()I

    move-result v1

    iput v1, v0, Lcom/bytedance/watson/assist/api/c$a;->batteryLevel:I

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->getCurrentThermalStatus()I

    move-result v1

    iput v1, v0, Lcom/bytedance/watson/assist/api/c$a;->thermalStatus:I

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->isPowerSaveMode()I

    move-result v1

    iput v1, v0, Lcom/bytedance/watson/assist/api/c$a;->powerSaveMode:I

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->getBatteryTemperature()F

    move-result v1

    iput v1, v0, Lcom/bytedance/watson/assist/api/c$a;->batteryThermal:F

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->getProcessCpuTimeFreqPercent()Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/watson/assist/api/c$a;->processCpuTimeFreqPercent:Ljava/util/List;

    return-object v0
.end method

.method public getCpuHardware()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/watson/assist/utils/a;->getCpuHardware()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentThermalStatus()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->d:Lcom/bytedance/watson/assist/core/thermal/a;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/thermal/a;->getCurrentThermalStatus()I

    move-result v0

    return v0
.end method

.method public getProcCpuTimeDetail()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->e:Lcom/bytedance/watson/assist/core/cpu/a;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/cpu/a;->getProcCpuTimeDetail()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getProcCpuUsage()D
    .locals 2

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->e:Lcom/bytedance/watson/assist/core/cpu/a;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/cpu/a;->getProcCpuUsage()D

    move-result-wide v0

    return-wide v0
.end method

.method public getProcessCpuTimeFreqPercent()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->e:Lcom/bytedance/watson/assist/core/cpu/a;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/cpu/a;->getProcessCpuTimeFreqPercent()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getProcessCpuTimePercent()Lcom/bytedance/watson/assist/api/c$b;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->e:Lcom/bytedance/watson/assist/core/cpu/a;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/cpu/a;->getProcessCpuTimePercent()Lcom/bytedance/watson/assist/api/c$b;

    move-result-object v0

    return-object v0
.end method

.method public getThreadCpuTimeDetail(I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->e:Lcom/bytedance/watson/assist/core/cpu/a;

    invoke-virtual {v0, p1}, Lcom/bytedance/watson/assist/core/cpu/a;->getThreadCpuTimeDetail(I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getThreadCpuTimeFreqPercent(I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->e:Lcom/bytedance/watson/assist/core/cpu/a;

    invoke-virtual {v0, p1}, Lcom/bytedance/watson/assist/core/cpu/a;->getThreadCpuTimeFreqPercent(I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getThreadCpuUsage(I)D
    .locals 2

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->e:Lcom/bytedance/watson/assist/core/cpu/a;

    invoke-virtual {v0, p1}, Lcom/bytedance/watson/assist/core/cpu/a;->getThreadCpuUsage(I)D

    move-result-wide v0

    return-wide v0
.end method

.method public isCharging()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->c:Lcom/bytedance/watson/assist/core/battery/a;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/battery/a;->isCharging()Z

    move-result v0

    return v0
.end method

.method public isCpuAbnormalProcess(F)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->f:Lcom/bytedance/watson/assist/core/abnormal/a;

    invoke-virtual {v0, p1}, Lcom/bytedance/watson/assist/core/abnormal/a;->isAbnormalProcess(F)Z

    move-result p1

    return p1
.end method

.method public isCpuAbnormalThread(I)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->f:Lcom/bytedance/watson/assist/core/abnormal/a;

    invoke-virtual {v0, p1}, Lcom/bytedance/watson/assist/core/abnormal/a;->isAbnormalThread(I)Z

    move-result p1

    return p1
.end method

.method public isCpuSampleEnvironment()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->f:Lcom/bytedance/watson/assist/core/abnormal/a;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/abnormal/a;->isCpuSampleEnvironment()Z

    move-result v0

    return v0
.end method

.method public isPowerSaveMode()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->c:Lcom/bytedance/watson/assist/core/battery/a;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/battery/a;->isPowerSaveMode()I

    move-result v0

    return v0
.end method

.method public refreshCpuStat()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->e:Lcom/bytedance/watson/assist/core/cpu/a;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/cpu/a;->refresh()V

    return-void
.end method

.method public start()Lcom/bytedance/watson/assist/api/c;
    .locals 1

    const-string v0, "start"

    invoke-static {v0}, Lcom/bytedance/watson/assist/utils/b;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->c:Lcom/bytedance/watson/assist/core/battery/a;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/battery/a;->start()V

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->d:Lcom/bytedance/watson/assist/core/thermal/a;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/thermal/a;->start()V

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/a;->e:Lcom/bytedance/watson/assist/core/cpu/a;

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/core/cpu/a;->start()V

    return-object p0
.end method

.method public test()V
    .locals 5

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->refreshCpuStat()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "get cpu hardware:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->getCpuHardware()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " is power save mode : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->isPowerSaveMode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " is charging : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->isCharging()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " get capacity : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->getBatteryLevel()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " get temperature status : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->getCurrentThermalStatus()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " get battery temperature : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->getBatteryTemperature()F

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->getBatteryTemperature()F

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " is cpu sample environment : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->isCpuSampleEnvironment()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " is cpu abnormal process : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const v2, 0x411e6666    # 9.9f

    invoke-virtual {p0, v2}, Lcom/bytedance/watson/assist/core/a;->isCpuAbnormalProcess(F)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " get cpu cur freq : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/bytedance/watson/assist/utils/a;->getClusterCurrentFreq(I)J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, " get cpu max freq: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/bytedance/watson/assist/utils/a;->getClusterMaxFreq(I)J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, " get cpu min freq: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/bytedance/watson/assist/utils/a;->getClusterMinFreq(I)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " get process cpu usage : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->getProcCpuUsage()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " get cluster info list : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/watson/assist/utils/a;->getCpuClusterInfoList()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " get cpu scaling max : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-static {v2}, Lcom/bytedance/watson/assist/utils/a;->getClusterMaxFreq(I)J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, " get cpu scaling max level: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/bytedance/watson/assist/utils/a;->getClusterMaxFreqLevel(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " get process cpu time percent : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->getProcessCpuTimePercent()Lcom/bytedance/watson/assist/api/c$b;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/watson/assist/utils/b;->d(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/watson/assist/core/a;->b:Landroid/content/Context;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/watson/assist/utils/b;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public test(I)V
    .locals 3

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/a;->test()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "get thread cpu usage :"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/bytedance/watson/assist/core/a;->getThreadCpuUsage(I)D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/watson/assist/utils/b;->d(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "get thread cpu time detail :"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/bytedance/watson/assist/core/a;->getThreadCpuTimeDetail(I)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/watson/assist/utils/b;->d(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "get thread cpu time percent :"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/bytedance/watson/assist/core/a;->getThreadCpuTimeFreqPercent(I)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/watson/assist/utils/b;->d(Ljava/lang/String;)V

    return-void
.end method

.method public updateConfig(Lcom/bytedance/watson/assist/api/a;)V
    .locals 0

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/a;->g:Lcom/bytedance/watson/assist/api/a;

    :cond_0
    return-void
.end method
