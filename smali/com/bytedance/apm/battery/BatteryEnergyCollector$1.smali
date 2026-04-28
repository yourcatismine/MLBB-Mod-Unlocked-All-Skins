.class Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;
.super Ljava/lang/Object;
.source "BatteryEnergyCollector.java"

# interfaces
.implements Lcom/ss/thor/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/battery/BatteryEnergyCollector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStart()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {v0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->a(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)V

    return-void
.end method

.method public onStop()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {v0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->a(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)V

    return-void
.end method

.method public onUpdate(FFJ)V
    .locals 5

    iget-object p2, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {p2}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->b(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Ljava/lang/Object;

    move-result-object p2

    monitor-enter p2

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {v0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->c(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    monitor-exit p2

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {v0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->d(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {v0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->e(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_0

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {v0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->g(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {}, Lcom/bytedance/apm/util/d;->getAppCPUTime()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->a(Lcom/bytedance/apm/battery/BatteryEnergyCollector;J)J

    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {v0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->h(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Lcom/bytedance/apm/perf/traffic/h;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/perf/traffic/h;->getTotalBytes()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->b(Lcom/bytedance/apm/battery/BatteryEnergyCollector;J)J

    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {v0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->i(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {v0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->j(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)J

    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {v0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->k(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)F

    move-result v1

    add-float/2addr v1, p1

    invoke-static {v0, v1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->a(Lcom/bytedance/apm/battery/BatteryEnergyCollector;F)F

    iget-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {p1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->g(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)J

    move-result-wide v0

    const-wide/16 v2, 0x14

    cmp-long p1, v0, v2

    if-lez p1, :cond_4

    iget-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {p1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->k(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)F

    move-result p1

    const/high16 v0, 0x43480000    # 200.0f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_3

    iget-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {p1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->k(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)F

    move-result p1

    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {v0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->g(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)J

    move-result-wide v0

    long-to-float v0, v0

    div-float/2addr p1, v0

    new-instance v0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;

    iget-object v1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-direct {v0, v1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;-><init>(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)V

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->a(F)V

    invoke-virtual {v0, p3, p4}, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->setCurrentCapacity(J)V

    invoke-static {}, Lcom/bytedance/apm/util/d;->getAppCPUTime()J

    move-result-wide p3

    iget-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {p1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->l(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)J

    move-result-wide v1

    sub-long/2addr p3, v1

    invoke-virtual {v0, p3, p4}, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->a(J)V

    iget-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {p1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->h(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Lcom/bytedance/apm/perf/traffic/h;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/apm/perf/traffic/h;->getTotalBytes()J

    move-result-wide p3

    iget-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {p1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->m(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)J

    move-result-wide v1

    sub-long/2addr p3, v1

    invoke-virtual {v0, p3, p4}, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->b(J)V

    iget-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {p1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->i(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->a(Ljava/util/List;)V

    iget-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {p1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->n(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    iget-object p3, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {p3}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->c(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    iget-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {p1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->a(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)V

    :cond_4
    monitor-exit p2

    return-void

    :cond_5
    :goto_0
    iget-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;->a:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {p1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->f(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)V

    monitor-exit p2

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
