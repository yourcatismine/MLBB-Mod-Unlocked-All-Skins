.class public Lcom/ttnet/gsdk/org/chromium/base/task/SequencedTaskRunnerImpl;
.super Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;
.source "SequencedTaskRunnerImpl.java"

# interfaces
.implements Lcom/ttnet/gsdk/org/chromium/base/task/SequencedTaskRunner;


# instance fields
.field private mPendingTasks:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method constructor <init>(Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;)V
    .locals 2

    const-string v0, "SequencedTaskRunnerImpl"

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;-><init>(Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;Ljava/lang/String;I)V

    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/base/task/SequencedTaskRunnerImpl;->mPendingTasks:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method


# virtual methods
.method protected runPreNativeTask()V
    .locals 1

    invoke-super {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->runPreNativeTask()V

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/SequencedTaskRunnerImpl;->mPendingTasks:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    if-lez v0, :cond_0

    invoke-super {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->schedulePreNativeTask()V

    :cond_0
    return-void
.end method

.method protected schedulePreNativeTask()V
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/SequencedTaskRunnerImpl;->mPendingTasks:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    if-nez v0, :cond_0

    invoke-super {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;->schedulePreNativeTask()V

    :cond_0
    return-void
.end method
