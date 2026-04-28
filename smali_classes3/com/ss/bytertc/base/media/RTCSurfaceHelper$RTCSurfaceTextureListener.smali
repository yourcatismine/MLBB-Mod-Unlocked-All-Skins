.class Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;
.super Ljava/lang/Object;
.source "RTCSurfaceHelper.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/base/media/RTCSurfaceHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "RTCSurfaceTextureListener"
.end annotation


# instance fields
.field private nativeCallbackHandle:J

.field private surface:Landroid/view/Surface;


# direct methods
.method constructor <init>(Landroid/graphics/SurfaceTexture;J)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;->surface:Landroid/view/Surface;

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;->nativeCallbackHandle:J

    if-eqz p1, :cond_0

    new-instance v0, Landroid/view/Surface;

    invoke-direct {v0, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    :cond_0
    iput-object v0, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;->surface:Landroid/view/Surface;

    iput-wide p2, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;->nativeCallbackHandle:J

    if-eqz v0, :cond_1

    cmp-long p1, p2, v1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    invoke-static {p2, p3, v0, p1}, Lcom/ss/bytertc/base/media/RTCNativeFunctions;->nativeNotifySurfaceAvailable(JLjava/lang/Object;Z)V

    :cond_1
    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 3

    iget-wide p2, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;->nativeCallbackHandle:J

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-eqz v2, :cond_0

    new-instance p2, Landroid/view/Surface;

    invoke-direct {p2, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object p2, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;->surface:Landroid/view/Surface;

    iget-wide v0, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;->nativeCallbackHandle:J

    const/4 p1, 0x1

    invoke-static {v0, v1, p2, p1}, Lcom/ss/bytertc/base/media/RTCNativeFunctions;->nativeNotifySurfaceAvailable(JLjava/lang/Object;Z)V

    :cond_0
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;->nativeCallbackHandle:J

    const-wide/16 v2, 0x0

    const/4 p1, 0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    iget-object v2, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;->surface:Landroid/view/Surface;

    invoke-static {v0, v1, v2, p1}, Lcom/ss/bytertc/base/media/RTCNativeFunctions;->nativeNotifySurfaceDestroyed(JLjava/lang/Object;Z)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;->surface:Landroid/view/Surface;

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 2

    iget-wide p1, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;->nativeCallbackHandle:J

    const-wide/16 v0, 0x0

    cmp-long p3, p1, v0

    if-eqz p3, :cond_0

    invoke-static {p1, p2}, Lcom/ss/bytertc/base/media/RTCNativeFunctions;->nativeNotifySurfaceSizeChanged(J)V

    :cond_0
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    return-void
.end method

.method public resetCallback()V
    .locals 2

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceTextureListener;->nativeCallbackHandle:J

    return-void
.end method
