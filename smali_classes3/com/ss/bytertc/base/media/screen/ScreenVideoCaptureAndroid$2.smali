.class Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid$2;
.super Landroid/media/projection/MediaProjection$Callback;
.source "ScreenVideoCaptureAndroid.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->createVideoCapturer(Landroid/content/Intent;)Lorg/webrtc/VideoCapturer;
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

    iput-object p1, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid$2;->this$0:Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;

    invoke-direct {p0}, Landroid/media/projection/MediaProjection$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onStop()V
    .locals 2

    const-string v0, "ScreenVideoCaptureAndroid"

    const-string v1, "User revoked permission to capture the screen."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
