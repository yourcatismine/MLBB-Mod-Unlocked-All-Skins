.class Lcom/qiniu/droid/shortvideo/s/f$b;
.super Ljava/lang/Object;
.source "VideoMixer.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$c;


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

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/f$b;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/nio/ByteBuffer;IJJZ)V
    .locals 1

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/f$b;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/f;->h(Lcom/qiniu/droid/shortvideo/s/f;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/f$b;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/f;->f(Lcom/qiniu/droid/shortvideo/s/f;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    const/4 p2, 0x1

    if-eqz p7, :cond_1

    :try_start_0
    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/s/f$b;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p3, p2}, Lcom/qiniu/droid/shortvideo/s/f;->b(Lcom/qiniu/droid/shortvideo/s/f;Z)Z

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/f$b;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/s/f;->f(Lcom/qiniu/droid/shortvideo/s/f;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->notify()V

    monitor-exit p1

    return-void

    :cond_1
    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/s/f$b;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p3, p5, p6}, Lcom/qiniu/droid/shortvideo/s/f;->a(Lcom/qiniu/droid/shortvideo/s/f;J)J

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/s/f$b;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p3}, Lcom/qiniu/droid/shortvideo/s/f;->c(Lcom/qiniu/droid/shortvideo/s/f;)J

    move-result-wide p4

    iget-object p6, p0, Lcom/qiniu/droid/shortvideo/s/f$b;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p6}, Lcom/qiniu/droid/shortvideo/s/f;->l(Lcom/qiniu/droid/shortvideo/s/f;)J

    move-result-wide p6

    cmp-long v0, p4, p6

    if-ltz v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    :goto_0
    invoke-static {p3, p2}, Lcom/qiniu/droid/shortvideo/s/f;->a(Lcom/qiniu/droid/shortvideo/s/f;Z)Z

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/f$b;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/s/f;->g(Lcom/qiniu/droid/shortvideo/s/f;)Z

    move-result p2

    if-eqz p2, :cond_3

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/f$b;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/s/f;->f(Lcom/qiniu/droid/shortvideo/s/f;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->notify()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/f$b;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/s/f;->f(Lcom/qiniu/droid/shortvideo/s/f;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception p2

    :try_start_2
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_3
    :goto_1
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
.end method
