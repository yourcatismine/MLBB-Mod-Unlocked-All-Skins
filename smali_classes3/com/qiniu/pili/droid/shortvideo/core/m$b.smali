.class Lcom/qiniu/pili/droid/shortvideo/core/m$b;
.super Ljava/lang/Object;
.source "ShortVideoEditorCore.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/core/m;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/m;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressUpdate(F)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->c(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->c(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onProgressUpdate(F)V

    :cond_0
    return-void
.end method

.method public onSaveVideoCanceled()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoEditorCore"

    const-string/jumbo v2, "save video canceled"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/core/m;Z)Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Lcom/qiniu/pili/droid/shortvideo/core/m;Z)Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->c(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->c(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoCanceled()V

    :cond_0
    return-void
.end method

.method public onSaveVideoFailed(I)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/core/m;Z)Z

    const/16 v0, 0x10

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->d(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/droid/shortvideo/s/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/d;->d()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->n(Lcom/qiniu/pili/droid/shortvideo/core/m;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "ShortVideoEditorCore"

    const-string v1, "not support multiple media codec, stop video player and transcode again!"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Lcom/qiniu/pili/droid/shortvideo/core/m;Z)Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {p1, p0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/core/m;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->c(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->c(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    :cond_1
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {p1, v1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Lcom/qiniu/pili/droid/shortvideo/core/m;Z)Z

    return-void
.end method

.method public onSaveVideoSuccess(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Lcom/qiniu/pili/droid/shortvideo/core/m;Z)Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Lcom/qiniu/pili/droid/shortvideo/core/m;Z)Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->c(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->c(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoSuccess(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
