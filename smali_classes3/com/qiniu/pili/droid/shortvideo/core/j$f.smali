.class Lcom/qiniu/pili/droid/shortvideo/core/j$f;
.super Ljava/lang/Object;
.source "ShortAudioRecorderCore.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/core/j;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/j;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$f;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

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

    const-string v2, "ShortAudioRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$f;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    iget-object v0, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(Landroid/media/MediaFormat;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$f;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/qiniu/pili/droid/shortvideo/core/j;->e:Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$f;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->b()V

    return-void
.end method

.method public a(Landroid/view/Surface;)V
    .locals 0

    return-void
.end method

.method public a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$f;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    iget-boolean v0, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->f:Z

    if-eqz v0, :cond_0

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

    const-string v2, "ShortAudioRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$f;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    iget-object v0, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    :cond_0
    return-void
.end method

.method public a(Z)V
    .locals 2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "ShortAudioRecorderCore"

    const-string v1, "audio encoder stopped."

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$f;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/qiniu/pili/droid/shortvideo/core/j;->d:Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$f;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    iput-boolean v0, p1, Lcom/qiniu/pili/droid/shortvideo/core/j;->e:Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$f;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    const-wide/16 v0, -0x1

    invoke-static {p1, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/j;J)J

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$f;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    const-wide/16 v0, 0x0

    iput-wide v0, p1, Lcom/qiniu/pili/droid/shortvideo/core/j;->I:D

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$f;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    const-wide/16 v0, 0x0

    invoke-static {p1, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->b(Lcom/qiniu/pili/droid/shortvideo/core/j;J)J

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$f;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->i()V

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

    const-string v2, "ShortAudioRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$f;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    iput-boolean p1, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->d:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$f;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    iget-object v0, p1, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/qiniu/pili/droid/shortvideo/core/j;->c:Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$f;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    iget-object p1, p1, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    const/4 v0, 0x7

    invoke-interface {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;->onError(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_0
    return-void
.end method
