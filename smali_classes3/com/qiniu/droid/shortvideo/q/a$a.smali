.class Lcom/qiniu/droid/shortvideo/q/a$a;
.super Landroid/media/MediaCodec$Callback;
.source "AsyncRawFrameExtractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/q/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/q/a;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/q/a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/q/a$a;->a:Lcom/qiniu/droid/shortvideo/q/a;

    invoke-direct {p0}, Landroid/media/MediaCodec$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaCodec;Landroid/media/MediaCodec$CodecException;)V
    .locals 3

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/a$a;->a:Lcom/qiniu/droid/shortvideo/q/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/q/a;->c()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "decoder callback onError "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/media/MediaCodec$CodecException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/q/a$a;->a:Lcom/qiniu/droid/shortvideo/q/a;

    iget-object p1, p1, Lcom/qiniu/droid/shortvideo/q/b;->l:Lcom/qiniu/droid/shortvideo/q/b$a;

    if-eqz p1, :cond_0

    const/16 p2, 0x11

    invoke-interface {p1, p2}, Lcom/qiniu/droid/shortvideo/q/b$a;->a(I)V

    :cond_0
    return-void
.end method

.method public onInputBufferAvailable(Landroid/media/MediaCodec;I)V
    .locals 10

    const-string p1, "read size <= 0 need loop: "

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/a$a;->a:Lcom/qiniu/droid/shortvideo/q/a;

    iget-object v0, v0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    invoke-virtual {v0, p2}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/q/a$a;->a:Lcom/qiniu/droid/shortvideo/q/a;

    iget-object v1, v1, Lcom/qiniu/droid/shortvideo/q/b;->d:Landroid/media/MediaExtractor;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v6

    if-lez v6, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/q/a$a;->a:Lcom/qiniu/droid/shortvideo/q/a;

    iget-object v3, p1, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    const/4 v5, 0x0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/q/a$a;->a:Lcom/qiniu/droid/shortvideo/q/a;

    iget-object p1, p1, Lcom/qiniu/droid/shortvideo/q/b;->d:Landroid/media/MediaExtractor;

    invoke-virtual {p1}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v7

    const/4 v9, 0x0

    move v4, p2

    invoke-virtual/range {v3 .. v9}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/q/a$a;->a:Lcom/qiniu/droid/shortvideo/q/a;

    iget-object p1, p1, Lcom/qiniu/droid/shortvideo/q/b;->d:Landroid/media/MediaExtractor;

    invoke-virtual {p1}, Landroid/media/MediaExtractor;->advance()Z

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/q/a$a;->a:Lcom/qiniu/droid/shortvideo/q/a;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/q/a;->c()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/q/a$a;->a:Lcom/qiniu/droid/shortvideo/q/a;

    iget-boolean p1, p1, Lcom/qiniu/droid/shortvideo/q/b;->r:Z

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/q/a$a;->a:Lcom/qiniu/droid/shortvideo/q/a;

    iget-object v0, p1, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x4

    move v1, p2

    invoke-virtual/range {v0 .. v6}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/a$a;->a:Lcom/qiniu/droid/shortvideo/q/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/q/a;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onOutputBufferAvailable(Landroid/media/MediaCodec;ILandroid/media/MediaCodec$BufferInfo;)V
    .locals 1

    iget v0, p3, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->l:Lcom/qiniu/droid/shortvideo/u/e;

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/q/a$a;->a:Lcom/qiniu/droid/shortvideo/q/a;

    invoke-virtual {p2}, Lcom/qiniu/droid/shortvideo/q/a;->c()Ljava/lang/String;

    move-result-object p2

    const-string p3, "codec config frame ignore."

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {p1, p2}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/a$a;->a:Lcom/qiniu/droid/shortvideo/q/a;

    invoke-virtual {v0, p2, p3, p1}, Lcom/qiniu/droid/shortvideo/q/b;->a(ILandroid/media/MediaCodec$BufferInfo;Ljava/nio/ByteBuffer;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/q/a$a;->a:Lcom/qiniu/droid/shortvideo/q/a;

    invoke-virtual {p3}, Lcom/qiniu/droid/shortvideo/q/a;->c()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onOutputFormatChanged(Landroid/media/MediaCodec;Landroid/media/MediaFormat;)V
    .locals 3

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/a$a;->a:Lcom/qiniu/droid/shortvideo/q/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/q/a;->c()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "decoder output format changed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/q/a$a;->a:Lcom/qiniu/droid/shortvideo/q/a;

    iget-object p1, p1, Lcom/qiniu/droid/shortvideo/q/b;->m:Lcom/qiniu/droid/shortvideo/q/b$d;

    if-eqz p1, :cond_0

    invoke-interface {p1, p2}, Lcom/qiniu/droid/shortvideo/q/b$d;->a(Landroid/media/MediaFormat;)V

    :cond_0
    return-void
.end method
