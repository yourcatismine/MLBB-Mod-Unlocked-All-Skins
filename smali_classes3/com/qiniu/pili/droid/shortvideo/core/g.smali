.class public final Lcom/qiniu/pili/droid/shortvideo/core/g;
.super Ljava/lang/Object;
.source "ScreenRecorderCore.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;


# instance fields
.field private a:Landroid/media/projection/MediaProjectionManager;

.field private b:Lcom/qiniu/droid/shortvideo/m/a;

.field private c:Lcom/qiniu/pili/droid/shortvideo/encode/e;

.field private d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

.field private e:Lcom/qiniu/droid/shortvideo/c/a;

.field private f:J

.field private g:I

.field private h:Lcom/qiniu/droid/shortvideo/b/a;

.field private i:Lcom/qiniu/pili/droid/shortvideo/encode/c;

.field private j:I

.field private k:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

.field private l:Landroid/media/MediaFormat;

.field private m:Landroid/media/MediaFormat;

.field private volatile n:Z

.field private o:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

.field private p:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

.field private q:Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;

.field private volatile r:Z

.field private volatile s:Z

.field private volatile t:Z

.field private volatile u:Z

.field private v:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private w:Z

.field private x:Landroid/app/Activity;

.field private y:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

.field private z:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->g:I

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->j:I

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->v:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/g$a;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/g$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/g;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->y:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/g$b;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/g$b;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/g;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->z:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "init +"

    const-string v2, "ScreenRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->x:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/l;->a(Landroid/content/Context;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "init -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/g;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->f:J

    return-wide p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/g;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->m:Landroid/media/MediaFormat;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/droid/shortvideo/m/a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->b:Lcom/qiniu/droid/shortvideo/m/a;

    return-object p0
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/g;Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/m/a;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->b:Lcom/qiniu/droid/shortvideo/m/a;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/g;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->r:Z

    return p1
.end method

