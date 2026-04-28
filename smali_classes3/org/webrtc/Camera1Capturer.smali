.class public Lorg/webrtc/Camera1Capturer;
.super Lorg/webrtc/CameraCapturer;
.source "Camera1Capturer.java"


# instance fields
.field private final captureToTexture:Z

.field private final isDesktopMode:Z

.field protected mEnableFaceAE:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/webrtc/CameraVideoCapturer$CameraEventsHandler;ZZ)V
    .locals 1

    new-instance v0, Lorg/webrtc/Camera1Enumerator;

    invoke-direct {v0, p3, p4}, Lorg/webrtc/Camera1Enumerator;-><init>(ZZ)V

    invoke-direct {p0, p1, p2, v0}, Lorg/webrtc/CameraCapturer;-><init>(Ljava/lang/String;Lorg/webrtc/CameraVideoCapturer$CameraEventsHandler;Lorg/webrtc/CameraEnumerator;)V

    iput-boolean p3, p0, Lorg/webrtc/Camera1Capturer;->captureToTexture:Z

    iput-boolean p4, p0, Lorg/webrtc/Camera1Capturer;->isDesktopMode:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/webrtc/Camera1Capturer;->mEnableFaceAE:Z

    return-void
.end method


# virtual methods
.method public bridge synthetic changeCaptureFormat(III)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Lorg/webrtc/CameraCapturer;->changeCaptureFormat(III)V

    return-void
.end method

.method protected createCameraSession(Lorg/webrtc/CameraSession$CreateSessionCallback;Lorg/webrtc/CameraSession$Events;Landroid/content/Context;Lorg/webrtc/SurfaceTextureHelper;Ljava/lang/String;III)V
    .locals 13

    move-object v0, p0

    iget-boolean v3, v0, Lorg/webrtc/Camera1Capturer;->captureToTexture:Z

    iget-boolean v4, v0, Lorg/webrtc/Camera1Capturer;->isDesktopMode:Z

    invoke-static/range {p5 .. p5}, Lorg/webrtc/Camera1Enumerator;->getCameraIndex(Ljava/lang/String;)I

    move-result v7

    iget-boolean v11, v0, Lorg/webrtc/Camera1Capturer;->mEnableFaceAE:Z

    iget-boolean v12, v0, Lorg/webrtc/Camera1Capturer;->mEnableFollowGravity:Z

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    invoke-static/range {v1 .. v12}, Lorg/webrtc/Camera1Session;->create(Lorg/webrtc/CameraSession$CreateSessionCallback;Lorg/webrtc/CameraSession$Events;ZZLandroid/content/Context;Lorg/webrtc/SurfaceTextureHelper;IIIIZZ)V

    return-void
.end method

.method public bridge synthetic dispose()V
    .locals 0

    invoke-super {p0}, Lorg/webrtc/CameraCapturer;->dispose()V

    return-void
.end method

.method public enableFaceAE(Z)V
    .locals 0

    iput-boolean p1, p0, Lorg/webrtc/Camera1Capturer;->mEnableFaceAE:Z

    return-void
.end method

.method public bridge synthetic enableFollowGravity(Z)I
    .locals 0

    invoke-super {p0, p1}, Lorg/webrtc/CameraCapturer;->enableFollowGravity(Z)I

    move-result p1

    return p1
.end method

.method public bridge synthetic getCameraZoomMaxRatio()F
    .locals 1

    invoke-super {p0}, Lorg/webrtc/CameraCapturer;->getCameraZoomMaxRatio()F

    move-result v0

    return v0
.end method

.method public bridge synthetic initialize(Lorg/webrtc/SurfaceTextureHelper;Landroid/content/Context;Lorg/webrtc/CapturerObserver;)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Lorg/webrtc/CameraCapturer;->initialize(Lorg/webrtc/SurfaceTextureHelper;Landroid/content/Context;Lorg/webrtc/CapturerObserver;)V

    return-void
.end method

.method public bridge synthetic isCameraTorchSupported()Z
    .locals 1

    invoke-super {p0}, Lorg/webrtc/CameraCapturer;->isCameraTorchSupported()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic isCameraZoomSupported()Z
    .locals 1

    invoke-super {p0}, Lorg/webrtc/CameraCapturer;->isCameraZoomSupported()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic isScreencast()Z
    .locals 1

    invoke-super {p0}, Lorg/webrtc/CameraCapturer;->isScreencast()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic printStackTrace()V
    .locals 0

    invoke-super {p0}, Lorg/webrtc/CameraCapturer;->printStackTrace()V

    return-void
.end method

.method public bridge synthetic setCameraZoomRatio(F)I
    .locals 0

    invoke-super {p0, p1}, Lorg/webrtc/CameraCapturer;->setCameraZoomRatio(F)I

    move-result p1

    return p1
.end method

.method public bridge synthetic setOrientationMode(Lorg/webrtc/CameraVideoCapturer$ORIENTATION_MODE;)V
    .locals 0

    invoke-super {p0, p1}, Lorg/webrtc/CameraCapturer;->setOrientationMode(Lorg/webrtc/CameraVideoCapturer$ORIENTATION_MODE;)V

    return-void
.end method

.method public bridge synthetic startCapture(III)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Lorg/webrtc/CameraCapturer;->startCapture(III)V

    return-void
.end method

.method public bridge synthetic startCapture(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Lorg/webrtc/CameraCapturer;->startCapture(IIII)V

    return-void
.end method

.method public bridge synthetic stopCapture()V
    .locals 0

    invoke-super {p0}, Lorg/webrtc/CameraCapturer;->stopCapture()V

    return-void
.end method

.method public bridge synthetic switchCamera(Lorg/webrtc/CameraVideoCapturer$CameraSwitchHandler;)V
    .locals 0

    invoke-super {p0, p1}, Lorg/webrtc/CameraCapturer;->switchCamera(Lorg/webrtc/CameraVideoCapturer$CameraSwitchHandler;)V

    return-void
.end method

.method public bridge synthetic turnOffFlashLight()V
    .locals 0

    invoke-super {p0}, Lorg/webrtc/CameraCapturer;->turnOffFlashLight()V

    return-void
.end method

.method public bridge synthetic turnOnFlashLight()V
    .locals 0

    invoke-super {p0}, Lorg/webrtc/CameraCapturer;->turnOnFlashLight()V

    return-void
.end method
