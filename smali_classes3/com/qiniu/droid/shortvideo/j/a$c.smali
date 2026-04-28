.class Lcom/qiniu/droid/shortvideo/j/a$c;
.super Ljava/lang/Object;
.source "GLThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/j/a;->a(Landroid/view/Surface;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/view/Surface;

.field final synthetic b:Z

.field final synthetic c:Lcom/qiniu/droid/shortvideo/j/a;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/j/a;Landroid/view/Surface;Z)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/a$c;->c:Lcom/qiniu/droid/shortvideo/j/a;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/j/a$c;->a:Landroid/view/Surface;

    iput-boolean p3, p0, Lcom/qiniu/droid/shortvideo/j/a$c;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$c;->c:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/a;->c(Lcom/qiniu/droid/shortvideo/j/a;)Lcom/qiniu/droid/shortvideo/n/g;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$c;->c:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/a;->c(Lcom/qiniu/droid/shortvideo/j/a;)Lcom/qiniu/droid/shortvideo/n/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/g;->d()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$c;->c:Lcom/qiniu/droid/shortvideo/j/a;

    new-instance v1, Lcom/qiniu/droid/shortvideo/n/g;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/a$c;->c:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/j/a;->a(Lcom/qiniu/droid/shortvideo/j/a;)Lcom/qiniu/droid/shortvideo/n/d;

    move-result-object v2

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/j/a$c;->a:Landroid/view/Surface;

    iget-boolean v4, p0, Lcom/qiniu/droid/shortvideo/j/a$c;->b:Z

    invoke-direct {v1, v2, v3, v4}, Lcom/qiniu/droid/shortvideo/n/g;-><init>(Lcom/qiniu/droid/shortvideo/n/d;Landroid/view/Surface;Z)V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/j/a;->a(Lcom/qiniu/droid/shortvideo/j/a;Lcom/qiniu/droid/shortvideo/n/g;)Lcom/qiniu/droid/shortvideo/n/g;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$c;->c:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/a;->c(Lcom/qiniu/droid/shortvideo/j/a;)Lcom/qiniu/droid/shortvideo/n/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/e;->a()V

    return-void
.end method
