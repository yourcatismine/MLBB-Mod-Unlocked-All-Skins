.class Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$1;
.super Ljava/lang/Object;
.source "RXVideoCaptureAndroid.java"

# interfaces
.implements Lorg/webrtc/CapturerObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;


# direct methods
.method constructor <init>(Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$1;->this$0:Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCapturerError(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onCapturerError: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RXVideoCaptureAndroid"

    invoke-static {v1, v0}, Lcom/bytedance/realx/base/RXLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CameraDisconnected"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$1;->this$0:Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;

    invoke-static {p1}, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->access$000(Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;)J

    move-result-wide v0

    const/16 p1, -0x3ec

    invoke-static {v0, v1, p1}, Lcom/bytedance/realx/RXNativeFunctions;->nativeOnCapturerError(JI)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$1;->this$0:Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;

    invoke-static {p1}, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->access$000(Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;)J

    move-result-wide v0

    const/4 p1, 0x0

    invoke-static {v0, v1, p1}, Lcom/bytedance/realx/RXNativeFunctions;->nativeOnCapturerError(JI)V

    :goto_0
    return-void
.end method

.method public onCapturerStarted(Z)V
    .locals 2

    if-eqz p1, :cond_0

    const-string v0, "RXVideoCaptureAndroid"

    const-string v1, "onCapturerStarted..."

    invoke-static {v0, v1}, Lcom/bytedance/realx/base/RXLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$1;->this$0:Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;

    invoke-static {v0}, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->access$000(Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lcom/bytedance/realx/RXNativeFunctions;->nativeOnCapturerStarted(JZ)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$1;->this$0:Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;

    invoke-static {p1}, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->access$000(Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;)J

    move-result-wide v0

    const/4 p1, 0x0

    invoke-static {v0, v1, p1}, Lcom/bytedance/realx/RXNativeFunctions;->nativeOnCapturerError(JI)V

    :goto_0
    return-void
.end method

.method public onCapturerStopped()V
    .locals 2

    const-string v0, "RXVideoCaptureAndroid"

    const-string v1, "onCapturerStopped..."

    invoke-static {v0, v1}, Lcom/bytedance/realx/base/RXLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$1;->this$0:Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;

    invoke-static {v0}, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->access$000(Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/bytedance/realx/RXNativeFunctions;->nativeOnCapturerStopped(J)V

    return-void
.end method

.method public onFrameCaptured(Lorg/webrtc/VideoFrame;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$1;->this$0:Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;

    invoke-static {v0}, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->access$000(Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lcom/bytedance/realx/RXNativeFunctions;->nativeOnFrameCaptured(JLorg/webrtc/VideoFrame;)V

    return-void
.end method
