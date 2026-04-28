.class Lcom/qiniu/droid/shortvideo/r/b$c;
.super Ljava/lang/Object;
.source "FilterVideoPlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/r/b;->i()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/r/b;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/r/b;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b$c;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$c;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/r/b;->c(Lcom/qiniu/droid/shortvideo/r/b;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$c;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/r/b;->d(Lcom/qiniu/droid/shortvideo/r/b;)Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$c;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/r/b;->d(Lcom/qiniu/droid/shortvideo/r/b;)Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceDestroy()V

    :cond_0
    return-void
.end method
