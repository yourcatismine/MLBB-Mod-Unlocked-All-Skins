.class public Lcom/qiniu/droid/shortvideo/r/b;
.super Ljava/lang/Object;
.source "FilterVideoPlayer.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# instance fields
.field private A:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private B:Z

.field private a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/opengl/GLSurfaceView;",
            ">;"
        }
    .end annotation
.end field

.field private b:Landroid/media/MediaPlayer;

.field private c:I

.field private d:I

.field private e:F

.field private f:D

.field private g:Landroid/view/Surface;

.field private h:Landroid/graphics/SurfaceTexture;

.field private i:I

.field private j:[F

.field private k:Ljava/lang/String;

.field private l:Z

.field private m:Z

.field private n:J

.field private o:Lcom/qiniu/droid/shortvideo/p/a;

.field private p:Lcom/qiniu/droid/shortvideo/p/g;

.field private q:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

.field private r:Landroid/media/MediaPlayer$OnCompletionListener;

.field private s:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

.field private volatile t:Z

.field private volatile u:Z

.field private v:I

.field private w:I

.field private volatile x:Z

.field private y:I

.field private z:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/opengl/GLSurfaceView;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->e:F

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->f:D

    const/16 v0, 0x10

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->j:[F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->l:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->m:Z

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->n:J

    new-instance v1, Lcom/qiniu/droid/shortvideo/p/g;

    invoke-direct {v1}, Lcom/qiniu/droid/shortvideo/p/g;-><init>()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->p:Lcom/qiniu/droid/shortvideo/p/g;

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->s:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    iput v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->y:I

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->z:Ljava/lang/Object;

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->A:Ljava/util/Queue;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->a:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Landroid/opengl/GLSurfaceView;->setEGLContextClientVersion(I)V

    invoke-virtual {p1, p0}, Landroid/opengl/GLSurfaceView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    invoke-virtual {p1, v0}, Landroid/opengl/GLSurfaceView;->setRenderMode(I)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/r/b;I)I
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->i:I

    return p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/r/b;Landroid/graphics/SurfaceTexture;)Landroid/graphics/SurfaceTexture;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->h:Landroid/graphics/SurfaceTexture;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/r/b;Landroid/view/Surface;)Landroid/view/Surface;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->g:Landroid/view/Surface;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/r/b;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/r/b;->b(II)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/r/b;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/droid/shortvideo/r/b;->B:Z

    return p0
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/r/b;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->u:Z

    return p1
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/r/b;)Landroid/media/MediaPlayer;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method private b(II)V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->z:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_4

    new-instance v1, Lcom/qiniu/droid/shortvideo/p/g;

    invoke-direct {v1}, Lcom/qiniu/droid/shortvideo/p/g;-><init>()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->p:Lcom/qiniu/droid/shortvideo/p/g;

    iget v2, p0, Lcom/qiniu/droid/shortvideo/r/b;->v:I

    iget v3, p0, Lcom/qiniu/droid/shortvideo/r/b;->w:I

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/p/g;->a(II)Z

    if-nez p1, :cond_1

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/r/b;->m()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result p1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result p1

    :cond_1
    :goto_0
    if-nez p2, :cond_3

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/r/b;->m()Z

    move-result p2

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {p2}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result p2

    goto :goto_1

    :cond_2
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {p2}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result p2

    :cond_3
    :goto_1
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->p:Lcom/qiniu/droid/shortvideo/p/g;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/r/b;->s:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    invoke-virtual {v1, p1, p2, v2}, Lcom/qiniu/droid/shortvideo/p/g;->a(IILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z

    :cond_4
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/r/b;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->x:Z

    return p1
.end method

.method private c(II)V
    .locals 3

    iput p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->c:I

    iput p2, p0, Lcom/qiniu/droid/shortvideo/r/b;->d:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->o:Lcom/qiniu/droid/shortvideo/p/a;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "video size: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "x"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "FilterVideoPlayer"

    invoke-virtual {v0, p2, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/r/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/r/b;->q()V

    return-void
.end method

.method static synthetic d(Lcom/qiniu/droid/shortvideo/r/b;)Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/r/b;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    return-object p0
.end method

.method static synthetic e(Lcom/qiniu/droid/shortvideo/r/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/r/b;->o()V

    return-void
.end method

.method static synthetic f(Lcom/qiniu/droid/shortvideo/r/b;)Landroid/graphics/SurfaceTexture;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/r/b;->h:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method static synthetic g(Lcom/qiniu/droid/shortvideo/r/b;)Landroid/view/Surface;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/r/b;->g:Landroid/view/Surface;

    return-object p0
.end method

.method static synthetic h(Lcom/qiniu/droid/shortvideo/r/b;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/droid/shortvideo/r/b;->i:I

    return p0
.end method

.method static synthetic i(Lcom/qiniu/droid/shortvideo/r/b;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/r/b;->z:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic j(Lcom/qiniu/droid/shortvideo/r/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/r/b;->p()V

    return-void
.end method

.method private k()Landroid/view/Surface;
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->g:Landroid/view/Surface;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->h:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_0

    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->h:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->g:Landroid/view/Surface;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->g:Landroid/view/Surface;

    return-object v0
.end method

.method static synthetic k(Lcom/qiniu/droid/shortvideo/r/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/r/b;->n()V

    return-void
.end method

.method private l()V
    .locals 2

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->b()I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->i:I

    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->i:I

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->h:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, p0}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/a;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/a;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->o:Lcom/qiniu/droid/shortvideo/p/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    return-void
.end method

.method private m()Z
    .locals 2

    iget v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->y:I

    const/16 v1, 0x5a

    if-eq v0, v1, :cond_1

    const/16 v1, 0x10e

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private n()V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->z:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v1, p0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/r/b;->k()Landroid/view/Surface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    new-instance v2, Lcom/qiniu/droid/shortvideo/r/b$e;

    invoke-direct {v2, p0}, Lcom/qiniu/droid/shortvideo/r/b$e;-><init>(Lcom/qiniu/droid/shortvideo/r/b;)V

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/r/b;->k:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepare()V

    iget v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->e:F

    invoke-virtual {p0, v1}, Lcom/qiniu/droid/shortvideo/r/b;->a(F)V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/r/b;->m()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v1

    :goto_0
    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/r/b;->m()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v2

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v2

    :goto_1
    invoke-direct {p0, v1, v2}, Lcom/qiniu/droid/shortvideo/r/b;->c(II)V

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->n:J

    iget-boolean v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->u:Z

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->u:Z

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V

    iget-wide v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->f:D

    invoke-virtual {p0, v1, v2}, Lcom/qiniu/droid/shortvideo/r/b;->a(D)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catch_0
    :try_start_2
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "FilterVideoPlayer"

    const-string v3, "init or start media player failed, set to null."

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    :cond_2
    :goto_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method private o()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->p:Lcom/qiniu/droid/shortvideo/p/g;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/g;->o()V

    return-void
.end method

.method private p()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    return-void
.end method

.method private q()V
    .locals 2

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/r/b;->o()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->h:Landroid/graphics/SurfaceTexture;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->h:Landroid/graphics/SurfaceTexture;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->o:Lcom/qiniu/droid/shortvideo/p/a;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->o:Lcom/qiniu/droid/shortvideo/p/a;

    :cond_1
    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->g:Landroid/view/Surface;

    return-void
.end method


# virtual methods
.method public a()I
    .locals 4

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->z:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    if-nez v1, :cond_0

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "FilterVideoPlayer"

    const-string v3, "not playing !"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    const/4 v0, -0x1

    return v0

    :cond_0
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public a(D)V
    .locals 5

    const-string v0, "FilterVideoPlayer"

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_0

    new-instance v1, Landroid/media/PlaybackParams;

    invoke-direct {v1}, Landroid/media/PlaybackParams;-><init>()V

    double-to-float v2, p1

    invoke-virtual {v1, v2}, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;

    :try_start_0
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v2, v1}, Landroid/media/MediaPlayer;->setPlaybackParams(Landroid/media/PlaybackParams;)V

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->f:D
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "the player can\'t support this params : speed is "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "setSpeed "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public a(F)V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->z:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iput p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->e:F

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    if-nez v1, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FilterVideoPlayer"

    const-string v2, "not playing !"

    invoke-virtual {p1, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :cond_0
    invoke-virtual {v1, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "set volume: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "FilterVideoPlayer"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public a(I)V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FilterVideoPlayer"

    const-string/jumbo v2, "seekTo +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->z:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    if-nez v1, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FilterVideoPlayer"

    const-string v2, "not playing !"

    invoke-virtual {p1, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->m:Z

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-ge v1, v2, :cond_1

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v1, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    int-to-long v2, p1

    const/4 p1, 0x3

    invoke-virtual {v1, v2, v3, p1}, Landroid/media/MediaPlayer;->seekTo(JI)V

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "FilterVideoPlayer"

    const-string/jumbo v1, "seekTo -"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public a(II)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->A:Ljava/util/Queue;

    new-instance v1, Lcom/qiniu/droid/shortvideo/r/b$d;

    invoke-direct {v1, p0, p1, p2}, Lcom/qiniu/droid/shortvideo/r/b$d;-><init>(Lcom/qiniu/droid/shortvideo/r/b;II)V

    invoke-interface {v0, v1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Landroid/media/MediaPlayer$OnCompletionListener;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->r:Landroid/media/MediaPlayer$OnCompletionListener;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->s:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FilterVideoPlayer"

    const-string/jumbo v2, "resetDataSource"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->k:Ljava/lang/String;

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->z:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/qiniu/droid/shortvideo/r/b$a;

    invoke-direct {v1, p0}, Lcom/qiniu/droid/shortvideo/r/b$a;-><init>(Lcom/qiniu/droid/shortvideo/r/b;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    :try_start_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FilterVideoPlayer"

    const-string/jumbo v2, "reset data source error !"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->t:Z

    return-void
.end method

.method public b()I
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->p:Lcom/qiniu/droid/shortvideo/p/g;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/g;->f()I

    move-result v0

    return v0
.end method

.method public b(I)V
    .locals 1

    iput p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->y:I

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/r/b;->m()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result p1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result p1

    :goto_0
    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/r/b;->m()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v0

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v0

    :goto_1
    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/r/b;->i()V

    invoke-virtual {p0, p1, v0}, Lcom/qiniu/droid/shortvideo/r/b;->a(II)V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/r/b;->g()V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->k:Ljava/lang/String;

    return-void
.end method

.method public b(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->l:Z

    return-void
.end method

.method public c()I
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->p:Lcom/qiniu/droid/shortvideo/p/g;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/g;->g()I

    move-result v0

    return v0
.end method

.method public d()F
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->e:F

    return v0
.end method

.method public e()V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FilterVideoPlayer"

    const-string v2, "pause +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->z:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->pause()V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FilterVideoPlayer"

    const-string v2, "pause -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    :goto_0
    :try_start_1
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "FilterVideoPlayer"

    const-string v3, "not playing !"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public f()V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FilterVideoPlayer"

    const-string/jumbo v2, "resume +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->z:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FilterVideoPlayer"

    const-string/jumbo v2, "resume -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    :goto_0
    :try_start_1
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "FilterVideoPlayer"

    const-string v3, "not in pause state !"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public g()V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FilterVideoPlayer"

    const-string/jumbo v2, "start +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->x:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/r/b;->h()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->z:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "FilterVideoPlayer"

    const-string v3, "already started !"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V

    :goto_0
    monitor-exit v0

    return-void

    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->u:Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/opengl/GLSurfaceView;

    if-nez v0, :cond_3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FilterVideoPlayer"

    const-string v2, "glSurfaceView released !"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3
    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->onResume()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FilterVideoPlayer"

    const-string/jumbo v2, "start -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public h()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "startMediaPlayer"

    const-string v2, "FilterVideoPlayer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/opengl/GLSurfaceView;

    if-nez v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "glSurfaceView released !"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v1, Lcom/qiniu/droid/shortvideo/r/b$b;

    invoke-direct {v1, p0}, Lcom/qiniu/droid/shortvideo/r/b$b;-><init>(Lcom/qiniu/droid/shortvideo/r/b;)V

    invoke-virtual {v0, v1}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public i()V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FilterVideoPlayer"

    const-string/jumbo v2, "stop +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/opengl/GLSurfaceView;

    iget-boolean v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->x:Z

    const/4 v2, 0x0

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->z:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    if-eqz v3, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/r/b;->p()V

    monitor-exit v1

    goto :goto_1

    :cond_1
    :goto_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_2
    iput-boolean v2, p0, Lcom/qiniu/droid/shortvideo/r/b;->x:Z

    :goto_1
    iput v2, p0, Lcom/qiniu/droid/shortvideo/r/b;->c:I

    iput v2, p0, Lcom/qiniu/droid/shortvideo/r/b;->d:I

    new-instance v1, Lcom/qiniu/droid/shortvideo/r/b$c;

    invoke-direct {v1, p0}, Lcom/qiniu/droid/shortvideo/r/b$c;-><init>(Lcom/qiniu/droid/shortvideo/r/b;)V

    invoke-virtual {v0, v1}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->onPause()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FilterVideoPlayer"

    const-string/jumbo v2, "stop -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public j()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "FilterVideoPlayer"

    const-string/jumbo v2, "stopMediaPlayer"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->z:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/r/b;->p()V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->x:Z

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->m:Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->z:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->l:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->b:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->r:Landroid/media/MediaPlayer$OnCompletionListener;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Landroid/media/MediaPlayer$OnCompletionListener;->onCompletion(Landroid/media/MediaPlayer;)V

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 8

    const-string p1, "FilterVideoPlayer"

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->h:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->h:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v5

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->n:J

    const/4 v2, 0x0

    cmp-long v3, v5, v0

    if-gez v3, :cond_1

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->m:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "timestamp, this frame: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " smaller than last frame: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/qiniu/droid/shortvideo/r/b;->n:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", dropped."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iput-boolean v2, p0, Lcom/qiniu/droid/shortvideo/r/b;->m:Z

    :cond_1
    iput-wide v5, p0, Lcom/qiniu/droid/shortvideo/r/b;->n:J

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->h:Landroid/graphics/SurfaceTexture;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->j:[F

    invoke-virtual {p1, v0}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    iget-boolean p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->t:Z

    if-eqz p1, :cond_2

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz v1, :cond_3

    iget v2, p0, Lcom/qiniu/droid/shortvideo/r/b;->i:I

    iget v3, p0, Lcom/qiniu/droid/shortvideo/r/b;->c:I

    iget v4, p0, Lcom/qiniu/droid/shortvideo/r/b;->d:I

    iget-object v7, p0, Lcom/qiniu/droid/shortvideo/r/b;->j:[F

    invoke-interface/range {v1 .. v7}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onDrawFrame(IIIJ[F)I

    move-result v2

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->o:Lcom/qiniu/droid/shortvideo/p/a;

    iget v0, p0, Lcom/qiniu/droid/shortvideo/r/b;->i:I

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->j:[F

    iget v2, p0, Lcom/qiniu/droid/shortvideo/r/b;->y:I

    invoke-virtual {p1, v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->c(I[FI)I

    move-result v2

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz v1, :cond_3

    iget v3, p0, Lcom/qiniu/droid/shortvideo/r/b;->c:I

    iget v4, p0, Lcom/qiniu/droid/shortvideo/r/b;->d:I

    sget-object v7, Lcom/qiniu/droid/shortvideo/u/d;->g:[F

    invoke-interface/range {v1 .. v7}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onDrawFrame(IIIJ[F)I

    move-result v2

    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->A:Ljava/util/Queue;

    invoke-interface {p1}, Ljava/util/Queue;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->A:Ljava/util/Queue;

    invoke-interface {p1}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_4
    const/16 p1, 0x4000

    invoke-static {p1}, Landroid/opengl/GLES20;->glClear(I)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->p:Lcom/qiniu/droid/shortvideo/p/g;

    invoke-virtual {p1, v2}, Lcom/qiniu/droid/shortvideo/p/g;->a(I)V

    return-void

    :catch_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "update surface texture failed !!!"

    invoke-virtual {v0, p1, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/opengl/GLSurfaceView;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/opengl/GLSurfaceView;->requestRender()V

    :cond_0
    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSurfaceChanged width:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " height:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FilterVideoPlayer"

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput p2, p0, Lcom/qiniu/droid/shortvideo/r/b;->v:I

    iput p3, p0, Lcom/qiniu/droid/shortvideo/r/b;->w:I

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/r/b;->o()V

    const/4 p1, 0x0

    invoke-direct {p0, p1, p1}, Lcom/qiniu/droid/shortvideo/r/b;->b(II)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz p1, :cond_0

    invoke-interface {p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceChanged(II)V

    :cond_0
    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 1

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "FilterVideoPlayer"

    const-string v0, "onSurfaceCreated"

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->n:J

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/r/b;->l()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/r/b;->n()V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b;->q:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceCreated()V

    :cond_0
    return-void
.end method
