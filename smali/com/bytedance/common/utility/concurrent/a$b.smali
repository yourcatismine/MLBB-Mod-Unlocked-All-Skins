.class Lcom/bytedance/common/utility/concurrent/a$b;
.super Lcom/bytedance/common/utility/concurrent/a$a;
.source "AsyncTaskUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/common/utility/concurrent/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/bytedance/common/utility/concurrent/a$a;-><init>(Lcom/bytedance/common/utility/concurrent/a$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/common/utility/concurrent/a$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/common/utility/concurrent/a$b;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs executeAsyncTask(Landroid/os/AsyncTask;[Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/os/AsyncTask<",
            "TT;**>;[TT;)V"
        }
    .end annotation

    :try_start_0
    invoke-static {}, Lcom/bytedance/common/utility/concurrent/c;->getNormalExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
