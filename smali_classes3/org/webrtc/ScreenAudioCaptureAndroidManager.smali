.class public Lorg/webrtc/ScreenAudioCaptureAndroidManager;
.super Landroid/media/projection/MediaProjection$Callback;
.source "ScreenAudioCaptureAndroidManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/webrtc/ScreenAudioCaptureAndroidManager$HOLDER;
    }
.end annotation


# static fields
.field private static final NUM_SAMPLES_PER_READ:I = 0x400

.field private static final SAMPLE_RATE:I = 0xbb80


# instance fields
.field private mAudioMode:I

.field private mAudioRecord:Landroid/media/AudioRecord;

.field private mCaptureObserver:Lorg/webrtc/ScreenAudioCaptureObserver;

.field private mContextRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private mIsDisposed:Z

.field private volatile mIsRecording:Z

.field private mMediaProjection:Landroid/media/projection/MediaProjection;

.field private mRecordingThread:Ljava/lang/Thread;

.field private sHandler:Landroid/os/Handler;

.field private sHandlerThread:Landroid/os/HandlerThread;


# direct methods
.method public static synthetic $r8$lambda$-VtGPo_uKZUtlY2z7M1gge_8H0A(Lorg/webrtc/ScreenAudioCaptureAndroidManager;)V
    .locals 0

    invoke-direct {p0}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->doRun()V

    return-void
.end method

.method public static synthetic $r8$lambda$4x3CwZ6iun75kriVzDUhiySiZWk(Lorg/webrtc/ScreenAudioCaptureAndroidManager;)V
    .locals 0

    invoke-direct {p0}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->stopAudioCapture_()V

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/media/projection/MediaProjection$Callback;-><init>()V

    new-instance v0, Landroid/os/HandlerThread;

    const-string/jumbo v1, "sdk-audio-share"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->sHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->sHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->sHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mIsRecording:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mCaptureObserver:Lorg/webrtc/ScreenAudioCaptureObserver;

    iput-object v1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mAudioRecord:Landroid/media/AudioRecord;

    iput-object v1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mRecordingThread:Ljava/lang/Thread;

    iput-boolean v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mIsDisposed:Z

    return-void
.end method

.method synthetic constructor <init>(Lorg/webrtc/ScreenAudioCaptureAndroidManager$1;)V
    .locals 0

    invoke-direct {p0}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;-><init>()V

    return-void
.end method

.method public static INSTANCE()Lorg/webrtc/ScreenAudioCaptureAndroidManager;
    .locals 1

    invoke-static {}, Lorg/webrtc/ScreenAudioCaptureAndroidManager$HOLDER;->access$100()Lorg/webrtc/ScreenAudioCaptureAndroidManager;

    move-result-object v0

    return-object v0
.end method

