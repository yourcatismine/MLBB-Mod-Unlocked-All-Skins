.class public abstract Lcom/qiniu/droid/shortvideo/u/l;
.super Ljava/lang/Object;
.source "WorkThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private volatile a:Z

.field private volatile b:Z

.field private c:Ljava/lang/Thread;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/u/l;->a:Z

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/u/l;->b:Z

    return-void
.end method


# virtual methods
.method protected a()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/u/l;->b:Z

    return v0
.end method

.method public b()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/u/l;->a:Z

    return v0
.end method

.method protected abstract c()Ljava/lang/String;
.end method

.method protected c(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/u/l;->b:Z

    return-void
.end method

.method public d()Z
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->d:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "start +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/u/l;->a:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->d:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v2

    const-string v3, "already started !"

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/u/l;->a:Z

    invoke-virtual {p0, v1}, Lcom/qiniu/droid/shortvideo/u/l;->c(Z)V

    new-instance v1, Ljava/lang/Thread;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/u/l;->c:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->d:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "start -"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public e()Z
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->d:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "stop +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/u/l;->a:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->d:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v2

    const-string v3, "already stopped !"

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/qiniu/droid/shortvideo/u/l;->c(Z)V

    iput-boolean v1, p0, Lcom/qiniu/droid/shortvideo/u/l;->a:Z

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->d:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->c()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "stop -"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method
