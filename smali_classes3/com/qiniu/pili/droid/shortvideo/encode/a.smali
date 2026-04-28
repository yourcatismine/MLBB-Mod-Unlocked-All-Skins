.class public abstract Lcom/qiniu/pili/droid/shortvideo/encode/a;
.super Lcom/qiniu/droid/shortvideo/u/l;
.source "EncoderBase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/encode/a$a;
    }
.end annotation


# instance fields
.field private volatile d:Z

.field private volatile e:J

.field private volatile f:J

.field protected g:D

.field protected volatile h:I

.field protected volatile i:I

.field private final j:Ljava/lang/Object;

.field protected k:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/u/l;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->f:J

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->g:D

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->j:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(D)V
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->g:D

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->k:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    return-void
.end method

.method public abstract a(J)Z
.end method

.method public abstract a(Ljava/nio/ByteBuffer;IJ)Z
.end method

.method protected b(J)J
    .locals 3

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d:Z

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e:J

    :cond_0
    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e:J

    sub-long/2addr p1, v0

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->f:J

    cmp-long v2, p1, v0

    if-gtz v2, :cond_1

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object p2

    const-string/jumbo v0, "timestamp fall back, ignore this frame."

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, -0x1

    return-wide p1

    :cond_1
    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->f:J

    return-wide p1
.end method

.method public d()Z
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e:J

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->f:J

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/u/l;->d()Z

    move-result v0

    return v0
.end method

.method public e()Z
    .locals 7

    const-string/jumbo v0, "stopping encoder, input frame count: "

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    move-result v1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->j:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    sget-object v3, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->h:I

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " output frame count: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->i:I

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " flush remaining frames: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->h:I

    iget v6, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->i:I

    sub-int/2addr v0, v6

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v2

    return v1

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public f()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e:J

    return-wide v0
.end method

.method protected g()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->j:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->h:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->h:I

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method protected h()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->j:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->i:I

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method protected i()Z
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->j:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->h:I

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/a;->i:I

    if-le v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
