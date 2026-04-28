.class Lcom/qiniu/droid/shortvideo/s/b$g;
.super Ljava/lang/Object;
.source "MultiVideoComposer.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/s/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "g"
.end annotation


# instance fields
.field private a:J

.field final synthetic b:Lcom/qiniu/droid/shortvideo/s/b;


# direct methods
.method private constructor <init>(Lcom/qiniu/droid/shortvideo/s/b;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/qiniu/droid/shortvideo/s/b;Lcom/qiniu/droid/shortvideo/s/b$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/b$g;-><init>(Lcom/qiniu/droid/shortvideo/s/b;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/nio/ByteBuffer;IJJZ)V
    .locals 12

    move-object v0, p0

    iget-object v1, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/s/b;->a(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    move-result-object v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "mResampler has not been init !"

    invoke-virtual {v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v1, "MultiVideoComposer"

    if-eqz p7, :cond_2

    iget-object v2, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/s/b;->x(Lcom/qiniu/droid/shortvideo/s/b;)J

    move-result-wide v3

    iget-wide v5, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->a:J

    iget-object v7, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v7}, Lcom/qiniu/droid/shortvideo/s/b;->z(Lcom/qiniu/droid/shortvideo/s/b;)J

    move-result-wide v7

    add-long/2addr v5, v7

    add-long/2addr v3, v5

    invoke-static {v2, v3, v4}, Lcom/qiniu/droid/shortvideo/s/b;->c(Lcom/qiniu/droid/shortvideo/s/b;J)J

    iget-object v2, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/s/b;->a(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    move-result-object v2

    iget-object v3, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/s/b;->g(Lcom/qiniu/droid/shortvideo/s/b;)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;->destroy(J)V

    iget-object v2, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/s/b;->A(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/util/LinkedList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v1, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/s/b;->A(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/util/LinkedList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/qiniu/droid/shortvideo/s/b;->a(Lcom/qiniu/droid/shortvideo/s/b;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v3, "audio tracks concate done, stop audio encoder now."

    invoke-virtual {v2, v1, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/s/b;->y(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    :goto_0
    return-void

    :cond_2
    iget-object v2, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/s/b;->t(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/nio/ByteBuffer;

    move-result-object v2

    if-nez v2, :cond_3

    iget-object v2, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    mul-int/lit8 v3, v3, 0x4

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/qiniu/droid/shortvideo/s/b;->a(Lcom/qiniu/droid/shortvideo/s/b;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "init mResampledFramesBuffer with size: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/s/b;->t(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    iget-object v2, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/s/b;->a(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    move-result-object v3

    iget-object v2, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/s/b;->g(Lcom/qiniu/droid/shortvideo/s/b;)J

    move-result-wide v4

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v7

    iget-object v2, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/s/b;->t(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/nio/ByteBuffer;

    move-result-object v9

    iget-object v2, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/s/b;->t(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v10

    const/4 v11, 0x0

    move-object v6, p1

    move v8, p2

    invoke-virtual/range {v3 .. v11}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;->resample(JLjava/nio/ByteBuffer;IILjava/nio/ByteBuffer;II)I

    move-result v2

    iget-object v3, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/s/b;->t(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/nio/ByteBuffer;

    move-result-object v3

    iget-object v4, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/s/b;->t(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    add-int/2addr v4, v2

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    :goto_1
    iget-object v2, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/s/b;->t(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    iget-object v3, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/s/b;->w(Lcom/qiniu/droid/shortvideo/s/b;)I

    move-result v3

    if-lt v2, v3, :cond_4

    iget-object v2, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/s/b;->t(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    iget-object v3, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/s/b;->w(Lcom/qiniu/droid/shortvideo/s/b;)I

    move-result v3

    sub-int/2addr v2, v3

    iget-object v3, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/s/b;->t(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object v3, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/s/b;->y(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object v3

    iget-object v4, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/s/b;->t(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/nio/ByteBuffer;

    move-result-object v4

    iget-object v5, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v5}, Lcom/qiniu/droid/shortvideo/s/b;->w(Lcom/qiniu/droid/shortvideo/s/b;)I

    move-result v5

    iget-object v6, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v6}, Lcom/qiniu/droid/shortvideo/s/b;->x(Lcom/qiniu/droid/shortvideo/s/b;)J

    move-result-wide v6

    iget-wide v8, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->a:J

    add-long/2addr v6, v8

    invoke-virtual {v3, v4, v5, v6, v7}, Lcom/qiniu/pili/droid/shortvideo/encode/d;->a(Ljava/nio/ByteBuffer;IJ)Z

    iget-object v3, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/s/b;->t(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v3, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/s/b;->t(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/nio/ByteBuffer;

    move-result-object v3

    iget-object v4, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/s/b;->t(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    iget-object v5, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v5}, Lcom/qiniu/droid/shortvideo/s/b;->t(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v5

    iget-object v6, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v6}, Lcom/qiniu/droid/shortvideo/s/b;->w(Lcom/qiniu/droid/shortvideo/s/b;)I

    move-result v6

    add-int/2addr v5, v6

    invoke-virtual {v3, v4, v5, v2}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    iget-wide v2, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->a:J

    iget-object v4, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/s/b;->z(Lcom/qiniu/droid/shortvideo/s/b;)J

    move-result-wide v4

    add-long/2addr v2, v4

    iput-wide v2, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->a:J

    goto/16 :goto_1

    :cond_4
    iget-object v2, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/s/b;->r(Lcom/qiniu/droid/shortvideo/s/b;)Z

    move-result v2

    if-eqz v2, :cond_5

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v3, "cancel marked, stop audio things now."

    invoke-virtual {v2, v1, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/s/b;->u(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    iget-object v1, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/s/b;->a(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    move-result-object v1

    iget-object v2, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/s/b;->g(Lcom/qiniu/droid/shortvideo/s/b;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;->destroy(J)V

    iget-object v1, v0, Lcom/qiniu/droid/shortvideo/s/b$g;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/s/b;->y(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    :cond_5
    return-void
.end method
