.class public abstract Lcom/qiniu/pili/droid/shortvideo/core/e;
.super Lcom/qiniu/pili/droid/shortvideo/core/j;
.source "GLRecorderBase.java"


# instance fields
.field protected volatile Y:Landroid/view/Surface;

.field protected Z:Lcom/qiniu/pili/droid/shortvideo/encode/a;

.field protected a0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

.field protected volatile b0:Z

.field protected volatile c0:Z

.field protected d0:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;-><init>()V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/e$a;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/e$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/e;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->d0:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    return-void
.end method


# virtual methods
.method public declared-synchronized a(Ljava/lang/String;)Z
    .locals 3

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/e;->s()Ljava/lang/String;

    move-result-object v1

    const-string v2, "beginSection"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->Z:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    iget-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->t:D

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(D)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->Z:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public b(Z)V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/e;->s()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mute: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->l:Lcom/qiniu/droid/shortvideo/b/a;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/b/a;->a(Z)V

    return-void
.end method

.method public declared-synchronized h()Z
    .locals 3

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/e;->s()Ljava/lang/String;

    move-result-object v1

    const-string v2, "endSection"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->b0:Z

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->Z:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected k()Lcom/qiniu/pili/droid/shortvideo/core/i;
    .locals 5

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/i;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->h:Landroid/content/Context;

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->k:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->a0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/core/i;-><init>(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    return-object v0
.end method

.method protected l()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->b0:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->d:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected m()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->c0:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->e:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected n()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/e;->c0:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->e:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected abstract s()Ljava/lang/String;
.end method

.method protected abstract t()V
.end method
