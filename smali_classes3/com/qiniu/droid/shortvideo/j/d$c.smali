.class Lcom/qiniu/droid/shortvideo/j/d$c;
.super Ljava/lang/Object;
.source "ImageTexture.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/j/d;->c()V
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

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/d;->g(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/b;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/d;->g(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/g/a;->e()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    new-instance v1, Lcom/qiniu/droid/shortvideo/h/b;

    invoke-direct {v1}, Lcom/qiniu/droid/shortvideo/h/b;-><init>()V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/j/d;->a(Lcom/qiniu/droid/shortvideo/j/d;Lcom/qiniu/droid/shortvideo/h/b;)Lcom/qiniu/droid/shortvideo/h/b;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/d;->g(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/b;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/h/b;->a(Z)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/d;->g(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/b;

    move-result-object v0

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/j/d;->b(Lcom/qiniu/droid/shortvideo/j/d;)I

    move-result v2

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/j/d;->c(Lcom/qiniu/droid/shortvideo/j/d;)I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/h/b;->a(II)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/d;->g(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/b;

    move-result-object v0

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/j/d;->b(Lcom/qiniu/droid/shortvideo/j/d;)I

    move-result v2

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/j/d;->c(Lcom/qiniu/droid/shortvideo/j/d;)I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/g/a;->b(II)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/d;->g(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/h/b;->b()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/d;->g(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/b;

    move-result-object v0

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/j/d;->d(Lcom/qiniu/droid/shortvideo/j/d;)I

    move-result v2

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/g/a;->b(IZ)I

    move-result v0

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/j/d;->f(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/a;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/j/d;->f(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/g/a;->e()V

    :cond_1
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    new-instance v3, Lcom/qiniu/droid/shortvideo/h/a;

    invoke-direct {v3}, Lcom/qiniu/droid/shortvideo/h/a;-><init>()V

    invoke-static {v2, v3}, Lcom/qiniu/droid/shortvideo/j/d;->a(Lcom/qiniu/droid/shortvideo/j/d;Lcom/qiniu/droid/shortvideo/h/a;)Lcom/qiniu/droid/shortvideo/h/a;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/j/d;->f(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/a;

    move-result-object v2

    sget-object v3, Lcom/qiniu/droid/shortvideo/f/b$a;->b:Lcom/qiniu/droid/shortvideo/f/b$a;

    invoke-virtual {v2, v3}, Lcom/qiniu/droid/shortvideo/h/a;->a(Lcom/qiniu/droid/shortvideo/f/b$a;)V

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/j/d;->f(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/a;

    move-result-object v2

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/j/d;->i(Lcom/qiniu/droid/shortvideo/j/d;)I

    move-result v3

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/j/d;->j(Lcom/qiniu/droid/shortvideo/j/d;)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/droid/shortvideo/h/a;->a(II)V

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/j/d;->f(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/a;

    move-result-object v2

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/j/d;->i(Lcom/qiniu/droid/shortvideo/j/d;)I

    move-result v3

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/j/d;->j(Lcom/qiniu/droid/shortvideo/j/d;)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/droid/shortvideo/g/a;->b(II)V

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/j/d;->f(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/a;

    move-result-object v2

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/j/d;->b(Lcom/qiniu/droid/shortvideo/j/d;)I

    move-result v3

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/j/d;->c(Lcom/qiniu/droid/shortvideo/j/d;)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/droid/shortvideo/h/a;->c(II)V

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/j/d;->f(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/h/a;->b()V

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/d$c;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/j/d;->f(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/a;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Lcom/qiniu/droid/shortvideo/g/a;->b(IZ)I

    move-result v0

    invoke-static {v2, v0}, Lcom/qiniu/droid/shortvideo/j/d;->a(Lcom/qiniu/droid/shortvideo/j/d;I)I

    invoke-static {}, Landroid/opengl/GLES20;->glFlush()V

    return-void
.end method
