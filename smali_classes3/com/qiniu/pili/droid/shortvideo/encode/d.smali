.class public abstract Lcom/qiniu/pili/droid/shortvideo/encode/d;
.super Lcom/qiniu/pili/droid/shortvideo/encode/a;
.source "HWEncoderBase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/encode/d$a;
    }
.end annotation


# static fields
.field private static p:J = 0x1f4L


# instance fields
.field protected l:Landroid/media/MediaCodec;

.field protected volatile m:Z

.field private volatile n:J

.field private volatile o:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;-><init>()V

    return-void
.end method

.method private declared-synchronized n()Z
    .locals 6

    const-string/jumbo v0, "start encoder failed: "

    monitor-enter p0

    :try_start_0
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "startEncode +"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->h:I

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->i:I

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/d;->j()Landroid/media/MediaFormat;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x0

    :try_start_1
    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v4

    iput-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l:Landroid/media/MediaCodec;

    const/4 v5, 0x1

    invoke-virtual {v4, v2, v3, v3, v5}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/d;->k()Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

    move-result-object v2

    sget-object v4, Lcom/qiniu/pili/droid/shortvideo/encode/d$a;->a:Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

    if-ne v2, v4, :cond_0

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->createInputSurface()Landroid/view/Surface;

    move-result-object v2

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->k:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    if-eqz v4, :cond_0

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->k:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-interface {v4, v2}, Lcom/qiniu/pili/droid/shortvideo/encode/a$a;->a(Landroid/view/Surface;)V

    :cond_0
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->start()V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->k:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->k:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-interface {v2, v5}, Lcom/qiniu/pili/droid/shortvideo/encode/a$a;->b(Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    :try_start_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "startEncode -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit p0

    return v5

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v2

    :try_start_3
    iput-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l:Landroid/media/MediaCodec;

    sget-object v3, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->k:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->k:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/encode/a$a;->b(Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_2
    :try_start_4
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "startEncode -"

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    monitor-exit p0

    return v1

    :goto_0
    :try_start_5
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "startEncode -"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized o()V
    .locals 5

    const-string v0, "encoder stop, release failed: "

    monitor-enter p0

    :try_start_0
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "stopEncode +"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l:Landroid/media/MediaCodec;

    if-nez v1, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v1

    const-string v2, "encoder is null."

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    invoke-virtual {v1}, Landroid/media/MediaCodec;->stop()V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->release()V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l:Landroid/media/MediaCodec;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->k:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->m:Z

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/encode/a$a;->a(Z)V

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->m:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->o:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->n:J

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "stopEncode -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public a(J)Z
    .locals 1

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object p2

    const-string/jumbo v0, "unimplemented !"

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public declared-synchronized a(Ljava/nio/ByteBuffer;IJ)Z
    .locals 14

    move-object v1, p0

    move-object v0, p1

    move/from16 v9, p2

    const-string v10, "input frame: "

    const-string v2, "dequeueInputBuffer failed: "

    const-string v3, "dequeueInputBuffer failed: "

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->a()Z

    move-result v4

    const/4 v11, 0x0

    if-eqz v4, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "stop is marked, not accepting anymore frames."

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v11

    :cond_0
    :try_start_1
    iget-object v4, v1, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l:Landroid/media/MediaCodec;

    if-nez v4, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v2

    const-string v3, "encoder is null."

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v11

    :cond_1
    move-wide/from16 v4, p3

    :try_start_2
    invoke-virtual {p0, v4, v5}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->b(J)J

    move-result-wide v12
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-wide/16 v4, 0x0

    cmp-long v6, v12, v4

    if-gez v6, :cond_2

    monitor-exit p0

    return v11

    :cond_2
    :try_start_3
    iget-object v4, v1, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l:Landroid/media/MediaCodec;

    const-wide/16 v5, -0x1

    invoke-virtual {v4, v5, v6}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v3
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-gez v3, :cond_3

    :try_start_4
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v4, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return v11

    :cond_3
    :try_start_5
    iget-object v2, v1, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->getInputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v2

    aget-object v2, v2, v3

    if-eqz v2, :cond_4

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    add-int/2addr v4, v9

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :cond_4
    :try_start_6
    iget-object v2, v1, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l:Landroid/media/MediaCodec;

    const/4 v4, 0x0

    const/4 v8, 0x0

    move/from16 v5, p2

    move-wide v6, v12

    invoke-virtual/range {v2 .. v8}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->g()V

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v1, Lcom/qiniu/pili/droid/shortvideo/encode/a;->h:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " buffer:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " size:"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " timestampUs:"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    monitor-exit p0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    monitor-exit p0

    return v11

    :catch_1
    move-exception v0

    :try_start_9
    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v4, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    monitor-exit p0

    return v11

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected abstract j()Landroid/media/MediaFormat;
.end method

.method protected abstract k()Lcom/qiniu/pili/droid/shortvideo/encode/d$a;
.end method

.method protected abstract l()Ljava/lang/String;
.end method

.method protected m()V
    .locals 8

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l:Landroid/media/MediaCodec;

    if-nez v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v1

    const-string v2, "encoder is null."

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    const/4 v1, 0x1

    :try_start_0
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l:Landroid/media/MediaCodec;

    const-wide/16 v3, 0x3e8

    invoke-virtual {v2, v0, v3, v4}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v3, -0x3

    const/4 v4, 0x0

    if-ne v2, v3, :cond_1

    sget-object v3, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v5

    const-string v6, "output buffers changed !"

    invoke-virtual {v3, v5, v6}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const/4 v3, -0x2

    if-ne v2, v3, :cond_2

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l:Landroid/media/MediaCodec;

    invoke-virtual {v3}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v3

    iget-object v5, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->k:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    if-eqz v5, :cond_6

    invoke-interface {v5, v3}, Lcom/qiniu/pili/droid/shortvideo/encode/a$a;->a(Landroid/media/MediaFormat;)V

    goto :goto_1

    :cond_2
    if-gez v2, :cond_3

    goto :goto_1

    :cond_3
    iget v3, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_4

    sget-object v3, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v5

    const-string v6, "ignoring BUFFER_FLAG_CODEC_CONFIG"

    invoke-virtual {v3, v5, v6}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l:Landroid/media/MediaCodec;

    invoke-virtual {v3}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v3

    aget-object v3, v3, v2

    iget v5, v0, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget v5, v0, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v6, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v5, v6

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    iget-object v5, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->k:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    if-eqz v5, :cond_5

    invoke-interface {v5, v3, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a$a;->a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    :cond_5
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->h()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->n:J

    :goto_0
    :try_start_1
    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->l:Landroid/media/MediaCodec;

    invoke-virtual {v3, v2, v4}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_6
    :goto_1
    const/4 v3, -0x1

    if-eq v2, v3, :cond_b

    sget-object v3, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "output frame: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->i:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " index:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " key frame:"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/2addr v2, v1

    if-eqz v2, :cond_7

    const/4 v2, 0x1

    goto :goto_2

    :cond_7
    const/4 v2, 0x0

    :goto_2
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " eos:"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_8

    const/4 v2, 0x1

    goto :goto_3

    :cond_8
    const/4 v2, 0x0

    :goto_3
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " config:"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_9

    const/4 v2, 0x1

    goto :goto_4

    :cond_9
    const/4 v2, 0x0

    :goto_4
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " sync:"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/2addr v2, v1

    if-eqz v2, :cond_a

    goto :goto_5

    :cond_a
    const/4 v1, 0x0

    :goto_5
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " time:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v6, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " size:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v5, v0}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    :cond_b
    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->n:J

    sub-long/2addr v2, v4

    sget-wide v4, Lcom/qiniu/pili/droid/shortvideo/encode/d;->p:J

    cmp-long v0, v2, v4

    if-lez v0, :cond_d

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/d;->k()Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

    move-result-object v0

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/encode/d$a;->a:Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

    if-ne v0, v2, :cond_c

    const-string/jumbo v0, "video"

    goto :goto_6

    :cond_c
    const-string v0, "audio"

    :goto_6
    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " frame output time out, stop encode!  input frame count: "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->h:I

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " output frame count: "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->i:I

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " drop frames: "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->h:I

    iget v5, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->i:I

    sub-int/2addr v0, v5

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->o:Z

    :cond_d
    :goto_7
    return-void

    :catch_0
    move-exception v0

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "releaseOutputBuffer failed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_1
    move-exception v0

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "dequeueOutputBuffer failed: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->m:Z

    return-void
.end method

.method public run()V
    .locals 3

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/d;->n()Z

    move-result v0

    if-eqz v0, :cond_2

    :goto_0
    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->i()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->m:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/d;->o:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/d;->m()V

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/d;->o()V

    goto :goto_1

    :cond_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v1

    const-string v2, "encoder start failed"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
