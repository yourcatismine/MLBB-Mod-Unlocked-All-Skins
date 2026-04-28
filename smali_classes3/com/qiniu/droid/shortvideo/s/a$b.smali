.class Lcom/qiniu/droid/shortvideo/s/a$b;
.super Ljava/lang/Object;
.source "MultiItemComposer.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/s/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/s/a;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/s/a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$b;->a:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "video encode output format retrieved: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiItemComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a$b;->a:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {v0, p1}, Lcom/qiniu/droid/shortvideo/s/a;->b(Lcom/qiniu/droid/shortvideo/s/a;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$b;->a:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->u(Lcom/qiniu/droid/shortvideo/s/a;)V

    return-void
.end method

.method public a(Landroid/view/Surface;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiItemComposer"

    const-string v2, "encode surface created"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a$b;->a:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {v0, p1}, Lcom/qiniu/droid/shortvideo/s/a;->a(Lcom/qiniu/droid/shortvideo/s/a;Landroid/view/Surface;)Landroid/view/Surface;

    return-void
.end method

.method public a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 5

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "muxer write video: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiItemComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a$b;->a:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/a;->v(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a$b;->a:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/a;->v(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->b(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$b;->a:Lcom/qiniu/droid/shortvideo/s/a;

    iget-wide v0, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->c(Lcom/qiniu/droid/shortvideo/s/a;)J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    iget-wide v0, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/a$b;->a:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/s/a;->c(Lcom/qiniu/droid/shortvideo/s/a;)J

    move-result-wide v0

    :goto_0
    invoke-static {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/s/a;->a(Lcom/qiniu/droid/shortvideo/s/a;J)J

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$b;->a:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->d(Lcom/qiniu/droid/shortvideo/s/a;)V

    :cond_1
    return-void
.end method

.method public a(Z)V
    .locals 2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "MultiItemComposer"

    const-string/jumbo v1, "video encode stopped"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$b;->a:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->t(Lcom/qiniu/droid/shortvideo/s/a;)V

    return-void
.end method

.method public b(Z)V
    .locals 6

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "video encode started result: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiItemComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$b;->a:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->a(Lcom/qiniu/droid/shortvideo/s/a;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$b;->a:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->b(Lcom/qiniu/droid/shortvideo/s/a;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$b;->a:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->i(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object p1

    if-nez p1, :cond_2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a$b;->a:Lcom/qiniu/droid/shortvideo/s/a;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/qiniu/droid/shortvideo/s/a;->a(Lcom/qiniu/droid/shortvideo/s/a;IIIILjava/util/List;)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$b;->a:Lcom/qiniu/droid/shortvideo/s/a;

    const/4 v0, 0x6

    invoke-static {p1, v0}, Lcom/qiniu/droid/shortvideo/s/a;->a(Lcom/qiniu/droid/shortvideo/s/a;I)V

    :cond_2
    :goto_0
    return-void
.end method
