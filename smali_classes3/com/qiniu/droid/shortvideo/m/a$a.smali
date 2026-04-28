.class Lcom/qiniu/droid/shortvideo/m/a$a;
.super Ljava/lang/Object;
.source "GLContextWindow.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/m/a;->a(Ljava/lang/Object;Landroid/view/Surface;ZII)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/Object;

.field final synthetic b:Landroid/view/Surface;

.field final synthetic c:Z

.field final synthetic d:I

.field final synthetic e:I

.field final synthetic f:Lcom/qiniu/droid/shortvideo/m/a;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/m/a;Ljava/lang/Object;Landroid/view/Surface;ZII)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->f:Lcom/qiniu/droid/shortvideo/m/a;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->a:Ljava/lang/Object;

    iput-object p3, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->b:Landroid/view/Surface;

    iput-boolean p4, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->c:Z

    iput p5, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->d:I

    iput p6, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Boolean;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->f:Lcom/qiniu/droid/shortvideo/m/a;

    new-instance v1, Lcom/qiniu/droid/shortvideo/n/d;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->a:Ljava/lang/Object;

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/n/d;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/m/a;->a(Lcom/qiniu/droid/shortvideo/m/a;Lcom/qiniu/droid/shortvideo/n/d;)Lcom/qiniu/droid/shortvideo/n/d;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->f:Lcom/qiniu/droid/shortvideo/m/a;

    new-instance v1, Lcom/qiniu/droid/shortvideo/n/g;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->f:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/m/a;->a(Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/n/d;

    move-result-object v2

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->b:Landroid/view/Surface;

    iget-boolean v5, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->c:Z

    invoke-direct {v1, v2, v4, v5}, Lcom/qiniu/droid/shortvideo/n/g;-><init>(Lcom/qiniu/droid/shortvideo/n/d;Landroid/view/Surface;Z)V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/m/a;->a(Lcom/qiniu/droid/shortvideo/m/a;Lcom/qiniu/droid/shortvideo/n/g;)Lcom/qiniu/droid/shortvideo/n/g;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->f:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->b(Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/n/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/e;->a()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->f:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->d(Lcom/qiniu/droid/shortvideo/m/a;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/m/a;->a(Lcom/qiniu/droid/shortvideo/m/a;I)I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->f:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->c(Lcom/qiniu/droid/shortvideo/m/a;)I

    move-result v0

    if-gtz v0, :cond_0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->f:Lcom/qiniu/droid/shortvideo/m/a;

    new-instance v1, Landroid/graphics/SurfaceTexture;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->f:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/m/a;->c(Lcom/qiniu/droid/shortvideo/m/a;)I

    move-result v2

    invoke-direct {v1, v2}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/m/a;->a(Lcom/qiniu/droid/shortvideo/m/a;Landroid/graphics/SurfaceTexture;)Landroid/graphics/SurfaceTexture;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->f:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->e(Lcom/qiniu/droid/shortvideo/m/a;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    iget v1, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->d:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->e:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->f:Lcom/qiniu/droid/shortvideo/m/a;

    new-instance v1, Landroid/view/Surface;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->f:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/m/a;->e(Lcom/qiniu/droid/shortvideo/m/a;)Landroid/graphics/SurfaceTexture;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/m/a;->a(Lcom/qiniu/droid/shortvideo/m/a;Landroid/view/Surface;)Landroid/view/Surface;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->f:Lcom/qiniu/droid/shortvideo/m/a;

    new-instance v1, Lcom/qiniu/droid/shortvideo/p/a;

    invoke-direct {v1}, Lcom/qiniu/droid/shortvideo/p/a;-><init>()V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/m/a;->a(Lcom/qiniu/droid/shortvideo/m/a;Lcom/qiniu/droid/shortvideo/p/a;)Lcom/qiniu/droid/shortvideo/p/a;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->f:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->g(Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/p/a;

    move-result-object v0

    iget v1, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->d:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->e:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$a;->f:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->g(Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/p/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/m/a$a;->call()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
