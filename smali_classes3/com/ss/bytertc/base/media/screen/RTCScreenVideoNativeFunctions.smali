.class public final Lcom/ss/bytertc/base/media/screen/RTCScreenVideoNativeFunctions;
.super Ljava/lang/Object;
.source "RTCScreenVideoNativeFunctions.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native nativeOnCapturerError(JI)V
.end method

.method public static native nativeOnCapturerStarted(J)V
.end method

.method public static native nativeOnCapturerStopped(J)V
.end method

.method public static native nativeOnFrameCaptured(JLorg/webrtc/VideoFrame;)V
.end method
