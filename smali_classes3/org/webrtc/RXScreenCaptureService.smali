.class public Lorg/webrtc/RXScreenCaptureService;
.super Landroid/app/Service;
.source "RXScreenCaptureService.java"


# static fields
.field private static final ACTION:Ljava/lang/String; = "ACTION"

.field public static final COMMAND_AUDIO_DISPOSE:I = 0x8

.field public static final COMMAND_AUDIO_START:I = 0x6

.field public static final COMMAND_AUDIO_STOP:I = 0x7

.field public static final COMMAND_CHANGE_CAPTURE_FORMAT:I = 0x3

.field public static final COMMAND_DISPOSE:I = 0x5

.field public static final COMMAND_INVALID:I = -0x1

.field public static final COMMAND_LAUNCH:I = 0x0

.field public static final COMMAND_ON_FRAME:I = 0x4

.field public static final COMMAND_START:I = 0x1

.field public static final COMMAND_STOP:I = 0x2

.field public static final COMMAND_STOP_SERVICE:I = 0x9

.field private static final DATA:Ljava/lang/String; = "DATA"

.field public static final KEY_CONTENT_TEXT:Ljava/lang/String; = "contentText"

.field public static final KEY_HASHCODE:Ljava/lang/String; = "hc"

.field public static final KEY_HEIGHT:Ljava/lang/String; = "h"

.field public static final KEY_IFRAMERATE:Ljava/lang/String; = "if"

.field public static final KEY_INDEX:Ljava/lang/String; = "i"

.field public static final KEY_LARGE_ICON:Ljava/lang/String; = "largei"

.field public static final KEY_LAUNCH_ACTIVITY:Ljava/lang/String; = "activity"

.field public static final KEY_MIN_FRAMERATE:Ljava/lang/String; = "minfr"

.field public static final KEY_RESULT_DATA:Ljava/lang/String; = "PermissionResult"

.field public static final KEY_SMALL_ICON:Ljava/lang/String; = "largei"

.field public static final KEY_WIDTH:Ljava/lang/String; = "w"


# instance fields
.field mContentText:Ljava/lang/String;

.field private mHandler:Landroid/os/Handler;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field mLargeIcon:I

.field mLaunchActivity:Ljava/lang/String;

.field private mMediaProjection:Landroid/media/projection/MediaProjection;

.field private mMediaProjectionManager:Landroid/media/projection/MediaProjectionManager;

.field private mPermissionReulstData:Landroid/content/Intent;

.field mSmallIcon:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lorg/webrtc/RXScreenCaptureService;->mLargeIcon:I

    iput v0, p0, Lorg/webrtc/RXScreenCaptureService;->mSmallIcon:I

    return-void
.end method