.method private checkNotDisposed()V
    .locals 2

    iget-boolean v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mIsDisposed:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "screen audio capturer is disposed."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private doRun()V
    .locals 6

    const/16 v0, 0x400

    new-array v1, v0, [S

    :goto_0
    iget-boolean v2, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mIsRecording:Z

    if-eqz v2, :cond_3

    iget-object v2, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mAudioRecord:Landroid/media/AudioRecord;

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3, v0}, Landroid/media/AudioRecord;->read([SII)I

    move-result v2

    if-gez v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0, v1}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->short2byte([S)[B

    move-result-object v2

    iget-object v3, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mCaptureObserver:Lorg/webrtc/ScreenAudioCaptureObserver;

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    const v4, 0xbb80

    const/4 v5, 0x1

    invoke-interface {v3, v2, v0, v4, v5}, Lorg/webrtc/ScreenAudioCaptureObserver;->onAudioFrameCapture([BIII)V

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method private static varargs hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z
    .locals 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const/4 v2, 0x1

    if-ge v0, v1, :cond_0

    return v2

    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_2

    aget-object v4, p1, v3

    invoke-static {p0, v4}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->selfPermissionGranted(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    return v1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method private static selfPermissionGranted(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/16 v2, 0x17

    if-lt v0, v2, :cond_2

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/4 v3, 0x0

    if-lt v0, v2, :cond_1

    invoke-virtual {p0, p1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    :cond_2
    :goto_0
    return v1
.end method

.method private setMusicMode(Z)V
    .locals 2

    iget-object v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mContextRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v1

    iput v1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mAudioMode:I

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setMode(I)V

    goto :goto_0

    :cond_0
    iget v1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mAudioMode:I

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setMode(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ScreenAudioCapture"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private short2byte([S)[B
    .locals 7

    array-length v0, p1

    mul-int/lit8 v1, v0, 0x2

    new-array v1, v1, [B

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    mul-int/lit8 v4, v3, 0x2

    aget-short v5, p1, v3

    and-int/lit16 v6, v5, 0xff

    int-to-byte v6, v6

    aput-byte v6, v1, v4

    add-int/lit8 v4, v4, 0x1

    shr-int/lit8 v5, v5, 0x8

    int-to-byte v5, v5

    aput-byte v5, v1, v4

    aput-short v2, p1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private startAudioCapture_(Landroid/media/projection/MediaProjection;)V
    .locals 5

    const-string v0, "ScreenAudioCapture"

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-gt v1, v2, :cond_0

    return-void

    :cond_0
    iget-boolean v1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mIsRecording:Z

    if-eqz v1, :cond_1

    return-void

    :cond_1
    iput-object p1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mMediaProjection:Landroid/media/projection/MediaProjection;

    if-nez p1, :cond_2

    return-void

    :cond_2
    new-instance p1, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;

    iget-object v1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mMediaProjection:Landroid/media/projection/MediaProjection;

    invoke-direct {p1, v1}, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;-><init>(Landroid/media/projection/MediaProjection;)V

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;->addMatchingUsage(I)Landroid/media/AudioPlaybackCaptureConfiguration$Builder;

    move-result-object p1

    const/16 v2, 0xe

    invoke-virtual {p1, v2}, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;->addMatchingUsage(I)Landroid/media/AudioPlaybackCaptureConfiguration$Builder;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;->addMatchingUsage(I)Landroid/media/AudioPlaybackCaptureConfiguration$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;->build()Landroid/media/AudioPlaybackCaptureConfiguration;

    move-result-object p1

    new-instance v3, Landroid/media/AudioFormat$Builder;

    invoke-direct {v3}, Landroid/media/AudioFormat$Builder;-><init>()V

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v3

    const v4, 0xbb80

    invoke-virtual {v3, v4}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v3

    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v3

    :try_start_0
    new-instance v4, Landroid/media/AudioRecord$Builder;

    invoke-direct {v4}, Landroid/media/AudioRecord$Builder;-><init>()V

    invoke-virtual {v4, v3}, Landroid/media/AudioRecord$Builder;->setAudioFormat(Landroid/media/AudioFormat;)Landroid/media/AudioRecord$Builder;

    move-result-object v3

    const/16 v4, 0x800

    invoke-virtual {v3, v4}, Landroid/media/AudioRecord$Builder;->setBufferSizeInBytes(I)Landroid/media/AudioRecord$Builder;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/media/AudioRecord$Builder;->setAudioPlaybackCaptureConfig(Landroid/media/AudioPlaybackCaptureConfiguration;)Landroid/media/AudioRecord$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/AudioRecord$Builder;->build()Landroid/media/AudioRecord;

    move-result-object p1

    iput-object p1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mAudioRecord:Landroid/media/AudioRecord;
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {p1}, Landroid/media/AudioRecord;->getState()I

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mContextRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    const-string v1, "android.permission.RECORD_AUDIO"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "audioRecord init fail, permission: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mAudioRecord:Landroid/media/AudioRecord;

    return-void

    :cond_3
    iget-object p1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mMediaProjection:Landroid/media/projection/MediaProjection;

    iget-object v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->sHandler:Landroid/os/Handler;

    invoke-virtual {p1, p0, v0}, Landroid/media/projection/MediaProjection;->registerCallback(Landroid/media/projection/MediaProjection$Callback;Landroid/os/Handler;)V

    iget-object p1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mCaptureObserver:Lorg/webrtc/ScreenAudioCaptureObserver;

    invoke-interface {p1}, Lorg/webrtc/ScreenAudioCaptureObserver;->onCapturerStarted()V

    invoke-direct {p0, v1}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->setMusicMode(Z)V

    iput-boolean v1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mIsRecording:Z

    iget-object p1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mAudioRecord:Landroid/media/AudioRecord;

    invoke-virtual {p1}, Landroid/media/AudioRecord;->startRecording()V

    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lorg/webrtc/ScreenAudioCaptureAndroidManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/webrtc/ScreenAudioCaptureAndroidManager$$ExternalSyntheticLambda1;-><init>(Lorg/webrtc/ScreenAudioCaptureAndroidManager;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mRecordingThread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    invoke-direct {p0, v2}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->setMusicMode(Z)V

    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/UnsupportedOperationException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private stopAudioCapture_()V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-gt v0, v1, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mIsRecording:Z

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mIsRecording:Z

    iget-object v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mAudioRecord:Landroid/media/AudioRecord;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V

    iget-object v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mAudioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V

    iput-object v1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mAudioRecord:Landroid/media/AudioRecord;

    :cond_2
    iget-object v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mCaptureObserver:Lorg/webrtc/ScreenAudioCaptureObserver;

    invoke-interface {v0}, Lorg/webrtc/ScreenAudioCaptureObserver;->onCapturerStopped()V

    iput-object v1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mMediaProjection:Landroid/media/projection/MediaProjection;

    return-void
.end method


# virtual methods
.method public dispose()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mIsDisposed:Z

    return-void
.end method

.method public initialize(Landroid/content/Context;Lorg/webrtc/ScreenAudioCaptureObserver;)V
    .locals 0

    if-eqz p2, :cond_0

    iput-object p2, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mCaptureObserver:Lorg/webrtc/ScreenAudioCaptureObserver;

    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mContextRef:Ljava/lang/ref/WeakReference;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mIsDisposed:Z

    return-void

    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "audio capture observer not set."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method synthetic lambda$startAudioCapture$0$org-webrtc-ScreenAudioCaptureAndroidManager(Landroid/media/projection/MediaProjection;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->startAudioCapture_(Landroid/media/projection/MediaProjection;)V

    return-void
.end method

.method public onStop()V
    .locals 0

    invoke-super {p0}, Landroid/media/projection/MediaProjection$Callback;->onStop()V

    invoke-direct {p0}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->stopAudioCapture_()V

    return-void
.end method

.method public startAudioCapture(Landroid/media/projection/MediaProjection;)V
    .locals 2

    invoke-direct {p0}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->checkNotDisposed()V

    iget-object v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->sHandler:Landroid/os/Handler;

    new-instance v1, Lorg/webrtc/ScreenAudioCaptureAndroidManager$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lorg/webrtc/ScreenAudioCaptureAndroidManager$$ExternalSyntheticLambda2;-><init>(Lorg/webrtc/ScreenAudioCaptureAndroidManager;Landroid/media/projection/MediaProjection;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public stopAudioCapture()V
    .locals 2

    invoke-direct {p0}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->checkNotDisposed()V

    iget-object v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->mMediaProjection:Landroid/media/projection/MediaProjection;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Landroid/media/projection/MediaProjection;->unregisterCallback(Landroid/media/projection/MediaProjection$Callback;)V

    :cond_0
    iget-object v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->sHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->sHandler:Landroid/os/Handler;

    new-instance v1, Lorg/webrtc/ScreenAudioCaptureAndroidManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/webrtc/ScreenAudioCaptureAndroidManager$$ExternalSyntheticLambda0;-><init>(Lorg/webrtc/ScreenAudioCaptureAndroidManager;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
