.class public Lcom/moba/unityplugin/cpu/Stat;
.super Ljava/lang/Object;
.source "Stat.java"


# instance fields
.field public idletime:J

.field public iowaittime:J

.field public irqtime:J

.field public nicetime:J

.field public readDataTime:J

.field public softirqtime:J

.field public systemtime:J

.field public usertime:J


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getTotalTime()J
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    iget-wide v0, p0, Lcom/moba/unityplugin/cpu/Stat;->readDataTime:J

    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/moba/unityplugin/cpu/Stat;->usertime:J

    iget-wide v2, p0, Lcom/moba/unityplugin/cpu/Stat;->nicetime:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/moba/unityplugin/cpu/Stat;->systemtime:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/moba/unityplugin/cpu/Stat;->idletime:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/moba/unityplugin/cpu/Stat;->iowaittime:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/moba/unityplugin/cpu/Stat;->irqtime:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/moba/unityplugin/cpu/Stat;->softirqtime:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getUsedCpuTime()J
    .locals 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    iget-wide v0, p0, Lcom/moba/unityplugin/cpu/Stat;->readDataTime:J

    iget-wide v2, p0, Lcom/moba/unityplugin/cpu/Stat;->idletime:J

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    sub-long/2addr v0, v2

    return-wide v0

    :cond_1
    iget-wide v0, p0, Lcom/moba/unityplugin/cpu/Stat;->usertime:J

    iget-wide v2, p0, Lcom/moba/unityplugin/cpu/Stat;->nicetime:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/moba/unityplugin/cpu/Stat;->systemtime:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/moba/unityplugin/cpu/Stat;->iowaittime:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/moba/unityplugin/cpu/Stat;->irqtime:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/moba/unityplugin/cpu/Stat;->softirqtime:J

    add-long/2addr v0, v2

    return-wide v0
.end method
