.class Lcom/qiniu/droid/shortvideo/t/a$b;
.super Ljava/lang/Object;
.source "MultiImageComposer.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/t/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/t/a;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/t/a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/t/a$b;->a:Lcom/qiniu/droid/shortvideo/t/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "got audio format:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiImageComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a$b;->a:Lcom/qiniu/droid/shortvideo/t/a;

    invoke-static {v0, p1}, Lcom/qiniu/droid/shortvideo/t/a;->b(Lcom/qiniu/droid/shortvideo/t/a;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/t/a$b;->a:Lcom/qiniu/droid/shortvideo/t/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/t/a;->e(Lcom/qiniu/droid/shortvideo/t/a;)V

    return-void
.end method

.method public a(Landroid/view/Surface;)V
    .locals 0

    return-void
.end method

.method public a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a$b;->a:Lcom/qiniu/droid/shortvideo/t/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/t/a;->f(Lcom/qiniu/droid/shortvideo/t/a;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    const-string v1, "MultiImageComposer"

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "write audio: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a$b;->a:Lcom/qiniu/droid/shortvideo/t/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/t/a;->f(Lcom/qiniu/droid/shortvideo/t/a;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "audio frame not write  "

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

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "MultiImageComposer"

    const-string v1, "audio encode stopped."

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/t/a$b;->a:Lcom/qiniu/droid/shortvideo/t/a;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/qiniu/droid/shortvideo/t/a;->b(Lcom/qiniu/droid/shortvideo/t/a;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/t/a$b;->a:Lcom/qiniu/droid/shortvideo/t/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/t/a;->d(Lcom/qiniu/droid/shortvideo/t/a;)V

    return-void
.end method

.method public b(Z)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "audio encode started: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiImageComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/t/a$b;->a:Lcom/qiniu/droid/shortvideo/t/a;

    const/4 v0, 0x7

    invoke-static {p1, v0}, Lcom/qiniu/droid/shortvideo/t/a;->a(Lcom/qiniu/droid/shortvideo/t/a;I)V

    goto :goto_0

    :cond_0
    new-instance p1, Lcom/qiniu/droid/shortvideo/u/f;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a$b;->a:Lcom/qiniu/droid/shortvideo/t/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/t/a;->i(Lcom/qiniu/droid/shortvideo/t/a;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {p1, v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/f;-><init>(Ljava/lang/String;ZZ)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a$b;->a:Lcom/qiniu/droid/shortvideo/t/a;

    new-instance v1, Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/u/f;->b()Landroid/media/MediaExtractor;

    move-result-object v2

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Lcom/qiniu/droid/shortvideo/q/b;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/t/a;->a(Lcom/qiniu/droid/shortvideo/t/a;Lcom/qiniu/droid/shortvideo/q/b;)Lcom/qiniu/droid/shortvideo/q/b;

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/t/a$b;->a:Lcom/qiniu/droid/shortvideo/t/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/t/a;->j(Lcom/qiniu/droid/shortvideo/t/a;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    new-instance v0, Lcom/qiniu/droid/shortvideo/t/a$d;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/t/a$b;->a:Lcom/qiniu/droid/shortvideo/t/a;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/t/a$d;-><init>(Lcom/qiniu/droid/shortvideo/t/a;Lcom/qiniu/droid/shortvideo/t/a$a;)V

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$c;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/t/a$b;->a:Lcom/qiniu/droid/shortvideo/t/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/t/a;->j(Lcom/qiniu/droid/shortvideo/t/a;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a$b;->a:Lcom/qiniu/droid/shortvideo/t/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/t/a;->a(Lcom/qiniu/droid/shortvideo/t/a;)Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/q/b;->d(Z)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/t/a$b;->a:Lcom/qiniu/droid/shortvideo/t/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/t/a;->j(Lcom/qiniu/droid/shortvideo/t/a;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/q/b;->d()Z

    :goto_0
    return-void
.end method
