.class public Lcom/bytedance/watson/assist/core/cpu/c;
.super Ljava/lang/Object;
.source "ProcStatInfo.java"

# interfaces
.implements Lcom/bytedance/watson/assist/file/b;


# instance fields
.field protected a:Ljava/lang/String;

.field protected b:I

.field protected c:J

.field protected d:J

.field protected e:J

.field protected f:D

.field protected g:D


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->a:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->b:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->c:J

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->d:J

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->e:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->f:D

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->g:D

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->c:J

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->d:J

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->e:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->f:D

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->g:D

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/cpu/c;->a:Ljava/lang/String;

    iput p2, p0, Lcom/bytedance/watson/assist/core/cpu/c;->b:I

    return-void
.end method


# virtual methods
.method public calculateDelta(Lcom/bytedance/watson/assist/file/b;)V
    .locals 6

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/cpu/c;->getCpuTime()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    if-nez p1, :cond_0

    move-wide v4, v2

    goto :goto_0

    :cond_0
    check-cast p1, Lcom/bytedance/watson/assist/core/cpu/c;

    invoke-virtual {p1}, Lcom/bytedance/watson/assist/core/cpu/c;->getCpuTime()J

    move-result-wide v4

    :goto_0
    sub-long/2addr v0, v4

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->d:J

    iget-wide v4, p0, Lcom/bytedance/watson/assist/core/cpu/c;->e:J

    cmp-long p1, v4, v2

    if-nez p1, :cond_1

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->e:J

    :cond_1
    return-void
.end method

.method public getCpuTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->c:J

    return-wide v0
.end method

.method public getCpuUsage()D
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->f:D

    return-wide v0
.end method

.method public getDeltaCpuTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->d:J

    return-wide v0
.end method

.method public getMergedCpuTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->e:J

    return-wide v0
.end method

.method public getPid()I
    .locals 1

    iget v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->b:I

    return v0
.end method

.method public getProcessName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->a:Ljava/lang/String;

    return-object v0
.end method

.method public merge(Lcom/bytedance/watson/assist/file/b;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->e:J

    check-cast p1, Lcom/bytedance/watson/assist/core/cpu/c;

    invoke-virtual {p1}, Lcom/bytedance/watson/assist/core/cpu/c;->getMergedCpuTime()J

    move-result-wide v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->e:J

    return-void
.end method

.method public reset()V
    .locals 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->a:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->b:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->c:J

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->d:J

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->e:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->f:D

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->g:D

    return-void
.end method

.method public setCpuTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/watson/assist/core/cpu/c;->c:J

    return-void
.end method

.method public setCpuUsage(J)V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->d:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    invoke-static {}, Lcom/bytedance/watson/assist/utils/a;->getCpuCoreNum()I

    move-result v0

    int-to-double v0, v0

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/cpu/c;->getDeltaCpuTime()J

    move-result-wide v2

    long-to-double v2, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    long-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->f:D

    :cond_0
    return-void
.end method

.method public setMergedCpuUsage(J)V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->e:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    invoke-static {}, Lcom/bytedance/watson/assist/utils/a;->getCpuCoreNum()I

    move-result v0

    int-to-double v0, v0

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/cpu/c;->getMergedCpuTime()J

    move-result-wide v2

    long-to-double v2, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    long-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/c;->g:D

    :cond_0
    return-void
.end method

.method public setPid(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/watson/assist/core/cpu/c;->b:I

    return-void
.end method

.method public setProcessName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/cpu/c;->a:Ljava/lang/String;

    return-void
.end method

.method public toMergeString()Ljava/lang/String;
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "proc_stat:{pid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/bytedance/watson/assist/core/cpu/c;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " process_name:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/watson/assist/core/cpu/c;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " merged cpu_time:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/cpu/c;->getMergedCpuTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " cpu_usage:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/watson/assist/core/cpu/c;->g:D

    const-wide/high16 v3, 0x4059000000000000L    # 100.0

    mul-double v1, v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, "%}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "proc_stat:{pid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/bytedance/watson/assist/core/cpu/c;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " process_name:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/watson/assist/core/cpu/c;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " history cpu_time:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/cpu/c;->getCpuTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " delta cpu_time:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/cpu/c;->getDeltaCpuTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " delta cpu_time * cpuNum:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/cpu/c;->getDeltaCpuTime()J

    move-result-wide v1

    invoke-static {}, Lcom/bytedance/watson/assist/utils/a;->getCpuCoreNum()I

    move-result v3

    int-to-long v3, v3

    mul-long v1, v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " cpu_usage:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/watson/assist/core/cpu/c;->f:D

    const-wide/high16 v3, 0x4059000000000000L    # 100.0

    mul-double v1, v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, "%}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
