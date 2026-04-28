.class Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceViewListener;
.super Ljava/lang/Object;
.source "RTCSurfaceHelper.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/base/media/RTCSurfaceHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "RTCSurfaceViewListener"
.end annotation


# instance fields
.field private nativeCallbackHandle:J

.field private surface:Landroid/view/Surface;


# direct methods
.method constructor <init>(Landroid/view/Surface;J)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceViewListener;->surface:Landroid/view/Surface;

    iput-wide p2, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceViewListener;->nativeCallbackHandle:J

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-eqz v2, :cond_0

    const/4 v0, 0x0

    invoke-static {p2, p3, p1, v0}, Lcom/ss/bytertc/base/media/RTCNativeFunctions;->nativeNotifySurfaceAvailable(JLjava/lang/Object;Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public resetCallback()V
    .locals 2

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceViewListener;->nativeCallbackHandle:J

    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 1

    iget-wide p1, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceViewListener;->nativeCallbackHandle:J

    const-wide/16 p3, 0x0

    cmp-long v0, p1, p3

    if-eqz v0, :cond_0

    invoke-static {p1, p2}, Lcom/ss/bytertc/base/media/RTCNativeFunctions;->nativeNotifySurfaceSizeChanged(J)V

    :cond_0
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceViewListener;->nativeCallbackHandle:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceViewListener;->surface:Landroid/view/Surface;

    iget-wide v0, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceViewListener;->nativeCallbackHandle:J

    const/4 v2, 0x0

    invoke-static {v0, v1, p1, v2}, Lcom/ss/bytertc/base/media/RTCNativeFunctions;->nativeNotifySurfaceAvailable(JLjava/lang/Object;Z)V

    :cond_0
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceViewListener;->nativeCallbackHandle:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    const/4 v2, 0x0

    invoke-static {v0, v1, p1, v2}, Lcom/ss/bytertc/base/media/RTCNativeFunctions;->nativeNotifySurfaceDestroyed(JLjava/lang/Object;Z)V

    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ss/bytertc/base/media/RTCSurfaceHelper$RTCSurfaceViewListener;->surface:Landroid/view/Surface;

    return-void
.end method
