.class Lcom/qiniu/droid/shortvideo/d/b$a;
.super Landroid/os/Handler;
.source "ImageComposerPreviewer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/d/b;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/d/b;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/d/b;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/d/b$a;->a:Lcom/qiniu/droid/shortvideo/d/b;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/d/b$a;->a:Lcom/qiniu/droid/shortvideo/d/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/d/b;->d(Lcom/qiniu/droid/shortvideo/d/b;)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/d/b$a;->a:Lcom/qiniu/droid/shortvideo/d/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/d/b;->c(Lcom/qiniu/droid/shortvideo/d/b;)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/d/b$a;->a:Lcom/qiniu/droid/shortvideo/d/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/d/b;->b(Lcom/qiniu/droid/shortvideo/d/b;)V

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/d/b$a;->a:Lcom/qiniu/droid/shortvideo/d/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/d/b;->a(Lcom/qiniu/droid/shortvideo/d/b;)V

    :goto_0
    return-void
.end method
