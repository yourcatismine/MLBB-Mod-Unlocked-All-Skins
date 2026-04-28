.class public Lcom/qiniu/droid/shortvideo/j/a;
.super Ljava/lang/Object;
.source "GLThread.java"


# instance fields
.field private a:Ljava/util/concurrent/ExecutorService;

.field private b:Lcom/qiniu/droid/shortvideo/n/d;

.field private c:Lcom/qiniu/droid/shortvideo/n/f;

.field private d:Lcom/qiniu/droid/shortvideo/n/g;

.field private e:J


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/j/a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/j/a;->e:J

    return-wide p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/j/a;)Lcom/qiniu/droid/shortvideo/n/d;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/j/a;->b:Lcom/qiniu/droid/shortvideo/n/d;

    return-object p0
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/j/a;Lcom/qiniu/droid/shortvideo/n/d;)Lcom/qiniu/droid/shortvideo/n/d;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/a;->b:Lcom/qiniu/droid/shortvideo/n/d;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/j/a;Lcom/qiniu/droid/shortvideo/n/f;)Lcom/qiniu/droid/shortvideo/n/f;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/a;->c:Lcom/qiniu/droid/shortvideo/n/f;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/j/a;Lcom/qiniu/droid/shortvideo/n/g;)Lcom/qiniu/droid/shortvideo/n/g;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/a;->d:Lcom/qiniu/droid/shortvideo/n/g;

    return-object p1
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/j/a;)Lcom/qiniu/droid/shortvideo/n/f;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/j/a;->c:Lcom/qiniu/droid/shortvideo/n/f;

    return-object p0
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/j/a;)Lcom/qiniu/droid/shortvideo/n/g;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/j/a;->d:Lcom/qiniu/droid/shortvideo/n/g;

    return-object p0
.end method


# virtual methods
.method public a()V
    .locals 1

    new-instance v0, Lcom/qiniu/droid/shortvideo/j/a$b;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/j/a$b;-><init>(Lcom/qiniu/droid/shortvideo/j/a;)V

    invoke-virtual {p0, v0}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    new-instance v0, Lcom/qiniu/droid/shortvideo/j/a$d;

    invoke-direct {v0, p0, p1}, Lcom/qiniu/droid/shortvideo/j/a$d;-><init>(Lcom/qiniu/droid/shortvideo/j/a;Landroid/graphics/SurfaceTexture;)V

    invoke-virtual {p0, v0}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Landroid/view/Surface;Z)V
    .locals 1

    new-instance v0, Lcom/qiniu/droid/shortvideo/j/a$c;

    invoke-direct {v0, p0, p1, p2}, Lcom/qiniu/droid/shortvideo/j/a$c;-><init>(Lcom/qiniu/droid/shortvideo/j/a;Landroid/view/Surface;Z)V

    invoke-virtual {p0, v0}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/Object;Z)V
    .locals 1

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a;->a:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/qiniu/droid/shortvideo/j/a$a;

    invoke-direct {v0, p0, p1, p2}, Lcom/qiniu/droid/shortvideo/j/a$a;-><init>(Lcom/qiniu/droid/shortvideo/j/a;Ljava/lang/Object;Z)V

    invoke-virtual {p0, v0}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/Runnable;)V
    .locals 5

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/j/a;->e:J

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a;->a:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object p1

    :try_start_0
    invoke-interface {p1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public b()Lcom/qiniu/droid/shortvideo/n/d;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a;->b:Lcom/qiniu/droid/shortvideo/n/d;

    return-object v0
.end method

.method public c()Lcom/qiniu/droid/shortvideo/n/g;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a;->d:Lcom/qiniu/droid/shortvideo/n/g;

    return-object v0
.end method

.method public d()V
    .locals 1

    new-instance v0, Lcom/qiniu/droid/shortvideo/j/a$e;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/j/a$e;-><init>(Lcom/qiniu/droid/shortvideo/j/a;)V

    invoke-virtual {p0, v0}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method
