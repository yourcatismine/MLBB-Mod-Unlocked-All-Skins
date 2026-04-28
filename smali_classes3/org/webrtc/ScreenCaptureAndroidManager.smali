.class public Lorg/webrtc/ScreenCaptureAndroidManager;
.super Ljava/lang/Object;
.source "ScreenCaptureAndroidManager.java"

# interfaces
.implements Lorg/webrtc/VideoCapturer;
.implements Lorg/webrtc/VideoSink;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/webrtc/ScreenCaptureAndroidManager$HOLDER;,
        Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final DEFAULT_MIN_FRAME_RATE:I = 0x4

.field private static final DISPLAY_FLAGS:I = 0x3

.field private static final VIRTUAL_DISPLAY_DPI:I = 0x190


# instance fields
.field private capturerObserver:Lorg/webrtc/CapturerObserver;

.field private height:I

.field private isDisposed:Z

.field private isSurfaceDispose:Z

.field private mCurrentOrientation:Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;

.field private mDisplay:Landroid/view/Display;

.field private mFrameIndex:I

.field private mLocks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/concurrent/CountDownLatch;",
            ">;"
        }
    .end annotation
.end field

.field private mVideoFrames:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/webrtc/VideoFrame;",
            ">;"
        }
    .end annotation
.end field

.field private mediaProjection:Landroid/media/projection/MediaProjection;

.field private mediaProjectionCallback:Landroid/media/projection/MediaProjection$Callback;

.field private mediaProjectionManager:Landroid/media/projection/MediaProjectionManager;

.field private mediaProjectionPermissionResultData:Landroid/content/Intent;

.field private numCapturedFrames:J

.field private surfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

.field private virtualDisplay:Landroid/hardware/display/VirtualDisplay;

.field private width:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mFrameIndex:I

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mVideoFrames:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mLocks:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lorg/webrtc/ScreenCaptureAndroidManager$1;)V
    .locals 0

    invoke-direct {p0}, Lorg/webrtc/ScreenCaptureAndroidManager;-><init>()V

    return-void
.end method

.method public static INSTANCE()Lorg/webrtc/ScreenCaptureAndroidManager;
    .locals 1

    invoke-static {}, Lorg/webrtc/ScreenCaptureAndroidManager$HOLDER;->access$100()Lorg/webrtc/ScreenCaptureAndroidManager;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Lorg/webrtc/ScreenCaptureAndroidManager;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mLocks:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$300(Lorg/webrtc/ScreenCaptureAndroidManager;)Lorg/webrtc/SurfaceTextureHelper;
    .locals 0

    iget-object p0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->surfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    return-object p0
.end method

.method static synthetic access$400(Lorg/webrtc/ScreenCaptureAndroidManager;)Lorg/webrtc/CapturerObserver;
    .locals 0

    iget-object p0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->capturerObserver:Lorg/webrtc/CapturerObserver;

    return-object p0
.end method

.method static synthetic access$500(Lorg/webrtc/ScreenCaptureAndroidManager;)Landroid/hardware/display/VirtualDisplay;
    .locals 0

    iget-object p0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    return-object p0
.end method

.method static synthetic access$502(Lorg/webrtc/ScreenCaptureAndroidManager;Landroid/hardware/display/VirtualDisplay;)Landroid/hardware/display/VirtualDisplay;
    .locals 0

    iput-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    return-object p1
.end method

.method static synthetic access$600(Lorg/webrtc/ScreenCaptureAndroidManager;)Landroid/media/projection/MediaProjection;
    .locals 0

    iget-object p0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mediaProjection:Landroid/media/projection/MediaProjection;

    return-object p0
.end method

.method static synthetic access$602(Lorg/webrtc/ScreenCaptureAndroidManager;Landroid/media/projection/MediaProjection;)Landroid/media/projection/MediaProjection;
    .locals 0

    iput-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mediaProjection:Landroid/media/projection/MediaProjection;

    return-object p1
