.class Lcom/qiniu/pili/droid/shortvideo/core/e$a;
.super Ljava/lang/Object;
.source "GLRecorderBase.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/core/e;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/e;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;)V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/e;->s()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "got video format:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/media/MediaFormat;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    iget-object v0, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/i;->b(Landroid/media/MediaFormat;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/qiniu/pili/droid/shortvideo/core/e;->c0:Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->b()V

    return-void
.end method

.method public a(Landroid/view/Surface;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/e;->s()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "video encode surface created"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    iput-object p1, v0, Lcom/qiniu/pili/droid/shortvideo/core/e;->Y:Landroid/view/Surface;

    return-void
.end method

.method public a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 5

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    iget-boolean v0, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->f:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/e;->s()Ljava/lang/String;

    move-result-object v1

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

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    iget-object v0, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/i;->b(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    :cond_0
    return-void
.end method

.method public a(Z)V
    .locals 2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/e;->s()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "video encode stopped"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/qiniu/pili/droid/shortvideo/core/e;->b0:Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    iput-boolean v0, p1, Lcom/qiniu/pili/droid/shortvideo/core/e;->c0:Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->i()V

    return-void
.end method

.method public b(Z)V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/e;->s()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "video encoder started: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    iput-boolean p1, v0, Lcom/qiniu/pili/droid/shortvideo/core/e;->b0:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/core/e;->t()V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    iget-object v0, p1, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/qiniu/pili/droid/shortvideo/core/j;->c:Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/e;

    iget-object p1, p1, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    const/4 v0, 0x6

    invoke-interface {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;->onError(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_1
    :goto_0
    return-void
.end method
