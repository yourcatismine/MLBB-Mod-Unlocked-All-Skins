.class Lcom/qiniu/droid/shortvideo/p/c$b;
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

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/p/c$b;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/nio/ByteBuffer;IJJZ)V
    .locals 4

    const-string p1, "MV timestampUs:"

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/p/c$b;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/p/c;->d(Lcom/qiniu/droid/shortvideo/p/c;)Ljava/lang/Object;

    move-result-object p2

    monitor-enter p2

    :try_start_0
    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/p/c$b;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {p3}, Lcom/qiniu/droid/shortvideo/p/c;->e(Lcom/qiniu/droid/shortvideo/p/c;)J

    move-result-wide p3

    const/4 p7, 0x1

    cmp-long v0, p5, p3

    if-ltz v0, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    sget-object p4, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v0, "MVEffect"

    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", prev video timestamp:"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/p/c$b;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/p/c;->e(Lcom/qiniu/droid/shortvideo/p/c;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", first frame:"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/p/c$b;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/p/c;->f(Lcom/qiniu/droid/shortvideo/p/c;)Z

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, v0, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/p/c$b;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/p/c;->f(Lcom/qiniu/droid/shortvideo/p/c;)Z

    move-result p1

    if-nez p1, :cond_1

    if-eqz p3, :cond_2

    :cond_1
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/p/c$b;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {p1, p7}, Lcom/qiniu/droid/shortvideo/p/c;->c(Lcom/qiniu/droid/shortvideo/p/c;Z)Z

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/p/c$b;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {p1, p5, p6}, Lcom/qiniu/droid/shortvideo/p/c;->a(Lcom/qiniu/droid/shortvideo/p/c;J)J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/p/c$b;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/p/c;->g(Lcom/qiniu/droid/shortvideo/p/c;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/p/c$b;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {p3}, Lcom/qiniu/droid/shortvideo/p/c;->g(Lcom/qiniu/droid/shortvideo/p/c;)Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->notify()V

    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/p/c$b;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/p/c;->d(Lcom/qiniu/droid/shortvideo/p/c;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->wait()V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception p3

    :try_start_5
    monitor-exit p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw p3
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catch_0
    move-exception p1

    :try_start_7
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_2
    :goto_1
    monitor-exit p2

    return-void

    :catchall_1
    move-exception p1

    monitor-exit p2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    throw p1
.end method