.end method

.method static synthetic access$700(Lorg/webrtc/ScreenCaptureAndroidManager;)Landroid/media/projection/MediaProjection$Callback;
    .locals 0

    iget-object p0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mediaProjectionCallback:Landroid/media/projection/MediaProjection$Callback;

    return-object p0
.end method

.method static synthetic access$800(Lorg/webrtc/ScreenCaptureAndroidManager;)V
    .locals 0

    invoke-direct {p0}, Lorg/webrtc/ScreenCaptureAndroidManager;->createVirtualDisplay()V

    return-void
.end method

.method private checkNotDisposed()V
    .locals 2

    iget-boolean v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->isDisposed:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "capturer is disposed."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private createVirtualDisplay()V
    .locals 12

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->surfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    iget v1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    iget v2, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    invoke-virtual {v0, v1, v2}, Lorg/webrtc/SurfaceTextureHelper;->setTextureSize(II)V

    :try_start_0
    iget-object v3, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mediaProjection:Landroid/media/projection/MediaProjection;

    const-string v4, "RTCScreenCapture"

    iget v5, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    iget v6, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    const/16 v7, 0x190

    const/4 v8, 0x3

    new-instance v9, Landroid/view/Surface;

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->surfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    invoke-virtual {v0}, Lorg/webrtc/SurfaceTextureHelper;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    invoke-direct {v9, v0}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {v3 .. v11}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    iput-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    const-string v0, "ScreenCaptureAndroid"

    const-string v1, "Invalid media projection, no permission"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private getDeviceOrientation(I)Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;
    .locals 1

    if-eqz p1, :cond_1

    const/16 v0, 0x5a

    if-eq p1, v0, :cond_0

    const/16 v0, 0xb4

    if-eq p1, v0, :cond_1

    const/16 v0, 0x10e

    if-eq p1, v0, :cond_0

    sget-object p1, Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;->LANDSCAPE:Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;

    return-object p1

    :cond_0
    sget-object p1, Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;->LANDSCAPE:Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;

    return-object p1

    :cond_1
    sget-object p1, Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;->PORTRAIT:Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;

    return-object p1
.end method

.method private getDeviceRotation()I
    .locals 3

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mDisplay:Landroid/view/Display;

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x10e

    return v0

    :cond_1
    const/16 v0, 0xb4

    return v0

    :cond_2
    const/16 v0, 0x5a

    return v0

    :cond_3
    return v1
.end method

.method private maybeDoRotation()Z
    .locals 2

    invoke-direct {p0}, Lorg/webrtc/ScreenCaptureAndroidManager;->getDeviceRotation()I

    move-result v0

    invoke-direct {p0, v0}, Lorg/webrtc/ScreenCaptureAndroidManager;->getDeviceOrientation(I)Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;

    move-result-object v0

    iget-object v1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mCurrentOrientation:Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iput-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mCurrentOrientation:Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;

    invoke-direct {p0, v0}, Lorg/webrtc/ScreenCaptureAndroidManager;->rotateCaptureOrientation(Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;)V

    const/4 v0, 0x1

    return v0
.end method

.method private rotateCaptureOrientation(Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;)V
    .locals 2

    sget-object v0, Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;->LANDSCAPE:Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;

    if-ne p1, v0, :cond_0

    iget v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    iget v1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    if-lt v0, v1, :cond_1

    :cond_0
    sget-object v0, Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;->PORTRAIT:Lorg/webrtc/ScreenCaptureAndroidManager$DeviceOrientation;

    if-ne p1, v0, :cond_2

    iget p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    iget v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    if-ge p1, v0, :cond_2

    :cond_1
    iget p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    iget v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    sub-int/2addr v0, p1

    add-int/2addr p1, v0

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    :cond_2
    return-void
.end method


# virtual methods
.method public addFrame(Lorg/webrtc/VideoFrame;)I
    .locals 3

    iget v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mFrameIndex:I

    iget-object v1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mVideoFrames:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mFrameIndex:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mFrameIndex:I

    return v0
