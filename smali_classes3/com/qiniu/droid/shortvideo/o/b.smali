.class public Lcom/qiniu/droid/shortvideo/o/b;
.super Ljava/lang/Object;
.source "PreviewRenderer.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# instance fields
.field private a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/opengl/GLSurfaceView;",
            ">;"
        }
    .end annotation
.end field

.field private b:Lcom/qiniu/pili/droid/beauty/a;

.field private c:Lcom/qiniu/droid/shortvideo/p/k;

.field private d:Lcom/qiniu/droid/shortvideo/p/a;

.field private e:Lcom/qiniu/droid/shortvideo/p/g;

.field private f:Lcom/qiniu/droid/shortvideo/p/i;

.field private g:Landroid/graphics/SurfaceTexture;

.field private h:I

.field private i:I

.field private j:I

.field private k:I

.field private l:I

.field private m:[F

.field private n:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

.field private o:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

.field private volatile p:Z

.field private volatile q:Z


# direct methods
.method public constructor <init>(Landroid/opengl/GLSurfaceView;Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/g;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/g;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->e:Lcom/qiniu/droid/shortvideo/p/g;

    const/16 v0, 0x10

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->m:[F

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->a:Ljava/lang/ref/WeakReference;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/opengl/GLSurfaceView;->setEGLContextClientVersion(I)V

    invoke-virtual {p1, p0}, Landroid/opengl/GLSurfaceView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/opengl/GLSurfaceView;->setRenderMode(I)V

    new-instance v0, Lcom/qiniu/pili/droid/beauty/a;

    invoke-virtual {p1}, Landroid/opengl/GLSurfaceView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Lcom/qiniu/pili/droid/beauty/a;-><init>(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->b:Lcom/qiniu/pili/droid/beauty/a;

    iput-object p3, p0, Lcom/qiniu/droid/shortvideo/o/b;->o:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/o/b;)Lcom/qiniu/pili/droid/beauty/a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/o/b;->b:Lcom/qiniu/pili/droid/beauty/a;

    return-object p0
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/o/b;)Landroid/graphics/SurfaceTexture;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/o/b;->g:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/o/b;)Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/o/b;->n:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    return-object p0
.end method


# virtual methods
.method public a()Landroid/graphics/SurfaceTexture;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->g:Landroid/graphics/SurfaceTexture;

    return-object v0
.end method

.method public a(FF)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->e:Lcom/qiniu/droid/shortvideo/p/g;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/p/g;->a(FF)V

    return-void
.end method

.method public a(I)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->e:Lcom/qiniu/droid/shortvideo/p/g;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/p/g;->a(F)V

    return-void
.end method

.method public a(IIII)V
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->h:I

    iput p2, p0, Lcom/qiniu/droid/shortvideo/o/b;->i:I

    iput p3, p0, Lcom/qiniu/droid/shortvideo/o/b;->j:I

    iput p4, p0, Lcom/qiniu/droid/shortvideo/o/b;->k:I

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/opengl/GLSurfaceView;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/opengl/GLSurfaceView;->requestRender()V

    :cond_0
    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->b:Lcom/qiniu/pili/droid/beauty/a;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/beauty/a;->a(Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;)V

    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    return-void
.end method

.method public final a(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->n:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    return-void
.end method

.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->p:Z

    return-void
.end method

.method public b()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/opengl/GLSurfaceView;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/qiniu/droid/shortvideo/o/b$a;

    invoke-direct {v1, p0}, Lcom/qiniu/droid/shortvideo/o/b$a;-><init>(Lcom/qiniu/droid/shortvideo/o/b;)V

    invoke-virtual {v0, v1}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->onPause()V

    :cond_0
    return-void
.end method

.method public b(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->q:Z

    return-void
.end method

.method public c()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/opengl/GLSurfaceView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->onResume()V

    :cond_0
    return-void
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 10

    const-string p1, "PreviewRenderer"

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->g:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->g:Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/b;->m:[F

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->g:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v8

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->m:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onDrawFrame: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->d:Lcom/qiniu/droid/shortvideo/p/a;

    if-nez v0, :cond_1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->j:I

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/qiniu/droid/shortvideo/o/b;->k:I

    if-eqz v1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->e:Lcom/qiniu/droid/shortvideo/p/g;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/o/b;->o:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    invoke-virtual {p1, v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/g;->a(IILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z

    new-instance p1, Lcom/qiniu/droid/shortvideo/p/a;

    invoke-direct {p1}, Lcom/qiniu/droid/shortvideo/p/a;-><init>()V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->d:Lcom/qiniu/droid/shortvideo/p/a;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->d:Lcom/qiniu/droid/shortvideo/p/a;

    iget v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->j:I

    iget v1, p0, Lcom/qiniu/droid/shortvideo/o/b;->k:I

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    new-instance p1, Lcom/qiniu/droid/shortvideo/p/k;

    invoke-direct {p1}, Lcom/qiniu/droid/shortvideo/p/k;-><init>()V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->c:Lcom/qiniu/droid/shortvideo/p/k;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->c:Lcom/qiniu/droid/shortvideo/p/k;

    iget v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->j:I

    iget v1, p0, Lcom/qiniu/droid/shortvideo/o/b;->k:I

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->m:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "waiting for first render() to set texture size"

    invoke-virtual {v0, p1, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    :goto_0
    iget-boolean p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->p:Z

    if-eqz p1, :cond_3

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/b;->n:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz v1, :cond_2

    iget v2, p0, Lcom/qiniu/droid/shortvideo/o/b;->l:I

    iget v3, p0, Lcom/qiniu/droid/shortvideo/o/b;->h:I

    iget v4, p0, Lcom/qiniu/droid/shortvideo/o/b;->i:I

    iget-object v7, p0, Lcom/qiniu/droid/shortvideo/o/b;->m:[F

    move-wide v5, v8

    invoke-interface/range {v1 .. v7}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onDrawFrame(IIIJ[F)I

    move-result p1

    goto :goto_2

    :cond_2
    const/4 p1, 0x0

    goto :goto_2

    :cond_3
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->b:Lcom/qiniu/pili/droid/beauty/a;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/beauty/a;->a()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/b;->b:Lcom/qiniu/pili/droid/beauty/a;

    iget v2, p0, Lcom/qiniu/droid/shortvideo/o/b;->l:I

    iget v3, p0, Lcom/qiniu/droid/shortvideo/o/b;->h:I

    iget v4, p0, Lcom/qiniu/droid/shortvideo/o/b;->i:I

    iget-object v7, p0, Lcom/qiniu/droid/shortvideo/o/b;->m:[F

    move-wide v5, v8

    invoke-virtual/range {v1 .. v7}, Lcom/qiniu/pili/droid/beauty/a;->onDrawFrame(IIIJ[F)I

    move-result p1

    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->c:Lcom/qiniu/droid/shortvideo/p/k;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/b;->m:[F

    invoke-virtual {v0, p1, v1}, Lcom/qiniu/droid/shortvideo/p/k;->b(I[F)I

    move-result p1

    goto :goto_1

    :cond_4
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->d:Lcom/qiniu/droid/shortvideo/p/a;

    iget v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->l:I

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/b;->m:[F

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/p/k;->b(I[F)I

    move-result p1

    :goto_1
    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->q:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->f:Lcom/qiniu/droid/shortvideo/p/i;

    if-nez v0, :cond_5

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/i;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/i;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->f:Lcom/qiniu/droid/shortvideo/p/i;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/o/b;->h:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/o/b;->i:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->f:Lcom/qiniu/droid/shortvideo/p/i;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    :cond_5
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->f:Lcom/qiniu/droid/shortvideo/p/i;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/p/k;->b(I)I

    move-result p1

    :cond_6
    move v2, p1

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/o/b;->n:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz v1, :cond_7

    iget v3, p0, Lcom/qiniu/droid/shortvideo/o/b;->j:I

    iget v4, p0, Lcom/qiniu/droid/shortvideo/o/b;->k:I

    sget-object v7, Lcom/qiniu/droid/shortvideo/u/d;->g:[F

    move-wide v5, v8

    invoke-interface/range {v1 .. v7}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onDrawFrame(IIIJ[F)I

    move-result p1

    goto :goto_2

    :cond_7
    move p1, v2

    :goto_2
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b;->e:Lcom/qiniu/droid/shortvideo/p/g;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/p/g;->a(I)V

    return-void

    :catch_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->m:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "update surface texture failed !!!"

    invoke-virtual {v0, p1, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->m:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSurfaceChanged width:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " height:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PreviewRenderer"

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->b:Lcom/qiniu/pili/droid/beauty/a;

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/pili/droid/beauty/a;->onSurfaceChanged(II)V

    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->e:Lcom/qiniu/droid/shortvideo/p/g;

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/p/g;->a(II)Z

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->n:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz p1, :cond_0

    invoke-interface {p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceChanged(II)V

    :cond_0
    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 1

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->m:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "PreviewRenderer"

    const-string v0, "onSurfaceCreated"

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->b:Lcom/qiniu/pili/droid/beauty/a;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/beauty/a;->onSurfaceCreated()V

    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    const/4 p1, 0x0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->j:I

    iput p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->k:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->d:Lcom/qiniu/droid/shortvideo/p/a;

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->c:Lcom/qiniu/droid/shortvideo/p/k;

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->f:Lcom/qiniu/droid/shortvideo/p/i;

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->b()I

    move-result p1

    iput p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->l:I

    new-instance p1, Landroid/graphics/SurfaceTexture;

    iget p2, p0, Lcom/qiniu/droid/shortvideo/o/b;->l:I

    invoke-direct {p1, p2}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->g:Landroid/graphics/SurfaceTexture;

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b;->n:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceCreated()V

    :cond_0
    return-void
.end method
