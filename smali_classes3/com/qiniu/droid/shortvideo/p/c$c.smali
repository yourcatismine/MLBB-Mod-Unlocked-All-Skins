.class Lcom/qiniu/droid/shortvideo/p/c$c;
.super Ljava/lang/Object;
.source "MVEffect.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/p/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/p/c;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/p/c;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/p/c$c;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/nio/ByteBuffer;IJJZ)V
    .locals 0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/p/c$c;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/p/c;->d(Lcom/qiniu/droid/shortvideo/p/c;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    :try_start_0
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/p/c$c;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/p/c;->e(Lcom/qiniu/droid/shortvideo/p/c;)J

    move-result-wide p2

    const/4 p4, 0x1

    cmp-long p7, p5, p2

    if-ltz p7, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/p/c$c;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {p3}, Lcom/qiniu/droid/shortvideo/p/c;->f(Lcom/qiniu/droid/shortvideo/p/c;)Z

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez p3, :cond_1

    if-eqz p2, :cond_2

    :cond_1
    :try_start_1
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/p/c$c;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {p2, p4}, Lcom/qiniu/droid/shortvideo/p/c;->a(Lcom/qiniu/droid/shortvideo/p/c;Z)Z

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/p/c$c;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/p/c;->g(Lcom/qiniu/droid/shortvideo/p/c;)Ljava/lang/Object;

    move-result-object p2

    monitor-enter p2
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/p/c$c;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {p3}, Lcom/qiniu/droid/shortvideo/p/c;->g(Lcom/qiniu/droid/shortvideo/p/c;)Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->notify()V

    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/p/c$c;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/p/c;->d(Lcom/qiniu/droid/shortvideo/p/c;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->wait()V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception p3

    :try_start_4
    monitor-exit p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw p3
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catch_0
    move-exception p2

    :try_start_6
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_2
    :goto_1
    monitor-exit p1

    return-void

    :catchall_1
    move-exception p2

    monitor-exit p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw p2
.end method
