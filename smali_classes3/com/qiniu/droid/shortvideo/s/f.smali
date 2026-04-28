.class public Lcom/qiniu/droid/shortvideo/s/f;
.super Ljava/lang/Object;
.source "VideoMixer.java"


# static fields
.field private static y:Ljava/lang/String; = "VideoMixer"


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/qiniu/pili/droid/shortvideo/core/q;

.field private c:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

.field private d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Lcom/qiniu/droid/shortvideo/q/b;

.field private h:Landroid/media/MediaExtractor;

.field private i:Landroid/graphics/SurfaceTexture;

.field private j:Lcom/qiniu/droid/shortvideo/p/a;

.field private k:Lcom/qiniu/droid/shortvideo/p/j;

.field private l:Lcom/qiniu/droid/shortvideo/p/k;

.field private m:I

.field private volatile n:J

.field private volatile o:J

.field private volatile p:Z

.field private volatile q:Z

.field private r:Ljava/lang/Object;

.field private s:[F

.field private t:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

.field private u:I

.field private v:I

.field private w:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

.field private x:Lcom/qiniu/droid/shortvideo/q/b$c;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->r:Ljava/lang/Object;

    const/16 v0, 0x10

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->s:[F

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/f$a;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/s/f$a;-><init>(Lcom/qiniu/droid/shortvideo/s/f;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->w:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/f$b;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/s/f$b;-><init>(Lcom/qiniu/droid/shortvideo/s/f;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->x:Lcom/qiniu/droid/shortvideo/q/b$c;

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/f;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/s/f;->c:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    iput-object p4, p0, Lcom/qiniu/droid/shortvideo/s/f;->e:Ljava/lang/String;

    iput-object p5, p0, Lcom/qiniu/droid/shortvideo/s/f;->f:Ljava/lang/String;

    iput-object p3, p0, Lcom/qiniu/droid/shortvideo/s/f;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/f;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/s/f;->o:J

    return-wide p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/f;Landroid/graphics/SurfaceTexture;)Landroid/graphics/SurfaceTexture;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/f;->i:Landroid/graphics/SurfaceTexture;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/f;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/f;->g()V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/f;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/s/f;->p:Z

    return p1
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/s/f;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/s/f;->n:J

    return-wide p1
.end method

.method private b()V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->l:Lcom/qiniu/droid/shortvideo/p/k;

    if-nez v0, :cond_2

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/k;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/k;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->l:Lcom/qiniu/droid/shortvideo/p/k;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->c:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getSampleVideoRect()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/f;->c:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getSampleVideoRect()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->c:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getSampleVideoPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/g;->e(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/k;->b(I)I

    move-result v0

    const/16 v1, 0x5a

    if-eq v0, v1, :cond_1

    const/16 v1, 0x10e

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->l:Lcom/qiniu/droid/shortvideo/p/k;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->u:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/s/f;->v:I

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/f;->c:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getSampleDisplayMode()Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/qiniu/droid/shortvideo/p/g;->a(IILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z

    goto :goto_1

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->l:Lcom/qiniu/droid/shortvideo/p/k;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->v:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/s/f;->u:I

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/f;->c:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getSampleDisplayMode()Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/qiniu/droid/shortvideo/p/g;->a(IILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z

    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/s/f;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/f;->f()V

    return-void
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/s/f;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/s/f;->q:Z

    return p1
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/s/f;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->o:J

    return-wide v0
.end method

.method private c()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->k:Lcom/qiniu/droid/shortvideo/p/j;

    if-nez v0, :cond_0

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/j;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/j;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->k:Lcom/qiniu/droid/shortvideo/p/j;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->c:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/p/j;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->k:Lcom/qiniu/droid/shortvideo/p/j;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/f;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/j;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->k:Lcom/qiniu/droid/shortvideo/p/j;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/j;->p()Z

    :cond_0
    return-void
.end method

.method static synthetic d(Lcom/qiniu/droid/shortvideo/s/f;)Landroid/graphics/SurfaceTexture;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/f;->i:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method private d()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->j:Lcom/qiniu/droid/shortvideo/p/a;

    if-nez v0, :cond_0

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/a;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/a;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->j:Lcom/qiniu/droid/shortvideo/p/a;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->u:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/s/f;->v:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->j:Lcom/qiniu/droid/shortvideo/p/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    :cond_0
    return-void
.end method

.method private e()I
    .locals 3

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/f;->d()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/f;->b()V

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->i:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->i:Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->s:[F

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->j:Lcom/qiniu/droid/shortvideo/p/a;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->m:I

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/f;->s:[F

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->b(I[F)I

    move-result v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->l:Lcom/qiniu/droid/shortvideo/p/k;

    invoke-virtual {v1, v0}, Lcom/qiniu/droid/shortvideo/p/k;->b(I)I

    move-result v0

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic e(Lcom/qiniu/droid/shortvideo/s/f;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/f;->c()V

    return-void
.end method

.method static synthetic f(Lcom/qiniu/droid/shortvideo/s/f;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/f;->r:Ljava/lang/Object;

    return-object p0
.end method

.method private f()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/f;->y:Ljava/lang/String;

    const-string v2, "releaseSampleExtractor +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->q:Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->r:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->r:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->g:Lcom/qiniu/droid/shortvideo/q/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->g:Lcom/qiniu/droid/shortvideo/q/b;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->k:Lcom/qiniu/droid/shortvideo/p/j;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/j;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->k:Lcom/qiniu/droid/shortvideo/p/j;

    :cond_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->j:Lcom/qiniu/droid/shortvideo/p/a;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->j:Lcom/qiniu/droid/shortvideo/p/a;

    :cond_2
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->l:Lcom/qiniu/droid/shortvideo/p/k;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->l:Lcom/qiniu/droid/shortvideo/p/k;

    :cond_3
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->o:J

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->n:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->p:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/f;->y:Ljava/lang/String;

    const-string v2, "releaseSampleExtractor -"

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

.method private g()V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/f;->y:Ljava/lang/String;

    const-string/jumbo v2, "startSampleExtractor +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->b()I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->m:I

    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->m:I

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->i:Landroid/graphics/SurfaceTexture;

    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->i:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->h:Landroid/media/MediaExtractor;

    const-string/jumbo v2, "video/"

    invoke-static {v1, v2}, Lcom/qiniu/droid/shortvideo/u/g;->b(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_0

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/f;->h:Landroid/media/MediaExtractor;

    invoke-virtual {v2, v1}, Landroid/media/MediaExtractor;->selectTrack(I)V

    new-instance v2, Lcom/qiniu/droid/shortvideo/q/b;

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/f;->h:Landroid/media/MediaExtractor;

    invoke-virtual {v3, v1}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Lcom/qiniu/droid/shortvideo/q/b;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    iput-object v2, p0, Lcom/qiniu/droid/shortvideo/s/f;->g:Lcom/qiniu/droid/shortvideo/q/b;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->x:Lcom/qiniu/droid/shortvideo/q/b$c;

    invoke-virtual {v2, v1}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$c;)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->g:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v1, v0}, Lcom/qiniu/droid/shortvideo/q/b;->b(Landroid/view/Surface;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->g:Lcom/qiniu/droid/shortvideo/q/b;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/q/b;->d(Z)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->g:Lcom/qiniu/droid/shortvideo/q/b;

    new-instance v1, Lcom/qiniu/droid/shortvideo/s/f$c;

    invoke-direct {v1, p0}, Lcom/qiniu/droid/shortvideo/s/f$c;-><init>(Lcom/qiniu/droid/shortvideo/s/f;)V

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$b;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->g:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/q/b;->d()Z

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/f;->y:Ljava/lang/String;

    const-string/jumbo v2, "startSampleExtractor -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic g(Lcom/qiniu/droid/shortvideo/s/f;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/droid/shortvideo/s/f;->p:Z

    return p0
.end method

.method static synthetic h(Lcom/qiniu/droid/shortvideo/s/f;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/droid/shortvideo/s/f;->q:Z

    return p0
.end method

.method static synthetic i(Lcom/qiniu/droid/shortvideo/s/f;)I
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/f;->e()I

    move-result p0

    return p0
.end method

.method static synthetic j(Lcom/qiniu/droid/shortvideo/s/f;)Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/f;->c:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    return-object p0
.end method

.method static synthetic k(Lcom/qiniu/droid/shortvideo/s/f;)Lcom/qiniu/droid/shortvideo/p/j;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/f;->k:Lcom/qiniu/droid/shortvideo/p/j;

    return-object p0
.end method

.method static synthetic l(Lcom/qiniu/droid/shortvideo/s/f;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->n:J

    return-wide v0
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b()V

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 5

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/f;->y:Ljava/lang/String;

    const-string/jumbo v2, "save +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->q:Z

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->p:Z

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->n:J

    iput-wide v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->o:J

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->c:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getSampleVideoPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/u/g;->f(Ljava/lang/Object;)I

    move-result v1

    iput v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->u:I

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->c:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getSampleVideoPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/u/g;->d(Ljava/lang/Object;)I

    move-result v1

    iput v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->v:I

    new-instance v1, Landroid/media/MediaExtractor;

    invoke-direct {v1}, Landroid/media/MediaExtractor;-><init>()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->h:Landroid/media/MediaExtractor;

    :try_start_0
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/f;->c:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getSampleVideoPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/f;->a:Landroid/content/Context;

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/f;->e:Ljava/lang/String;

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/s/f;->f:Ljava/lang/String;

    invoke-direct {v1, v2, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/core/q;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/f;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/f;->w:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    invoke-virtual {v1, v2, v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->t:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {v1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;)V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/f;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/f;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v2

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/f;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getEncodingBitrate()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(IIILcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v0, Lcom/qiniu/droid/shortvideo/s/f;->y:Ljava/lang/String;

    const-string/jumbo v1, "save -"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception p1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/f;->y:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "sample media extractor setDataSource error , path is : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/f;->c:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getSampleVideoPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/f;->y:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/f;->t:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    return-void
.end method
