.class Lcom/bytedance/apm/thread/b$2;
.super Ljava/lang/Object;
.source "AsyncEventManager.java"

# interfaces
.implements Lcom/bytedance/monitor/util/thread/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/thread/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/thread/b;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/thread/b;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/thread/b$2;->a:Lcom/bytedance/apm/thread/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getTaskName()Ljava/lang/String;
    .locals 1

    const-string v0, "AsyncEventManager-mControlledTimerRunnable"

    return-object v0
.end method

.method public getTaskType()Lcom/bytedance/monitor/util/thread/b;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/util/thread/b;->LIGHT_WEIGHT:Lcom/bytedance/monitor/util/thread/b;

    return-object v0
.end method

.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/apm/thread/b$2;->a:Lcom/bytedance/apm/thread/b;

    iget-object v0, v0, Lcom/bytedance/apm/thread/b;->b:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/thread/b$b;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {v1, v2, v3}, Lcom/bytedance/apm/thread/b$b;->onTimeEvent(J)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/thread/b$2;->a:Lcom/bytedance/apm/thread/b;

    invoke-static {v0}, Lcom/bytedance/apm/thread/b;->a(Lcom/bytedance/apm/thread/b;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/thread/b$2;->a:Lcom/bytedance/apm/thread/b;

    invoke-static {}, Lcom/bytedance/apm/thread/b;->a()J

    move-result-wide v1

    invoke-virtual {v0, p0, v1, v2}, Lcom/bytedance/apm/thread/b;->postDelay(Lcom/bytedance/monitor/util/thread/e;J)V

    :cond_1
    return-void
.end method
