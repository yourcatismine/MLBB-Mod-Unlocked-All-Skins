.class Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;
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
    name = "e"
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;


# direct methods
.method private constructor <init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/process/audio/a$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;-><init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)V

    return-void
.end method

.method private a()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->r(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->c(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Z)Z

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->r(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/lang/Object;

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

.method private b()Z
    .locals 5

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->p(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->m(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/u/l;->b()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    :goto_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->q(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    :try_start_1
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->p(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    nop

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    goto :goto_2

    :cond_1
    :goto_1
    const/4 v1, 0x0

    :goto_2
    if-eqz v1, :cond_2

    :try_start_2
    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v3, v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Z)Z

    goto :goto_3

    :cond_2
    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v3, "MultiAudioComposer"

    const-string/jumbo v4, "src audio eof, so stop music audio too."

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->w(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object v2

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    :goto_3
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_5

    :goto_4
    throw v1

    :goto_5
    goto :goto_4
.end method


# virtual methods
.method public a(Ljava/nio/ByteBuffer;IJJZ)V
    .locals 0

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p3}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->n(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Z

    move-result p3

    if-eqz p3, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->o(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)V

    return-void

    :cond_0
    if-eqz p7, :cond_1

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->j(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)V

    goto :goto_1

    :cond_1
    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p3}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->x(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Z

    move-result p3

    if-nez p3, :cond_2

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->b()Z

    move-result p3

    if-nez p3, :cond_2

    return-void

    :cond_2
    :goto_0
    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p3}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->y(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    move-result-object p3

    iget-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p4}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->t(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;

    move-result-object p4

    iget-object p5, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p5}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->u(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)I

    move-result p5

    invoke-virtual {p3, p4, p5}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->a(Ljava/nio/ByteBuffer;I)Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a()V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->b()Z

    goto :goto_0

    :cond_3
    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p3}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->y(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->b(Ljava/nio/ByteBuffer;I)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->d(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Z)Z

    :goto_1
    return-void
.end method
