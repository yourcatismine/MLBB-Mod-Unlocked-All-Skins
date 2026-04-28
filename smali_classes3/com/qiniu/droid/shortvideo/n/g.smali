.class public Lcom/qiniu/droid/shortvideo/n/g;
.super Lcom/qiniu/droid/shortvideo/n/e;
.source "WindowSurface.java"


# instance fields
.field private c:Landroid/view/Surface;

.field private d:Z


# direct methods
.method public constructor <init>(Lcom/qiniu/droid/shortvideo/n/d;Landroid/graphics/SurfaceTexture;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/n/e;-><init>(Lcom/qiniu/droid/shortvideo/n/d;)V

    invoke-virtual {p0, p2}, Lcom/qiniu/droid/shortvideo/n/e;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Lcom/qiniu/droid/shortvideo/n/d;Landroid/view/Surface;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/n/e;-><init>(Lcom/qiniu/droid/shortvideo/n/d;)V

    invoke-virtual {p0, p2}, Lcom/qiniu/droid/shortvideo/n/e;->a(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/n/g;->c:Landroid/view/Surface;

    iput-boolean p3, p0, Lcom/qiniu/droid/shortvideo/n/g;->d:Z

    return-void
.end method


# virtual methods
.method public d()V
    .locals 2

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/n/e;->b()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/n/g;->c:Landroid/view/Surface;

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/qiniu/droid/shortvideo/n/g;->d:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/n/g;->c:Landroid/view/Surface;

    :cond_1
    return-void
.end method
