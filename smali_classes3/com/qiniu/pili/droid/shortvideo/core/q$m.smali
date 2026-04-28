.class Lcom/qiniu/pili/droid/shortvideo/core/q$m;
.super Ljava/lang/Object;
.source "ShortVideoTranscoderCore.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "m"
.end annotation


# instance fields
.field private a:I

.field final synthetic b:Lcom/qiniu/pili/droid/shortvideo/core/q;


# direct methods
.method private constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/pili/droid/shortvideo/core/q$c;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q$m;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    return-void
.end method

.method private a()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->o0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->d(Lcom/qiniu/pili/droid/shortvideo/core/q;Z)Z

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->o0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private b()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->q0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->r0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    :try_start_1
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->q0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    :try_start_2
    monitor-exit v0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->e(Lcom/qiniu/pili/droid/shortvideo/core/q;Z)Z

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method


# virtual methods
.method public a(Ljava/nio/ByteBuffer;IJJZ)V
    .locals 4

    const-string v0, "received "

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->a:I

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->c(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->h(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;)I

    move-result v1

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->a:I

    :cond_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->a:I

    invoke-static {v1, p1, p2, v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Ljava/nio/ByteBuffer;II)I

    move-result p2

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "src audio frame size: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ts: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " eof: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ShortVideoTranscoderCore"

    invoke-virtual {v1, v3, v2}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->o0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    if-nez p7, :cond_3

    :try_start_0
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->l0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p7, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p7, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    iget-object p7, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p7, p2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->c(Lcom/qiniu/pili/droid/shortvideo/core/q;I)I

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->a()V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b()V

    iget-object p7, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p7}, Lcom/qiniu/pili/droid/shortvideo/core/q;->M(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/util/ArrayList;

    move-result-object p7

    if-eqz p7, :cond_2

    iget-object p7, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p7, p5, p6}, Lcom/qiniu/pili/droid/shortvideo/core/q;->c(Lcom/qiniu/pili/droid/shortvideo/core/q;J)V

    :cond_2
    iget-object p5, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p5}, Lcom/qiniu/pili/droid/shortvideo/core/q;->R(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/core/a;

    move-result-object p5

    invoke-virtual {p5, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/core/a;->a(Ljava/nio/ByteBuffer;IJ)V

    return-void

    :cond_3
    :goto_0
    :try_start_1
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string p2, "ShortVideoTranscoderCore"

    :try_start_2
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p7, :cond_4

    const-string p4, "eof"

    goto :goto_1

    :cond_4
    const-string p4, "cancel"

    :goto_1
    :try_start_3
    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, ", mark audio encoder to stop."

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->k(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->g(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->t0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Thread;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$m;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->t0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    :cond_5
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method
