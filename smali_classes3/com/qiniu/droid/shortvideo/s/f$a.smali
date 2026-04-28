.class Lcom/qiniu/droid/shortvideo/s/f$a;
.super Ljava/lang/Object;
.source "VideoMixer.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/s/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/s/f;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/s/f;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/f$a;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDrawFrame(IIIJ[F)I
    .locals 2

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/f$a;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/s/f;->e(Lcom/qiniu/droid/shortvideo/s/f;)V

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/f$a;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/s/f;->f(Lcom/qiniu/droid/shortvideo/s/f;)Ljava/lang/Object;

    move-result-object p2

    monitor-enter p2

    :goto_0
    :try_start_0
    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/s/f$a;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p3}, Lcom/qiniu/droid/shortvideo/s/f;->g(Lcom/qiniu/droid/shortvideo/s/f;)Z

    move-result p3

    if-nez p3, :cond_0

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/s/f$a;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p3}, Lcom/qiniu/droid/shortvideo/s/f;->h(Lcom/qiniu/droid/shortvideo/s/f;)Z

    move-result p3

    if-nez p3, :cond_0

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/s/f$a;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p3}, Lcom/qiniu/droid/shortvideo/s/f;->f(Lcom/qiniu/droid/shortvideo/s/f;)Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->notify()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/s/f$a;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p3}, Lcom/qiniu/droid/shortvideo/s/f;->f(Lcom/qiniu/droid/shortvideo/s/f;)Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catch_0
    move-exception p3

    :try_start_2
    invoke-virtual {p3}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_0
    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/f$a;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/s/f;->i(Lcom/qiniu/droid/shortvideo/s/f;)I

    move-result p2

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/s/f$a;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p3}, Lcom/qiniu/droid/shortvideo/s/f;->k(Lcom/qiniu/droid/shortvideo/s/f;)Lcom/qiniu/droid/shortvideo/p/j;

    move-result-object p3

    iget-object p6, p0, Lcom/qiniu/droid/shortvideo/s/f$a;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p6}, Lcom/qiniu/droid/shortvideo/s/f;->j(Lcom/qiniu/droid/shortvideo/s/f;)Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    move-result-object p6

    invoke-virtual {p6}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->isCameraAboveSample()Z

    move-result p6

    invoke-virtual {p3, p1, p2, p6}, Lcom/qiniu/droid/shortvideo/p/j;->a(IIZ)I

    move-result p1

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/f$a;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/s/f;->f(Lcom/qiniu/droid/shortvideo/s/f;)Ljava/lang/Object;

    move-result-object p3

    monitor-enter p3

    :try_start_3
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/f$a;->a:Lcom/qiniu/droid/shortvideo/s/f;

    const-wide/16 v0, 0x3e8

    div-long/2addr p4, v0

    invoke-static {p2, p4, p5}, Lcom/qiniu/droid/shortvideo/s/f;->b(Lcom/qiniu/droid/shortvideo/s/f;J)J

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/f$a;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/s/f;->c(Lcom/qiniu/droid/shortvideo/s/f;)J

    move-result-wide p4

    iget-object p6, p0, Lcom/qiniu/droid/shortvideo/s/f$a;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p6}, Lcom/qiniu/droid/shortvideo/s/f;->l(Lcom/qiniu/droid/shortvideo/s/f;)J

    move-result-wide v0

    cmp-long p6, p4, v0

    if-ltz p6, :cond_1

    const/4 p4, 0x1

    goto :goto_1

    :cond_1
    const/4 p4, 0x0

    :goto_1
    invoke-static {p2, p4}, Lcom/qiniu/droid/shortvideo/s/f;->a(Lcom/qiniu/droid/shortvideo/s/f;Z)Z

    monitor-exit p3

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1

    :catchall_1
    move-exception p1

    :try_start_4
    monitor-exit p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public onSurfaceChanged(II)V
    .locals 0

    return-void
.end method

.method public onSurfaceCreated()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f$a;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/f;->a(Lcom/qiniu/droid/shortvideo/s/f;)V

    return-void
.end method

.method public onSurfaceDestroy()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f$a;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/f;->b(Lcom/qiniu/droid/shortvideo/s/f;)V

    return-void
.end method