.end method

.method public addLock(ILjava/util/concurrent/CountDownLatch;)V
    .locals 1

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mLocks:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public declared-synchronized changeCaptureFormat(III)V
    .locals 0

    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lorg/webrtc/ScreenCaptureAndroidManager;->checkNotDisposed()V

    if-lez p1, :cond_0

    if-lez p2, :cond_0

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    iput p2, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mDisplay:Landroid/view/Display;

    invoke-virtual {p1}, Landroid/view/Display;->getWidth()I

    move-result p1

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    iget-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mDisplay:Landroid/view/Display;

    invoke-virtual {p1}, Landroid/view/Display;->getHeight()I

    move-result p1

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    :goto_0
    iget p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    add-int/lit8 p1, p1, 0x7

    div-int/lit8 p1, p1, 0x8

    mul-int/lit8 p1, p1, 0x8

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    iget p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    add-int/lit8 p1, p1, 0x7

    div-int/lit8 p1, p1, 0x8

    mul-int/lit8 p1, p1, 0x8

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    iget-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_1

    monitor-exit p0

    return-void

    :cond_1
    :try_start_1
    iget-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->surfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    invoke-virtual {p1}, Lorg/webrtc/SurfaceTextureHelper;->getHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lorg/webrtc/ScreenCaptureAndroidManager$3;

    invoke-direct {p2, p0}, Lorg/webrtc/ScreenCaptureAndroidManager$3;-><init>(Lorg/webrtc/ScreenCaptureAndroidManager;)V

    invoke-static {p1, p2}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized dispose()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->isDisposed:Z

    iget-boolean v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->isSurfaceDispose:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->surfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/webrtc/SurfaceTextureHelper;->dispose()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->surfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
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

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mediaProjection:Landroid/media/projection/MediaProjection;

    return-object v0
.end method

.method public getNumCapturedFrames()J
    .locals 2

    iget-wide v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->numCapturedFrames:J

    return-wide v0
.end method

.method public declared-synchronized initialize(Lorg/webrtc/EglBase$Context;Landroid/content/Context;Lorg/webrtc/CapturerObserver;)V
    .locals 0

    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lorg/webrtc/ScreenCaptureAndroidManager;->checkNotDisposed()V

    if-eqz p3, :cond_1

    iput-object p3, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->capturerObserver:Lorg/webrtc/CapturerObserver;

    const-string p3, "RXLocalCapturer"

    invoke-static {p3, p1}, Lorg/webrtc/SurfaceTextureHelper;->create(Ljava/lang/String;Lorg/webrtc/EglBase$Context;)Lorg/webrtc/SurfaceTextureHelper;

    move-result-object p1

    iput-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->surfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    const/4 p3, 0x1

    iput-boolean p3, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->isSurfaceDispose:Z

    if-eqz p1, :cond_0

    const-string p1, "media_projection"

    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/projection/MediaProjectionManager;

    iput-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mediaProjectionManager:Landroid/media/projection/MediaProjectionManager;

    const-string/jumbo p1, "window"

    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    iput-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mDisplay:Landroid/view/Display;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string/jumbo p2, "surfaceTextureHelper is null."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "capturerObserver not set."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized initialize(Lorg/webrtc/SurfaceTextureHelper;Landroid/content/Context;Lorg/webrtc/CapturerObserver;)V
    .locals 0

    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lorg/webrtc/ScreenCaptureAndroidManager;->checkNotDisposed()V

    if-eqz p3, :cond_1

    iput-object p3, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->capturerObserver:Lorg/webrtc/CapturerObserver;

    if-eqz p1, :cond_0

    iput-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->surfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->isSurfaceDispose:Z

    const-string p1, "media_projection"

    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/projection/MediaProjectionManager;

    iput-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mediaProjectionManager:Landroid/media/projection/MediaProjectionManager;

    const-string/jumbo p1, "window"

    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    iput-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mDisplay:Landroid/view/Display;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string/jumbo p2, "surfaceTextureHelper not set."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "capturerObserver not set."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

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
    .locals 4

    invoke-direct {p0}, Lorg/webrtc/ScreenCaptureAndroidManager;->maybeDoRotation()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/hardware/display/VirtualDisplay;->release()V

    :cond_0
    invoke-direct {p0}, Lorg/webrtc/ScreenCaptureAndroidManager;->createVirtualDisplay()V

    return-void

    :cond_1
    iget-wide v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->numCapturedFrames:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->numCapturedFrames:J

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->capturerObserver:Lorg/webrtc/CapturerObserver;

    invoke-interface {v0, p1}, Lorg/webrtc/CapturerObserver;->onFrameCaptured(Lorg/webrtc/VideoFrame;)V

    return-void
