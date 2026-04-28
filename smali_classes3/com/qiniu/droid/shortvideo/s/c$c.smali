.class Lcom/qiniu/droid/shortvideo/s/c$c;
.super Ljava/lang/Object;
.source "MultiVideoMixer.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/s/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/s/c;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/s/c;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c$c;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;)V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "got video format:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c$c;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {v0, p1}, Lcom/qiniu/droid/shortvideo/s/c;->a(Lcom/qiniu/droid/shortvideo/s/c;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c$c;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/c;->f(Lcom/qiniu/droid/shortvideo/s/c;)V

    return-void
.end method

.method public a(Landroid/view/Surface;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c$c;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {v0, p1}, Lcom/qiniu/droid/shortvideo/s/c;->a(Lcom/qiniu/droid/shortvideo/s/c;Landroid/view/Surface;)Landroid/view/Surface;

    new-instance p1, Ljava/lang/Thread;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c$c;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c$c;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/c;->g(Lcom/qiniu/droid/shortvideo/s/c;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "video encoded frame size:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ts:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c$c;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/c;->g(Lcom/qiniu/droid/shortvideo/s/c;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->b(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c$c;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/c;->c(Lcom/qiniu/droid/shortvideo/s/c;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object p1

    iget-wide v0, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    long-to-float p2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float p2, p2, v0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c$c;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/c;->b(Lcom/qiniu/droid/shortvideo/s/c;)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    long-to-float v0, v0

    div-float/2addr p2, v0

    invoke-interface {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onProgressUpdate(F)V

    :cond_0
    return-void
.end method

.method public a(Z)V
    .locals 2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v0, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string/jumbo v1, "video encode stopped"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c$c;->a:Lcom/qiniu/droid/shortvideo/s/c;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/qiniu/droid/shortvideo/s/c;->a(Lcom/qiniu/droid/shortvideo/s/c;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c$c;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/c;->e(Lcom/qiniu/droid/shortvideo/s/c;)V

    return-void
.end method

.method public b(Z)V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "video encode started result: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c$c;->a:Lcom/qiniu/droid/shortvideo/s/c;

    const/4 v0, 0x6

    invoke-static {p1, v0}, Lcom/qiniu/droid/shortvideo/s/c;->a(Lcom/qiniu/droid/shortvideo/s/c;I)V

    :cond_0
    return-void
.end method
