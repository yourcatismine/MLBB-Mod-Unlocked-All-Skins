.class Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid$1;
.super Ljava/lang/Object;
.source "ScreenVideoCaptureAndroid.java"

# interfaces
.implements Lorg/webrtc/CapturerObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;


# direct methods
.method constructor <init>(Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid$1;->this$0:Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCapturerError(Ljava/lang/String;)V
    .locals 2

    iget-object p1, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid$1;->this$0:Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;

    invoke-static {p1}, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->access$000(Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;)J

    move-result-wide v0

    const/4 p1, 0x0

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/base/media/screen/RTCScreenVideoNativeFunctions;->nativeOnCapturerError(JI)V

    return-void
.end method

.method public onCapturerStarted(Z)V
    .locals 2

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid$1;->this$0:Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;

    invoke-static {p1}, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->access$000(Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/ss/bytertc/base/media/screen/RTCScreenVideoNativeFunctions;->nativeOnCapturerStarted(J)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid$1;->this$0:Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;

    invoke-static {p1}, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->access$000(Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;)J

    move-result-wide v0

    const/4 p1, 0x0

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/base/media/screen/RTCScreenVideoNativeFunctions;->nativeOnCapturerError(JI)V

    :goto_0
    return-void
.end method

.method public onCapturerStopped()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid$1;->this$0:Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;

    invoke-static {v0}, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->access$000(Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/ss/bytertc/base/media/screen/RTCScreenVideoNativeFunctions;->nativeOnCapturerStopped(J)V

    return-void
.end method

.method public onFrameCaptured(Lorg/webrtc/VideoFrame;)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid$1;->this$0:Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;

    invoke-static {v0}, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->access$000(Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/base/media/screen/RTCScreenVideoNativeFunctions;->nativeOnFrameCaptured(JLorg/webrtc/VideoFrame;)V

    return-void
.end method
