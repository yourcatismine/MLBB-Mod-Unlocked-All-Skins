.class Lcom/qiniu/droid/shortvideo/j/a$b;
.super Ljava/lang/Object;
.source "GLThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/j/a;->a()V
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

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/a$b;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$b;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/a;->b(Lcom/qiniu/droid/shortvideo/j/a;)Lcom/qiniu/droid/shortvideo/n/f;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$b;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/a;->b(Lcom/qiniu/droid/shortvideo/j/a;)Lcom/qiniu/droid/shortvideo/n/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/f;->d()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$b;->a:Lcom/qiniu/droid/shortvideo/j/a;

    new-instance v1, Lcom/qiniu/droid/shortvideo/n/f;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/a$b;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/j/a;->a(Lcom/qiniu/droid/shortvideo/j/a;)Lcom/qiniu/droid/shortvideo/n/d;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v3}, Lcom/qiniu/droid/shortvideo/n/f;-><init>(Lcom/qiniu/droid/shortvideo/n/d;II)V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/j/a;->a(Lcom/qiniu/droid/shortvideo/j/a;Lcom/qiniu/droid/shortvideo/n/f;)Lcom/qiniu/droid/shortvideo/n/f;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$b;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/a;->b(Lcom/qiniu/droid/shortvideo/j/a;)Lcom/qiniu/droid/shortvideo/n/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/e;->a()V

    return-void
.end method
