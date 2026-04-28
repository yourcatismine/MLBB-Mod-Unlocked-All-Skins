.class public abstract Lcom/bytedance/apm/battery/stats/c;
.super Ljava/lang/Object;
.source "AbsHookStatsTask.java"

# interfaces
.implements Lcom/bytedance/apm/battery/stats/h;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/bytedance/apm/battery/stats/info/b;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/bytedance/apm/battery/stats/h;"
    }
.end annotation


# instance fields
.field a:J

.field b:Z

.field c:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "TT;>;"
        }
    .end annotation
.end field

.field private d:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/battery/stats/c;->c:Ljava/util/concurrent/ConcurrentHashMap;

    iput-object p1, p0, Lcom/bytedance/apm/battery/stats/c;->d:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/apm/core/ActivityLifeObserver;->isForeground()Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/apm/battery/stats/c;->b:Z

    return-void
.end method


# virtual methods
.method protected a(JJ)V
    .locals 9

    iget-object v0, p0, Lcom/bytedance/apm/battery/stats/c;->c:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/bytedance/apm/battery/stats/info/b;

    iget-wide v1, v3, Lcom/bytedance/apm/battery/stats/info/b;->endTime:J

    const-wide/16 v4, 0x0

    cmp-long v6, v4, v1

    if-gez v6, :cond_0

    iget-wide v1, v3, Lcom/bytedance/apm/battery/stats/info/b;->endTime:J

    iget-wide v6, v3, Lcom/bytedance/apm/battery/stats/info/b;->startTime:J

    cmp-long v8, v1, v6

    if-gez v8, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_0
    iget-wide v1, v3, Lcom/bytedance/apm/battery/stats/info/b;->endTime:J

    cmp-long v6, v4, v1

    if-gez v6, :cond_1

    iget-wide v1, v3, Lcom/bytedance/apm/battery/stats/info/b;->endTime:J

    cmp-long v4, v1, p1

    if-gez v4, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    iget-wide v1, v3, Lcom/bytedance/apm/battery/stats/info/b;->startTime:J

    cmp-long v4, p3, v1

    if-gez v4, :cond_2

    goto :goto_0

    :cond_2
    move-object v2, p0

    move-wide v4, p1

    move-wide v6, p3

    invoke-virtual/range {v2 .. v7}, Lcom/bytedance/apm/battery/stats/c;->a(Lcom/bytedance/apm/battery/stats/info/b;JJ)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method protected abstract a(Lcom/bytedance/apm/battery/stats/info/b;JJ)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;JJ)V"
        }
    .end annotation
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/battery/stats/c;->d:Ljava/lang/String;

    return-object v0
.end method

.method public onBack()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/battery/stats/c;->b:Z

    return-void
.end method

.method public onFront()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/battery/stats/c;->b:Z

    return-void
.end method

.method public onTimer()V
    .locals 9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/apm/battery/stats/c;->c:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v2

    if-eqz v2, :cond_0

    iget-wide v2, p0, Lcom/bytedance/apm/battery/stats/c;->a:J

    sub-long v4, v0, v2

    const-wide/32 v6, 0x927c0

    cmp-long v8, v4, v6

    if-ltz v8, :cond_0

    invoke-virtual {p0, v2, v3, v0, v1}, Lcom/bytedance/apm/battery/stats/c;->a(JJ)V

    :cond_0
    iput-wide v0, p0, Lcom/bytedance/apm/battery/stats/c;->a:J

    return-void
.end method
