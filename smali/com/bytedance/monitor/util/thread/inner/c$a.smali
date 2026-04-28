.class public Lcom/bytedance/monitor/util/thread/inner/c$a;
.super Ljava/lang/Object;
.source "ApmInnerThreadPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/monitor/util/thread/inner/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/monitor/util/thread/inner/c;

.field public runnable:Ljava/lang/Runnable;

.field public startTime:J

.field public taskOverTime:I

.field public thread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Lcom/bytedance/monitor/util/thread/inner/c;Ljava/lang/Runnable;Ljava/lang/Thread;I)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/util/thread/inner/c$a;->a:Lcom/bytedance/monitor/util/thread/inner/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/bytedance/monitor/util/thread/inner/c$a;->runnable:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/bytedance/monitor/util/thread/inner/c$a;->thread:Ljava/lang/Thread;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/monitor/util/thread/inner/c$a;->startTime:J

    iput p4, p0, Lcom/bytedance/monitor/util/thread/inner/c$a;->taskOverTime:I

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/c$a;->runnable:Ljava/lang/Runnable;

    if-nez v0, :cond_0

    return-void

    :cond_0
    instance-of v1, v0, Ljava/util/concurrent/FutureTask;

    if-eqz v1, :cond_1

    check-cast v0, Ljava/util/concurrent/FutureTask;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    move-result v0

    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/inner/c$a;->a:Lcom/bytedance/monitor/util/thread/inner/c;

    invoke-static {v1}, Lcom/bytedance/monitor/util/thread/inner/c;->a(Lcom/bytedance/monitor/util/thread/inner/c;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/inner/c$a;->a:Lcom/bytedance/monitor/util/thread/inner/c;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "TimeSensitive + mCancelOverTimeTaskRunnable run ------------ cancel FutureTask, canceled?"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/monitor/util/thread/inner/c;->a(Lcom/bytedance/monitor/util/thread/inner/c;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public isOverTime()Z
    .locals 5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/monitor/util/thread/inner/c$a;->startTime:J

    sub-long/2addr v0, v2

    iget v2, p0, Lcom/bytedance/monitor/util/thread/inner/c$a;->taskOverTime:I

    int-to-long v2, v2

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
