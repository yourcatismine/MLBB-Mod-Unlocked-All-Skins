.class public abstract Lcom/bytedance/apm/battery/stats/b;
.super Ljava/lang/Object;
.source "AbsBatteryValueStats.java"

# interfaces
.implements Lcom/bytedance/apm/battery/stats/h;


# instance fields
.field a:Z

.field private b:Ljava/lang/String;

.field private c:Z


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/battery/stats/b;->b:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/apm/battery/stats/b;->c:Z

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/apm/core/ActivityLifeObserver;->isForeground()Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/apm/battery/stats/b;->a:Z

    return-void
.end method


# virtual methods
.method a(Z)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/battery/stats/b$1;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/apm/battery/stats/b$1;-><init>(Lcom/bytedance/apm/battery/stats/b;Z)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method a(ZJ)V
    .locals 8

    new-instance v7, Lcom/bytedance/apm/entity/b;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v4, p0, Lcom/bytedance/apm/battery/stats/b;->b:Ljava/lang/String;

    move-object v0, v7

    move v1, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm/entity/b;-><init>(ZJLjava/lang/String;J)V

    invoke-static {}, Lcom/bytedance/apm/battery/internal/a;->getInstance()Lcom/bytedance/apm/battery/internal/a;

    move-result-object p1

    invoke-virtual {p1, v7}, Lcom/bytedance/apm/battery/internal/a;->record(Lcom/bytedance/apm/entity/b;)V

    return-void
.end method

.method protected a()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/battery/stats/b;->c:Z

    return v0
.end method

.method protected abstract b(Z)V
.end method

.method public onBack()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/battery/stats/b;->a:Z

    return-void
.end method

.method public onFront()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/battery/stats/b;->a:Z

    return-void
.end method

.method public onTimer()V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/battery/stats/b;->a:Z

    invoke-virtual {p0, v0}, Lcom/bytedance/apm/battery/stats/b;->a(Z)V

    return-void
.end method
