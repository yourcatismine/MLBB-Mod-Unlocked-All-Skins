.class Lcom/qiniu/pili/droid/shortvideo/core/n$b;
.super Ljava/lang/Object;
.source "ShortVideoMixRecorderCore.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/core/n;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/n;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/n$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressUpdate(F)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float p1, p1, v0

    const/4 v0, 0x0

    add-float/2addr p1, v0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/n;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/n;->a(Lcom/qiniu/pili/droid/shortvideo/core/n;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onProgressUpdate(F)V

    return-void
.end method

.method public onSaveVideoCanceled()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/n;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/n;->a(Lcom/qiniu/pili/droid/shortvideo/core/n;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoCanceled()V

    return-void
.end method

.method public onSaveVideoFailed(I)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/n;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/n;->a(Lcom/qiniu/pili/droid/shortvideo/core/n;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    return-void
.end method

.method public onSaveVideoSuccess(Ljava/lang/String;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSaveVideoSuccess : mix save success , the camera video path is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoMixRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/n$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/n;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/n;->a(Lcom/qiniu/pili/droid/shortvideo/core/n;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoSuccess(Ljava/lang/String;)V

    return-void
.end method
