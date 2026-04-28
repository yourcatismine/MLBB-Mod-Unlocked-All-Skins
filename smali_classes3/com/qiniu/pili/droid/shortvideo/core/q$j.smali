.class Lcom/qiniu/pili/droid/shortvideo/core/q$j;
.super Ljava/lang/Object;
.source "ShortVideoTranscoderCore.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$c;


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

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$j;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/nio/ByteBuffer;IJJZ)V
    .locals 0

    if-eqz p7, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "ShortVideoTranscoderCore"

    const-string p3, "received eos frame, mark video encoder to stop."

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$j;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->n(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/encode/e;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    goto :goto_1

    :cond_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p5, "extracted video frame count: "

    invoke-direct {p2, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p5, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$j;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p5}, Lcom/qiniu/pili/droid/shortvideo/core/q;->i0(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result p5

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p5, " timestampUs "

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p5, "ShortVideoTranscoderCore"

    invoke-virtual {p1, p5, p2}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$j;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->d0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    :goto_0
    :try_start_0
    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$j;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->e0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p2, :cond_1

    :try_start_1
    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$j;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->d0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p2

    :try_start_2
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_1
    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$j;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    const/4 p5, 0x0

    invoke-static {p2, p5}, Lcom/qiniu/pili/droid/shortvideo/core/q;->c(Lcom/qiniu/pili/droid/shortvideo/core/q;Z)Z

    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$j;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->q(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$j;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->O(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object p1

    long-to-float p2, p3

    const/high16 p3, 0x3f800000    # 1.0f

    mul-float p2, p2, p3

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$j;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->N(Lcom/qiniu/pili/droid/shortvideo/core/q;)J

    move-result-wide p3

    long-to-float p3, p3

    div-float/2addr p2, p3

    invoke-interface {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onProgressUpdate(F)V

    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$j;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->q(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$j;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->j0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result p1

    if-eqz p1, :cond_3

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "ShortVideoTranscoderCore"

    const-string p3, "low memory to reverse, process has been canceled !"

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$j;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->O(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object p1

    const/16 p2, 0xf

    invoke-interface {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$j;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b()V

    :cond_3
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$j;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->l0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result p1

    if-eqz p1, :cond_4

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "ShortVideoTranscoderCore"

    const-string p3, "received cancel, mark video encoder to stop."

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$j;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->m0(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    :cond_4
    return-void

    :catchall_0
    move-exception p2

    :try_start_3
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    :goto_2
    throw p2

    :goto_3
    goto :goto_2
.end method
