.class public abstract Lcom/bytedance/apm/battery/stats/a;
.super Lcom/bytedance/apm/battery/stats/c;
.source "AbsBatteryTimeStats.java"

# interfaces
.implements Lcom/bytedance/apm/battery/stats/h;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/bytedance/apm/battery/stats/info/b;",
        ">",
        "Lcom/bytedance/apm/battery/stats/c<",
        "TT;>;",
        "Lcom/bytedance/apm/battery/stats/h;"
    }
.end annotation


# instance fields
.field private volatile d:I

.field private e:J

.field private f:I

.field private g:J


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/battery/stats/c;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/apm/battery/stats/a;->d:I

    return-void
.end method

.method private a(JZ)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/battery/stats/a$1;

    invoke-direct {v1, p0, p3, p1, p2}, Lcom/bytedance/apm/battery/stats/a$1;-><init>(Lcom/bytedance/apm/battery/stats/a;ZJ)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method declared-synchronized a()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/bytedance/apm/battery/stats/a;->d:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/bytedance/apm/battery/stats/a;->d:I

    iget v0, p0, Lcom/bytedance/apm/battery/stats/a;->d:I

    if-ne v0, v1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/battery/stats/a;->g:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method abstract a(DD)V
.end method

.method protected a(JJ)V
    .locals 8

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/apm/battery/stats/a;->f:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/battery/stats/a;->e:J

    iget v2, p0, Lcom/bytedance/apm/battery/stats/a;->d:I

    if-lez v2, :cond_0

    iget-wide v2, p0, Lcom/bytedance/apm/battery/stats/a;->g:J

    cmp-long v4, v2, v0

    if-lez v4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm/battery/stats/a;->g:J

    sub-long v2, v0, v2

    iget-boolean v4, p0, Lcom/bytedance/apm/battery/stats/a;->b:Z

    invoke-direct {p0, v2, v3, v4}, Lcom/bytedance/apm/battery/stats/a;->a(JZ)V

    iput-wide v0, p0, Lcom/bytedance/apm/battery/stats/a;->g:J

    :cond_0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/bytedance/apm/battery/stats/c;->a(JJ)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-wide p3, p0, Lcom/bytedance/apm/battery/stats/a;->e:J

    long-to-double p3, p3

    iget-wide v0, p0, Lcom/bytedance/apm/battery/stats/a;->a:J

    sub-long v0, p1, v0

    long-to-double v0, v0

    invoke-static {p3, p4}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p3, v0

    const-wide v0, 0x40ed4c0000000000L    # 60000.0

    mul-double p3, p3, v0

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    mul-double p3, p3, v2

    iget v4, p0, Lcom/bytedance/apm/battery/stats/a;->f:I

    int-to-double v4, v4

    iget-wide v6, p0, Lcom/bytedance/apm/battery/stats/a;->a:J

    sub-long/2addr p1, v6

    long-to-double p1, p1

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, p1

    mul-double v4, v4, v0

    mul-double v4, v4, v2

    invoke-virtual {p0, p3, p4, v4, v5}, Lcom/bytedance/apm/battery/stats/a;->a(DD)V

    return-void
.end method

.method protected abstract a(Lcom/bytedance/apm/battery/stats/info/b;J)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;J)V"
        }
    .end annotation
.end method

.method protected a(Lcom/bytedance/apm/battery/stats/info/b;JJ)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;JJ)V"
        }
    .end annotation

    iget v0, p0, Lcom/bytedance/apm/battery/stats/a;->f:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/bytedance/apm/battery/stats/a;->f:I

    iget-wide v0, p1, Lcom/bytedance/apm/battery/stats/info/b;->startTime:J

    cmp-long v2, v0, p2

    if-gez v2, :cond_0

    goto :goto_0

    :cond_0
    move-wide p2, v0

    :goto_0
    iget-wide v0, p1, Lcom/bytedance/apm/battery/stats/info/b;->endTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_2

    cmp-long v4, p4, v0

    if-gez v4, :cond_1

    goto :goto_1

    :cond_1
    move-wide p4, v0

    :cond_2
    :goto_1
    iget-wide v0, p1, Lcom/bytedance/apm/battery/stats/info/b;->startTime:J

    sub-long v0, p4, v0

    invoke-virtual {p0, p1, v0, v1}, Lcom/bytedance/apm/battery/stats/a;->a(Lcom/bytedance/apm/battery/stats/info/b;J)V

    sub-long/2addr p4, p2

    cmp-long p1, p4, v2

    if-lez p1, :cond_3

    iget-wide p1, p0, Lcom/bytedance/apm/battery/stats/a;->e:J

    add-long/2addr p1, p4

    iput-wide p1, p0, Lcom/bytedance/apm/battery/stats/a;->e:J

    :cond_3
    return-void
.end method

.method declared-synchronized b()V
    .locals 4

    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/bytedance/apm/battery/stats/a;->d:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/bytedance/apm/battery/stats/a;->d:I

    iget v0, p0, Lcom/bytedance/apm/battery/stats/a;->d:I

    if-nez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm/battery/stats/a;->g:J

    sub-long/2addr v0, v2

    iget-boolean v2, p0, Lcom/bytedance/apm/battery/stats/a;->b:Z

    invoke-direct {p0, v0, v1, v2}, Lcom/bytedance/apm/battery/stats/a;->a(JZ)V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/apm/battery/stats/a;->g:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public onBack()V
    .locals 5

    iget v0, p0, Lcom/bytedance/apm/battery/stats/a;->d:I

    if-lez v0, :cond_0

    iget-wide v0, p0, Lcom/bytedance/apm/battery/stats/a;->g:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm/battery/stats/a;->g:J

    sub-long v2, v0, v2

    iget-boolean v4, p0, Lcom/bytedance/apm/battery/stats/a;->b:Z

    invoke-direct {p0, v2, v3, v4}, Lcom/bytedance/apm/battery/stats/a;->a(JZ)V

    iput-wide v0, p0, Lcom/bytedance/apm/battery/stats/a;->g:J

    :cond_0
    invoke-super {p0}, Lcom/bytedance/apm/battery/stats/c;->onBack()V

    return-void
.end method

.method public onFront()V
    .locals 5

    iget v0, p0, Lcom/bytedance/apm/battery/stats/a;->d:I

    if-lez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm/battery/stats/a;->g:J

    sub-long v2, v0, v2

    iget-boolean v4, p0, Lcom/bytedance/apm/battery/stats/a;->b:Z

    invoke-direct {p0, v2, v3, v4}, Lcom/bytedance/apm/battery/stats/a;->a(JZ)V

    iput-wide v0, p0, Lcom/bytedance/apm/battery/stats/a;->g:J

    :cond_0
    invoke-super {p0}, Lcom/bytedance/apm/battery/stats/c;->onFront()V

    return-void
.end method
