.class Lcom/qiniu/droid/shortvideo/j/d$b;
.super Ljava/lang/Object;
.source "ImageTexture.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/j/d;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/j/d;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/j/d;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/d$b;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [I

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/d$b;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/j/d;->d(Lcom/qiniu/droid/shortvideo/j/d;)I

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    invoke-static {v0, v1, v3}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/d$b;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/d;->f(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/a;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/d$b;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/d;->f(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/g/a;->e()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/d$b;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/d;->g(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/b;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/d$b;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/d;->g(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/g/a;->e()V

    :cond_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/d$b;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/d;->h(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/j/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/a;->d()V

    return-void
.end method
