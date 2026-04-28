.class public Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;
.super Ljava/lang/Object;
.source "PLImageComposer.java"


# instance fields
.field private mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/droid/shortvideo/d/a;

    invoke-direct {v0, p1}, Lcom/qiniu/droid/shortvideo/d/a;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;->mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;

    return-void
.end method


# virtual methods
.method public addItem(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;->mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/d/a;->a(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V

    return-void
.end method

.method public cancelSave()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;->mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/d/a;->a()V

    return-void
.end method

.method public getDurationMs()J
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;->mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/d/a;->b()J

    move-result-wide v0

    return-wide v0
.end method

.method public pausePreview()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;->mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/d/a;->c()V

    return-void
.end method

.method public release()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;->mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/d/a;->d()V

    return-void
.end method

.method public removeItem(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;->mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/d/a;->b(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V

    return-void
.end method

.method public resumePreview()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;->mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/d/a;->e()V

    return-void
.end method

.method public save(Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;->mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;

    invoke-virtual {v0, p1, p2, p3}, Lcom/qiniu/droid/shortvideo/d/a;->a(Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    return-void
.end method

.method public seekPreview(J)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;->mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/d/a;->a(J)V

    return-void
.end method

.method public setPreviewListener(Lcom/qiniu/pili/droid/shortvideo/PLPreviewListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;->mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/d/a;->a(Lcom/qiniu/pili/droid/shortvideo/PLPreviewListener;)V

    return-void
.end method

.method public setPreviewLoop(Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;->mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/d/a;->a(Z)V

    return-void
.end method

.method public setPreviewSize(II)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;->mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/d/a;->a(II)V

    return-void
.end method

.method public setPreviewSurface(Landroid/view/Surface;Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;->mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/d/a;->a(Landroid/view/Surface;Z)V

    return-void
.end method

.method public setPreviewTexture(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;->mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/d/a;->a(Landroid/graphics/SurfaceTexture;)V

    return-void
.end method

.method public startPreview()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;->mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/d/a;->f()V

    return-void
.end method

.method public stopPreview()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLImageComposer;->mImageComposerCore:Lcom/qiniu/droid/shortvideo/d/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/d/a;->g()V

    return-void
.end method
