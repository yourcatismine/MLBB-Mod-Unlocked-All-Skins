.class Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;
.super Ljava/lang/Object;
.source "MultiAudioComposer.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/process/audio/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "f"
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;


# direct methods
.method private constructor <init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/process/audio/a$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;-><init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)V

    return-void
.end method

.method private a()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->p(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Z)Z

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->p(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/lang/Object;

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

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->r(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->s(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    :try_start_1
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->r(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/lang/Object;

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
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->c(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Z)Z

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
    .locals 0

    if-eqz p7, :cond_1

    :goto_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->m(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/u/l;->b()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->l(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)I

    move-result p1

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p2, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result p1

    invoke-static {p2, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->c(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;I)I

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a()V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->b()V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->v(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)J

    move-result-wide p2

    iget-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p4}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->g(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)J

    move-result-wide p4

    add-long/2addr p2, p4

    invoke-static {p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;J)J

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->m(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object p1

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->t(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;

    move-result-object p2

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p3}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->u(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)I

    move-result p3

    iget-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p4}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->v(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)J

    move-result-wide p4

    invoke-virtual {p1, p2, p3, p4, p5}, Lcom/qiniu/pili/droid/shortvideo/encode/d;->a(Ljava/nio/ByteBuffer;IJ)Z

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    iget-object p5, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p5, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    iget-object p5, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p5, p2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->c(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;I)I

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a()V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->b()V

    iget-object p5, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p5}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->m(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object p5

    invoke-virtual {p5, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/encode/d;->a(Ljava/nio/ByteBuffer;IJ)Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p1, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;J)J

    return-void
.end method
