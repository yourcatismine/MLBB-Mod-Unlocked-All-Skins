.class public Lcom/qiniu/droid/shortvideo/o/c;
.super Ljava/lang/Object;
.source "SurfaceRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/droid/shortvideo/o/c$a;,
        Lcom/qiniu/droid/shortvideo/o/c$b;
    }
.end annotation


# instance fields
.field private a:Ljava/lang/Object;

.field private b:Landroid/view/Surface;

.field private c:I

.field private d:I

.field private e:Lcom/qiniu/droid/shortvideo/n/g;

.field private f:Lcom/qiniu/droid/shortvideo/p/g;

.field private g:Lcom/qiniu/droid/shortvideo/o/c$a;

.field private volatile h:Z

.field private i:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

.field private volatile j:Z


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/Surface;IILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/g;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/g;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->f:Lcom/qiniu/droid/shortvideo/p/g;

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/c;->a:Ljava/lang/Object;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/o/c;->b:Landroid/view/Surface;

    iput p3, p0, Lcom/qiniu/droid/shortvideo/o/c;->c:I

    iput p4, p0, Lcom/qiniu/droid/shortvideo/o/c;->d:I

    iput-object p5, p0, Lcom/qiniu/droid/shortvideo/o/c;->i:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    return-void
.end method

.method private a(Lcom/qiniu/droid/shortvideo/o/c$b;)V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->f:Lcom/qiniu/droid/shortvideo/p/g;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/g;->n()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p1, Lcom/qiniu/droid/shortvideo/o/c$b;->b:I

    if-eqz v0, :cond_0

    iget v0, p1, Lcom/qiniu/droid/shortvideo/o/c$b;->c:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->f:Lcom/qiniu/droid/shortvideo/p/g;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/o/c;->c:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/o/c;->d:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/g;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->f:Lcom/qiniu/droid/shortvideo/p/g;

    iget v1, p1, Lcom/qiniu/droid/shortvideo/o/c$b;->b:I

    iget v2, p1, Lcom/qiniu/droid/shortvideo/o/c$b;->c:I

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/o/c;->i:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    invoke-virtual {v0, v1, v2, v3}, Lcom/qiniu/droid/shortvideo/p/g;->a(IILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/d;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/c;->f:Lcom/qiniu/droid/shortvideo/p/g;

    if-eqz v1, :cond_1

    iget v2, p1, Lcom/qiniu/droid/shortvideo/o/c$b;->a:I

    invoke-virtual {v1, v2}, Lcom/qiniu/droid/shortvideo/p/g;->a(I)V

    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->e:Lcom/qiniu/droid/shortvideo/n/g;

    iget-wide v1, p1, Lcom/qiniu/droid/shortvideo/o/c$b;->d:J

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/n/e;->a(J)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->e:Lcom/qiniu/droid/shortvideo/n/g;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/e;->c()Z

    iget-object p1, p1, Lcom/qiniu/droid/shortvideo/o/c$b;->e:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/o/c;Lcom/qiniu/droid/shortvideo/o/c$b;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/o/c;->a(Lcom/qiniu/droid/shortvideo/o/c$b;)V

    return-void
.end method


# virtual methods
.method public declared-synchronized a()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->j:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public a(FF)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->f:Lcom/qiniu/droid/shortvideo/p/g;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/p/g;->a(FF)V

    return-void
.end method

.method public a(I)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->f:Lcom/qiniu/droid/shortvideo/p/g;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/p/g;->a(F)V

    return-void
.end method

.method public a(IIIJ)V
    .locals 7

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->g:Lcom/qiniu/droid/shortvideo/o/c$a;

    if-eqz v0, :cond_0

    new-instance v0, Lcom/qiniu/droid/shortvideo/o/c$b;

    move-object v1, v0

    move v2, p1

    move v3, p2

    move v4, p3

    move-wide v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/qiniu/droid/shortvideo/o/c$b;-><init>(IIIJ)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/c;->g:Lcom/qiniu/droid/shortvideo/o/c$a;

    const/4 p2, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :try_start_0
    iget-object p1, v0, Lcom/qiniu/droid/shortvideo/o/c$b;->e:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public declared-synchronized b()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->h:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "SurfaceRenderer"

    const-string v2, "already started !!!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "SurfaceRenderer"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :goto_0
    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->j:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->h:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_1

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_3
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public declared-synchronized c()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->h:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "SurfaceRenderer"

    const-string v2, "not started yet !!!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->g:Lcom/qiniu/droid/shortvideo/o/c$a;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    :cond_1
    :goto_0
    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->h:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_2

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_3
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public run()V
    .locals 5

    const-string v0, "Prepares EGL display and context failed: "

    monitor-enter p0

    :try_start_0
    iget-boolean v1, p0, Lcom/qiniu/droid/shortvideo/o/c;->j:Z

    if-eqz v1, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "SurfaceRenderer"

    const-string/jumbo v2, "shared context is going to be invalid, interrupt now."

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    return-void

    :cond_0
    :try_start_1
    new-instance v1, Lcom/qiniu/droid/shortvideo/n/d;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/o/c;->a:Ljava/lang/Object;

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/n/d;-><init>(Ljava/lang/Object;I)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    new-instance v0, Lcom/qiniu/droid/shortvideo/n/g;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/o/c;->b:Landroid/view/Surface;

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v4}, Lcom/qiniu/droid/shortvideo/n/g;-><init>(Lcom/qiniu/droid/shortvideo/n/d;Landroid/view/Surface;Z)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->e:Lcom/qiniu/droid/shortvideo/n/g;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/e;->a()V

    invoke-static {}, Landroid/os/Looper;->prepare()V

    new-instance v0, Lcom/qiniu/droid/shortvideo/o/c$a;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/o/c$a;-><init>(Lcom/qiniu/droid/shortvideo/o/c;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->g:Lcom/qiniu/droid/shortvideo/o/c$a;

    monitor-enter p0

    :try_start_3
    iput-boolean v3, p0, Lcom/qiniu/droid/shortvideo/o/c;->h:Z

    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    invoke-static {}, Landroid/os/Looper;->loop()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/c;->e:Lcom/qiniu/droid/shortvideo/n/g;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/g;->d()V

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/n/d;->b()V

    monitor-enter p0

    :try_start_4
    iput-boolean v4, p0, Lcom/qiniu/droid/shortvideo/o/c;->h:Z

    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0

    :catch_0
    move-exception v1

    :try_start_6
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    const-string v3, "SurfaceRenderer"

    :try_start_7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit p0

    return-void

    :catchall_2
    move-exception v0

    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    throw v0
.end method
