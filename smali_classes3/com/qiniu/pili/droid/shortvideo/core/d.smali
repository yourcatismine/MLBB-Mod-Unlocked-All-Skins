.class public final Lcom/qiniu/pili/droid/shortvideo/core/d;
.super Ljava/lang/Object;
.source "ExternalMediaRecorderCore.java"


# instance fields
.field private a:Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

.field private b:J

.field private c:Lcom/qiniu/pili/droid/shortvideo/encode/c;

.field private d:J

.field private e:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

.field private f:Landroid/media/MediaFormat;

.field private g:Landroid/media/MediaFormat;

.field private volatile h:Z

.field private i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

.field private j:Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;

.field private volatile k:Z

.field private volatile l:Z

.field private volatile m:Z

.field private volatile n:Z

.field private o:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private p:Z

.field private q:Landroid/content/Context;

.field private r:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

.field private s:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->o:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/d$a;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/d$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/d;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->r:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/d$b;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/d$b;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/d;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->s:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "init +"

    const-string v2, "ExternalMediaRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->q:Landroid/content/Context;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/l;->a(Landroid/content/Context;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "init -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/d;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->d:J

    return-wide p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/d;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->g:Landroid/media/MediaFormat;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/d;)Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->j:Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;

    return-object p0
.end method

.method private a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z
    .locals 1

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->j:Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;

    const/16 v0, 0x8

    if-eqz p1, :cond_0

    invoke-interface {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;->onError(I)V

    :cond_0
    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/d;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->k:Z

    return p1
.end method

.method private a(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    const-string v1, "ExternalMediaRecorderCore"

    if-nez p1, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "set file failed!"

    invoke-virtual {p1, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->mkdir()Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "failed to mkdir: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/d;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->d:J

    return-wide v0
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/d;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->b:J

    return-wide p1
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/d;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->f:Landroid/media/MediaFormat;

    return-object p1
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/d;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->l:Z

    return p1
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/core/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/d;->i()V

    return-void
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/core/d;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->n:Z

    return p1
.end method

.method static synthetic d(Lcom/qiniu/pili/droid/shortvideo/core/d;)Z
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/d;->g()Z

    move-result p0

    return p0
.end method

.method static synthetic d(Lcom/qiniu/pili/droid/shortvideo/core/d;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->m:Z

    return p1
.end method

.method private e()Z
    .locals 4

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->p:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->q:Landroid/content/Context;

    if-nez v0, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->j:Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;

    if-eqz v0, :cond_1

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;->onError(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "ExternalMediaRecorderCore"

    const-string v3, "please invoke prepare() first!"

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->p:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->q:Landroid/content/Context;

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method static synthetic e(Lcom/qiniu/pili/droid/shortvideo/core/d;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->h:Z

    return p0
.end method

.method static synthetic f(Lcom/qiniu/pili/droid/shortvideo/core/d;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->e:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    return-object p0
.end method

.method private f()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->c:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    const-string v1, "ExternalMediaRecorderCore"

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "start audio encoder +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->c:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->a:Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "start video encoder +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->a:Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/f;->d()Z

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "start encoder -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic g(Lcom/qiniu/pili/droid/shortvideo/core/d;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->o:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method private declared-synchronized g()Z
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->m:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->n:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->e:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->getVideoFilepath()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->f:Landroid/media/MediaFormat;

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->g:Landroid/media/MediaFormat;

    invoke-virtual {v0, v2, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/media/MediaFormat;)Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->j:Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;->onRecordStarted()V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->h:Z

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "ExternalMediaRecorderCore"

    const-string/jumbo v3, "start muxer success."

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return v0

    :catch_0
    move-exception v0

    :try_start_3
    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v3, "ExternalMediaRecorderCore"

    const-string/jumbo v4, "start muxer failed"

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->j:Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;

    if-eqz v2, :cond_2

    const/16 v3, 0x12

    invoke-interface {v2, v3}, Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;->onError(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_2
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return v1

    :cond_3
    :goto_0
    :try_start_4
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "ExternalMediaRecorderCore"

    const-string v3, "not ready to start muxer."

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return v1

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static synthetic h(Lcom/qiniu/pili/droid/shortvideo/core/d;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->b:J

    return-wide v0
.end method

.method private h()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->c:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    const-string v1, "ExternalMediaRecorderCore"

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "stop audio encoder +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->c:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->a:Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "stop video encoder +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->a:Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/f;->e()Z

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "stop encoder -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private declared-synchronized i()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->k:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->m:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->l:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->n:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->h:Z

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->e:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->c()Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->j:Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;->onRecordStopped()V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->j:Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;

    if-eqz v1, :cond_1

    const/4 v2, 0x3

    invoke-interface {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;->onError(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_1
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->e:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->o:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->d:J

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->b:J

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ExternalMediaRecorderCore"

    const-string v2, "muxer stop!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-void

    :cond_3
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public a()Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "operation_record_external_media"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "data_type"

    :try_start_1
    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;->c:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->j:Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;

    return-void
.end method

.method public a([BIIIJ)V
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/d;->e()Z

    move-result p4

    if-eqz p4, :cond_0

    iget-boolean p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->k:Z

    if-eqz p4, :cond_0

    mul-int p2, p2, p3

    mul-int/lit8 p2, p2, 0x3

    div-int/lit8 p2, p2, 0x2

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object p3, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "input video frame size:"

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " ts:"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const-string v0, "ExternalMediaRecorderCore"

    invoke-virtual {p3, v0, p4}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->a:Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

    invoke-virtual {p3, p1, p2, p5, p6}, Lcom/qiniu/pili/droid/shortvideo/encode/f;->a(Ljava/nio/ByteBuffer;IJ)Z

    :cond_0
    return-void
.end method

.method public a([BIJ)V
    .locals 3

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/d;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->l:Z

    if-eqz v0, :cond_0

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->c:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    const-wide/16 v1, 0x3e8

    div-long/2addr p3, v1

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/encode/d;->a(Ljava/nio/ByteBuffer;IJ)Z

    :cond_0
    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)Z
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "prepare +"

    const-string v2, "ExternalMediaRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->getVideoFilepath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/d;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "Error: set output file path failed!"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_1
    iput-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    new-instance p3, Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

    invoke-direct {p3, p1}, Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    iput-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->a:Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->r:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {p3, p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-direct {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/c;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->c:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->s:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->p:Z

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->j:Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;

    if-eqz p2, :cond_2

    invoke-interface {p2}, Lcom/qiniu/pili/droid/shortvideo/PLExternalRecordStateListener;->onReady()V

    :cond_2
    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p3, "prepare -"

    invoke-virtual {p2, v2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return p1

    :cond_3
    :goto_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "prepare error : videoEncodeSetting, audioEncodeSetting or recordSetting can not be null !"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public b()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->h:Z

    return v0
.end method

.method public c()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "start +"

    const-string v2, "ExternalMediaRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->z:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/d;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/d;->e()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->o:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/d;->f()V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/d;->e:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "start -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public d()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "stop +"

    const-string v2, "ExternalMediaRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/d;->h()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "stop -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
