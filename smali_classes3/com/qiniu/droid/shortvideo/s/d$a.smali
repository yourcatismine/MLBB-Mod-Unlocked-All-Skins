.class Lcom/qiniu/droid/shortvideo/s/d$a;
.super Ljava/lang/Object;
.source "VideoFilterManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/s/d;->a(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Z

.field final synthetic c:Lcom/qiniu/droid/shortvideo/s/d;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/s/d;Ljava/lang/String;Z)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->a:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/droid/shortvideo/s/d;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->a:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v1, v0}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/droid/shortvideo/s/d;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    iget-boolean v1, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->b:Z

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/droid/shortvideo/s/d;Z)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/d;->e(Lcom/qiniu/droid/shortvideo/s/d;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    new-instance v1, Lcom/qiniu/droid/shortvideo/l/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/d;->g(Lcom/qiniu/droid/shortvideo/s/d;)Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "filters/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/filter.png"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-direct {v1, v2, v3, v4}, Lcom/qiniu/droid/shortvideo/l/a;-><init>(Landroid/content/Context;Ljava/lang/String;Z)V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/droid/shortvideo/l/a;)Lcom/qiniu/droid/shortvideo/l/a;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    new-instance v1, Lcom/qiniu/droid/shortvideo/l/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/d;->g(Lcom/qiniu/droid/shortvideo/s/d;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->a:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lcom/qiniu/droid/shortvideo/l/a;-><init>(Landroid/content/Context;Ljava/lang/String;Z)V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/droid/shortvideo/l/a;)Lcom/qiniu/droid/shortvideo/l/a;

    :goto_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/d;->f(Lcom/qiniu/droid/shortvideo/s/d;)Lcom/qiniu/droid/shortvideo/l/a;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/s/d;->h(Lcom/qiniu/droid/shortvideo/s/d;)I

    move-result v1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/s/d;->i(Lcom/qiniu/droid/shortvideo/s/d;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/d;->f(Lcom/qiniu/droid/shortvideo/s/d;)Lcom/qiniu/droid/shortvideo/l/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/l/a;->p()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->j:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "VideoFilterManager"

    const-string/jumbo v2, "setFilter failed, filter processor setup failed!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$a;->c:Lcom/qiniu/droid/shortvideo/s/d;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/droid/shortvideo/l/a;)Lcom/qiniu/droid/shortvideo/l/a;

    :cond_1
    return-void
.end method
