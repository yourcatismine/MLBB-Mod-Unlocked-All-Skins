.class Lcom/qiniu/pili/droid/shortvideo/core/q$l;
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
    name = "l"
.end annotation


# instance fields
.field private a:Z

.field private b:I

.field final synthetic c:Lcom/qiniu/pili/droid/shortvideo/core/q;


# direct methods
.method private constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->a:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/pili/droid/shortvideo/core/q$c;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q$l;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    return-void
.end method

.method private a()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->q0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->e(Lcom/qiniu/pili/droid/shortvideo/core/q;Z)Z

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->q0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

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

.method private a(Ljava/nio/ByteBuffer;I)Z
    .locals 4

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->a:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->b()Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->l(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    move-result-object v0

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->u0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->v0(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->a(Ljava/nio/ByteBuffer;I)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->a()V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->b()Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->l(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->b(Ljava/nio/ByteBuffer;I)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->a:Z

    return p1
.end method

.method private b()Z
    .locals 5

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->o0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->g(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/u/l;->b()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    :goto_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->p0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    :try_start_1
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->o0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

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
    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v3, v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->d(Lcom/qiniu/pili/droid/shortvideo/core/q;Z)Z

    goto :goto_3

    :cond_2
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->n0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object v2

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v3, "ShortVideoTranscoderCore"

    const-string/jumbo v4, "src audio eof, so stop music audio too."

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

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
    .locals 1

    iget p5, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->b:I

    if-nez p5, :cond_0

    iget-object p5, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p5}, Lcom/qiniu/pili/droid/shortvideo/core/q;->f(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;

    move-result-object p6

    invoke-static {p5, p6}, Lcom/qiniu/pili/droid/shortvideo/core/q;->h(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;)I

    move-result p5

    iput p5, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->b:I

    :cond_0
    iget-object p5, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget p6, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->b:I

    invoke-static {p5, p1, p2, p6}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Ljava/nio/ByteBuffer;II)I

    move-result p2

    sget-object p5, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance p6, Ljava/lang/StringBuilder;

    const-string v0, "music audio frame size: "

    invoke-direct {p6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " ts: "

    invoke-virtual {p6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, " eof: "

    invoke-virtual {p6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p4, "ShortVideoTranscoderCore"

    invoke-virtual {p5, p4, p3}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p5

    invoke-static {p3, p5}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Ljava/lang/Thread;)Ljava/lang/Thread;

    if-eqz p7, :cond_1

    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p3, "music audio eof, keep producing silent frames for mixing until src audio end."

    invoke-virtual {p2, p4, p3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result p1

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->a(Ljava/nio/ByteBuffer;I)Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/q$l;->a(Ljava/nio/ByteBuffer;I)Z

    :cond_2
    return-void
.end method
