.class public Lorg/webrtc/ScreenCapturerAndroid;
.super Ljava/lang/Object;
.source "ScreenCapturerAndroid.java"

# interfaces
.implements Lorg/webrtc/VideoCapturer;
.implements Lorg/webrtc/VideoSink;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

.field private needStartService:Z


# direct methods
.method public constructor <init>(Landroid/content/Intent;Landroid/media/projection/MediaProjection$Callback;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lorg/webrtc/ScreenCapturerAndroid;-><init>(Landroid/content/Intent;Landroid/media/projection/MediaProjection$Callback;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Intent;Landroid/media/projection/MediaProjection$Callback;Z)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lorg/webrtc/ScreenCapturerAndroid;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    iput-boolean v1, p0, Lorg/webrtc/ScreenCapturerAndroid;->needStartService:Z

    invoke-static {}, Lorg/webrtc/ScreenCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenCaptureAndroidManager;

    move-result-object v0

    iget-object v1, p0, Lorg/webrtc/ScreenCapturerAndroid;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    iget-object v2, p0, Lorg/webrtc/ScreenCapturerAndroid;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0, v1, v2}, Lorg/webrtc/ScreenCaptureAndroidManager;->addLock(ILjava/util/concurrent/CountDownLatch;)V

    invoke-static {}, Lorg/webrtc/ScreenCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenCaptureAndroidManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/webrtc/ScreenCaptureAndroidManager;->setData(Landroid/content/Intent;Landroid/media/projection/MediaProjection$Callback;)V

    iput-boolean p3, p0, Lorg/webrtc/ScreenCapturerAndroid;->needStartService:Z

    return-void
.end method


# virtual methods
.method public declared-synchronized changeCaptureFormat(III)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lorg/webrtc/ScreenCapturerAndroid;->needStartService:Z

    if-eqz v0, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-gt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string/jumbo v1, "w"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "h"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "if"

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object p1, p0, Lorg/webrtc/ScreenCapturerAndroid;->mContext:Landroid/content/Context;

    const/4 p2, 0x3

    invoke-static {p1, p2, v0}, Lorg/webrtc/RXScreenCaptureService;->getServiceIntent(Landroid/content/Context;ILandroid/content/Intent;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_1

    :cond_1
    :goto_0
    invoke-static {}, Lorg/webrtc/ScreenCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenCaptureAndroidManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/webrtc/ScreenCaptureAndroidManager;->changeCaptureFormat(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized dispose()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lorg/webrtc/ScreenCapturerAndroid;->needStartService:Z

    if-eqz v0, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-gt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/webrtc/ScreenCapturerAndroid;->mContext:Landroid/content/Context;

    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lorg/webrtc/RXScreenCaptureService;->getServiceIntent(Landroid/content/Context;ILandroid/content/Intent;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_1

    :cond_1
    :goto_0
    invoke-static {}, Lorg/webrtc/ScreenCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenCaptureAndroidManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/webrtc/ScreenCaptureAndroidManager;->dispose()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public enableFollowGravity(Z)I
    .locals 0

    const/4 p1, -0x1

    return p1
.end method

.method public getCameraZoomMaxRatio()F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public getMediaProjection()Landroid/media/projection/MediaProjection;
    .locals 1

    invoke-static {}, Lorg/webrtc/ScreenCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenCaptureAndroidManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/webrtc/ScreenCaptureAndroidManager;->getMediaProjection()Landroid/media/projection/MediaProjection;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized initialize(Lorg/webrtc/EglBase$Context;Landroid/content/Context;Lorg/webrtc/CapturerObserver;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iput-object p2, p0, Lorg/webrtc/ScreenCapturerAndroid;->mContext:Landroid/content/Context;

    invoke-static {}, Lorg/webrtc/ScreenCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenCaptureAndroidManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/webrtc/ScreenCaptureAndroidManager;->initialize(Lorg/webrtc/EglBase$Context;Landroid/content/Context;Lorg/webrtc/CapturerObserver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized initialize(Lorg/webrtc/SurfaceTextureHelper;Landroid/content/Context;Lorg/webrtc/CapturerObserver;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iput-object p2, p0, Lorg/webrtc/ScreenCapturerAndroid;->mContext:Landroid/content/Context;

    invoke-static {}, Lorg/webrtc/ScreenCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenCaptureAndroidManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/webrtc/ScreenCaptureAndroidManager;->initialize(Lorg/webrtc/SurfaceTextureHelper;Landroid/content/Context;Lorg/webrtc/CapturerObserver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public isCameraTorchSupported()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isCameraZoomSupported()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isScreencast()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public onFrame(Lorg/webrtc/VideoFrame;)V
    .locals 2

    iget-boolean v0, p0, Lorg/webrtc/ScreenCapturerAndroid;->needStartService:Z

    if-eqz v0, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-gt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lorg/webrtc/ScreenCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenCaptureAndroidManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/webrtc/ScreenCaptureAndroidManager;->addFrame(Lorg/webrtc/VideoFrame;)I

    move-result p1

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "i"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object p1, p0, Lorg/webrtc/ScreenCapturerAndroid;->mContext:Landroid/content/Context;

    const/4 v1, 0x4

    invoke-static {p1, v1, v0}, Lorg/webrtc/RXScreenCaptureService;->getServiceIntent(Landroid/content/Context;ILandroid/content/Intent;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_1

    :cond_1
    :goto_0
    invoke-static {}, Lorg/webrtc/ScreenCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenCaptureAndroidManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/webrtc/ScreenCaptureAndroidManager;->onFrame(Lorg/webrtc/VideoFrame;)V

    :goto_1
    return-void
.end method

.method public setCameraZoomRatio(F)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public declared-synchronized startCapture(III)V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x4

    :try_start_0
    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/webrtc/ScreenCapturerAndroid;->startCapture(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized startCapture(IIII)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lorg/webrtc/ScreenCapturerAndroid;->needStartService:Z

    if-eqz v0, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-gt v0, v1, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string/jumbo v1, "w"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "h"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "if"

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "minfr"

    if-lez p4, :cond_1

    goto :goto_0

    :cond_1
    const/4 p4, 0x4

    :goto_0
    invoke-virtual {v0, p1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object p1, p0, Lorg/webrtc/ScreenCapturerAndroid;->mContext:Landroid/content/Context;

    const/4 p2, 0x1

    invoke-static {p1, p2, v0}, Lorg/webrtc/RXScreenCaptureService;->getServiceIntent(Landroid/content/Context;ILandroid/content/Intent;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_2

    :cond_2
    :goto_1
    invoke-static {}, Lorg/webrtc/ScreenCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenCaptureAndroidManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/webrtc/ScreenCaptureAndroidManager;->startCapture(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized stopCapture()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lorg/webrtc/ScreenCapturerAndroid;->needStartService:Z

    if-eqz v0, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-gt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iget-object v1, p0, Lorg/webrtc/ScreenCapturerAndroid;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const-string v2, "hc"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object v1, p0, Lorg/webrtc/ScreenCapturerAndroid;->mContext:Landroid/content/Context;

    const/4 v2, 0x2

    invoke-static {v1, v2, v0}, Lorg/webrtc/RXScreenCaptureService;->getServiceIntent(Landroid/content/Context;ILandroid/content/Intent;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_1

    :cond_1
    :goto_0
    invoke-static {}, Lorg/webrtc/ScreenCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenCaptureAndroidManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/webrtc/ScreenCaptureAndroidManager;->stopCapture()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public turnOffFlashLight()V
    .locals 0

    return-void
.end method

.method public turnOnFlashLight()V
    .locals 0

    return-void
.end method
