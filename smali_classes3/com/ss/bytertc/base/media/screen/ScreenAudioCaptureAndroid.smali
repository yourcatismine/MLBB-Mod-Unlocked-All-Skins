.class public Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;
.super Ljava/lang/Object;
.source "ScreenAudioCaptureAndroid.java"

# interfaces
.implements Lorg/webrtc/ScreenAudioCaptureObserver;


# static fields
.field private static final TAG:Ljava/lang/String; = "ScreenAudioCaptureAndroid"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mIsAudioCaptureWorking:Z

.field private mNativeCaptureObserver:J


# direct methods
.method constructor <init>(J)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;->mIsAudioCaptureWorking:Z

    iput-wide p1, p0, Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;->mNativeCaptureObserver:J

    return-void
.end method


# virtual methods
.method public onAudioFrameCapture([BIII)V
    .locals 6

    iget-wide v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;->mNativeCaptureObserver:J

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-static/range {v0 .. v5}, Lcom/ss/bytertc/base/media/screen/RTCScreenAudioNativeFunctions;->nativeOnAuidoFrameCaptured(J[BIII)V

    return-void
.end method

.method public onCapturerStarted()V
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;->mNativeCaptureObserver:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/base/media/screen/RTCScreenAudioNativeFunctions;->nativeOnCapturerStarted(J)V

    return-void
.end method

.method public onCapturerStopped()V
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;->mNativeCaptureObserver:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/base/media/screen/RTCScreenAudioNativeFunctions;->nativeOnCapturerStopped(J)V

    return-void
.end method

.method public release()V
    .locals 3

    invoke-virtual {p0}, Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;->stopCapture()V

    iget-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;->mContext:Landroid/content/Context;

    const/16 v1, 0x8

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lorg/webrtc/RXScreenCaptureService;->getServiceIntent(Landroid/content/Context;ILandroid/content/Intent;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :cond_0
    return-void
.end method

.method public startCapture()V
    .locals 4

    invoke-static {}, Lorg/webrtc/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;->mContext:Landroid/content/Context;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const/4 v2, 0x1

    if-le v0, v1, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenAudioCaptureAndroidManager;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1, p0}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->initialize(Landroid/content/Context;Lorg/webrtc/ScreenAudioCaptureObserver;)V

    iget-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;->mContext:Landroid/content/Context;

    const/4 v1, 0x6

    const/4 v3, 0x0

    invoke-static {v0, v1, v3}, Lorg/webrtc/RXScreenCaptureService;->getServiceIntent(Landroid/content/Context;ILandroid/content/Intent;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    iput-boolean v2, p0, Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;->mIsAudioCaptureWorking:Z

    return-void

    :cond_1
    :goto_0
    iget-wide v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;->mNativeCaptureObserver:J

    invoke-static {v0, v1, v2}, Lcom/ss/bytertc/base/media/screen/RTCScreenAudioNativeFunctions;->nativeOnCapturerError(JI)V

    return-void
.end method

.method public stopCapture()V
    .locals 3

    iget-boolean v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;->mIsAudioCaptureWorking:Z

    if-eqz v0, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;->mContext:Landroid/content/Context;

    const/4 v1, 0x7

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lorg/webrtc/RXScreenCaptureService;->getServiceIntent(Landroid/content/Context;ILandroid/content/Intent;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/base/media/screen/ScreenAudioCaptureAndroid;->mIsAudioCaptureWorking:Z

    :cond_1
    return-void
.end method
