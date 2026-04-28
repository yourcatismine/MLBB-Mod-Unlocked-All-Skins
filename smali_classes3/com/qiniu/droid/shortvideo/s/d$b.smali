.class Lcom/qiniu/droid/shortvideo/s/d$b;
.super Ljava/lang/Object;
.source "VideoFilterManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/s/d;->a(Ljava/lang/String;Ljava/lang/String;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:I

.field final synthetic d:I

.field final synthetic e:Lcom/qiniu/droid/shortvideo/s/d;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/s/d;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->e:Lcom/qiniu/droid/shortvideo/s/d;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->b:Ljava/lang/String;

    iput p4, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->c:I

    iput p5, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->e:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/d;->j(Lcom/qiniu/droid/shortvideo/s/d;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->a:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->b:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->e:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v1, v0}, Lcom/qiniu/droid/shortvideo/s/d;->b(Lcom/qiniu/droid/shortvideo/s/d;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->e:Lcom/qiniu/droid/shortvideo/s/d;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/s/d;->c(Lcom/qiniu/droid/shortvideo/s/d;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->e:Lcom/qiniu/droid/shortvideo/s/d;

    new-instance v1, Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/d;->k(Lcom/qiniu/droid/shortvideo/s/d;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->e:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/s/d;->l(Lcom/qiniu/droid/shortvideo/s/d;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/p/c;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/droid/shortvideo/p/c;)Lcom/qiniu/droid/shortvideo/p/c;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->e:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/d;->b(Lcom/qiniu/droid/shortvideo/s/d;)Lcom/qiniu/droid/shortvideo/p/c;

    move-result-object v0

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->c:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->d:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/g;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->e:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/d;->b(Lcom/qiniu/droid/shortvideo/s/d;)Lcom/qiniu/droid/shortvideo/p/c;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->e:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/s/d;->h(Lcom/qiniu/droid/shortvideo/s/d;)I

    move-result v1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/d$b;->e:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/s/d;->i(Lcom/qiniu/droid/shortvideo/s/d;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/c;->b(II)Z

    :cond_0
    return-void
.end method
