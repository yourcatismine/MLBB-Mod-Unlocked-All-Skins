.class Lcom/qiniu/pili/droid/shortvideo/core/g$b;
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

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "got audio format:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/media/MediaFormat;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ScreenRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(Lcom/qiniu/pili/droid/shortvideo/core/g;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->c(Lcom/qiniu/pili/droid/shortvideo/core/g;Z)Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->m(Lcom/qiniu/pili/droid/shortvideo/core/g;)Z

    return-void
.end method

.method public a(Landroid/view/Surface;)V
    .locals 0

    return-void
.end method

.method public a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->b(Lcom/qiniu/pili/droid/shortvideo/core/g;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->g(Lcom/qiniu/pili/droid/shortvideo/core/g;)I

    move-result v0

    if-ltz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->d(Lcom/qiniu/pili/droid/shortvideo/core/g;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "audio encoded frame size:"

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

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->f(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->g(Lcom/qiniu/pili/droid/shortvideo/core/g;)I

    move-result v1

    invoke-virtual {v0, v1, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    :cond_0
    return-void
.end method

.method public a(Z)V
    .locals 2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "ScreenRecorderCore"

    const-string v1, "audio encoder stopped."

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->b(Lcom/qiniu/pili/droid/shortvideo/core/g;Z)Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->c(Lcom/qiniu/pili/droid/shortvideo/core/g;Z)Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->i(Lcom/qiniu/pili/droid/shortvideo/core/g;)V

    return-void
.end method

.method public b(Z)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "audio encoder started: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ScreenRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->b(Lcom/qiniu/pili/droid/shortvideo/core/g;Z)Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->h(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->e()V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/g;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->h(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

    move-result-object p1

    const/4 v0, 0x7

    invoke-interface {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;->onError(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_0
    return-void
.end method
