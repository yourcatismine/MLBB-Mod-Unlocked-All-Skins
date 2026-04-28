.class public Lcom/ttnet/gsdk/org/chromium/base/task/SingleThreadTaskRunnerImpl;
.super Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;
.source "SingleThreadTaskRunnerImpl.java"

# interfaces
.implements Lcom/ttnet/gsdk/org/chromium/base/task/SingleThreadTaskRunner;


# annotations
.annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/JNINamespace;
    value = "base"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field private final mPostTaskAtFrontOfQueue:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/ttnet/gsdk/org/chromium/base/task/SingleThreadTaskRunnerImpl;-><init>(Landroid/os/Handler;Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;Z)V
    .locals 2

    const-string v0, "SingleThreadTaskRunnerImpl"

    const/4 v1, 0x2

    invoke-direct {p0, p2, v0, v1}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunnerImpl;-><init>(Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;Ljava/lang/String;I)V

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/base/task/SingleThreadTaskRunnerImpl;->mHandler:Landroid/os/Handler;

    iput-boolean p3, p0, Lcom/ttnet/gsdk/org/chromium/base/task/SingleThreadTaskRunnerImpl;->mPostTaskAtFrontOfQueue:Z

    return-void
.end method

.method private postAtFrontOfQueue()V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/SingleThreadTaskRunnerImpl;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/task/SingleThreadTaskRunnerImpl;->mRunPreNativeTaskClosure:Ljava/lang/Runnable;

    invoke-static {v0, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Message;->setAsynchronous(Z)V

    iget-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/task/SingleThreadTaskRunnerImpl;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/SingleThreadTaskRunnerImpl;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/task/SingleThreadTaskRunnerImpl;->mRunPreNativeTaskClosure:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method


# virtual methods
.method public belongsToCurrentThread()Z
    .locals 2

    invoke-virtual {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/SingleThreadTaskRunnerImpl;->belongsToCurrentThreadInternal()Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_0
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/SingleThreadTaskRunnerImpl;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected schedulePreNativeTask()V
    .locals 2

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/SingleThreadTaskRunnerImpl;->mHandler:Landroid/os/Handler;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v1, p0, Lcom/ttnet/gsdk/org/chromium/base/task/SingleThreadTaskRunnerImpl;->mPostTaskAtFrontOfQueue:Z

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/SingleThreadTaskRunnerImpl;->postAtFrontOfQueue()V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/task/SingleThreadTaskRunnerImpl;->mRunPreNativeTaskClosure:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method
