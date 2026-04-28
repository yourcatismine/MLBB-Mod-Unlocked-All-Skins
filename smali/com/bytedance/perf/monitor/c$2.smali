.class Lcom/bytedance/perf/monitor/c$2;
.super Ljava/lang/Object;
.source "AsyncEventManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/perf/monitor/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/perf/monitor/c;


# direct methods
.method constructor <init>(Lcom/bytedance/perf/monitor/c;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/perf/monitor/c$2;->a:Lcom/bytedance/perf/monitor/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c$2;->a:Lcom/bytedance/perf/monitor/c;

    iget-object v0, v0, Lcom/bytedance/perf/monitor/c;->b:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/perf/monitor/c$b;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {v1, v2, v3}, Lcom/bytedance/perf/monitor/c$b;->onTimeEvent(J)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/perf/monitor/c$2;->a:Lcom/bytedance/perf/monitor/c;

    invoke-static {v0}, Lcom/bytedance/perf/monitor/c;->a(Lcom/bytedance/perf/monitor/c;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/perf/monitor/c$2;->a:Lcom/bytedance/perf/monitor/c;

    invoke-static {v0}, Lcom/bytedance/perf/monitor/c;->b(Lcom/bytedance/perf/monitor/c;)Lcom/bytedance/apm/thread/d;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/perf/monitor/c;->a()J

    move-result-wide v1

    invoke-virtual {v0, p0, v1, v2}, Lcom/bytedance/apm/thread/d;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method
