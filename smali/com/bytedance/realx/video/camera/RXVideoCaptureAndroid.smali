.class public Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;
.super Ljava/lang/Object;
.source "RXVideoCaptureAndroid.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$BufferType;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RXVideoCaptureAndroid"


# instance fields
.field private cameraEglBase:Lorg/webrtc/EglBase;

.field private localCapturerObserver:Lorg/webrtc/CapturerObserver;

.field private mCameraEventsHandler:Lorg/webrtc/CameraVideoCapturer$CameraEventsHandler;

.field private mCaptureBufferType:I

.field private mCaptureScreenIntent:Landroid/content/Intent;

.field private mHeight:I

.field private mIsCaptureScreen:Z

.field private mIsFrontCamera:Z

.field private mIsVideoCaptureInited:Z

.field private mIsVideoCaptureWorking:Z

.field private mNativeCaptureObserver:J

.field private mSurfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

.field private mVideoCapturer:Lorg/webrtc/VideoCapturer;

.field private mWidth:I

.field private sharedEglGroup:Lorg/webrtc/EglBase$Context;


# direct methods
.method constructor <init>(ZJLorg/webrtc/EglBase$Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    iput-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mCameraEventsHandler:Lorg/webrtc/CameraVideoCapturer$CameraEventsHandler;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsFrontCamera:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    iput-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureWorking:Z

    iput-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsCaptureScreen:Z

    iput v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mWidth:I

    iput v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mHeight:I

    iput-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->cameraEglBase:Lorg/webrtc/EglBase;

    iput-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->sharedEglGroup:Lorg/webrtc/EglBase$Context;

    iput-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mCaptureScreenIntent:Landroid/content/Intent;

    new-instance v0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$1;

    invoke-direct {v0, p0}, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$1;-><init>(Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;)V

    iput-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->localCapturerObserver:Lorg/webrtc/CapturerObserver;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RXVideoCaptureAndroid Created, CaptureScreen="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RXVideoCaptureAndroid"

    invoke-static {v1, v0}, Lcom/bytedance/realx/base/RXLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean p1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsCaptureScreen:Z

    iput-wide p2, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mNativeCaptureObserver:J

    iput-object p4, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->sharedEglGroup:Lorg/webrtc/EglBase$Context;

    return-void
.end method

.method static synthetic access$000(Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mNativeCaptureObserver:J

    return-wide v0
.end method

.method static synthetic access$102(Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsFrontCamera:Z

    return p1
.end method

.method private createVideoCapturer(ZILandroid/content/Intent;)Lorg/webrtc/VideoCapturer;
    .locals 6

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    :try_start_0
    new-instance p1, Lorg/webrtc/ScreenCapturerAndroid;

    new-instance p2, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$3;

    invoke-direct {p2, p0}, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$3;-><init>(Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;)V

    invoke-direct {p1, p3, p2}, Lorg/webrtc/ScreenCapturerAndroid;-><init>(Landroid/content/Intent;Landroid/media/projection/MediaProjection$Callback;)V

    return-object p1

    :cond_0
    new-instance p1, Lorg/webrtc/Camera1Enumerator;

    iget p3, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mCaptureBufferType:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p3, v2, :cond_1

    invoke-direct {p0}, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->isCaptureToTextureSupported()Z

    move-result p3

    if-eqz p3, :cond_1

    const/4 p3, 0x1

    goto :goto_0

    :cond_1
    const/4 p3, 0x0

    :goto_0
    invoke-direct {p1, p3, v1}, Lorg/webrtc/Camera1Enumerator;-><init>(ZZ)V

    invoke-interface {p1}, Lorg/webrtc/CameraEnumerator;->getDeviceNames()[Ljava/lang/String;

    move-result-object p3

    array-length v3, p3

    :goto_1
    if-ge v1, v3, :cond_4

    aget-object v4, p3, v1

    invoke-interface {p1, v4}, Lorg/webrtc/CameraEnumerator;->isFrontFacing(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    if-ne p2, v2, :cond_2

    iget-object v5, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mCameraEventsHandler:Lorg/webrtc/CameraVideoCapturer$CameraEventsHandler;

    invoke-interface {p1, v4, v5}, Lorg/webrtc/CameraEnumerator;->createCapturer(Ljava/lang/String;Lorg/webrtc/CameraVideoCapturer$CameraEventsHandler;)Lorg/webrtc/CameraVideoCapturer;

    move-result-object v5

    if-eqz v5, :cond_2

    return-object v5

    :cond_2
    invoke-interface {p1, v4}, Lorg/webrtc/CameraEnumerator;->isBackFacing(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    if-nez p2, :cond_3

    iget-object v5, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mCameraEventsHandler:Lorg/webrtc/CameraVideoCapturer$CameraEventsHandler;

    invoke-interface {p1, v4, v5}, Lorg/webrtc/CameraEnumerator;->createCapturer(Ljava/lang/String;Lorg/webrtc/CameraVideoCapturer$CameraEventsHandler;)Lorg/webrtc/CameraVideoCapturer;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v4, :cond_3

    return-object v4

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    return-object v0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Create VideoCapture fail : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "RXVideoCaptureAndroid"

    invoke-static {p2, p1}, Lcom/bytedance/realx/base/RXLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method static getCameraSensorOrientations()[I
    .locals 7

    invoke-static {}, Landroid/hardware/Camera;->getNumberOfCameras()I

    move-result v0

    const/4 v1, 0x0

    const-string v2, "RXVideoCaptureAndroid"

    if-gtz v0, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getNumberOfCameras failed on count "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/realx/base/RXLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_0
    new-array v3, v0, [I

    new-instance v4, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v4}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v0, :cond_1

    :try_start_0
    invoke-static {v5, v4}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    iget v6, v4, Landroid/hardware/Camera$CameraInfo;->orientation:I

    aput v6, v3, v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getCameraInfo failed on index "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v4, 0x2c

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/realx/base/RXLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_1
    return-object v3
.end method

.method private isCaptureToTextureSupported()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method static isFrontCamera(I)Z
    .locals 4

    new-instance v0, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v0}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, v0}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    iget p0, v0, Landroid/hardware/Camera$CameraInfo;->facing:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    return v0

    :cond_0
    return v1

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getCameraInfo failed on index "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x2c

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "RXVideoCaptureAndroid"

    invoke-static {v0, p0}, Lcom/bytedance/realx/base/RXLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method private startVideoCapture(III)V
    .locals 4

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v1

    const-string v1, "startVideoCapture: width: %d, height: &d, fps: &d"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "RXVideoCaptureAndroid"

    invoke-static {v1, v0}, Lcom/bytedance/realx/base/RXLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1, p2, p3}, Lorg/webrtc/VideoCapturer;->startCapture(III)V

    iput-boolean v2, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureWorking:Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "VideoCapture startCapture fail : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/bytedance/realx/base/RXLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public enableFollowGravity(Z)I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureWorking:Z

    if-eqz v1, :cond_0

    invoke-interface {v0, p1}, Lorg/webrtc/VideoCapturer;->enableFollowGravity(Z)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getCameraFace()I
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsFrontCamera:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getCameraZoomMaxRatio()F
    .locals 2

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureWorking:Z

    if-eqz v1, :cond_0

    invoke-interface {v0}, Lorg/webrtc/VideoCapturer;->getCameraZoomMaxRatio()F

    move-result v0

    return v0

    :cond_0
    const/high16 v0, -0x40800000    # -1.0f

    return v0
.end method

.method getUIOrientation()I
    .locals 2

    invoke-static {}, Lorg/webrtc/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/16 v0, 0x10e

    return v0

    :cond_0
    const/16 v0, 0xb4

    return v0

    :cond_1
    const/16 v0, 0x5a

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public isCameraTorchSupported()Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureWorking:Z

    if-eqz v1, :cond_0

    invoke-interface {v0}, Lorg/webrtc/VideoCapturer;->isCameraTorchSupported()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isCameraZoomSupported()Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureWorking:Z

    if-eqz v1, :cond_0

    invoke-interface {v0}, Lorg/webrtc/VideoCapturer;->isCameraZoomSupported()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public release()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->stopCapture()V

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    invoke-interface {v0}, Lorg/webrtc/VideoCapturer;->dispose()V

    iput-object v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->cameraEglBase:Lorg/webrtc/EglBase;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lorg/webrtc/EglBase;->release()V

    iput-object v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->cameraEglBase:Lorg/webrtc/EglBase;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mSurfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lorg/webrtc/SurfaceTextureHelper;->dispose()V

    iput-object v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mSurfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    :cond_2
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    iput-boolean v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureWorking:Z

    iput-object v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->sharedEglGroup:Lorg/webrtc/EglBase$Context;

    iput-object v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mCaptureScreenIntent:Landroid/content/Intent;

    return-void
.end method

.method public setCameraZoomRatio(F)I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureWorking:Z

    if-eqz v1, :cond_0

    invoke-interface {v0, p1}, Lorg/webrtc/VideoCapturer;->setCameraZoomRatio(F)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public startCapture(IIIIILandroid/content/Intent;Z)V
    .locals 2

    const-string v0, "RXVideoCaptureAndroid"

    const-string v1, "startCapture..."

    invoke-static {v0, v1}, Lcom/bytedance/realx/base/RXLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    iput p1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mWidth:I

    iput p2, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mHeight:I

    iput-object p6, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mCaptureScreenIntent:Landroid/content/Intent;

    iput p5, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mCaptureBufferType:I

    invoke-static {}, Lorg/webrtc/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object p5

    const-string p6, "android.permission.CAMERA"

    invoke-static {p5, p6}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result p5

    if-eqz p5, :cond_0

    iget-wide p1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mNativeCaptureObserver:J

    const/16 p3, -0x64

    invoke-static {p1, p2, p3}, Lcom/bytedance/realx/RXNativeFunctions;->nativeOnCapturerError(JI)V

    return-void

    :cond_0
    iget-object p5, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    const/4 p6, 0x0

    if-eqz p5, :cond_1

    invoke-interface {p5}, Lorg/webrtc/VideoCapturer;->dispose()V

    const/4 p5, 0x0

    iput-object p5, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    iput-boolean p6, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    iput-boolean p6, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureWorking:Z

    :cond_1
    iget-boolean p5, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsCaptureScreen:Z

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mCaptureScreenIntent:Landroid/content/Intent;

    invoke-direct {p0, p5, p4, v0}, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->createVideoCapturer(ZILandroid/content/Intent;)Lorg/webrtc/VideoCapturer;

    move-result-object p4

    iput-object p4, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    iget-object p4, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->cameraEglBase:Lorg/webrtc/EglBase;

    if-nez p4, :cond_2

    iget-object p4, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->sharedEglGroup:Lorg/webrtc/EglBase$Context;

    invoke-static {p4}, Lorg/webrtc/EglBase$-CC;->create(Lorg/webrtc/EglBase$Context;)Lorg/webrtc/EglBase;

    move-result-object p4

    iput-object p4, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->cameraEglBase:Lorg/webrtc/EglBase;

    :cond_2
    iget-object p4, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->cameraEglBase:Lorg/webrtc/EglBase;

    invoke-interface {p4}, Lorg/webrtc/EglBase;->getEglBaseContext()Lorg/webrtc/EglBase$Context;

    move-result-object p4

    const-string p5, "RXLocalCapturer"

    invoke-static {p5, p4}, Lorg/webrtc/SurfaceTextureHelper;->create(Ljava/lang/String;Lorg/webrtc/EglBase$Context;)Lorg/webrtc/SurfaceTextureHelper;

    move-result-object p4

    iput-object p4, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mSurfaceTextureHelper:Lorg/webrtc/SurfaceTextureHelper;

    iget-object p5, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    if-eqz p5, :cond_4

    if-eqz p4, :cond_4

    invoke-static {}, Lorg/webrtc/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object p6

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->localCapturerObserver:Lorg/webrtc/CapturerObserver;

    invoke-interface {p5, p4, p6, v0}, Lorg/webrtc/VideoCapturer;->initialize(Lorg/webrtc/SurfaceTextureHelper;Landroid/content/Context;Lorg/webrtc/CapturerObserver;)V

    const/4 p4, 0x1

    iput-boolean p4, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    iget-object p4, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    instance-of p5, p4, Lorg/webrtc/Camera1Capturer;

    if-eqz p5, :cond_3

    check-cast p4, Lorg/webrtc/Camera1Capturer;

    invoke-virtual {p4, p7}, Lorg/webrtc/Camera1Capturer;->enableFaceAE(Z)V

    :cond_3
    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->startVideoCapture(III)V

    goto :goto_0

    :cond_4
    iput-boolean p6, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    iput-boolean p6, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureWorking:Z

    :goto_0
    return-void
.end method

.method public stopCapture()V
    .locals 2

    const-string v0, "RXVideoCaptureAndroid"

    const-string v1, "stopCapture..."

    invoke-static {v0, v1}, Lcom/bytedance/realx/base/RXLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureWorking:Z

    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v0}, Lorg/webrtc/VideoCapturer;->stopCapture()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureWorking:Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public switchCamera()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    instance-of v1, v0, Lorg/webrtc/CameraVideoCapturer;

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsFrontCamera:Z

    xor-int/lit8 v1, v1, 0x1

    iput-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsFrontCamera:Z

    check-cast v0, Lorg/webrtc/CameraVideoCapturer;

    new-instance v1, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$2;

    invoke-direct {v1, p0}, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$2;-><init>(Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;)V

    invoke-interface {v0, v1}, Lorg/webrtc/CameraVideoCapturer;->switchCamera(Lorg/webrtc/CameraVideoCapturer$CameraSwitchHandler;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public turnOffFlashLight()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureWorking:Z

    if-eqz v1, :cond_0

    invoke-interface {v0}, Lorg/webrtc/VideoCapturer;->turnOffFlashLight()V

    :cond_0
    return-void
.end method

.method public turnOnFlashLight()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->mIsVideoCaptureWorking:Z

    if-eqz v1, :cond_0

    invoke-interface {v0}, Lorg/webrtc/VideoCapturer;->turnOnFlashLight()V

    :cond_0
    return-void
.end method
