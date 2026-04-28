.class interface abstract Lorg/webrtc/CameraSession;
.super Ljava/lang/Object;
.source "CameraSession.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/webrtc/CameraSession$Events;,
        Lorg/webrtc/CameraSession$CreateSessionCallback;,
        Lorg/webrtc/CameraSession$FailureType;
    }
.end annotation


# virtual methods
.method public abstract enableFollowGravity(Z)I
.end method

.method public abstract getCameraZoomMaxRatio()F
.end method

.method public abstract isCameraTorchSupported()Z
.end method

.method public abstract isCameraZoomSupported()Z
.end method

.method public abstract setCameraZoomRatio(F)I
.end method

.method public abstract setOrientationMode(Lorg/webrtc/CameraVideoCapturer$ORIENTATION_MODE;)V
.end method

.method public abstract stop()V
.end method

.method public abstract turnOffFlashLight()V
.end method

.method public abstract turnOnFlashLight()V
.end method
