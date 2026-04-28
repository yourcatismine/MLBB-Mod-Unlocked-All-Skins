.class public Lcom/qiniu/droid/shortvideo/n/d;
.super Ljava/lang/Object;
.source "EglCore.java"


# instance fields
.field private a:Lcom/qiniu/droid/shortvideo/n/c;


# direct methods
.method public constructor <init>(Ljava/lang/Object;I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/qiniu/droid/shortvideo/n/b;

    invoke-direct {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/n/b;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/n/d;->a:Lcom/qiniu/droid/shortvideo/n/c;

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/qiniu/droid/shortvideo/n/a;

    invoke-direct {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/n/a;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/n/d;->a:Lcom/qiniu/droid/shortvideo/n/c;

    :goto_0
    return-void
.end method

.method public static c()Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/qiniu/droid/shortvideo/n/b;->c()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-static {}, Lcom/qiniu/droid/shortvideo/n/a;->c()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/n/d;->a:Lcom/qiniu/droid/shortvideo/n/c;

    invoke-interface {v0}, Lcom/qiniu/droid/shortvideo/n/c;->a()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public a(II)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/n/d;->a:Lcom/qiniu/droid/shortvideo/n/c;

    invoke-interface {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/n/c;->a(II)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/n/d;->a:Lcom/qiniu/droid/shortvideo/n/c;

    invoke-interface {v0, p1}, Lcom/qiniu/droid/shortvideo/n/c;->c(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Object;J)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/n/d;->a:Lcom/qiniu/droid/shortvideo/n/c;

    invoke-interface {v0, p1, p2, p3}, Lcom/qiniu/droid/shortvideo/n/c;->a(Ljava/lang/Object;J)V

    return-void
.end method

.method public b()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/n/d;->a:Lcom/qiniu/droid/shortvideo/n/c;

    invoke-interface {v0}, Lcom/qiniu/droid/shortvideo/n/c;->b()V

    return-void
.end method

.method public b(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/n/d;->a:Lcom/qiniu/droid/shortvideo/n/c;

    invoke-interface {v0, p1}, Lcom/qiniu/droid/shortvideo/n/c;->d(Ljava/lang/Object;)V

    return-void
.end method

.method public c(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/n/d;->a:Lcom/qiniu/droid/shortvideo/n/c;

    invoke-interface {v0, p1}, Lcom/qiniu/droid/shortvideo/n/c;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public d(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/n/d;->a:Lcom/qiniu/droid/shortvideo/n/c;

    invoke-interface {v0, p1}, Lcom/qiniu/droid/shortvideo/n/c;->b(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method protected finalize()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/n/d;->a:Lcom/qiniu/droid/shortvideo/n/c;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/qiniu/droid/shortvideo/n/c;->finalize()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :catchall_0
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    throw v0
.end method