.method private a(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    const-string v1, "ScreenRecorderCore"

    if-eqz p1, :cond_2

    const-string v2, ".mp4"

    invoke-virtual {p1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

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

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->f:Lcom/qiniu/droid/shortvideo/u/e;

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

    :cond_2
    :goto_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->f:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "set mp4 file failed!"

    invoke-virtual {p1, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/g;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->l:Landroid/media/MediaFormat;

    return-object p1
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/g;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->n:Z

    return p0
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/g;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->s:Z

    return p1
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/core/g;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->g:I

    return p0
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/core/g;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->u:Z

    return p1
.end method

.method static synthetic d(Lcom/qiniu/pili/droid/shortvideo/core/g;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->v:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic d(Lcom/qiniu/pili/droid/shortvideo/core/g;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->t:Z

    return p1
.end method

.method static synthetic e(Lcom/qiniu/pili/droid/shortvideo/core/g;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->f:J

    return-wide v0
.end method

.method static synthetic f(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->k:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    return-object p0
.end method

.method private f()Z
    .locals 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x0

    const-string v3, "ScreenRecorderCore"

    if-ge v0, v1, :cond_1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->p:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

    if-eqz v0, :cond_0

    const/16 v1, 0x9

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;->onError(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->f:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "failed to requestScreenRecord, Android version < LOLLIPOP !"

    invoke-virtual {v0, v3, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_1
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->w:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->x:Landroid/app/Activity;

    if-nez v0, :cond_4

    :cond_2
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->p:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

    if-eqz v0, :cond_3

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;->onError(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_3
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->f:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v4, "please invoke prepare() first!"

    invoke-virtual {v0, v3, v4}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->w:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->x:Landroid/app/Activity;

    if-eqz v0, :cond_5

    const/4 v2, 0x1

    :cond_5
    return v2
.end method

.method static synthetic g(Lcom/qiniu/pili/droid/shortvideo/core/g;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->j:I

    return p0
.end method

.method private g()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->i:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->c:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z

    :cond_1
    return-void
.end method

.method static synthetic h(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->p:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

    return-object p0
.end method

.method private declared-synchronized h()Z
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->r:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->i:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->s:Z

    if-eqz v0, :cond_4

    :cond_0
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->n:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->k:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->o:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->getRecordFile()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->l:Landroid/media/MediaFormat;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->m:Landroid/media/MediaFormat;

    invoke-virtual {v0, v1, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/media/MediaFormat;)Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->k:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->b()I

    move-result v0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->g:I

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->i:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->k:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a()I

    move-result v0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->j:I

    :cond_2
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->n:Z

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->p:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;->onRecordStarted()V

    :cond_3
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "ScreenRecorderCore"

    const-string/jumbo v3, "start muxer success"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :cond_4
    :goto_0
    :try_start_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ScreenRecorderCore"

    const-string/jumbo v2, "start muxer failed"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    const/4 v0, 0x0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private i()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->c:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    const-string v1, "ScreenRecorderCore"

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "stop video encoder +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->c:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->i:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "stop audio encoder +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->i:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "stop encoder -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic i(Lcom/qiniu/pili/droid/shortvideo/core/g;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->j()V

    return-void
.end method

.method static synthetic j(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->o:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    return-object p0
.end method

.method private declared-synchronized j()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->r:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->t:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->s:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->u:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->n:Z

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->n:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->k:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->c()Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->p:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;->onRecordStopped()V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->p:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

    if-eqz v1, :cond_1

    const/4 v2, 0x3

    invoke-interface {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;->onError(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_1
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->k:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    :cond_2
    :goto_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ScreenRecorderCore"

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

.method static synthetic k(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    return-object p0
.end method

.method private k()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->e:Lcom/qiniu/droid/shortvideo/c/a;

    const-string v1, "ScreenRecorderCore"

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->i:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "stop screen record +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->e:Lcom/qiniu/droid/shortvideo/c/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/c/a;->a()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->h:Lcom/qiniu/droid/shortvideo/b/a;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->i:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "stop audio record +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->h:Lcom/qiniu/droid/shortvideo/b/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/b/a;->b()V

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->i:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "stop record -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic l(Lcom/qiniu/pili/droid/shortvideo/core/g;)Lcom/qiniu/droid/shortvideo/c/a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->e:Lcom/qiniu/droid/shortvideo/c/a;

    return-object p0
.end method

.method static synthetic m(Lcom/qiniu/pili/droid/shortvideo/core/g;)Z
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->h()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public a()Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "operation_record_screen"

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

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->q:Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->p:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

    return-void
.end method

.method public a([BJ)V
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->o:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->isInputAudioEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/g;->onAudioFrameAvailable([BJ)V

    :cond_0
    return-void
.end method

.method public a(IILandroid/content/Intent;)Z
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->f:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "onActivityResult +"

    const-string v2, "ScreenRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->f()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x7d8

    if-ne p1, v0, :cond_5

    if-nez p3, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->a:Landroid/media/projection/MediaProjectionManager;

    invoke-virtual {p1, p2, p3}, Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;

    move-result-object p1

    if-nez p1, :cond_2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->i:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo p2, "something is wrong, screen recorder init failed!"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_2
    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->o:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    if-nez p2, :cond_3

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->i:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "please invoke prepare interface first!"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_3
    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->getWidth()I

    move-result p2

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->o:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    invoke-virtual {p3}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->getHeight()I

    move-result p3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->o:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->getDpi()I

    move-result v0

    new-instance v1, Lcom/qiniu/droid/shortvideo/c/a;

    invoke-direct {v1, p2, p3, v0, p1}, Lcom/qiniu/droid/shortvideo/c/a;-><init>(IIILandroid/media/projection/MediaProjection;)V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->e:Lcom/qiniu/droid/shortvideo/c/a;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->p:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

    if-eqz p1, :cond_4

    invoke-interface {p1}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;->onReady()V

    :cond_4
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->f:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "onActivityResult -"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_5
    :goto_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->i:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "param error, screen recorder init failed!"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;)Z
    .locals 6

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->f:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "prepare +"

    const-string v2, "ScreenRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->getRecordFile()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/g;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    :cond_0
    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->o:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->f:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "prepare, screenSetting = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->x:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->getEncodingBitrate()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setEncodingBitrate(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->o:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->getWidth()I

    move-result v3

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->o:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->getHeight()I

    move-result v4

    invoke-virtual {v1, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setPreferredEncodingSize(II)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->o:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->getFps()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setEncodingFps(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-direct {v1, v3}, Lcom/qiniu/pili/droid/shortvideo/encode/e;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->c:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->y:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {v1, v3}, Lcom/qiniu/pili/droid/shortvideo/encode/e;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    const/4 v1, 0x1

    if-eqz p2, :cond_2

    new-instance v3, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-direct {v3}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;-><init>()V

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->getSampleRate()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setSampleRate(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->getChannelConfig()I

    move-result v4

    const/16 v5, 0x10

    if-ne v4, v5, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x2

    :goto_0
    invoke-virtual {v3, v4}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setChannels(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    new-instance v4, Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-direct {v4, v3}, Lcom/qiniu/pili/droid/shortvideo/encode/c;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;)V

    iput-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->i:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->z:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {v4, v3}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->isInputAudioEnabled()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p2, v0}, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;->setPtsOptimizeEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    new-instance p1, Lcom/qiniu/droid/shortvideo/b/a;

    invoke-direct {p1, p2}, Lcom/qiniu/droid/shortvideo/b/a;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->h:Lcom/qiniu/droid/shortvideo/b/a;

    invoke-virtual {p1, p0}, Lcom/qiniu/droid/shortvideo/b/a;->a(Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;)V

    :cond_2
    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->w:Z

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->f:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "prepare -"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_3
    :goto_1
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->f:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "Error: something is null!"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public b()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->n:Z

    return v0
.end method

.method public c()V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->f:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "requestScreenRecord +"

    const-string v2, "ScreenRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->f()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->x:Landroid/app/Activity;

    const-string v1, "media_projection"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/projection/MediaProjectionManager;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->a:Landroid/media/projection/MediaProjectionManager;

    invoke-virtual {v0}, Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent()Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->x:Landroid/app/Activity;

    const/16 v3, 0x7d8

    invoke-virtual {v1, v0, v3}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->h:Lcom/qiniu/droid/shortvideo/b/a;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/b/a;->a()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->p:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

    if-eqz v0, :cond_1

    const/4 v1, 0x5

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;->onError(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->i:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "Error: setup microphone failed"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->f:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "requestScreenRecord -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public d()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->f:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "start +"

    const-string v2, "ScreenRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->x:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->p:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;->onError(I)V

    :cond_0
    return-void

    :cond_1
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->f()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->v:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->f:J

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->g()V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->k:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->f:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "start -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public e()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->f:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "stop +"

    const-string v2, "ScreenRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->v:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->r:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->s:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->t:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->u:Z

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->k()V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/g;->i()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->f:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "stop -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onAudioFrameAvailable([BJ)V
    .locals 4

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->s:Z

    if-eqz v0, :cond_0

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->i:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "audio frame captured size:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ts:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ScreenRecorderCore"

    invoke-virtual {v1, v3, v2}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->i:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    array-length p1, p1

    const-wide/16 v2, 0x3e8

    div-long/2addr p2, v2

    invoke-virtual {v1, v0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/encode/d;->a(Ljava/nio/ByteBuffer;IJ)Z

    :cond_0
    return-void
.end method

.method public onAudioRecordFailed(I)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/g;->q:Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;->onAudioRecordFailed(I)V

    :cond_0
    return-void
.end method
