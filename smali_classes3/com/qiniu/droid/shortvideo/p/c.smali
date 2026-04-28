.class public Lcom/qiniu/droid/shortvideo/p/c;
.super Lcom/qiniu/droid/shortvideo/p/g;
.source "MVEffect.java"


# instance fields
.field private A:Lcom/qiniu/droid/shortvideo/p/k;

.field private B:Ljava/lang/String;

.field private C:Lcom/qiniu/droid/shortvideo/q/b;

.field private D:Landroid/graphics/SurfaceTexture;

.field private E:Lcom/qiniu/droid/shortvideo/p/a;

.field private F:I

.field private G:I

.field private H:Ljava/lang/String;

.field private I:Lcom/qiniu/droid/shortvideo/q/b;

.field private J:Landroid/graphics/SurfaceTexture;

.field private K:Lcom/qiniu/droid/shortvideo/p/a;

.field private L:I

.field private M:I

.field private N:I

.field private volatile O:Z

.field private final P:Ljava/lang/Object;

.field private volatile Q:Z

.field private volatile R:Z

.field private final S:Ljava/lang/Object;

.field private final T:Ljava/lang/Object;

.field private U:Landroid/os/HandlerThread;

.field private volatile V:J

.field private volatile W:J

.field private volatile X:J

.field private Y:Z

.field private Z:Lcom/qiniu/droid/shortvideo/q/b$c;

.field private a0:Lcom/qiniu/droid/shortvideo/q/b$c;

.field private w:I

