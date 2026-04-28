.class Lcom/qiniu/pili/droid/shortvideo/core/s$b;
.super Ljava/lang/Object;
.source "TransitionMakerCore.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/s;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/core/s;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/s;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/s$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->w:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "TransitionMakerCore"

    const-string/jumbo v2, "video onEncodedFormatChanged "

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/s$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-static {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/s;->a(Lcom/qiniu/pili/droid/shortvideo/core/s;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/s$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/s;->e(Lcom/qiniu/pili/droid/shortvideo/core/s;)V

    return-void
.end method

.method public a(Landroid/view/Surface;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->w:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "TransitionMakerCore"

    const-string/jumbo v2, "video onSurfaceCreated "

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/s$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-static {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/s;->a(Lcom/qiniu/pili/droid/shortvideo/core/s;Landroid/view/Surface;)Landroid/view/Surface;

    new-instance p1, Ljava/lang/Thread;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/s$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/s$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/s;->f(Lcom/qiniu/pili/droid/shortvideo/core/s;)Z

    move-result v0

    const-string v1, "TransitionMakerCore"

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/s$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/s;->g(Lcom/qiniu/pili/droid/shortvideo/core/s;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->b(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->w:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "writeVideo "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/s$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/s;->c(Lcom/qiniu/pili/droid/shortvideo/core/s;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object p1

    iget-wide v0, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    long-to-float p2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float p2, p2, v0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/s$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/s;->h(Lcom/qiniu/pili/droid/shortvideo/core/s;)J

    move-result-wide v0

    long-to-float v0, v0

    div-float/2addr p2, v0

    invoke-interface {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onProgressUpdate(F)V

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->w:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "video frame not write  "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v1, p2}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public a(Z)V
    .locals 2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->w:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "TransitionMakerCore"

    const-string v1, "encode stopped"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/s$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/s;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/s;->a(Lcom/qiniu/pili/droid/shortvideo/core/s;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/s$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/s;->d(Lcom/qiniu/pili/droid/shortvideo/core/s;)V

    return-void
.end method

.method public b(Z)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->w:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "encode started result: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TransitionMakerCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/s$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/s;->c(Lcom/qiniu/pili/droid/shortvideo/core/s;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object p1

    const/4 v0, 0x6

    invoke-interface {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    :cond_0
    return-void
.end method
