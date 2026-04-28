.class Lcom/qiniu/pili/droid/shortvideo/core/q$h;
.super Ljava/lang/Object;
.source "ShortVideoTranscoderCore.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/core/q;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "audio encode format: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoTranscoderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->g(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->I(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    return-void
.end method

.method public a(Landroid/view/Surface;)V
    .locals 0

    return-void
.end method

.method public a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "encoded audio frame: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoTranscoderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->L(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->L(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->q(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget-wide v0, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-static {p1, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;J)J

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->P(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    :cond_0
    return-void
.end method

.method public a(Z)V
    .locals 2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "ShortVideoTranscoderCore"

    const-string v1, "audio encode stopped"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->k0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->k0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaExtractor;->release()V

    :cond_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->e(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->e(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaExtractor;->release()V

    :cond_1
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->l(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->l(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->a()Z

    :cond_2
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->s(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    return-void
.end method

.method public b(Z)V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "audio encode started result: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoTranscoderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    const/4 v1, 0x7

    invoke-static {p1, v1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;IZ)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->Q(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Z)Z

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->A(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    new-instance v2, Lcom/qiniu/pili/droid/shortvideo/core/a;

    invoke-direct {v2}, Lcom/qiniu/pili/droid/shortvideo/core/a;-><init>()V

    invoke-static {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/pili/droid/shortvideo/core/a;)Lcom/qiniu/pili/droid/shortvideo/core/a;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->R(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/core/a;

    move-result-object v1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->p(Lcom/qiniu/pili/droid/shortvideo/core/q;)D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/core/a;->a(D)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->M(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->R(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/core/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/a;->a(Z)V

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->R(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/core/a;

    move-result-object v0

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/core/q$h$a;

    invoke-direct {v1, p0}, Lcom/qiniu/pili/droid/shortvideo/core/q$h$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q$h;)V

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/a;->a(Lcom/qiniu/pili/droid/shortvideo/core/a$a;)V

    :cond_2
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->Q(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    monitor-exit p1

    :goto_0
    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
