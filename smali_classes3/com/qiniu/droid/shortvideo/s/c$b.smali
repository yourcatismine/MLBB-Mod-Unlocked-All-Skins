.class Lcom/qiniu/droid/shortvideo/s/c$b;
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

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c$b;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;)V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "audio encode format: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c$b;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {v0, p1}, Lcom/qiniu/droid/shortvideo/s/c;->b(Lcom/qiniu/droid/shortvideo/s/c;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c$b;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/c;->f(Lcom/qiniu/droid/shortvideo/s/c;)V

    return-void
.end method

.method public a(Landroid/view/Surface;)V
    .locals 0

    return-void
.end method

.method public a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 5

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "encoded audio frame: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c$b;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/c;->g(Lcom/qiniu/droid/shortvideo/s/c;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c$b;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/c;->g(Lcom/qiniu/droid/shortvideo/s/c;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    :cond_0
    return-void
.end method

.method public a(Z)V
    .locals 2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v0, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string v1, "audio encode stopped"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c$b;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/c;->e(Lcom/qiniu/droid/shortvideo/s/c;)V

    return-void
.end method

.method public b(Z)V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "audio encode started result: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c$b;->a:Lcom/qiniu/droid/shortvideo/s/c;

    const/4 v0, 0x7

    invoke-static {p1, v0}, Lcom/qiniu/droid/shortvideo/s/c;->a(Lcom/qiniu/droid/shortvideo/s/c;I)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c$b;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/c;->d(Lcom/qiniu/droid/shortvideo/s/c;)V

    :goto_0
    return-void
.end method
