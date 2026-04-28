.class Lorg/webrtc/ScreenCaptureAndroidManager$2;
.super Ljava/lang/Object;
.source "ScreenCaptureAndroidManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/webrtc/ScreenCaptureAndroidManager;->stopCapture()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/webrtc/ScreenCaptureAndroidManager;


# direct methods
.method constructor <init>(Lorg/webrtc/ScreenCaptureAndroidManager;)V
    .locals 0

    iput-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager$2;->this$0:Lorg/webrtc/ScreenCaptureAndroidManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager$2;->this$0:Lorg/webrtc/ScreenCaptureAndroidManager;

    invoke-static {v0}, Lorg/webrtc/ScreenCaptureAndroidManager;->access$300(Lorg/webrtc/ScreenCaptureAndroidManager;)Lorg/webrtc/SurfaceTextureHelper;

    move-result-object v0

    invoke-virtual {v0}, Lorg/webrtc/SurfaceTextureHelper;->stopListening()V

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager$2;->this$0:Lorg/webrtc/ScreenCaptureAndroidManager;

    invoke-static {v0}, Lorg/webrtc/ScreenCaptureAndroidManager;->access$400(Lorg/webrtc/ScreenCaptureAndroidManager;)Lorg/webrtc/CapturerObserver;

    move-result-object v0

    invoke-interface {v0}, Lorg/webrtc/CapturerObserver;->onCapturerStopped()V

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager$2;->this$0:Lorg/webrtc/ScreenCaptureAndroidManager;

    invoke-static {v0}, Lorg/webrtc/ScreenCaptureAndroidManager;->access$500(Lorg/webrtc/ScreenCaptureAndroidManager;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager$2;->this$0:Lorg/webrtc/ScreenCaptureAndroidManager;

    invoke-static {v0}, Lorg/webrtc/ScreenCaptureAndroidManager;->access$500(Lorg/webrtc/ScreenCaptureAndroidManager;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager$2;->this$0:Lorg/webrtc/ScreenCaptureAndroidManager;

    invoke-static {v0, v1}, Lorg/webrtc/ScreenCaptureAndroidManager;->access$502(Lorg/webrtc/ScreenCaptureAndroidManager;Landroid/hardware/display/VirtualDisplay;)Landroid/hardware/display/VirtualDisplay;

    :cond_0
    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager$2;->this$0:Lorg/webrtc/ScreenCaptureAndroidManager;

    invoke-static {v0}, Lorg/webrtc/ScreenCaptureAndroidManager;->access$600(Lorg/webrtc/ScreenCaptureAndroidManager;)Landroid/media/projection/MediaProjection;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager$2;->this$0:Lorg/webrtc/ScreenCaptureAndroidManager;

    invoke-static {v0}, Lorg/webrtc/ScreenCaptureAndroidManager;->access$600(Lorg/webrtc/ScreenCaptureAndroidManager;)Landroid/media/projection/MediaProjection;

    move-result-object v0

    iget-object v2, p0, Lorg/webrtc/ScreenCaptureAndroidManager$2;->this$0:Lorg/webrtc/ScreenCaptureAndroidManager;

    invoke-static {v2}, Lorg/webrtc/ScreenCaptureAndroidManager;->access$700(Lorg/webrtc/ScreenCaptureAndroidManager;)Landroid/media/projection/MediaProjection$Callback;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/media/projection/MediaProjection;->unregisterCallback(Landroid/media/projection/MediaProjection$Callback;)V

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager$2;->this$0:Lorg/webrtc/ScreenCaptureAndroidManager;

    invoke-static {v0}, Lorg/webrtc/ScreenCaptureAndroidManager;->access$600(Lorg/webrtc/ScreenCaptureAndroidManager;)Landroid/media/projection/MediaProjection;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/projection/MediaProjection;->stop()V

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager$2;->this$0:Lorg/webrtc/ScreenCaptureAndroidManager;

    invoke-static {v0, v1}, Lorg/webrtc/ScreenCaptureAndroidManager;->access$602(Lorg/webrtc/ScreenCaptureAndroidManager;Landroid/media/projection/MediaProjection;)Landroid/media/projection/MediaProjection;

    :cond_1
    return-void
.end method
