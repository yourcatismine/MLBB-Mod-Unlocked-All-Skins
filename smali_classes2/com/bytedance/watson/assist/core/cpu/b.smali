.class public Lcom/bytedance/watson/assist/core/cpu/b;
.super Ljava/lang/Object;
.source "CpuTimeStatInfo.java"

# interfaces
.implements Lcom/bytedance/watson/assist/file/b;


# instance fields
.field private a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field private b:J

.field private c:J

.field private d:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->a:Ljava/util/List;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->b:J

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->c:J

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->d:J

    return-void
.end method


# virtual methods
.method public calculateDelta(Lcom/bytedance/watson/assist/file/b;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/cpu/b;->getTotalCpuTime()J

    move-result-wide v0

    check-cast p1, Lcom/bytedance/watson/assist/core/cpu/b;

    invoke-virtual {p1}, Lcom/bytedance/watson/assist/core/cpu/b;->getTotalCpuTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->c:J

    iget-wide v2, p0, Lcom/bytedance/watson/assist/core/cpu/b;->d:J

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-nez p1, :cond_1

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->d:J

    :cond_1
    return-void
.end method

.method public getDeltaCpuTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->c:J

    return-wide v0
.end method

.method public getMergedDeltaCpuTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->d:J

    return-wide v0
.end method

.method public getTotalCpuTime()J
    .locals 7

    iget-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->b:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    iget-wide v3, p0, Lcom/bytedance/watson/assist/core/cpu/b;->b:J

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/bytedance/watson/assist/core/cpu/b;->b:J

    goto :goto_0

    :cond_1
    iget-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->b:J

    return-wide v0
.end method

.method public merge(Lcom/bytedance/watson/assist/file/b;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->d:J

    check-cast p1, Lcom/bytedance/watson/assist/core/cpu/b;

    invoke-virtual {p1}, Lcom/bytedance/watson/assist/core/cpu/b;->getMergedDeltaCpuTime()J

    move-result-wide v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->d:J

    return-void
.end method

.method public putFreqTimeMap(Ljava/util/LinkedHashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public reset()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->b:J

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->c:J

    iput-wide v0, p0, Lcom/bytedance/watson/assist/core/cpu/b;->d:J

    return-void
.end method

.method public toMergeString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cputime:{deltaTime:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/cpu/b;->getMergedDeltaCpuTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cputime:{deltaTime:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/cpu/b;->getDeltaCpuTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " totaltime:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/core/cpu/b;->getTotalCpuTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
