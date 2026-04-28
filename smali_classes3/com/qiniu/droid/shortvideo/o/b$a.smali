.class Lcom/qiniu/droid/shortvideo/o/b$a;
.super Ljava/lang/Object;
.source "PreviewRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/o/b;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/o/b;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/o/b;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/b$a;->a:Lcom/qiniu/droid/shortvideo/o/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b$a;->a:Lcom/qiniu/droid/shortvideo/o/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/o/b;->a(Lcom/qiniu/droid/shortvideo/o/b;)Lcom/qiniu/pili/droid/beauty/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/beauty/a;->b()V

    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b$a;->a:Lcom/qiniu/droid/shortvideo/o/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/o/b;->b(Lcom/qiniu/droid/shortvideo/o/b;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b$a;->a:Lcom/qiniu/droid/shortvideo/o/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/o/b;->b(Lcom/qiniu/droid/shortvideo/o/b;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b$a;->a:Lcom/qiniu/droid/shortvideo/o/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/o/b;->c(Lcom/qiniu/droid/shortvideo/o/b;)Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/o/b$a;->a:Lcom/qiniu/droid/shortvideo/o/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/o/b;->c(Lcom/qiniu/droid/shortvideo/o/b;)Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceDestroy()V

    :cond_1
    return-void
.end method
