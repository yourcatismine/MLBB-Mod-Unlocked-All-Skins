.class public Lcom/bytedance/apm6/cpu/collect/a;
.super Ljava/lang/Object;
.source "CpuCacheItem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm6/cpu/collect/a$a;
    }
.end annotation


# instance fields
.field private a:Lcom/bytedance/apm6/cpu/collect/a$a;

.field private b:D

.field private c:D

.field private d:D

.field private e:D

.field private f:Ljava/lang/String;

.field private g:J

.field private h:I


# direct methods
.method public constructor <init>(Lcom/bytedance/apm6/cpu/collect/a$a;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/collect/a;->a:Lcom/bytedance/apm6/cpu/collect/a$a;

    iput-wide p2, p0, Lcom/bytedance/apm6/cpu/collect/a;->g:J

    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/apm6/cpu/collect/a;->h:I

    return-void
.end method


# virtual methods
.method public addRate(D)V
    .locals 3

    const-wide/16 v0, 0x0

    cmpg-double v2, p1, v0

    if-gez v2, :cond_0

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/a;->b:D

    add-double/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/a;->b:D

    return-void
.end method

.method public addSpeed(D)V
    .locals 3

    const-wide/16 v0, 0x0

    cmpg-double v2, p1, v0

    if-gez v2, :cond_0

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/a;->d:D

    add-double/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/a;->d:D

    return-void
.end method

.method public addTimes()V
    .locals 1

    iget v0, p0, Lcom/bytedance/apm6/cpu/collect/a;->h:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/bytedance/apm6/cpu/collect/a;->h:I

    return-void
.end method

.method public getFirstTs()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/a;->g:J

    return-wide v0
.end method

.method public getMetricCpuSpeed()D
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/a;->d:D

    return-wide v0
.end method

.method public getMetricMaxCpuSpeed()D
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/a;->e:D

    return-wide v0
.end method

.method public getMetricMaxRate()D
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/a;->c:D

    return-wide v0
.end method

.method public getMetricRate()D
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/a;->b:D

    return-wide v0
.end method

.method public getSceneString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/a;->f:Ljava/lang/String;

    return-object v0
.end method

.method public getTimes()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm6/cpu/collect/a;->h:I

    return v0
.end method

.method public getType()Lcom/bytedance/apm6/cpu/collect/a$a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/a;->a:Lcom/bytedance/apm6/cpu/collect/a$a;

    return-object v0
.end method

.method public injectScene(Ljava/lang/String;)Lcom/bytedance/apm6/cpu/collect/a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/collect/a;->f:Ljava/lang/String;

    return-object p0
.end method

.method public refreshMaxRate(D)V
    .locals 3

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/a;->c:D

    cmpg-double v2, v0, p1

    if-gez v2, :cond_0

    iput-wide p1, p0, Lcom/bytedance/apm6/cpu/collect/a;->c:D

    :cond_0
    return-void
.end method

.method public refreshMaxSpeed(D)V
    .locals 3

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/collect/a;->e:D

    cmpg-double v2, v0, p1

    if-gez v2, :cond_0

    iput-wide p1, p0, Lcom/bytedance/apm6/cpu/collect/a;->e:D

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CpuCacheItem{type="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/collect/a;->a:Lcom/bytedance/apm6/cpu/collect/a$a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", metricRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/cpu/collect/a;->b:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", metricMaxRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/cpu/collect/a;->c:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", metricCpuStats="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/cpu/collect/a;->d:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", metricMaxCpuStats="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/cpu/collect/a;->e:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", sceneString=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/collect/a;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', firstTs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/cpu/collect/a;->g:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", times="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/apm6/cpu/collect/a;->h:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
