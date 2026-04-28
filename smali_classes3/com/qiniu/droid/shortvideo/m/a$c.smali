.class Lcom/qiniu/droid/shortvideo/m/a$c;
.super Ljava/lang/Object;
.source "GLContextWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/m/a;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/m/a;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/m/a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->b(Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/n/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/e;->a()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->g(Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/p/a;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->g(Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/p/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/m/a;->a(Lcom/qiniu/droid/shortvideo/m/a;Lcom/qiniu/droid/shortvideo/p/a;)Lcom/qiniu/droid/shortvideo/p/a;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->f(Lcom/qiniu/droid/shortvideo/m/a;)Landroid/view/Surface;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->f(Lcom/qiniu/droid/shortvideo/m/a;)Landroid/view/Surface;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/m/a;->a(Lcom/qiniu/droid/shortvideo/m/a;Landroid/view/Surface;)Landroid/view/Surface;

    :cond_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->e(Lcom/qiniu/droid/shortvideo/m/a;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->e(Lcom/qiniu/droid/shortvideo/m/a;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/m/a;->a(Lcom/qiniu/droid/shortvideo/m/a;Landroid/graphics/SurfaceTexture;)Landroid/graphics/SurfaceTexture;

    :cond_2
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->c(Lcom/qiniu/droid/shortvideo/m/a;)I

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    new-array v2, v0, [I

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/m/a;->c(Lcom/qiniu/droid/shortvideo/m/a;)I

    move-result v3

    const/4 v4, 0x0

    aput v3, v2, v4

    invoke-static {v0, v2, v4}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0, v4}, Lcom/qiniu/droid/shortvideo/m/a;->a(Lcom/qiniu/droid/shortvideo/m/a;I)I

    :cond_3
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->b(Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/n/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/g;->d()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/m/a;->a(Lcom/qiniu/droid/shortvideo/m/a;Lcom/qiniu/droid/shortvideo/n/g;)Lcom/qiniu/droid/shortvideo/n/g;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->a(Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/n/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/d;->b()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$c;->a:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/m/a;->a(Lcom/qiniu/droid/shortvideo/m/a;Lcom/qiniu/droid/shortvideo/n/d;)Lcom/qiniu/droid/shortvideo/n/d;

    return-void
.end method
