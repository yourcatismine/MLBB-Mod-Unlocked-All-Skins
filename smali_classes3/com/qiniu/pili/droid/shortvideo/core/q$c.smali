.class Lcom/qiniu/pili/droid/shortvideo/core/q$c;
.super Ljava/lang/Object;
.source "ShortVideoTranscoderCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/shortvideo/core/q;->a(IIILcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:I

.field final synthetic c:I

.field final synthetic d:I

.field final synthetic e:Lcom/qiniu/pili/droid/shortvideo/core/q;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/q;IIII)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->a:I

    iput p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->b:I

    iput p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->c:I

    iput p5, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;

    move-result-object v0

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->a:I

    invoke-virtual {v0, v1}, Landroid/media/MediaExtractor;->selectTrack(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;

    move-result-object v1

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->a:I

    invoke-virtual {v1, v2}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "extracted src video format: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoTranscoderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->i(Lcom/qiniu/pili/droid/shortvideo/core/q;)J

    move-result-wide v3

    const/4 v1, 0x0

    invoke-virtual {v0, v3, v4, v1}, Landroid/media/MediaExtractor;->seekTo(JI)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;

    move-result-object v0

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->i(Lcom/qiniu/pili/droid/shortvideo/core/q;)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4, v1}, Landroid/media/MediaExtractor;->seekTo(JI)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->q(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->A(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->J(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->b:I

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->c:I

    iget v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->d:I

    invoke-static {v0, v1, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;III)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->s0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/u/g;->a(Ljava/lang/String;)Landroid/media/MediaExtractor;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaExtractor;)Landroid/media/MediaExtractor;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->k0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;

    move-result-object v3

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/u/g;->a(Landroid/media/MediaExtractor;)Landroid/media/MediaFormat;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;

    if-eqz v3, :cond_2

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "extracted src audio format: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v3, v1

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->d(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->d(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->e()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->d(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    move-result-object v4

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->b()Landroid/content/res/AssetFileDescriptor;

    move-result-object v4

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/u/g;->a(Landroid/content/res/AssetFileDescriptor;)Landroid/media/MediaExtractor;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaExtractor;)Landroid/media/MediaExtractor;

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->d(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    move-result-object v4

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->c()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/u/g;->a(Ljava/lang/String;)Landroid/media/MediaExtractor;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaExtractor;)Landroid/media/MediaExtractor;

    :goto_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->e(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;

    move-result-object v4

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/u/g;->a(Landroid/media/MediaExtractor;)Landroid/media/MediaFormat;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/qiniu/pili/droid/shortvideo/core/q;->c(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;

    if-eqz v4, :cond_6

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "extracted music format: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    move-object v4, v1

    goto :goto_2

    :cond_5
    move-object v3, v1

    move-object v4, v3

    :cond_6
    :goto_2
    if-eqz v3, :cond_7

    if-eqz v4, :cond_7

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    new-instance v5, Lcom/qiniu/pili/droid/shortvideo/core/q$m;

    invoke-direct {v5, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q$m;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/pili/droid/shortvideo/core/q$c;)V

    invoke-static {v0, v3, v5, v4}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;Lcom/qiniu/droid/shortvideo/q/b$c;Landroid/media/MediaFormat;)V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "start extracting src audio and music audio frames to mix"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_7
    if-eqz v3, :cond_8

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    new-instance v4, Lcom/qiniu/pili/droid/shortvideo/core/q$n;

    invoke-direct {v4, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q$n;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/pili/droid/shortvideo/core/q$c;)V

    invoke-static {v0, v3, v4, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;Lcom/qiniu/droid/shortvideo/q/b$c;Landroid/media/MediaFormat;)V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "start extracting src audio frames to reencode"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_8
    if-eqz v4, :cond_9

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    new-instance v3, Lcom/qiniu/pili/droid/shortvideo/core/q$n;

    invoke-direct {v3, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q$n;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/pili/droid/shortvideo/core/q$c;)V

    invoke-static {v0, v4, v3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;Lcom/qiniu/droid/shortvideo/q/b$c;)V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "start extracting music audio frames to reencode"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_9
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "dst file will have no audio"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->e:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->b:I

    iget v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->c:I

    iget v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$c;->d:I

    invoke-static {v0, v1, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;III)V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "transcode -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
