.class public Lcom/qiniu/droid/shortvideo/m/a;
.super Ljava/lang/Object;
.source "GLContextWindow.java"


# instance fields
.field private a:Ljava/util/concurrent/ExecutorService;

.field private b:Lcom/qiniu/droid/shortvideo/n/d;

.field private c:Lcom/qiniu/droid/shortvideo/n/g;

.field private d:Lcom/qiniu/droid/shortvideo/p/a;

.field private e:I

.field private f:Landroid/graphics/SurfaceTexture;

.field private g:Landroid/view/Surface;

.field private h:I

.field private i:I

.field private j:I

.field private k:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1e

    iput v0, p0, Lcom/qiniu/droid/shortvideo/m/a;->h:I

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/m/a;I)I
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/m/a;->e:I

    return p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/m/a;Landroid/graphics/SurfaceTexture;)Landroid/graphics/SurfaceTexture;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/m/a;->f:Landroid/graphics/SurfaceTexture;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/m/a;Landroid/view/Surface;)Landroid/view/Surface;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/m/a;->g:Landroid/view/Surface;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/n/d;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/m/a;->b:Lcom/qiniu/droid/shortvideo/n/d;

    return-object p0
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/m/a;Lcom/qiniu/droid/shortvideo/n/d;)Lcom/qiniu/droid/shortvideo/n/d;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/m/a;->b:Lcom/qiniu/droid/shortvideo/n/d;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/m/a;Lcom/qiniu/droid/shortvideo/n/g;)Lcom/qiniu/droid/shortvideo/n/g;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/m/a;->c:Lcom/qiniu/droid/shortvideo/n/g;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/m/a;Lcom/qiniu/droid/shortvideo/p/a;)Lcom/qiniu/droid/shortvideo/p/a;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/m/a;->d:Lcom/qiniu/droid/shortvideo/p/a;

    return-object p1
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/n/g;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/m/a;->c:Lcom/qiniu/droid/shortvideo/n/g;

    return-object p0
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/m/a;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/droid/shortvideo/m/a;->e:I

    return p0
.end method

.method static synthetic d(Lcom/qiniu/droid/shortvideo/m/a;)I
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/m/a;->e()I

    move-result p0

    return p0
.end method

.method private e()I
    .locals 14

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    aget v0, v1, v2

    const v3, 0x8d65

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v0, 0x2802

    const v4, 0x812f

    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2803

    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2801

    const/16 v4, 0x2600

    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2800

    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    iget v8, p0, Lcom/qiniu/droid/shortvideo/m/a;->i:I

    iget v9, p0, Lcom/qiniu/droid/shortvideo/m/a;->j:I

    const v5, 0x8d65

    const/4 v6, 0x0

    const/16 v7, 0x1908

    const/4 v10, 0x0

    const/16 v11, 0x1908

    const/16 v12, 0x1401

    const/4 v13, 0x0

    invoke-static/range {v5 .. v13}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    invoke-static {v3, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    aget v0, v1, v2

    return v0
.end method

.method static synthetic e(Lcom/qiniu/droid/shortvideo/m/a;)Landroid/graphics/SurfaceTexture;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/m/a;->f:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method static synthetic f(Lcom/qiniu/droid/shortvideo/m/a;)Landroid/view/Surface;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/m/a;->g:Landroid/view/Surface;

    return-object p0
.end method

.method static synthetic g(Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/p/a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/m/a;->d:Lcom/qiniu/droid/shortvideo/p/a;

    return-object p0
.end method

.method static synthetic h(Lcom/qiniu/droid/shortvideo/m/a;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/m/a;->a:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method


# virtual methods
.method public a()Landroid/view/Surface;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a;->g:Landroid/view/Surface;

    return-object v0
.end method

.method public a(I)V
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/m/a;->h:I

    return-void
.end method

.method public a(Ljava/lang/Object;Landroid/view/Surface;ZII)Z
    .locals 9

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/m/a;->b()V

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a;->a:Ljava/util/concurrent/ExecutorService;

    iput p4, p0, Lcom/qiniu/droid/shortvideo/m/a;->i:I

    iput p5, p0, Lcom/qiniu/droid/shortvideo/m/a;->j:I

    new-instance v8, Lcom/qiniu/droid/shortvideo/m/a$a;

    move-object v1, v8

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/qiniu/droid/shortvideo/m/a$a;-><init>(Lcom/qiniu/droid/shortvideo/m/a;Ljava/lang/Object;Landroid/view/Surface;ZII)V

    invoke-interface {v0, v8}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p1

    const/4 p2, 0x0

    :try_start_0
    invoke-interface {p1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    return p2

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    return p2
.end method

.method public b()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a;->k:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->isShutdown()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a;->k:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a;->a:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/qiniu/droid/shortvideo/m/a$c;

    invoke-direct {v1, p0}, Lcom/qiniu/droid/shortvideo/m/a$c;-><init>(Lcom/qiniu/droid/shortvideo/m/a;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    :try_start_0
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    :goto_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a;->a:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a;->a:Ljava/util/concurrent/ExecutorService;

    :cond_1
    return-void
.end method

.method public c()V
    .locals 8

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a;->k:Ljava/util/concurrent/ScheduledExecutorService;

    const/4 v1, 0x1

    new-array v5, v1, [J

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    aput-wide v2, v5, v1

    iget v1, p0, Lcom/qiniu/droid/shortvideo/m/a;->h:I

    const/16 v2, 0x3e8

    div-int/2addr v2, v1

    int-to-long v6, v2

    const/16 v1, 0x10

    new-array v4, v1, [F

    new-instance v1, Lcom/qiniu/droid/shortvideo/m/a$b;

    move-object v2, v1

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/qiniu/droid/shortvideo/m/a$b;-><init>(Lcom/qiniu/droid/shortvideo/m/a;[F[JJ)V

    iget v2, p0, Lcom/qiniu/droid/shortvideo/m/a;->h:I

    const v3, 0x3b9aca00

    div-int/2addr v3, v2

    int-to-long v4, v3

    sget-object v6, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x0

    invoke-interface/range {v0 .. v6}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method

.method public d()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a;->k:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    return-void
.end method
