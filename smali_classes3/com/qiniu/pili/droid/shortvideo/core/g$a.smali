.class Lcom/qiniu/pili/droid/shortvideo/core/g$a;
.super Ljava/lang/Object;
.source "ScreenRecorderCore.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/core/g;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/g;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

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

    const-string v2, "ScreenRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->b(Lcom/qiniu/pili/droid/shortvideo/core/g;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->d(Lcom/qiniu/pili/droid/shortvideo/core/g;Z)Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->m(Lcom/qiniu/pili/droid/shortvideo/core/g;)Z

    return-void
.end method

.method public a(Landroid/view/Surface;)V
    .locals 7

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/droid/shortvideo/m/a;

    move-result-object v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    new-instance v1, Lcom/qiniu/droid/shortvideo/m/a;

    invoke-direct {v1}, Lcom/qiniu/droid/shortvideo/m/a;-><init>()V

    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(Lcom/qiniu/pili/droid/shortvideo/core/g;Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/m/a;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/droid/shortvideo/m/a;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->j(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    move-result-object v1

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->getFps()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/m/a;->a(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/droid/shortvideo/m/a;

    move-result-object v1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->k(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v5

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->k(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v6

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object v3, p1

    invoke-virtual/range {v1 .. v6}, Lcom/qiniu/droid/shortvideo/m/a;->a(Ljava/lang/Object;Landroid/view/Surface;ZII)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->l(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/droid/shortvideo/c/a;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/droid/shortvideo/m/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/m/a;->a()Landroid/view/Surface;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/c/a;->a(Landroid/view/Surface;)V

    return-void

    :cond_1
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/droid/shortvideo/m/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/m/a;->b()V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(Lcom/qiniu/pili/droid/shortvideo/core/g;Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/m/a;

    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "off screen prepared fail"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 5

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->b(Lcom/qiniu/pili/droid/shortvideo/core/g;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->c(Lcom/qiniu/pili/droid/shortvideo/core/g;)I

    move-result v0

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->d(Lcom/qiniu/pili/droid/shortvideo/core/g;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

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

    const-string v2, "ScreenRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->e(Lcom/qiniu/pili/droid/shortvideo/core/g;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    iget-wide v1, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-static {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(Lcom/qiniu/pili/droid/shortvideo/core/g;J)J

    :cond_0
    iget-wide v0, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/g;->e(Lcom/qiniu/pili/droid/shortvideo/core/g;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    iput-wide v0, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->f(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->c(Lcom/qiniu/pili/droid/shortvideo/core/g;)I

    move-result v1

    invoke-virtual {v0, v1, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    :cond_1
    return-void
.end method

.method public a(Z)V
    .locals 2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "ScreenRecorderCore"

    const-string/jumbo v1, "video encoder stopped."

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(Lcom/qiniu/pili/droid/shortvideo/core/g;Z)Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->d(Lcom/qiniu/pili/droid/shortvideo/core/g;Z)Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/droid/shortvideo/m/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/m/a;->d()V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->i(Lcom/qiniu/pili/droid/shortvideo/core/g;)V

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

    const-string v2, "ScreenRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(Lcom/qiniu/pili/droid/shortvideo/core/g;Z)Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/droid/shortvideo/m/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/m/a;->c()V

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->h(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->e()V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->h(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

    move-result-object p1

    const/4 v0, 0x6

    invoke-interface {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;->onError(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_0
    return-void
.end method
