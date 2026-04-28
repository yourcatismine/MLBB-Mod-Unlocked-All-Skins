.class Lcom/qiniu/pili/droid/shortvideo/core/m$d;
.super Ljava/lang/Object;
.source "ShortVideoEditorCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/shortvideo/core/m;->p()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/core/m$e;

.field final synthetic b:Lcom/qiniu/pili/droid/shortvideo/core/m;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/m;Lcom/qiniu/pili/droid/shortvideo/core/m$e;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/m;

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$d;->a:Lcom/qiniu/pili/droid/shortvideo/core/m$e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$d;->a:Lcom/qiniu/pili/droid/shortvideo/core/m$e;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->i(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/droid/shortvideo/r/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/r/b;->a()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/m$e;->a(J)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    :goto_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$d;->a:Lcom/qiniu/pili/droid/shortvideo/core/m$e;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/m$e;->a()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
