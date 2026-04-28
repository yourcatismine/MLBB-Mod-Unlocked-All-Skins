.class Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$2;
.super Ljava/lang/Object;
.source "RXVideoCaptureAndroid.java"

# interfaces
.implements Lorg/webrtc/CameraVideoCapturer$CameraSwitchHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->switchCamera()V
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

    iput-object p1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$2;->this$0:Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCameraSwitchDone(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$2;->this$0:Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;

    invoke-static {v0, p1}, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->access$102(Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;Z)Z

    return-void
.end method

.method public onCameraSwitchError(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