.method private audioDispose()V
    .locals 2

    iget-object v0, p0, Lorg/webrtc/RXScreenCaptureService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private changeCaptureFormat(Landroid/content/Intent;)V
    .locals 4

    invoke-static {p1}, Lorg/webrtc/RXScreenCaptureService;->getData(Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string/jumbo v0, "w"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v2, "h"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    const-string v3, "if"

    invoke-virtual {p1, v3, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iget-object v1, p0, Lorg/webrtc/RXScreenCaptureService;->mHandler:Landroid/os/Handler;

    new-instance v3, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda3;

    invoke-direct {v3, v0, v2, p1}, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda3;-><init>(III)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private createNotificationChannel()V
    .locals 6

    :try_start_0
    iget-object v0, p0, Lorg/webrtc/RXScreenCaptureService;->mLaunchActivity:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Landroid/app/Notification$Builder;

    invoke-virtual {p0}, Lorg/webrtc/RXScreenCaptureService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v0, 0x0

    invoke-static {p0, v0, v2, v0}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/webrtc/RXScreenCaptureService;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget v3, p0, Lorg/webrtc/RXScreenCaptureService;->mLargeIcon:I

    invoke-static {v2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroid/app/Notification$Builder;

    move-result-object v0

    iget v2, p0, Lorg/webrtc/RXScreenCaptureService;->mSmallIcon:I

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    iget-object v2, p0, Lorg/webrtc/RXScreenCaptureService;->mContentText:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v2, "notification_id"

    const/16 v3, 0x1a

    if-lt v0, v3, :cond_1

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setChannelId(Ljava/lang/String;)Landroid/app/Notification$Builder;

    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v3, :cond_2

    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lorg/webrtc/RXScreenCaptureService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    new-instance v3, Landroid/app/NotificationChannel;

    const-string v4, "notification_name"

    const/4 v5, 0x2

    invoke-direct {v3, v2, v4, v5}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_2
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    const/4 v1, 0x1

    iput v1, v0, Landroid/app/Notification;->defaults:I

    const/16 v1, 0x6e

    invoke-virtual {p0, v1, v0}, Lorg/webrtc/RXScreenCaptureService;->startForeground(ILandroid/app/Notification;)V

    return-void
.end method

.method private createOrGetMediaProjection()V
    .locals 3

    invoke-static {}, Lorg/webrtc/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lorg/webrtc/RXScreenCaptureService;->mMediaProjection:Landroid/media/projection/MediaProjection;

    if-nez v1, :cond_1

    iget-object v1, p0, Lorg/webrtc/RXScreenCaptureService;->mMediaProjectionManager:Landroid/media/projection/MediaProjectionManager;

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    const-string v1, "media_projection"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/projection/MediaProjectionManager;

    iput-object v0, p0, Lorg/webrtc/RXScreenCaptureService;->mMediaProjectionManager:Landroid/media/projection/MediaProjectionManager;

    :cond_0
    iget-object v0, p0, Lorg/webrtc/RXScreenCaptureService;->mMediaProjectionManager:Landroid/media/projection/MediaProjectionManager;

    if-eqz v0, :cond_1

    const/4 v1, -0x1

    iget-object v2, p0, Lorg/webrtc/RXScreenCaptureService;->mPermissionReulstData:Landroid/content/Intent;

    invoke-virtual {v0, v1, v2}, Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;

    move-result-object v0

    iput-object v0, p0, Lorg/webrtc/RXScreenCaptureService;->mMediaProjection:Landroid/media/projection/MediaProjection;

    :cond_1
    return-void
.end method

.method private dispose()V
    .locals 2

    iget-object v0, p0, Lorg/webrtc/RXScreenCaptureService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static getCommand(Landroid/content/Intent;)I
    .locals 2

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "ACTION"

    invoke-virtual {p0, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private static getData(Landroid/content/Intent;)Landroid/content/Intent;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "DATA"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Landroid/content/Intent;

    return-object p0
.end method

.method public static getServiceIntent(Landroid/content/Context;ILandroid/content/Intent;)Landroid/content/Intent;
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lorg/webrtc/RXScreenCaptureService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p0, "ACTION"

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    if-eqz p2, :cond_0

    const-string p0, "DATA"

    invoke-virtual {v0, p0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    :cond_0
    return-object v0
.end method

.method static synthetic lambda$audioDispose$6()V
    .locals 1

    invoke-static {}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenAudioCaptureAndroidManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->dispose()V

    return-void
.end method

.method static synthetic lambda$changeCaptureFormat$2(III)V
    .locals 1

    invoke-static {}, Lorg/webrtc/ScreenCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenCaptureAndroidManager;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lorg/webrtc/ScreenCaptureAndroidManager;->changeCaptureFormat(III)V

    return-void
.end method

.method static synthetic lambda$dispose$3()V
    .locals 1

    invoke-static {}, Lorg/webrtc/ScreenCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenCaptureAndroidManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/webrtc/ScreenCaptureAndroidManager;->dispose()V

    return-void
.end method

.method static synthetic lambda$stopAudioCapture$5()V
    .locals 1

    invoke-static {}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenAudioCaptureAndroidManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->stopAudioCapture()V

    return-void
.end method

.method static synthetic lambda$stopCapture$1(I)V
    .locals 1

    invoke-static {}, Lorg/webrtc/ScreenCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenCaptureAndroidManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/webrtc/ScreenCaptureAndroidManager;->stopCapture(I)V

    return-void
.end method

.method private startAudioCapture()V
    .locals 2

    invoke-direct {p0}, Lorg/webrtc/RXScreenCaptureService;->createOrGetMediaProjection()V

    iget-object v0, p0, Lorg/webrtc/RXScreenCaptureService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda5;-><init>(Lorg/webrtc/RXScreenCaptureService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private startCapture(Landroid/content/Intent;)V
    .locals 8

    invoke-static {p1}, Lorg/webrtc/RXScreenCaptureService;->getData(Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lorg/webrtc/RXScreenCaptureService;->createOrGetMediaProjection()V

    const-string/jumbo v0, "w"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    const-string v0, "h"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    const-string v0, "if"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    const-string v0, "minfr"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v7

    iget-object p1, p0, Lorg/webrtc/RXScreenCaptureService;->mHandler:Landroid/os/Handler;

    new-instance v0, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda6;

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda6;-><init>(Lorg/webrtc/RXScreenCaptureService;IIII)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private startLaunch(Landroid/content/Intent;)V
    .locals 3

    invoke-static {p1}, Lorg/webrtc/RXScreenCaptureService;->getData(Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "largei"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lorg/webrtc/RXScreenCaptureService;->mLargeIcon:I

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lorg/webrtc/RXScreenCaptureService;->mSmallIcon:I

    const-string v0, "activity"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/webrtc/RXScreenCaptureService;->mLaunchActivity:Ljava/lang/String;

    const-string v0, "contentText"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/webrtc/RXScreenCaptureService;->mContentText:Ljava/lang/String;

    iget-object v0, p0, Lorg/webrtc/RXScreenCaptureService;->mLaunchActivity:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    iget v0, p0, Lorg/webrtc/RXScreenCaptureService;->mLargeIcon:I

    if-ne v0, v1, :cond_1

    iget v2, p0, Lorg/webrtc/RXScreenCaptureService;->mSmallIcon:I

    if-ne v2, v1, :cond_1

    goto :goto_0

    :cond_1
    iget v2, p0, Lorg/webrtc/RXScreenCaptureService;->mSmallIcon:I

    if-ne v2, v1, :cond_2

    iput v0, p0, Lorg/webrtc/RXScreenCaptureService;->mSmallIcon:I

    :cond_2
    if-ne v0, v1, :cond_3

    iget v0, p0, Lorg/webrtc/RXScreenCaptureService;->mSmallIcon:I

    iput v0, p0, Lorg/webrtc/RXScreenCaptureService;->mLargeIcon:I

    :cond_3
    const-string v0, "PermissionResult"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/content/Intent;

    iput-object p1, p0, Lorg/webrtc/RXScreenCaptureService;->mPermissionReulstData:Landroid/content/Intent;

    invoke-direct {p0}, Lorg/webrtc/RXScreenCaptureService;->createNotificationChannel()V

    :cond_4
    :goto_0
    return-void
.end method

.method private stop()V
    .locals 2

    iget-object v0, p0, Lorg/webrtc/RXScreenCaptureService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda4;-><init>(Lorg/webrtc/RXScreenCaptureService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private stopAudioCapture()V
    .locals 2

    iget-object v0, p0, Lorg/webrtc/RXScreenCaptureService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda7;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private stopCapture(Landroid/content/Intent;)V
    .locals 2

    invoke-static {p1}, Lorg/webrtc/RXScreenCaptureService;->getData(Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "hc"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iget-object v0, p0, Lorg/webrtc/RXScreenCaptureService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1}, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda2;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private stopMediaProjection()V
    .locals 1

    iget-object v0, p0, Lorg/webrtc/RXScreenCaptureService;->mMediaProjection:Landroid/media/projection/MediaProjection;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/projection/MediaProjection;->stop()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/webrtc/RXScreenCaptureService;->mMediaProjection:Landroid/media/projection/MediaProjection;

    :cond_0
    return-void
.end method


# virtual methods
.method synthetic lambda$startAudioCapture$4$org-webrtc-RXScreenCaptureService()V
    .locals 2

    invoke-static {}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenAudioCaptureAndroidManager;

    move-result-object v0

    iget-object v1, p0, Lorg/webrtc/RXScreenCaptureService;->mMediaProjection:Landroid/media/projection/MediaProjection;

    invoke-virtual {v0, v1}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->startAudioCapture(Landroid/media/projection/MediaProjection;)V

    return-void
.end method

.method synthetic lambda$startCapture$0$org-webrtc-RXScreenCaptureService(IIII)V
    .locals 6

    invoke-static {}, Lorg/webrtc/ScreenCaptureAndroidManager;->INSTANCE()Lorg/webrtc/ScreenCaptureAndroidManager;

    move-result-object v0

    iget-object v5, p0, Lorg/webrtc/RXScreenCaptureService;->mMediaProjection:Landroid/media/projection/MediaProjection;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lorg/webrtc/ScreenCaptureAndroidManager;->startCapture(IIIILandroid/media/projection/MediaProjection;)V

    return-void
.end method

.method synthetic lambda$stop$7$org-webrtc-RXScreenCaptureService()V
    .locals 1

    invoke-direct {p0}, Lorg/webrtc/RXScreenCaptureService;->stopMediaProjection()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/webrtc/RXScreenCaptureService;->stopForeground(Z)V

    invoke-virtual {p0}, Lorg/webrtc/RXScreenCaptureService;->stopSelf()V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 2

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "RXScreenCaptureService"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/webrtc/RXScreenCaptureService;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lorg/webrtc/RXScreenCaptureService;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/webrtc/RXScreenCaptureService;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 1

    invoke-static {p1}, Lorg/webrtc/RXScreenCaptureService;->getCommand(Landroid/content/Intent;)I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    :pswitch_1
    invoke-direct {p0}, Lorg/webrtc/RXScreenCaptureService;->stop()V

    goto :goto_0

    :pswitch_2
    invoke-direct {p0}, Lorg/webrtc/RXScreenCaptureService;->audioDispose()V

    goto :goto_0

    :pswitch_3
    invoke-direct {p0}, Lorg/webrtc/RXScreenCaptureService;->stopAudioCapture()V

    goto :goto_0

    :pswitch_4
    invoke-direct {p0}, Lorg/webrtc/RXScreenCaptureService;->startAudioCapture()V

    goto :goto_0

    :pswitch_5
    invoke-direct {p0}, Lorg/webrtc/RXScreenCaptureService;->dispose()V

    goto :goto_0

    :pswitch_6
    invoke-direct {p0, p1}, Lorg/webrtc/RXScreenCaptureService;->changeCaptureFormat(Landroid/content/Intent;)V

    goto :goto_0

    :pswitch_7
    invoke-direct {p0, p1}, Lorg/webrtc/RXScreenCaptureService;->stopCapture(Landroid/content/Intent;)V

    goto :goto_0

    :pswitch_8
    invoke-direct {p0, p1}, Lorg/webrtc/RXScreenCaptureService;->startCapture(Landroid/content/Intent;)V

    goto :goto_0

    :pswitch_9
    invoke-direct {p0, p1}, Lorg/webrtc/RXScreenCaptureService;->startLaunch(Landroid/content/Intent;)V

    :goto_0
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