.end method

.method public removeFrame(I)Lorg/webrtc/VideoFrame;
    .locals 2

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mVideoFrames:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mVideoFrames:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/webrtc/VideoFrame;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public setCameraZoomRatio(F)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setData(Landroid/content/Intent;Landroid/media/projection/MediaProjection$Callback;)V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->isDisposed:Z

    iput-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mediaProjectionPermissionResultData:Landroid/content/Intent;

    iput-object p2, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mediaProjectionCallback:Landroid/media/projection/MediaProjection$Callback;

    return-void
.end method

.method public declared-synchronized startCapture(III)V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x4

    :try_start_0
    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/webrtc/ScreenCaptureAndroidManager;->startCapture(IIII)V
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
    .locals 0

    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lorg/webrtc/ScreenCaptureAndroidManager;->checkNotDisposed()V

    if-lez p1, :cond_0

    if-lez p2, :cond_0

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    iput p2, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mDisplay:Landroid/view/Display;

    invoke-virtual {p1}, Landroid/view/Display;->getWidth()I

    move-result p1

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    iget-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mDisplay:Landroid/view/Display;

    invoke-virtual {p1}, Landroid/view/Display;->getHeight()I

    move-result p1

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    :goto_0
    iget p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    add-int/lit8 p1, p1, 0x7

    div-int/lit8 p1, p1, 0x8

    mul-int/lit8 p1, p1, 0x8

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    iget p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    add-int/lit8 p1, p1, 0x7

    div-int/lit8 p1, p1, 0x8

    mul-int/lit8 p1, p1, 0x8

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    iget-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mediaProjectionManager:Landroid/media/projection/MediaProjectionManager;

    iget-object p2, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mediaProjectionPermissionResultData:Landroid/content/Intent;

    const/4 p3, -0x1

    invoke-virtual {p1, p3, p2}, Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;

    move-result-object p1

    iput-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mediaProjection:Landroid/media/projection/MediaProjection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_1

    monitor-exit p0

    return-void

    :cond_1
    :try_start_1
    iget-object p2, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mediaProjectionCallback:Landroid/media/projection/MediaProjection$Callback;

    iget-object p3, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->surfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    invoke-virtual {p3}, Lorg/webrtc/SurfaceTextureHelper;->getHandler()Landroid/os/Handler;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/media/projection/MediaProjection;->registerCallback(Landroid/media/projection/MediaProjection$Callback;Landroid/os/Handler;)V

    invoke-direct {p0}, Lorg/webrtc/ScreenCaptureAndroidManager;->createVirtualDisplay()V

    iget-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->capturerObserver:Lorg/webrtc/CapturerObserver;

    const/4 p2, 0x1

    invoke-interface {p1, p2}, Lorg/webrtc/CapturerObserver;->onCapturerStarted(Z)V

    iget-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->surfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    if-lez p4, :cond_2

    goto :goto_1

    :cond_2
    const/4 p4, 0x4

    :goto_1
    invoke-virtual {p1, p4}, Lorg/webrtc/SurfaceTextureHelper;->setMinFps(I)V

    iget-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->surfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    invoke-virtual {p1, p0}, Lorg/webrtc/SurfaceTextureHelper;->startListening(Lorg/webrtc/VideoSink;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized startCapture(IIIILandroid/media/projection/MediaProjection;)V
    .locals 0

    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lorg/webrtc/ScreenCaptureAndroidManager;->checkNotDisposed()V

    if-lez p1, :cond_0

    if-lez p2, :cond_0

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    iput p2, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mDisplay:Landroid/view/Display;

    invoke-virtual {p1}, Landroid/view/Display;->getWidth()I

    move-result p1

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    iget-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mDisplay:Landroid/view/Display;

    invoke-virtual {p1}, Landroid/view/Display;->getHeight()I

    move-result p1

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    :goto_0
    iget p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    add-int/lit8 p1, p1, 0x7

    div-int/lit8 p1, p1, 0x8

    mul-int/lit8 p1, p1, 0x8

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->width:I

    iget p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    add-int/lit8 p1, p1, 0x7

    div-int/lit8 p1, p1, 0x8

    mul-int/lit8 p1, p1, 0x8

    iput p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->height:I

    iput-object p5, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mediaProjection:Landroid/media/projection/MediaProjection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p5, :cond_1

    monitor-exit p0

    return-void

    :cond_1
    :try_start_1
    iget-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->mediaProjectionCallback:Landroid/media/projection/MediaProjection$Callback;

    iget-object p2, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->surfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    invoke-virtual {p2}, Lorg/webrtc/SurfaceTextureHelper;->getHandler()Landroid/os/Handler;

    move-result-object p2

    invoke-virtual {p5, p1, p2}, Landroid/media/projection/MediaProjection;->registerCallback(Landroid/media/projection/MediaProjection$Callback;Landroid/os/Handler;)V

    invoke-direct {p0}, Lorg/webrtc/ScreenCaptureAndroidManager;->createVirtualDisplay()V

    iget-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->capturerObserver:Lorg/webrtc/CapturerObserver;

    const/4 p2, 0x1

    invoke-interface {p1, p2}, Lorg/webrtc/CapturerObserver;->onCapturerStarted(Z)V

    iget-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->surfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    if-lez p4, :cond_2

    goto :goto_1

    :cond_2
    const/4 p4, 0x4

    :goto_1
    invoke-virtual {p1, p4}, Lorg/webrtc/SurfaceTextureHelper;->setMinFps(I)V

    iget-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->surfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    invoke-virtual {p1, p0}, Lorg/webrtc/SurfaceTextureHelper;->startListening(Lorg/webrtc/VideoSink;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized stopCapture()V
    .locals 2

    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lorg/webrtc/ScreenCaptureAndroidManager;->checkNotDisposed()V

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->surfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    invoke-virtual {v0}, Lorg/webrtc/SurfaceTextureHelper;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lorg/webrtc/ScreenCaptureAndroidManager$2;

    invoke-direct {v1, p0}, Lorg/webrtc/ScreenCaptureAndroidManager$2;-><init>(Lorg/webrtc/ScreenCaptureAndroidManager;)V

    invoke-static {v0, v1}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized stopCapture(I)V
    .locals 2

    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lorg/webrtc/ScreenCaptureAndroidManager;->checkNotDisposed()V

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager;->surfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    invoke-virtual {v0}, Lorg/webrtc/SurfaceTextureHelper;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lorg/webrtc/ScreenCaptureAndroidManager$1;

    invoke-direct {v1, p0, p1}, Lorg/webrtc/ScreenCaptureAndroidManager$1;-><init>(Lorg/webrtc/ScreenCaptureAndroidManager;I)V

    invoke-static {v0, v1}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public turnOffFlashLight()V
    .locals 0

    return-void
.end method

.method public turnOnFlashLight()V
    .locals 0

    return-void
.end method