.field private x:[F

.field private y:I

.field private z:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/g;-><init>()V

    const/16 v0, 0x10

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->x:[F

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->P:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->Q:Z

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->R:Z

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->S:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->T:Ljava/lang/Object;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->Y:Z

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/c$b;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/p/c$b;-><init>(Lcom/qiniu/droid/shortvideo/p/c;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->Z:Lcom/qiniu/droid/shortvideo/q/b$c;

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/c$c;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/p/c$c;-><init>(Lcom/qiniu/droid/shortvideo/p/c;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->a0:Lcom/qiniu/droid/shortvideo/q/b$c;

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/p/c;->B:Ljava/lang/String;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/p/c;->H:Ljava/lang/String;

    return-void
.end method

.method private a(Landroid/media/MediaExtractor;Ljava/lang/String;)I
    .locals 5

    invoke-virtual {p1}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p1, v1}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v2

    const-string v3, "mime"

    invoke-virtual {v2, v3}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Extractor selected track "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "): "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "MVEffect"

    invoke-virtual {p1, v0, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/p/c;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/p/c;->X:J

    return-wide p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/p/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/c;->t()V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/p/c;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/p/c;->R:Z

    return p1
.end method

.method private b(I)I
    .locals 5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->A:Lcom/qiniu/droid/shortvideo/p/k;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/p/k;->b(I)I

    move-result p1

    const v0, 0x8006

    invoke-static {v0, v0}, Landroid/opengl/GLES20;->glBlendEquationSeparate(II)V

    const/4 v0, 0x1

    const/16 v1, 0x303

    invoke-static {v0, v1, v0, v0}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    const/16 v0, 0xbe2

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnable(I)V

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->w:I

    const v2, 0x8d40

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    const v1, 0x8ce0

    const/16 v3, 0xde1

    const/4 v4, 0x0

    invoke-static {v2, v1, v3, p1, v4}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->G:I

    invoke-virtual {p0, v1}, Lcom/qiniu/droid/shortvideo/p/g;->a(I)V

    invoke-static {v2, v4}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisable(I)V

    return p1
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/p/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/c;->u()V

    return-void
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/p/c;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/p/c;->O:Z

    return p1
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/p/c;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/p/c;->P:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/p/c;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/p/c;->Q:Z

    return p1
.end method

.method static synthetic d(Lcom/qiniu/droid/shortvideo/p/c;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/p/c;->T:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic e(Lcom/qiniu/droid/shortvideo/p/c;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->W:J

    return-wide v0
.end method

.method static synthetic f(Lcom/qiniu/droid/shortvideo/p/c;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/droid/shortvideo/p/c;->Y:Z

    return p0
.end method

.method static synthetic g(Lcom/qiniu/droid/shortvideo/p/c;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/p/c;->S:Ljava/lang/Object;

    return-object p0
.end method

.method private s()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->T:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    iput-boolean v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->Q:Z

    iput-boolean v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->R:Z

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->T:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private t()V
    .locals 4

    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->F:I

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->D:Landroid/graphics/SurfaceTexture;

    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->D:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    new-instance v1, Landroid/media/MediaExtractor;

    invoke-direct {v1}, Landroid/media/MediaExtractor;-><init>()V

    :try_start_0
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/p/c;->B:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    const-string/jumbo v2, "video/"

    invoke-direct {p0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/c;->a(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_0

    invoke-virtual {v1, v2}, Landroid/media/MediaExtractor;->selectTrack(I)V

    new-instance v3, Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v1, v2}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v2

    invoke-direct {v3, v1, v2}, Lcom/qiniu/droid/shortvideo/q/b;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    iput-object v3, p0, Lcom/qiniu/droid/shortvideo/p/c;->C:Lcom/qiniu/droid/shortvideo/q/b;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->B:Ljava/lang/String;

    invoke-virtual {v3, v1}, Lcom/qiniu/droid/shortvideo/q/b;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->C:Lcom/qiniu/droid/shortvideo/q/b;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/p/c;->Z:Lcom/qiniu/droid/shortvideo/q/b$c;

    invoke-virtual {v1, v2}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$c;)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->C:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v1, v0}, Lcom/qiniu/droid/shortvideo/q/b;->b(Landroid/view/Surface;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->C:Lcom/qiniu/droid/shortvideo/q/b;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/q/b;->d(Z)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->C:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/q/b;->d()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MVEffect"

    invoke-virtual {v1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private u()V
    .locals 4

    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->M:I

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->J:Landroid/graphics/SurfaceTexture;

    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->J:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    new-instance v1, Landroid/media/MediaExtractor;

    invoke-direct {v1}, Landroid/media/MediaExtractor;-><init>()V

    :try_start_0
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/p/c;->H:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    const-string/jumbo v2, "video/"

    invoke-direct {p0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/c;->a(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_0

    invoke-virtual {v1, v2}, Landroid/media/MediaExtractor;->selectTrack(I)V

    new-instance v3, Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v1, v2}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v2

    invoke-direct {v3, v1, v2}, Lcom/qiniu/droid/shortvideo/q/b;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    iput-object v3, p0, Lcom/qiniu/droid/shortvideo/p/c;->I:Lcom/qiniu/droid/shortvideo/q/b;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->a0:Lcom/qiniu/droid/shortvideo/q/b$c;

    invoke-virtual {v3, v1}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$c;)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->I:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v1, v0}, Lcom/qiniu/droid/shortvideo/q/b;->b(Landroid/view/Surface;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->I:Lcom/qiniu/droid/shortvideo/q/b;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/q/b;->d(Z)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->I:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/q/b;->d()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MVEffect"

    invoke-virtual {v1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private v()Z
    .locals 3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->E:Lcom/qiniu/droid/shortvideo/p/a;

    if-nez v0, :cond_0

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/a;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/a;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->E:Lcom/qiniu/droid/shortvideo/p/a;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->y:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/c;->z:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->E:Lcom/qiniu/droid/shortvideo/p/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->K:Lcom/qiniu/droid/shortvideo/p/a;

    if-nez v0, :cond_1

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/a;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/a;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->K:Lcom/qiniu/droid/shortvideo/p/a;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->y:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/c;->z:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->K:Lcom/qiniu/droid/shortvideo/p/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->D:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->J:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->D:Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->x:[F

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->E:Lcom/qiniu/droid/shortvideo/p/a;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->F:I

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/p/c;->x:[F

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->b(I[F)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->G:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->J:Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->x:[F

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->K:Lcom/qiniu/droid/shortvideo/p/a;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->M:I

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/p/c;->x:[F

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->b(I[F)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->N:I

    const/4 v0, 0x1

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method private w()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->S:Ljava/lang/Object;

    monitor-enter v0

    :goto_0
    :try_start_0
    iget-boolean v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->Q:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->R:Z

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :cond_1
    :goto_1
    :try_start_1
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->S:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method


# virtual methods
.method public a(IJ)I
    .locals 6

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->Y:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/c;->w()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/c;->v()Z

    move-result v0

    if-nez v0, :cond_0

    return p1

    :cond_0
    iput-boolean v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->Y:Z

    iput-wide p2, p0, Lcom/qiniu/droid/shortvideo/p/c;->V:J

    goto :goto_1

    :cond_1
    const-wide/16 v2, -0x1

    cmp-long v0, p2, v2

    if-nez v0, :cond_2

    iget-wide p2, p0, Lcom/qiniu/droid/shortvideo/p/c;->X:J

    const-wide/16 v2, 0x1

    add-long/2addr p2, v2

    iput-wide p2, p0, Lcom/qiniu/droid/shortvideo/p/c;->W:J

    goto :goto_0

    :cond_2
    iget-wide v2, p0, Lcom/qiniu/droid/shortvideo/p/c;->V:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_3

    iput-wide p2, p0, Lcom/qiniu/droid/shortvideo/p/c;->V:J

    goto :goto_0

    :cond_3
    iget-wide v2, p0, Lcom/qiniu/droid/shortvideo/p/c;->V:J

    sub-long/2addr p2, v2

    iput-wide p2, p0, Lcom/qiniu/droid/shortvideo/p/c;->W:J

    :goto_0
    iget-wide p2, p0, Lcom/qiniu/droid/shortvideo/p/c;->W:J

    iget-wide v2, p0, Lcom/qiniu/droid/shortvideo/p/c;->X:J

    cmp-long v0, p2, v2

    if-lez v0, :cond_4

    const/4 v1, 0x1

    :cond_4
    if-eqz v1, :cond_5

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/c;->s()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/c;->w()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/c;->v()Z

    move-result p2

    if-nez p2, :cond_5

    return p1

    :cond_5
    :goto_1
    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/p/c;->b(I)I

    move-result p1

    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Current video frame:"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->W:J

    invoke-virtual {p3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " with mv:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->X:J

    invoke-virtual {p3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "MVEffect"

    invoke-virtual {p2, v0, p3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return p1
.end method

.method protected a()V
    .locals 2

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/g;->a()V

    const v0, 0x84c1

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const/16 v0, 0xde1

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    return-void
.end method

.method public b(IJ)I
    .locals 4

    iput-wide p2, p0, Lcom/qiniu/droid/shortvideo/p/c;->W:J

    iget-boolean p2, p0, Lcom/qiniu/droid/shortvideo/p/c;->Y:Z

    const/4 p3, 0x0

    if-eqz p2, :cond_1

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/c;->w()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/c;->v()Z

    move-result p2

    if-nez p2, :cond_0

    return p1

    :cond_0
    iput-boolean p3, p0, Lcom/qiniu/droid/shortvideo/p/c;->Y:Z

    goto :goto_0

    :cond_1
    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->W:J

    iget-wide v2, p0, Lcom/qiniu/droid/shortvideo/p/c;->X:J

    cmp-long p2, v0, v2

    if-lez p2, :cond_2

    const/4 p3, 0x1

    :cond_2
    if-eqz p3, :cond_3

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/c;->s()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/c;->w()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/c;->v()Z

    move-result p2

    if-nez p2, :cond_3

    return p1

    :cond_3
    :goto_0
    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/p/c;->b(I)I

    move-result p1

    return p1
.end method

.method protected b()V
    .locals 2

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/g;->b()V

    const v0, 0x84c1

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->N:I

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->L:I

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glUniform1i(II)V

    return-void
.end method

.method public b(II)Z
    .locals 3

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->a()I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->w:I

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->b()I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->F:I

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->b()I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->M:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->B:Ljava/lang/String;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/g;->f(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->y:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->B:Ljava/lang/String;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/g;->d(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->z:I

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/k;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/k;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->A:Lcom/qiniu/droid/shortvideo/p/k;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->y:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/c;->z:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->A:Lcom/qiniu/droid/shortvideo/p/k;

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    invoke-virtual {v0, p1, p2, v1}, Lcom/qiniu/droid/shortvideo/p/g;->a(IILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z

    new-instance p1, Landroid/os/HandlerThread;

    const-string p2, "MVEffect"

    invoke-direct {p1, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/p/c;->U:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    new-instance p1, Landroid/os/Handler;

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/p/c;->U:Landroid/os/HandlerThread;

    invoke-virtual {p2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p2, Lcom/qiniu/droid/shortvideo/p/c$a;

    invoke-direct {p2, p0}, Lcom/qiniu/droid/shortvideo/p/c$a;-><init>(Lcom/qiniu/droid/shortvideo/p/c;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/p/c;->P:Ljava/lang/Object;

    monitor-enter p1

    :goto_0
    :try_start_0
    iget-boolean p2, p0, Lcom/qiniu/droid/shortvideo/p/c;->O:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p2, :cond_0

    :try_start_1
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/p/c;->P:Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p2

    :try_start_2
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_0
    monitor-exit p1

    goto :goto_1

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2

    :cond_1
    :goto_1
    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/g;->p()Z

    move-result p1

    return p1
.end method

.method protected i()[Ljava/lang/String;
    .locals 2

    const-string v0, "attribute vec2 a_pos;\nattribute vec2 a_tex;\nvarying vec2 v_tex_coord;\nuniform mat4 u_mvp;\nuniform mat4 u_tex_trans;\nvoid main() {\n   gl_Position = u_mvp * vec4(a_pos, 0.0, 1.0);\n   v_tex_coord = (u_tex_trans * vec4(a_tex, 0.0, 1.0)).st;\n}\n"

    const-string v1, "precision mediump float;\nuniform sampler2D u_tex_mv;\nuniform sampler2D u_tex_mask;\nvarying vec2 v_tex_coord;\nvoid main() {\n   vec4 mv_color = texture2D(u_tex_mv, v_tex_coord);\n   vec4 mask_color = texture2D(u_tex_mask, v_tex_coord);\n   float new_alpha = dot(mask_color.rgb, vec3(.33333334, .33333334, .33333334)) * mask_color.a;\n   gl_FragColor = mv_color * new_alpha;\n}\n"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public o()V
    .locals 3

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/g;->o()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->C:Lcom/qiniu/droid/shortvideo/q/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->C:Lcom/qiniu/droid/shortvideo/q/b;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->I:Lcom/qiniu/droid/shortvideo/q/b;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->I:Lcom/qiniu/droid/shortvideo/q/b;

    :cond_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->T:Ljava/lang/Object;

    monitor-enter v0

    const/4 v2, 0x0

    :try_start_0
    iput-boolean v2, p0, Lcom/qiniu/droid/shortvideo/p/c;->Q:Z

    iput-boolean v2, p0, Lcom/qiniu/droid/shortvideo/p/c;->R:Z

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/p/c;->T:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->U:Landroid/os/HandlerThread;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->U:Landroid/os/HandlerThread;

    :cond_2
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->D:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->D:Landroid/graphics/SurfaceTexture;

    :cond_3
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->J:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->J:Landroid/graphics/SurfaceTexture;

    :cond_4
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->E:Lcom/qiniu/droid/shortvideo/p/a;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->E:Lcom/qiniu/droid/shortvideo/p/a;

    :cond_5
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->K:Lcom/qiniu/droid/shortvideo/p/a;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->K:Lcom/qiniu/droid/shortvideo/p/a;

    :cond_6
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->A:Lcom/qiniu/droid/shortvideo/p/k;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c;->A:Lcom/qiniu/droid/shortvideo/p/k;

    :cond_7
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->V:J

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->W:J

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->X:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->Y:Z

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method protected r()Z
    .locals 2

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->f:I

    const-string/jumbo v1, "u_tex_mask"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/c;->L:I

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/g;->r()Z

    move-result v0

    return v0
.end method
