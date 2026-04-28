.class Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;
.super Ljava/lang/Object;
.source "MultiAudioComposer.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/process/audio/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "d"
.end annotation


# instance fields
.field private a:J

.field final synthetic b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;


# direct methods
.method private constructor <init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/process/audio/a$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;-><init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/nio/ByteBuffer;IJJZ)V
    .locals 11

    move-object v0, p0

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->e(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    move-result-object v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "mResampler has not been init !"

    invoke-virtual {v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz p7, :cond_1

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->f(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)J

    move-result-wide v2

    iget-wide v4, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->a:J

    iget-object v6, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v6}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->g(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)J

    move-result-wide v6

    add-long/2addr v4, v6

    add-long/2addr v2, v4

    invoke-static {v1, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;J)J

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->e(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    move-result-object v1

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->i(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;->destroy(J)V

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->j(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)V

    return-void

    :cond_1
    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;

    move-result-object v1

    if-nez v1, :cond_2

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    mul-int/lit8 v2, v2, 0x4

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "init mResampledFramesBuffer with size: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MultiAudioComposer"

    invoke-virtual {v1, v3, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->e(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    move-result-object v2

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->i(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)J

    move-result-wide v3

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;

    move-result-object v8

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v9

    const/4 v10, 0x0

    move-object v5, p1

    move v7, p2

    invoke-virtual/range {v2 .. v10}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;->resample(JLjava/nio/ByteBuffer;IILjava/nio/ByteBuffer;II)I

    move-result v1

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v3, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    :goto_0
    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->l(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)I

    move-result v2

    if-lt v1, v2, :cond_3

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->l(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->m(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object v2

    iget-object v3, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;

    move-result-object v3

    iget-object v4, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v4}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->l(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)I

    move-result v4

    iget-object v5, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v5}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->f(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)J

    move-result-wide v5

    iget-wide v7, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->a:J

    add-long/2addr v5, v7

    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/qiniu/pili/droid/shortvideo/encode/d;->a(Ljava/nio/ByteBuffer;IJ)Z

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v3, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    iget-object v4, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v4}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v4

    iget-object v5, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v5}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->l(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)I

    move-result v5

    add-int/2addr v4, v5

    invoke-virtual {v2, v3, v4, v1}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    iget-wide v1, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->a:J

    iget-object v3, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->g(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)J

    move-result-wide v3

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->a:J

    goto/16 :goto_0

    :cond_3
    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->n(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->o(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)V

    :cond_4
    return-void
.end method
