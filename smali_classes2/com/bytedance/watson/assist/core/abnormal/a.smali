.class public Lcom/bytedance/watson/assist/core/abnormal/a;
.super Ljava/lang/Object;
.source "AbnormalManager.java"


# static fields
.field private static final d:J = 0x1388L


# instance fields
.field private a:Lcom/bytedance/watson/assist/api/c;

.field private b:Z

.field private c:J


# direct methods
.method public constructor <init>(Lcom/bytedance/watson/assist/api/c;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/watson/assist/core/abnormal/a;->b:Z

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/abnormal/a;->a:Lcom/bytedance/watson/assist/api/c;

    return-void
.end method

.method private a()V
    .locals 7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/watson/assist/core/abnormal/a;->c:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_0

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long v6, v2, v4

    if-ltz v6, :cond_4

    :cond_0
    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/abnormal/a;->c:J

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/abnormal/a;->a:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {v0}, Lcom/bytedance/watson/assist/api/c;->getBatteryTemperature()F

    move-result v0

    iget-object v1, p0, Lcom/bytedance/watson/assist/core/abnormal/a;->a:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {v1}, Lcom/bytedance/watson/assist/api/c;->getBatteryLevel()I

    move-result v1

    iget-object v2, p0, Lcom/bytedance/watson/assist/core/abnormal/a;->a:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {v2}, Lcom/bytedance/watson/assist/api/c;->isPowerSaveMode()I

    move-result v2

    iget-object v3, p0, Lcom/bytedance/watson/assist/core/abnormal/a;->a:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {v3}, Lcom/bytedance/watson/assist/api/c;->getConfig()Lcom/bytedance/watson/assist/api/a;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/watson/assist/api/a;->getCpuSampleBatteryTemp()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    cmpl-float v3, v0, v3

    if-lez v3, :cond_1

    const/4 v3, 0x0

    goto :goto_0

    :cond_1
    const/4 v3, 0x1

    :goto_0
    iget-object v6, p0, Lcom/bytedance/watson/assist/core/abnormal/a;->a:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {v6}, Lcom/bytedance/watson/assist/api/c;->getConfig()Lcom/bytedance/watson/assist/api/a;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bytedance/watson/assist/api/a;->getCpuSampleBatteryLevel()I

    move-result v6

    if-ge v1, v6, :cond_2

    const/4 v3, 0x0

    :cond_2
    if-ne v2, v4, :cond_3

    goto :goto_1

    :cond_3
    move v5, v3

    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "updateCpuSampleEnvironment:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", temp:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", level:"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", powerSave:"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/watson/assist/utils/b;->d(Ljava/lang/String;)V

    iput-boolean v5, p0, Lcom/bytedance/watson/assist/core/abnormal/a;->b:Z

    :cond_4
    return-void
.end method


# virtual methods
.method public isAbnormalProcess(F)Z
    .locals 7

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/abnormal/a;->isCpuSampleEnvironment()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/watson/assist/core/abnormal/a;->a:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {v0}, Lcom/bytedance/watson/assist/api/c;->getConfig()Lcom/bytedance/watson/assist/api/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/api/a;->getCpuAbnormalConfig()Lcom/bytedance/watson/assist/api/a$a;

    move-result-object v0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    return v2

    :cond_1
    invoke-virtual {v0}, Lcom/bytedance/watson/assist/api/a$a;->getCpuSpeed()F

    move-result v3

    cmpl-float p1, p1, v3

    if-ltz p1, :cond_4

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/api/a$a;->getBigCpuCoreTimePercent()F

    move-result p1

    float-to-double v3, p1

    const-wide/16 v5, 0x0

    cmpl-double p1, v3, v5

    if-lez p1, :cond_3

    iget-object p1, p0, Lcom/bytedance/watson/assist/core/abnormal/a;->a:Lcom/bytedance/watson/assist/api/c;

    invoke-interface {p1}, Lcom/bytedance/watson/assist/api/c;->getProcessCpuTimePercent()Lcom/bytedance/watson/assist/api/c$b;

    move-result-object p1

    iget p1, p1, Lcom/bytedance/watson/assist/api/c$b;->bigCoreSum:F

    invoke-virtual {v0}, Lcom/bytedance/watson/assist/api/a$a;->getBigCpuCoreTimePercent()F

    move-result v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1

    :cond_3
    return v2

    :cond_4
    return v1
.end method

.method public isAbnormalThread(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public isCpuSampleEnvironment()Z
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/watson/assist/core/abnormal/a;->a()V

    iget-boolean v0, p0, Lcom/bytedance/watson/assist/core/abnormal/a;->b:Z

    return v0
.end method
