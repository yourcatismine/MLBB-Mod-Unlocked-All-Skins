.class public abstract Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;
.super Ljava/lang/Object;
.source "AsyncTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask$NamedFutureTask;,
        Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask$Status;,
        Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask$StealRunnableHandler;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Result:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final SERIAL_EXECUTOR:Ljava/util/concurrent/Executor;

.field private static final STEAL_RUNNABLE_HANDLER:Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask$StealRunnableHandler;

.field private static final TAG:Ljava/lang/String; = "AsyncTask"

.field public static final THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;


# instance fields
.field private final mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mFuture:Ljava/util/concurrent/FutureTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/FutureTask<",
            "TResult;>;"
        }
    .end annotation
.end field

.field private volatile mStatus:I

.field private final mTaskInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mWorker:Ljava/util/concurrent/Callable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Callable<",
            "TResult;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/base/task/SerialExecutor;

    invoke-direct {v0}, Lcom/ttnet/gsdk/org/chromium/base/task/SerialExecutor;-><init>()V

    sput-object v0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->SERIAL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask$StealRunnableHandler;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask$StealRunnableHandler;-><init>(Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask$1;)V

    sput-object v0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->STEAL_RUNNABLE_HANDLER:Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask$StealRunnableHandler;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mStatus:I

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mTaskInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask$1;

    invoke-direct {v0, p0}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask$1;-><init>(Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;)V

    iput-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mWorker:Ljava/util/concurrent/Callable;

    new-instance v1, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask$NamedFutureTask;

    invoke-direct {v1, p0, v0}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask$NamedFutureTask;-><init>(Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;Ljava/util/concurrent/Callable;)V

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    return-void
.end method

.method static synthetic access$100(Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mTaskInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$200(Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$300(Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->postResult(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$400(Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->postResultIfNotInvoked(Ljava/lang/Object;)V

    return-void
.end method

.method private executionPreamble()V
    .locals 3

    iget v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mStatus:I

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mStatus:I

    if-eq v0, v1, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot execute task: the task has already been executed (a task can be executed only once)"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot execute task: the task is already running."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_0
    iput v1, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mStatus:I

    invoke-virtual {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->onPreExecute()V

    return-void
.end method

.method private finish(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResult;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->onCancelled(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    :goto_0
    const/4 p1, 0x2

    iput p1, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mStatus:I

    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)V
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;->BEST_EFFORT_MAY_BLOCK:Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;

    invoke-static {v0, p0}, Lcom/ttnet/gsdk/org/chromium/base/task/PostTask;->postTask(Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;Ljava/lang/Runnable;)V

    return-void
.end method

.method private postResult(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResult;)V"
        }
    .end annotation

    instance-of v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/BackgroundOnlyAsyncTask;

    if-eqz v0, :cond_0

    const/4 p1, 0x2

    iput p1, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mStatus:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask$$ExternalSyntheticLambda1;-><init>(Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;Ljava/lang/Object;)V

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/base/ThreadUtils;->postOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method private postResultIfNotInvoked(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResult;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mTaskInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->postResult(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static takeOverAndroidThreadPool()V
    .locals 2

    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    check-cast v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v1, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->STEAL_RUNNABLE_HANDLER:Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask$StealRunnableHandler;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->setRejectedExecutionHandler(Ljava/util/concurrent/RejectedExecutionHandler;)V

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    return-void
.end method


# virtual methods
.method public final cancel(Z)Z
    .locals 2

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    move-result p1

    return p1
.end method

.method protected abstract doInBackground()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TResult;"
        }
    .end annotation
.end method

.method public final executeOnExecutor(Ljava/util/concurrent/Executor;)Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            ")",
            "Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask<",
            "TResult;>;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->executionPreamble()V

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-object p0
.end method

.method public final executeOnTaskRunner(Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunner;)Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunner;",
            ")",
            "Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask<",
            "TResult;>;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->executionPreamble()V

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    invoke-interface {p1, v0}, Lcom/ttnet/gsdk/org/chromium/base/task/TaskRunner;->postTask(Ljava/lang/Runnable;)V

    return-object p0
.end method

.method public final executeWithTaskTraits(Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;)Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;",
            ")",
            "Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask<",
            "TResult;>;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->executionPreamble()V

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    invoke-static {p1, v0}, Lcom/ttnet/gsdk/org/chromium/base/task/PostTask;->postTask(Lcom/ttnet/gsdk/org/chromium/base/task/TaskTraits;Ljava/lang/Runnable;)V

    return-object p0
.end method

.method public final get()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/util/concurrent/ExecutionException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->getStatus()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ThreadUtils;->runningOnUiThread()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x1

    if-le v1, v2, :cond_0

    aget-object v1, v0, v2

    invoke-virtual {v1}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    :cond_0
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v0}, Ljava/util/concurrent/FutureTask;->get()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v0}, Ljava/util/concurrent/FutureTask;->get()Ljava/lang/Object;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public final getStatus()I
    .locals 1

    iget v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mStatus:I

    return v0
.end method

.method public final isCancelled()Z
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method synthetic lambda$postResult$1$com-ttnet-gsdk-org-chromium-base-task-AsyncTask(Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->finish(Ljava/lang/Object;)V

    return-void
.end method

.method protected onCancelled()V
    .locals 0

    return-void
.end method

.method protected onCancelled(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResult;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->onCancelled()V

    return-void
.end method

.method protected abstract onPostExecute(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResult;)V"
        }
    .end annotation
.end method

.method protected onPreExecute()V
    .locals 0

    return-void
.end method
