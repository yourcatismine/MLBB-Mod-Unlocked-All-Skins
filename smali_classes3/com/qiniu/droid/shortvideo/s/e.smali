.class public Lcom/qiniu/droid/shortvideo/s/e;
.super Ljava/lang/Object;
.source "VideoMixItemExtractor.java"


# static fields
.field private static p:Ljava/lang/String; = "VideoMixItemExtractor"


# instance fields
.field private a:Landroid/graphics/SurfaceTexture;

.field private b:Landroid/view/Surface;

.field private c:I

.field private d:Lcom/qiniu/droid/shortvideo/q/b$c;

.field private e:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;

.field private f:[F

.field private g:Lcom/qiniu/droid/shortvideo/q/b;

.field private h:Landroid/media/MediaExtractor;

.field private i:Lcom/qiniu/droid/shortvideo/p/a;

.field private j:Lcom/qiniu/droid/shortvideo/p/k;

.field private k:Lcom/qiniu/droid/shortvideo/p/d;

.field private l:I

.field private m:I

.field private n:I

.field private o:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;II)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->f:[F

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/e;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    iput v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->n:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    iput v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->o:I

    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    int-to-float v3, p2

    div-float/2addr v2, v3

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    sub-int v0, p3, v0

    int-to-float v0, v0

    int-to-float v3, p3

    div-float/2addr v0, v3

    new-instance v3, Lcom/qiniu/droid/shortvideo/p/d;

    iget v4, p0, Lcom/qiniu/droid/shortvideo/s/e;->n:I

    invoke-direct {v3, v4, v1}, Lcom/qiniu/droid/shortvideo/p/d;-><init>(II)V

    iput-object v3, p0, Lcom/qiniu/droid/shortvideo/s/e;->k:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v3, v2, v0}, Lcom/qiniu/droid/shortvideo/p/d;->b(FF)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->k:Lcom/qiniu/droid/shortvideo/p/d;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/p/d;->b(Z)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->k:Lcom/qiniu/droid/shortvideo/p/d;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Lcom/qiniu/droid/shortvideo/p/d;->b(F)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->k:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/p/d;->c(Z)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->k:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0, p2, p3}, Lcom/qiniu/droid/shortvideo/p/g;->a(II)Z

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/e;->k:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {p2}, Lcom/qiniu/droid/shortvideo/p/d;->p()Z

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/e;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getVideoPath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/u/g;->f(Ljava/lang/Object;)I

    move-result p2

    iput p2, p0, Lcom/qiniu/droid/shortvideo/s/e;->l:I

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/e;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getVideoPath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/u/g;->d(Ljava/lang/Object;)I

    move-result p2

    iput p2, p0, Lcom/qiniu/droid/shortvideo/s/e;->m:I

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->b()I

    move-result p2

    iput p2, p0, Lcom/qiniu/droid/shortvideo/s/e;->c:I

    new-instance p2, Landroid/graphics/SurfaceTexture;

    iget p3, p0, Lcom/qiniu/droid/shortvideo/s/e;->c:I

    invoke-direct {p2, p3}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/s/e;->a:Landroid/graphics/SurfaceTexture;

    new-instance p2, Landroid/view/Surface;

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/s/e;->a:Landroid/graphics/SurfaceTexture;

    invoke-direct {p2, p3}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/s/e;->b:Landroid/view/Surface;

    new-instance p2, Landroid/media/MediaExtractor;

    invoke-direct {p2}, Landroid/media/MediaExtractor;-><init>()V

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/s/e;->h:Landroid/media/MediaExtractor;

    :try_start_0
    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getVideoPath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object p3, Lcom/qiniu/droid/shortvideo/s/e;->p:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "sample media extractor setDataSource error , path is : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getVideoPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private f()V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->j:Lcom/qiniu/droid/shortvideo/p/k;

    if-nez v0, :cond_2

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/k;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/k;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->j:Lcom/qiniu/droid/shortvideo/p/k;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->n:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/s/e;->o:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getVideoPath()Ljava/lang/String;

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
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->j:Lcom/qiniu/droid/shortvideo/p/k;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->l:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/s/e;->m:I

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/e;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getDisplayMode()Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/qiniu/droid/shortvideo/p/g;->a(IILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z

    goto :goto_1

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->j:Lcom/qiniu/droid/shortvideo/p/k;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->m:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/s/e;->l:I

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/e;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getDisplayMode()Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/qiniu/droid/shortvideo/p/g;->a(IILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z

    :cond_2
    :goto_1
    return-void
.end method

.method private g()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->i:Lcom/qiniu/droid/shortvideo/p/a;

    if-nez v0, :cond_0

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/a;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/a;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->i:Lcom/qiniu/droid/shortvideo/p/a;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->l:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/s/e;->m:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->i:Lcom/qiniu/droid/shortvideo/p/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    :cond_0
    return-void
.end method


# virtual methods
.method public a()I
    .locals 3

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/e;->g()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/e;->f()V

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->a:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->a:Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->f:[F

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->i:Lcom/qiniu/droid/shortvideo/p/a;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->c:I

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/e;->f:[F

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->b(I[F)I

    move-result v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->j:Lcom/qiniu/droid/shortvideo/p/k;

    invoke-virtual {v1, v0}, Lcom/qiniu/droid/shortvideo/p/k;->b(I)I

    move-result v0

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method public a(IZ)I
    .locals 3

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/s/e;->a()I

    move-result v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->k:Lcom/qiniu/droid/shortvideo/p/d;

    if-nez v1, :cond_0

    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v0, Lcom/qiniu/droid/shortvideo/s/e;->p:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "sticker is null : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/e;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getVideoPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return p1

    :cond_0
    invoke-virtual {v1, p1, v0, p2}, Lcom/qiniu/droid/shortvideo/p/d;->a(IIZ)I

    move-result p1

    return p1
.end method

.method public a(Lcom/qiniu/droid/shortvideo/q/b$c;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/e;->d:Lcom/qiniu/droid/shortvideo/q/b$c;

    return-void
.end method

.method public b()Lcom/qiniu/droid/shortvideo/q/b$c;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->d:Lcom/qiniu/droid/shortvideo/q/b$c;

    return-object v0
.end method

.method public c()V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/e;->p:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "release : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/e;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getVideoPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->a:Landroid/graphics/SurfaceTexture;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->a:Landroid/graphics/SurfaceTexture;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->b:Landroid/view/Surface;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->b:Landroid/view/Surface;

    :cond_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->h:Landroid/media/MediaExtractor;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/media/MediaExtractor;->release()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->h:Landroid/media/MediaExtractor;

    :cond_2
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->i:Lcom/qiniu/droid/shortvideo/p/a;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->i:Lcom/qiniu/droid/shortvideo/p/a;

    :cond_3
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->j:Lcom/qiniu/droid/shortvideo/p/k;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->j:Lcom/qiniu/droid/shortvideo/p/k;

    :cond_4
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->k:Lcom/qiniu/droid/shortvideo/p/d;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/d;->o()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->k:Lcom/qiniu/droid/shortvideo/p/d;

    :cond_5
    return-void
.end method

.method public d()V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/e;->p:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "start : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/e;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getVideoPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->h:Landroid/media/MediaExtractor;

    const-string/jumbo v1, "video/"

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/u/g;->b(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->h:Landroid/media/MediaExtractor;

    invoke-virtual {v1, v0}, Landroid/media/MediaExtractor;->selectTrack(I)V

    new-instance v1, Lcom/qiniu/droid/shortvideo/q/b;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/e;->h:Landroid/media/MediaExtractor;

    invoke-virtual {v2, v0}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lcom/qiniu/droid/shortvideo/q/b;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->g:Lcom/qiniu/droid/shortvideo/q/b;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->b:Landroid/view/Surface;

    invoke-virtual {v1, v0}, Lcom/qiniu/droid/shortvideo/q/b;->b(Landroid/view/Surface;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->g:Lcom/qiniu/droid/shortvideo/q/b;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->isLooping()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/q/b;->d(Z)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->g:Lcom/qiniu/droid/shortvideo/q/b;

    new-instance v1, Lcom/qiniu/droid/shortvideo/s/e$a;

    invoke-direct {v1, p0}, Lcom/qiniu/droid/shortvideo/s/e$a;-><init>(Lcom/qiniu/droid/shortvideo/s/e;)V

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$b;)V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->g:Lcom/qiniu/droid/shortvideo/q/b;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/e;->d:Lcom/qiniu/droid/shortvideo/q/b$c;

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$c;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->g:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/q/b;->d()Z

    return-void
.end method

.method public e()V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->g:Lcom/qiniu/droid/shortvideo/q/b;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/e;->p:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "stop : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/e;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getVideoPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->g:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/e;->g:Lcom/qiniu/droid/shortvideo/q/b;

    :cond_0
    return-void
.end method
