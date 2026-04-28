.class Lcom/qiniu/droid/shortvideo/s/b$e;
.super Ljava/lang/Object;
.source "MultiVideoComposer.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/s/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/s/b;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/s/b;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$e;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "audio encode output format retrieved: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiVideoComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b$e;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v0, p1}, Lcom/qiniu/droid/shortvideo/s/b;->b(Lcom/qiniu/droid/shortvideo/s/b;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$e;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->d(Lcom/qiniu/droid/shortvideo/s/b;)V

    return-void
.end method

.method public a(Landroid/view/Surface;)V
    .locals 0

    return-void
.end method

.method public a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "muxer write audio: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiVideoComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b$e;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/b;->e(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b$e;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/b;->e(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    :cond_0
    return-void
.end method

.method public a(Z)V
    .locals 2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "MultiVideoComposer"

    const-string v1, "audio encode stopped"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$e;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->c(Lcom/qiniu/droid/shortvideo/s/b;)V

    return-void
.end method

.method public b(Z)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "audio encode started result: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiVideoComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$e;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->A(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/qiniu/droid/shortvideo/s/b;->a(Lcom/qiniu/droid/shortvideo/s/b;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$e;->a:Lcom/qiniu/droid/shortvideo/s/b;

    const/4 v0, 0x7

    invoke-static {p1, v0}, Lcom/qiniu/droid/shortvideo/s/b;->a(Lcom/qiniu/droid/shortvideo/s/b;I)V

    :goto_0
    return-void
.end method
