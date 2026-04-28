.class public Lcom/moba/unityplugin/cpu/CPURate;
.super Ljava/lang/Object;
.source "CPURate.java"


# instance fields
.field private app:F

.field private cpus:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private sys:F


# direct methods
.method public constructor <init>(Lcom/moba/unityplugin/cpu/SysStat;Lcom/moba/unityplugin/cpu/SysStat;F)V
    .locals 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iput v0, p0, Lcom/moba/unityplugin/cpu/CPURate;->sys:F

    iput v0, p0, Lcom/moba/unityplugin/cpu/CPURate;->app:F

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/moba/unityplugin/cpu/CPURate;->cpus:Ljava/util/List;

    if-eqz p1, :cond_8

    if-nez p2, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {p1}, Lcom/moba/unityplugin/cpu/SysStat;->getCpu()Lcom/moba/unityplugin/cpu/Stat;

    move-result-object v2

    invoke-virtual {p2}, Lcom/moba/unityplugin/cpu/SysStat;->getCpu()Lcom/moba/unityplugin/cpu/Stat;

    move-result-object v3

    if-eqz v2, :cond_8

    if-nez v3, :cond_1

    goto/16 :goto_3

    :cond_1
    invoke-virtual {v3}, Lcom/moba/unityplugin/cpu/Stat;->getTotalTime()J

    move-result-wide v3

    invoke-virtual {v2}, Lcom/moba/unityplugin/cpu/Stat;->getTotalTime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x0

    cmp-long v2, v3, v5

    if-nez v2, :cond_2

    return-void

    :cond_2
    const/high16 v2, 0x42c80000    # 100.0f

    mul-float p3, p3, v2

    long-to-float v3, v3

    div-float/2addr p3, v3

    iput p3, p0, Lcom/moba/unityplugin/cpu/CPURate;->app:F

    invoke-virtual {p1}, Lcom/moba/unityplugin/cpu/SysStat;->getCpuNs()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p2}, Lcom/moba/unityplugin/cpu/SysStat;->getCpuNs()Ljava/util/List;

    move-result-object p2

    if-eqz p1, :cond_8

    if-eqz p2, :cond_8

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v4

    if-eq p3, v4, :cond_3

    goto :goto_3

    :cond_3
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, p3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v4, p0, Lcom/moba/unityplugin/cpu/CPURate;->cpus:Ljava/util/List;

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v4, p3, :cond_7

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/moba/unityplugin/cpu/Stat;

    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/moba/unityplugin/cpu/Stat;

    if-eqz v6, :cond_6

    if-eqz v7, :cond_6

    invoke-virtual {v7}, Lcom/moba/unityplugin/cpu/Stat;->getUsedCpuTime()J

    move-result-wide v7

    invoke-virtual {v6}, Lcom/moba/unityplugin/cpu/Stat;->getUsedCpuTime()J

    move-result-wide v9

    sub-long/2addr v7, v9

    long-to-float v6, v7

    mul-float v6, v6, v2

    div-float/2addr v6, v3

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v7

    cmpg-float v7, v7, v0

    if-gez v7, :cond_4

    move-object v6, v1

    goto :goto_1

    :cond_4
    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v7

    cmpl-float v7, v7, v2

    if-lez v7, :cond_5

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    :cond_5
    :goto_1
    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v7

    add-float/2addr v5, v7

    goto :goto_2

    :cond_6
    move-object v6, v1

    :goto_2
    iget-object v7, p0, Lcom/moba/unityplugin/cpu/CPURate;->cpus:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_7
    if-lez p3, :cond_8

    int-to-float p1, p3

    div-float/2addr v5, p1

    iput v5, p0, Lcom/moba/unityplugin/cpu/CPURate;->sys:F

    :cond_8
    :goto_3
    return-void
.end method


# virtual methods
.method public getApp()F
    .locals 1

    iget v0, p0, Lcom/moba/unityplugin/cpu/CPURate;->app:F

    return v0
.end method

.method public getCpus()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/moba/unityplugin/cpu/CPURate;->cpus:Ljava/util/List;

    return-object v0
.end method

.method public getSys()F
    .locals 1

    iget v0, p0, Lcom/moba/unityplugin/cpu/CPURate;->sys:F

    return v0
.end method
