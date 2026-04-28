.class public Lcom/bytedance/apm/thread/d;
.super Ljava/lang/Object;
.source "ThreadWithHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/thread/d$c;,
        Lcom/bytedance/apm/thread/d$a;,
        Lcom/bytedance/apm/thread/d$b;
    }
.end annotation


# static fields
.field static final a:Lcom/bytedance/apm/util/m$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/apm/util/m$a<",
            "Lcom/bytedance/apm/thread/d$c;",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field static final b:Lcom/bytedance/apm/util/m$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/apm/util/m$a<",
            "Landroid/os/Message;",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final c:Landroid/os/HandlerThread;

.field private final d:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lcom/bytedance/apm/thread/d$c;",
            ">;"
        }
    .end annotation
.end field

.field private final e:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Landroid/os/Message;",
            ">;"
        }
    .end annotation
.end field

.field private volatile f:Landroid/os/Handler;

.field private g:Z

.field private final h:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm/thread/d$1;

    invoke-direct {v0}, Lcom/bytedance/apm/thread/d$1;-><init>()V

    sput-object v0, Lcom/bytedance/apm/thread/d;->a:Lcom/bytedance/apm/util/m$a;

    new-instance v0, Lcom/bytedance/apm/thread/d$2;

    invoke-direct {v0}, Lcom/bytedance/apm/thread/d$2;-><init>()V

    sput-object v0, Lcom/bytedance/apm/thread/d;->b:Lcom/bytedance/apm/util/m$a;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/thread/d;->d:Ljava/util/Queue;

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/thread/d;->e:Ljava/util/Queue;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/thread/d;->h:Ljava/lang/Object;

    new-instance v0, Lcom/bytedance/apm/thread/d$b;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/apm/thread/d$b;-><init>(Lcom/bytedance/apm/thread/d;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/apm/thread/d;->c:Landroid/os/HandlerThread;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/thread/d;->d:Ljava/util/Queue;

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/thread/d;->e:Ljava/util/Queue;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/thread/d;->h:Ljava/lang/Object;

    new-instance v0, Lcom/bytedance/apm/thread/d$b;

    invoke-direct {v0, p0, p1, p2}, Lcom/bytedance/apm/thread/d$b;-><init>(Lcom/bytedance/apm/thread/d;Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/bytedance/apm/thread/d;->c:Landroid/os/HandlerThread;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZ)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/thread/d;->d:Ljava/util/Queue;

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/thread/d;->e:Ljava/util/Queue;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/thread/d;->h:Ljava/lang/Object;

    new-instance v0, Lcom/bytedance/apm/thread/d$b;

    invoke-direct {v0, p0, p1, p2}, Lcom/bytedance/apm/thread/d$b;-><init>(Lcom/bytedance/apm/thread/d;Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/bytedance/apm/thread/d;->c:Landroid/os/HandlerThread;

    iput-boolean p3, p0, Lcom/bytedance/apm/thread/d;->g:Z

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/thread/d;Landroid/os/Handler;)Landroid/os/Handler;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/thread/d;->f:Landroid/os/Handler;

    return-object p1
.end method

.method private a(Ljava/lang/Runnable;)Landroid/os/Message;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->f:Landroid/os/Handler;

    invoke-static {v0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object p1

    return-object p1
.end method

.method private a(Ljava/lang/Runnable;Ljava/lang/Object;)Landroid/os/Message;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->f:Landroid/os/Handler;

    invoke-static {v0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object p1

    iput-object p2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    return-object p1
.end method

.method static synthetic a(Lcom/bytedance/apm/thread/d;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/thread/d;->h:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic b(Lcom/bytedance/apm/thread/d;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/thread/d;->f:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic c(Lcom/bytedance/apm/thread/d;)Ljava/util/Queue;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/thread/d;->d:Ljava/util/Queue;

    return-object p0
.end method

.method static synthetic d(Lcom/bytedance/apm/thread/d;)Ljava/util/Queue;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/thread/d;->e:Ljava/util/Queue;

    return-object p0
.end method


# virtual methods
.method public getLooper()Landroid/os/Looper;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->c:Landroid/os/HandlerThread;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public isReady()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->f:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final post(Ljava/lang/Runnable;)Z
    .locals 2

    invoke-direct {p0, p1}, Lcom/bytedance/apm/thread/d;->a(Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object p1

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/bytedance/apm/thread/d;->sendMessageDelayed(Landroid/os/Message;J)Z

    move-result p1

    return p1
.end method

.method public final postAtFrontOfQueue(Ljava/lang/Runnable;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/thread/d;->a(Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/thread/d;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    move-result p1

    return p1
.end method

.method public final postAtTime(Ljava/lang/Runnable;J)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/thread/d;->a(Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lcom/bytedance/apm/thread/d;->sendMessageAtTime(Landroid/os/Message;J)Z

    move-result p1

    return p1
.end method

.method public final postAtTime(Ljava/lang/Runnable;Ljava/lang/Object;J)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm/thread/d;->a(Ljava/lang/Runnable;Ljava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1, p3, p4}, Lcom/bytedance/apm/thread/d;->sendMessageAtTime(Landroid/os/Message;J)Z

    move-result p1

    return p1
.end method

.method public final postDelayed(Ljava/lang/Runnable;J)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/thread/d;->a(Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lcom/bytedance/apm/thread/d;->sendMessageDelayed(Landroid/os/Message;J)Z

    move-result p1

    return p1
.end method

.method public final postDelayed(Ljava/lang/Runnable;Ljava/lang/Object;J)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm/thread/d;->a(Ljava/lang/Runnable;Ljava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1, p3, p4}, Lcom/bytedance/apm/thread/d;->sendMessageDelayed(Landroid/os/Message;J)Z

    move-result p1

    return p1
.end method

.method public quit()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->c:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    return-void
.end method

.method public final removeCallbacks(Ljava/lang/Runnable;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->d:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->e:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->d:Ljava/util/Queue;

    sget-object v1, Lcom/bytedance/apm/thread/d;->a:Lcom/bytedance/apm/util/m$a;

    invoke-static {v0, p1, v1}, Lcom/bytedance/apm/util/m;->removeAll(Ljava/util/Collection;Ljava/lang/Object;Lcom/bytedance/apm/util/m$a;)Z

    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->e:Ljava/util/Queue;

    sget-object v1, Lcom/bytedance/apm/thread/d;->b:Lcom/bytedance/apm/util/m$a;

    invoke-static {v0, p1, v1}, Lcom/bytedance/apm/util/m;->removeAll(Ljava/util/Collection;Ljava/lang/Object;Lcom/bytedance/apm/util/m$a;)Z

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->f:Landroid/os/Handler;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->f:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_2
    return-void
.end method

.method public removeCallbacksAndMessages()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->f:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->f:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->d:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->e:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->h:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/apm/thread/d;->d:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->clear()V

    iget-object v1, p0, Lcom/bytedance/apm/thread/d;->e:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->clear()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_2

    :catch_0
    move-exception v1

    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    monitor-exit v0

    :cond_2
    :goto_1
    return-void

    :goto_2
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public final sendEmptyMessage(I)Z
    .locals 2

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/bytedance/apm/thread/d;->sendEmptyMessageDelayed(IJ)Z

    move-result p1

    return p1
.end method

.method public final sendEmptyMessageAtTime(IJ)Z
    .locals 1

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    iput p1, v0, Landroid/os/Message;->what:I

    invoke-virtual {p0, v0, p2, p3}, Lcom/bytedance/apm/thread/d;->sendMessageAtTime(Landroid/os/Message;J)Z

    move-result p1

    return p1
.end method

.method public final sendEmptyMessageDelayed(IJ)Z
    .locals 1

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    iput p1, v0, Landroid/os/Message;->what:I

    invoke-virtual {p0, v0, p2, p3}, Lcom/bytedance/apm/thread/d;->sendMessageDelayed(Landroid/os/Message;J)Z

    move-result p1

    return p1
.end method

.method public final sendMessage(Landroid/os/Message;)Z
    .locals 2

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/bytedance/apm/thread/d;->sendMessageDelayed(Landroid/os/Message;J)Z

    move-result p1

    return p1
.end method

.method public final sendMessageAtFrontOfQueue(Landroid/os/Message;)Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->f:Landroid/os/Handler;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->h:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/apm/thread/d;->f:Landroid/os/Handler;

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/apm/thread/d;->e:Ljava/util/Queue;

    invoke-interface {v1, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    const/4 p1, 0x1

    return p1

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->f:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    move-result p1

    return p1
.end method

.method public final sendMessageAtTime(Landroid/os/Message;J)Z
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->f:Landroid/os/Handler;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->h:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/apm/thread/d;->f:Landroid/os/Handler;

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/apm/thread/d;->d:Ljava/util/Queue;

    new-instance v2, Lcom/bytedance/apm/thread/d$c;

    invoke-direct {v2, p1, p2, p3}, Lcom/bytedance/apm/thread/d$c;-><init>(Landroid/os/Message;J)V

    invoke-interface {v1, v2}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    const/4 p1, 0x1

    return p1

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->f:Landroid/os/Handler;

    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    move-result p1

    return p1
.end method

.method public final sendMessageDelayed(Landroid/os/Message;J)Z
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-gez v2, :cond_0

    move-wide p2, v0

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p2

    invoke-virtual {p0, p1, v0, v1}, Lcom/bytedance/apm/thread/d;->sendMessageAtTime(Landroid/os/Message;J)Z

    move-result p1

    return p1
.end method

.method public start()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/thread/d;->c:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    return-void
.end method
