.class Lcom/qiniu/droid/shortvideo/r/b$b;
.super Ljava/lang/Object;
.source "FilterVideoPlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/r/b;->h()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/r/b;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/r/b;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/r/b;->f(Lcom/qiniu/droid/shortvideo/r/b;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/r/b;->f(Lcom/qiniu/droid/shortvideo/r/b;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/r/b;->a(Lcom/qiniu/droid/shortvideo/r/b;Landroid/graphics/SurfaceTexture;)Landroid/graphics/SurfaceTexture;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/r/b;->g(Lcom/qiniu/droid/shortvideo/r/b;)Landroid/view/Surface;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/r/b;->g(Lcom/qiniu/droid/shortvideo/r/b;)Landroid/view/Surface;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/r/b;->a(Lcom/qiniu/droid/shortvideo/r/b;Landroid/view/Surface;)Landroid/view/Surface;

    :cond_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->b()I

    move-result v1

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/r/b;->a(Lcom/qiniu/droid/shortvideo/r/b;I)I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    new-instance v1, Landroid/graphics/SurfaceTexture;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/r/b;->h(Lcom/qiniu/droid/shortvideo/r/b;)I

    move-result v2

    invoke-direct {v1, v2}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/r/b;->a(Lcom/qiniu/droid/shortvideo/r/b;Landroid/graphics/SurfaceTexture;)Landroid/graphics/SurfaceTexture;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/r/b;->f(Lcom/qiniu/droid/shortvideo/r/b;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    new-instance v1, Landroid/view/Surface;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/r/b;->f(Lcom/qiniu/droid/shortvideo/r/b;)Landroid/graphics/SurfaceTexture;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/r/b;->a(Lcom/qiniu/droid/shortvideo/r/b;Landroid/view/Surface;)Landroid/view/Surface;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/r/b;->a(Lcom/qiniu/droid/shortvideo/r/b;Z)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/r/b;->i(Lcom/qiniu/droid/shortvideo/r/b;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/r/b;->b(Lcom/qiniu/droid/shortvideo/r/b;)Landroid/media/MediaPlayer;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/r/b;->j(Lcom/qiniu/droid/shortvideo/r/b;)V

    :cond_2
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/r/b;->k(Lcom/qiniu/droid/shortvideo/r/b;)V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$b;->a:Lcom/qiniu/droid/shortvideo/r/b;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/r/b;->b(Lcom/qiniu/droid/shortvideo/r/b;Z)Z

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
