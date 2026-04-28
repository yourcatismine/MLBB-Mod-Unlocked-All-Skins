.class Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$3;
.super Landroid/media/projection/MediaProjection$Callback;
.source "RXVideoCaptureAndroid.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;->createVideoCapturer(ZILandroid/content/Intent;)Lorg/webrtc/VideoCapturer;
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

    iput-object p1, p0, Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid$3;->this$0:Lcom/bytedance/realx/video/camera/RXVideoCaptureAndroid;

    invoke-direct {p0}, Landroid/media/projection/MediaProjection$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onStop()V
    .locals 2

    const-string v0, "RXVideoCaptureAndroid"

    const-string v1, "User revoked permission to capture the screen."

    invoke-static {v0, v1}, Lcom/bytedance/realx/base/RXLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
