.class public Lcom/ss/bytertc/base/media/RTCSurfaceHelper;
.super Ljava/lang/Object;
.source "RTCSurfaceHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;,
        Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceViewListener;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static registerSurfaceCallback(Ljava/lang/Object;J)Ljava/lang/Object;
    .locals 2

    instance-of v0, p0, Landroid/view/SurfaceView;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/view/SurfaceView;

    new-instance v0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceViewListener;

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-direct {v0, v1, p1, p2}, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceViewListener;-><init>(Landroid/view/Surface;J)V

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p0

    invoke-interface {p0, v0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    return-object v0

    :cond_0
    instance-of v0, p0, Landroid/view/TextureView;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/view/TextureView;

    new-instance v0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;

    invoke-virtual {p0}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    invoke-direct {v0, v1, p1, p2}, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;-><init>(Landroid/graphics/SurfaceTexture;J)V

    invoke-virtual {p0, v0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static unRegisterSurfaceCallback(Landroid/view/View;Ljava/lang/Object;)V
    .locals 1

    instance-of v0, p0, Landroid/view/TextureView;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/view/TextureView;

    if-eqz p1, :cond_0

    check-cast p1, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;

    invoke-virtual {p1}, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;->resetCallback()V

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    goto :goto_0

    :cond_1
    instance-of v0, p0, Landroid/view/SurfaceView;

    if-eqz v0, :cond_3

    check-cast p0, Landroid/view/SurfaceView;

    if-eqz p1, :cond_2

    move-object v0, p1

    check-cast v0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceViewListener;

    invoke-virtual {v0}, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceViewListener;->resetCallback()V

    :cond_2
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p0

    check-cast p1, Landroid/view/SurfaceHolder$Callback;

    invoke-interface {p0, p1}, Landroid/view/SurfaceHolder;->removeCallback(Landroid/view/SurfaceHolder$Callback;)V

    :cond_3
    :goto_0
    return-void
.end method
