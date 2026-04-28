.class public Lcom/qiniu/droid/shortvideo/o/d;
.super Ljava/lang/Object;
.source "ViewRenderer.java"


# instance fields
.field private a:Landroid/view/View;

.field private b:Landroid/graphics/SurfaceTexture;

.field private c:Landroid/view/Surface;

.field private d:Lcom/qiniu/droid/shortvideo/p/a;

.field private e:Lcom/qiniu/droid/shortvideo/p/e;

.field private f:I

.field private g:[F

.field private h:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->g:[F

    return-void
.end method

.method private g()V
    .locals 4

    iget v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->h:I

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    new-array v2, v1, [I

    const/4 v3, 0x0

    aput v0, v2, v3

    invoke-static {v1, v2, v3}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    iput v3, p0, Lcom/qiniu/droid/shortvideo/o/d;->h:I

    :cond_0
    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/o/d;->d()Landroid/graphics/Canvas;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/d;->a:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/d;->c:Landroid/view/Surface;

    invoke-virtual {v1, v0}, Landroid/view/Surface;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method

.method public a(Landroid/view/View;II)V
    .locals 4

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/o/d;->e()V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/d;->a:Landroid/view/View;

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/a;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/a;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->d:Lcom/qiniu/droid/shortvideo/p/a;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->d:Lcom/qiniu/droid/shortvideo/p/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/e;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/e;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->e:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-virtual {v0, p2, p3}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->e:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    sget-object v3, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    invoke-virtual {v0, v1, v2, v3}, Lcom/qiniu/droid/shortvideo/p/g;->a(IILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z

    const/4 v0, 0x0

    const/16 v1, 0x1908

    invoke-static {v0, p2, p3, v1}, Lcom/qiniu/droid/shortvideo/u/d;->a(Ljava/nio/ByteBuffer;III)I

    move-result p2

    iput p2, p0, Lcom/qiniu/droid/shortvideo/o/d;->h:I

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->b()I

    move-result p2

    iput p2, p0, Lcom/qiniu/droid/shortvideo/o/d;->f:I

    new-instance p2, Landroid/graphics/SurfaceTexture;

    iget p3, p0, Lcom/qiniu/droid/shortvideo/o/d;->f:I

    invoke-direct {p2, p3}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/o/d;->b:Landroid/graphics/SurfaceTexture;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    invoke-virtual {p2, p3, p1}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    new-instance p1, Landroid/view/Surface;

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/o/d;->b:Landroid/graphics/SurfaceTexture;

    invoke-direct {p1, p2}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/d;->c:Landroid/view/Surface;

    return-void
.end method

.method public a([F)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->b:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, p1}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    return-void
.end method

.method public b()I
    .locals 8

    iget v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->f:I

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/d;->g:[F

    invoke-virtual {p0, v1}, Lcom/qiniu/droid/shortvideo/o/d;->a([F)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/d;->a:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v4

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/d;->d:Lcom/qiniu/droid/shortvideo/p/a;

    if-eqz v1, :cond_0

    iget v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->f:I

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/o/d;->g:[F

    invoke-virtual {v1, v0, v2}, Lcom/qiniu/droid/shortvideo/p/k;->b(I[F)I

    move-result v3

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/o/d;->e:Lcom/qiniu/droid/shortvideo/p/e;

    iget v6, p0, Lcom/qiniu/droid/shortvideo/o/d;->h:I

    const/4 v5, 0x0

    const/4 v7, 0x1

    invoke-virtual/range {v2 .. v7}, Lcom/qiniu/droid/shortvideo/p/e;->a(IF[FIZ)I

    move-result v0

    :cond_0
    return v0
.end method

.method public c()J
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->b:Landroid/graphics/SurfaceTexture;

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v0

    return-wide v0
.end method

.method public d()Landroid/graphics/Canvas;
    .locals 5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->c:Landroid/view/Surface;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0, v1}, Landroid/view/Surface;->lockCanvas(Landroid/graphics/Rect;)Landroid/graphics/Canvas;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->m:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "error while rendering view to gl: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "ViewRenderer"

    invoke-virtual {v2, v3, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-object v1
.end method

.method public e()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->c:Landroid/view/Surface;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->b:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    :cond_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->d:Lcom/qiniu/droid/shortvideo/p/a;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    :cond_2
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->e:Lcom/qiniu/droid/shortvideo/p/e;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    :cond_3
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->c:Landroid/view/Surface;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->b:Landroid/graphics/SurfaceTexture;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->d:Lcom/qiniu/droid/shortvideo/p/a;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->e:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/o/d;->g()V

    return-void
.end method

.method public f()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/d;->b:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    :cond_0
    return-void
.end method
