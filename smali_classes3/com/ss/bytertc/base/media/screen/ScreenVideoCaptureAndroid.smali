.class public Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;
.super Ljava/lang/Object;
.source "ScreenVideoCaptureAndroid.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ScreenVideoCaptureAndroid"


# instance fields
.field private cameraEglBase:Lorg/webrtc/EglBase;

.field private localCapturerObserver:Lorg/webrtc/CapturerObserver;

.field private mCaptureScreenIntent:Landroid/content/Intent;

.field private mIsVideoCaptureInited:Z

.field private mIsVideoCaptureWorking:Z

.field private mNativeCaptureObserver:J

.field private mVideoCapturer:Lorg/webrtc/VideoCapturer;

.field private sharedEglGroup:Lorg/webrtc/EglBase$Context;


# direct methods
.method constructor <init>(JLorg/webrtc/EglBase$Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    iput-boolean v1, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mIsVideoCaptureWorking:Z

    iput-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->cameraEglBase:Lorg/webrtc/EglBase;

    iput-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->sharedEglGroup:Lorg/webrtc/EglBase$Context;

    iput-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mCaptureScreenIntent:Landroid/content/Intent;

    new-instance v0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid$1;

    invoke-direct {v0, p0}, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid$1;-><init>(Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;)V

    iput-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->localCapturerObserver:Lorg/webrtc/CapturerObserver;

    iput-wide p1, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mNativeCaptureObserver:J

    iput-object p3, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->sharedEglGroup:Lorg/webrtc/EglBase$Context;

    return-void
.end method

.method static synthetic access$000(Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;)J
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mNativeCaptureObserver:J

    return-wide v0
.end method

.method private createVideoCapturer(Landroid/content/Intent;)Lorg/webrtc/VideoCapturer;
    .locals 2

    :try_start_0
    new-instance v0, Lorg/webrtc/ScreenCapturerAndroid;

    new-instance v1, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid$2;

    invoke-direct {v1, p0}, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid$2;-><init>(Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;)V

    invoke-direct {v0, p1, v1}, Lorg/webrtc/ScreenCapturerAndroid;-><init>(Landroid/content/Intent;Landroid/media/projection/MediaProjection$Callback;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Create VideoCapture fail : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ScreenVideoCaptureAndroid"

    invoke-static {v0, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method private startVideoCapture(III)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1, p2, p3}, Lorg/webrtc/VideoCapturer;->startCapture(III)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mIsVideoCaptureWorking:Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "VideoCapture startCapture fail : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ScreenVideoCaptureAndroid"

    invoke-static {p2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public release()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->stopCapture()V

    iget-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    invoke-interface {v0}, Lorg/webrtc/VideoCapturer;->dispose()V

    iput-object v1, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->cameraEglBase:Lorg/webrtc/EglBase;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lorg/webrtc/EglBase;->release()V

    iput-object v1, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->cameraEglBase:Lorg/webrtc/EglBase;

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mIsVideoCaptureWorking:Z

    iput-object v1, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->sharedEglGroup:Lorg/webrtc/EglBase$Context;

    iput-object v1, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mCaptureScreenIntent:Landroid/content/Intent;

    return-void
.end method

.method public startCapture(IIILandroid/content/Intent;)V
    .locals 3

    iput-object p4, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mCaptureScreenIntent:Landroid/content/Intent;

    iget-object p4, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    invoke-interface {p4}, Lorg/webrtc/VideoCapturer;->dispose()V

    const/4 p4, 0x0

    iput-object p4, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    iput-boolean v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mIsVideoCaptureWorking:Z

    :cond_0
    iget-object p4, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mCaptureScreenIntent:Landroid/content/Intent;

    invoke-direct {p0, p4}, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->createVideoCapturer(Landroid/content/Intent;)Lorg/webrtc/VideoCapturer;

    move-result-object p4

    iput-object p4, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    iget-object p4, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->cameraEglBase:Lorg/webrtc/EglBase;

    if-nez p4, :cond_1

    iget-object p4, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->sharedEglGroup:Lorg/webrtc/EglBase$Context;

    invoke-static {p4}, Lorg/webrtc/EglBase$-CC;->create(Lorg/webrtc/EglBase$Context;)Lorg/webrtc/EglBase;

    move-result-object p4

    iput-object p4, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->cameraEglBase:Lorg/webrtc/EglBase;

    :cond_1
    iget-object p4, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    if-eqz p4, :cond_2

    check-cast p4, Lorg/webrtc/ScreenCapturerAndroid;

    iget-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->cameraEglBase:Lorg/webrtc/EglBase;

    invoke-interface {v0}, Lorg/webrtc/EglBase;->getEglBaseContext()Lorg/webrtc/EglBase$Context;

    move-result-object v0

    invoke-static {}, Lorg/webrtc/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->localCapturerObserver:Lorg/webrtc/CapturerObserver;

    invoke-virtual {p4, v0, v1, v2}, Lorg/webrtc/ScreenCapturerAndroid;->initialize(Lorg/webrtc/EglBase$Context;Landroid/content/Context;Lorg/webrtc/CapturerObserver;)V

    const/4 p4, 0x1

    iput-boolean p4, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    invoke-direct {p0, p1, p2, p3}, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->startVideoCapture(III)V

    goto :goto_0

    :cond_2
    iput-boolean v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mIsVideoCaptureWorking:Z

    :goto_0
    return-void
.end method

.method public stopCapture()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mVideoCapturer:Lorg/webrtc/VideoCapturer;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mIsVideoCaptureInited:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mIsVideoCaptureWorking:Z

    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v0}, Lorg/webrtc/VideoCapturer;->stopCapture()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenVideoCaptureAndroid;->mIsVideoCaptureWorking:Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method
