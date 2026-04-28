.class Lorg/webrtc/ScreenCaptureAndroidManager$3;
.super Ljava/lang/Object;
.source "ScreenCaptureAndroidManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/webrtc/ScreenCaptureAndroidManager;->changeCaptureFormat(III)V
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

    iput-object p1, p0, Lorg/webrtc/ScreenCaptureAndroidManager$3;->this$0:Lorg/webrtc/ScreenCaptureAndroidManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager$3;->this$0:Lorg/webrtc/ScreenCaptureAndroidManager;

    invoke-static {v0}, Lorg/webrtc/ScreenCaptureAndroidManager;->access$500(Lorg/webrtc/ScreenCaptureAndroidManager;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V

    iget-object v0, p0, Lorg/webrtc/ScreenCaptureAndroidManager$3;->this$0:Lorg/webrtc/ScreenCaptureAndroidManager;

    invoke-static {v0}, Lorg/webrtc/ScreenCaptureAndroidManager;->access$800(Lorg/webrtc/ScreenCaptureAndroidManager;)V

    return-void
.end method
