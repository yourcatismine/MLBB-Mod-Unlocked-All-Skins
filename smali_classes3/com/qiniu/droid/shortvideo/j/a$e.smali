.class Lcom/qiniu/droid/shortvideo/j/a$e;
.super Ljava/lang/Object;
.source "GLThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/j/a;->d()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/j/a;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/j/a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/a$e;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$e;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/a;->b(Lcom/qiniu/droid/shortvideo/j/a;)Lcom/qiniu/droid/shortvideo/n/f;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$e;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/a;->b(Lcom/qiniu/droid/shortvideo/j/a;)Lcom/qiniu/droid/shortvideo/n/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/f;->d()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$e;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/j/a;->a(Lcom/qiniu/droid/shortvideo/j/a;Lcom/qiniu/droid/shortvideo/n/f;)Lcom/qiniu/droid/shortvideo/n/f;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$e;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/a;->c(Lcom/qiniu/droid/shortvideo/j/a;)Lcom/qiniu/droid/shortvideo/n/g;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$e;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/a;->c(Lcom/qiniu/droid/shortvideo/j/a;)Lcom/qiniu/droid/shortvideo/n/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/g;->d()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$e;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/j/a;->a(Lcom/qiniu/droid/shortvideo/j/a;Lcom/qiniu/droid/shortvideo/n/g;)Lcom/qiniu/droid/shortvideo/n/g;

    :cond_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$e;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/a;->a(Lcom/qiniu/droid/shortvideo/j/a;)Lcom/qiniu/droid/shortvideo/n/d;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$e;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/a;->a(Lcom/qiniu/droid/shortvideo/j/a;)Lcom/qiniu/droid/shortvideo/n/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/d;->b()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$e;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/j/a;->a(Lcom/qiniu/droid/shortvideo/j/a;Lcom/qiniu/droid/shortvideo/n/d;)Lcom/qiniu/droid/shortvideo/n/d;

    :cond_2
    return-void
.end method
