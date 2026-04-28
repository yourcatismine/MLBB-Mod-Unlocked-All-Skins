.class public Lcom/qiniu/droid/shortvideo/d/a;
.super Ljava/lang/Object;
.source "ImageComposerCore.java"


# instance fields
.field private a:Lcom/qiniu/droid/shortvideo/j/e;

.field private b:Lcom/qiniu/droid/shortvideo/d/b;

.field private c:Lcom/qiniu/droid/shortvideo/d/c;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/l;->a(Landroid/content/Context;)V

    new-instance p1, Lcom/qiniu/droid/shortvideo/j/e;

    invoke-direct {p1}, Lcom/qiniu/droid/shortvideo/j/e;-><init>()V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/d/a;->a:Lcom/qiniu/droid/shortvideo/j/e;

    new-instance p1, Lcom/qiniu/droid/shortvideo/d/b;

    invoke-direct {p1}, Lcom/qiniu/droid/shortvideo/d/b;-><init>()V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/d/a;->b:Lcom/qiniu/droid/shortvideo/d/b;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->a:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/d/b;->a(Lcom/qiniu/droid/shortvideo/j/e;)V

    new-instance p1, Lcom/qiniu/droid/shortvideo/d/c;

    invoke-direct {p1}, Lcom/qiniu/droid/shortvideo/d/c;-><init>()V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/d/a;->c:Lcom/qiniu/droid/shortvideo/d/c;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->a:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/d/c;->a(Lcom/qiniu/droid/shortvideo/j/e;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->c:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/d/c;->a()V

    return-void
.end method

.method public a(II)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->b:Lcom/qiniu/droid/shortvideo/d/b;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/d/b;->a(II)V

    return-void
.end method

.method public a(J)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->b:Lcom/qiniu/droid/shortvideo/d/b;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/d/b;->a(J)V

    return-void
.end method

.method public a(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->b:Lcom/qiniu/droid/shortvideo/d/b;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/d/b;->a(Landroid/graphics/SurfaceTexture;)V

    return-void
.end method

.method public a(Landroid/view/Surface;Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->b:Lcom/qiniu/droid/shortvideo/d/b;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/d/b;->a(Landroid/view/Surface;Z)V

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->a:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/j/e;->a(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLPreviewListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->b:Lcom/qiniu/droid/shortvideo/d/b;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/d/b;->a(Lcom/qiniu/pili/droid/shortvideo/PLPreviewListener;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->b:Lcom/qiniu/droid/shortvideo/d/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/d/b;->e()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->c:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-virtual {v0, p1, p2, p3}, Lcom/qiniu/droid/shortvideo/d/c;->a(Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    return-void
.end method

.method public a(Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->b:Lcom/qiniu/droid/shortvideo/d/b;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/d/b;->a(Z)V

    return-void
.end method

.method public b()J
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->a:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/e;->a()J

    move-result-wide v0

    return-wide v0
.end method

.method public b(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->a:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/j/e;->b(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V

    return-void
.end method

.method public c()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->b:Lcom/qiniu/droid/shortvideo/d/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/d/b;->a()V

    return-void
.end method

.method public d()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->b:Lcom/qiniu/droid/shortvideo/d/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/d/b;->b()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->c:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/d/c;->b()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->a:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/e;->d()V

    return-void
.end method

.method public e()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->b:Lcom/qiniu/droid/shortvideo/d/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/d/b;->c()V

    return-void
.end method

.method public f()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->b:Lcom/qiniu/droid/shortvideo/d/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/d/b;->d()V

    return-void
.end method

.method public g()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/a;->b:Lcom/qiniu/droid/shortvideo/d/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/d/b;->e()V

    return-void
.end method
