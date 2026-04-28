.class Lcom/qiniu/pili/droid/shortvideo/core/p$a;
.super Ljava/lang/Object;
.source "ShortVideoRecorderCore.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/p;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/core/p;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/p;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "got video format:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/media/MediaFormat;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    iget-object v0, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/i;->b(Landroid/media/MediaFormat;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->b(Lcom/qiniu/pili/droid/shortvideo/core/p;Z)Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->b()V

    return-void
.end method

.method public a(Landroid/view/Surface;)V
    .locals 9

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->b(Lcom/qiniu/pili/droid/shortvideo/core/p;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    new-instance v8, Lcom/qiniu/droid/shortvideo/o/c;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->c(Lcom/qiniu/pili/droid/shortvideo/core/p;)Ljava/lang/Object;

    move-result-object v3

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/p;->d(Lcom/qiniu/pili/droid/shortvideo/core/p;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object v2

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v5

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/p;->d(Lcom/qiniu/pili/droid/shortvideo/core/p;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object v2

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v6

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    iget-object v2, v2, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->getDisplayMode()Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    move-result-object v7

    move-object v2, v8

    move-object v4, p1

    invoke-direct/range {v2 .. v7}, Lcom/qiniu/droid/shortvideo/o/c;-><init>(Ljava/lang/Object;Landroid/view/Surface;IILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)V

    invoke-static {v1, v8}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/core/p;Lcom/qiniu/droid/shortvideo/o/c;)Lcom/qiniu/droid/shortvideo/o/c;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/core/p;)Lcom/qiniu/droid/shortvideo/o/c;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->e(Lcom/qiniu/pili/droid/shortvideo/core/p;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/o/c;->a(I)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/core/p;)Lcom/qiniu/droid/shortvideo/o/c;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->f(Lcom/qiniu/pili/droid/shortvideo/core/p;)F

    move-result v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->g(Lcom/qiniu/pili/droid/shortvideo/core/p;)F

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/o/c;->a(FF)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/core/p;)Lcom/qiniu/droid/shortvideo/o/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/o/c;->b()V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    iget-boolean v0, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->f:Z

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    iget-object v0, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->g:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_0
    :goto_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "video encoded frame size:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ts:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    iget-object v0, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/i;->b(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    return-void
.end method

.method public a(Z)V
    .locals 2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "ShortVideoRecorderCore"

    const-string/jumbo v1, "video encoder stopped."

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/core/p;)Lcom/qiniu/droid/shortvideo/o/c;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/core/p;)Lcom/qiniu/droid/shortvideo/o/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/o/c;->c()V

    :cond_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    iget-object p1, p1, Lcom/qiniu/pili/droid/shortvideo/core/j;->g:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/core/p;Z)Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-static {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->b(Lcom/qiniu/pili/droid/shortvideo/core/p;Z)Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->i()V

    return-void
.end method

.method public b(Z)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "video encoder started: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    invoke-static {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/core/p;Z)Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->g:Ljava/util/concurrent/CountDownLatch;

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    iget-object v0, p1, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/qiniu/pili/droid/shortvideo/core/j;->c:Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/p;

    iget-object p1, p1, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    const/4 v0, 0x6

    invoke-interface {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;->onError(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_0
    return-void
.end method
