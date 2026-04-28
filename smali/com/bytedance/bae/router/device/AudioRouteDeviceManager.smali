.class public Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;
.super Ljava/lang/Object;
.source "AudioRouteDeviceManager.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final TAG:Ljava/lang/String; = "AudioRouteDeviceManager"


# instance fields
.field private mBluetoothHeadsetScoDevice:Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

.field private mBuiltInEarpieceDevice:Lcom/bytedance/bae/router/device/impl/BuiltInEarpieceDevice;

.field private mBuiltInSpeakerDevice:Lcom/bytedance/bae/router/device/impl/BuiltInSpeakerDevice;

.field private mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

.field private mCurrentRouting:I

.field private mUsbHeadsetDevice:Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;

.field private mWiredHeadsetDevice:Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    new-instance v0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    invoke-direct {v0, p1}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;-><init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V

    iput-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mBluetoothHeadsetScoDevice:Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    new-instance v0, Lcom/bytedance/bae/router/device/impl/BuiltInEarpieceDevice;

    invoke-direct {v0, p1}, Lcom/bytedance/bae/router/device/impl/BuiltInEarpieceDevice;-><init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V

    iput-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mBuiltInEarpieceDevice:Lcom/bytedance/bae/router/device/impl/BuiltInEarpieceDevice;

    new-instance v0, Lcom/bytedance/bae/router/device/impl/BuiltInSpeakerDevice;

    invoke-direct {v0, p1}, Lcom/bytedance/bae/router/device/impl/BuiltInSpeakerDevice;-><init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V

    iput-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mBuiltInSpeakerDevice:Lcom/bytedance/bae/router/device/impl/BuiltInSpeakerDevice;

    new-instance v0, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;

    invoke-direct {v0, p1}, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;-><init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V

    iput-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mWiredHeadsetDevice:Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;

    new-instance v0, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;

    invoke-direct {v0, p1}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;-><init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V

    iput-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mUsbHeadsetDevice:Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;

    return-void
.end method

.method private check()I
    .locals 3

    invoke-static {}, Lcom/bytedance/bae/router/device/IAudioRouteDevice;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    const/4 v2, -0x1

    invoke-interface {v0, v2, v1}, Lcom/bytedance/bae/router/IAudioRouterCallback;->onError(ILjava/lang/String;)V

    return v2

    :cond_0
    invoke-static {}, Lcom/bytedance/bae/router/device/IAudioRouteDevice;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    const/4 v2, -0x2

    invoke-interface {v0, v2, v1}, Lcom/bytedance/bae/router/IAudioRouterCallback;->onError(ILjava/lang/String;)V

    return v2

    :cond_1
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public getCaptureDeviceName()Ljava/lang/String;
    .locals 2

    iget v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mCurrentRouting:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    const/16 v1, 0x8

    if-eq v0, v1, :cond_1

    const/16 v1, 0x10

    if-eq v0, v1, :cond_0

    const-string v0, ""

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mUsbHeadsetDevice:Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mBluetoothHeadsetScoDevice:Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mWiredHeadsetDevice:Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mBuiltInSpeakerDevice:Lcom/bytedance/bae/router/device/impl/BuiltInSpeakerDevice;

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mBuiltInEarpieceDevice:Lcom/bytedance/bae/router/device/impl/BuiltInEarpieceDevice;

    :goto_0
    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/IAudioRouteDevice;->getDeviceName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRenderDeviceName()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->getCaptureDeviceName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSessionInfo()Ljava/lang/String;
    .locals 5

    invoke-direct {p0}, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->check()I

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "get failed."

    return-object v0

    :cond_0
    invoke-static {}, Lcom/bytedance/bae/router/device/IAudioRouteDevice;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/bae/router/device/IAudioRouteDevice;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v3, "android.hardware.microphone"

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "android.permission.RECORD_AUDIO"

    invoke-static {v1, v3}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "{ Audio State: audio_mode:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v4

    invoke-static {v4}, Lcom/bytedance/bae/router/device/IAudioRouteDevice;->modeToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", has_mic:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", mic_muted:"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isMicrophoneMute()Z

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", music_active:"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", speakerphone:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isSpeakerphoneOn()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", headset:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isWiredHeadsetOn()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", bt_sco:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isBluetoothScoOn()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", permission:"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " }"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public release()I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mBluetoothHeadsetScoDevice:Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->release()V

    iput-object v1, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mBluetoothHeadsetScoDevice:Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mUsbHeadsetDevice:Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->release()V

    iput-object v1, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mUsbHeadsetDevice:Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mWiredHeadsetDevice:Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;->release()V

    iput-object v1, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mWiredHeadsetDevice:Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;

    :cond_2
    iget-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mBuiltInSpeakerDevice:Lcom/bytedance/bae/router/device/impl/BuiltInSpeakerDevice;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/impl/BuiltInSpeakerDevice;->release()V

    iput-object v1, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mBuiltInSpeakerDevice:Lcom/bytedance/bae/router/device/impl/BuiltInSpeakerDevice;

    :cond_3
    iget-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mBuiltInEarpieceDevice:Lcom/bytedance/bae/router/device/impl/BuiltInEarpieceDevice;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/impl/BuiltInEarpieceDevice;->release()V

    iput-object v1, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mBuiltInEarpieceDevice:Lcom/bytedance/bae/router/device/impl/BuiltInEarpieceDevice;

    :cond_4
    iget-object v0, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    if-eqz v0, :cond_5

    iput-object v1, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    :cond_5
    const/4 v0, 0x0

    return v0
.end method

.method public setAudioRouting(IZ)I
    .locals 4

    invoke-direct {p0}, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->check()I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    :cond_0
    invoke-static {}, Lcom/bytedance/bae/router/device/IAudioRouteDevice;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v0

    const-string v1, "AudioRouteDeviceManager"

    if-nez v0, :cond_1

    const-string p1, "AudioRouteDeviceManager: setAudioRouting failed. AudioManager is null"

    invoke-static {v1, p1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "AudioRouteDeviceManager: setAudioRouting, routing: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", system mode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v3

    invoke-static {v3}, Lcom/bytedance/bae/router/device/IAudioRouteDevice;->modeToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", is_media_mode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq p1, v2, :cond_7

    const/4 v2, 0x2

    if-eq p1, v2, :cond_6

    const/4 v2, 0x4

    if-eq p1, v2, :cond_5

    const/16 v2, 0x8

    if-eq p1, v2, :cond_3

    const/16 p2, 0x10

    if-eq p1, p2, :cond_2

    iget-object p2, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setAudioRouting: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, -0x7

    invoke-interface {p2, v0, p1}, Lcom/bytedance/bae/router/IAudioRouterCallback;->onError(ILjava/lang/String;)V

    return v0

    :cond_2
    iget-object p2, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mUsbHeadsetDevice:Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;

    invoke-virtual {p2}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->activeDevice()V

    goto :goto_0

    :cond_3
    if-nez p2, :cond_4

    iget-object p2, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mBluetoothHeadsetScoDevice:Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    invoke-virtual {p2}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->activeDevice()V

    goto :goto_0

    :cond_4
    invoke-virtual {v0}, Landroid/media/AudioManager;->isBluetoothScoOn()Z

    move-result p2

    if-eqz p2, :cond_8

    const-string p2, "AudioRouteDeviceManager: stopBluetoothSco because is_media_mode: true"

    invoke-static {v1, p2}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/media/AudioManager;->stopBluetoothSco()V

    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V

    goto :goto_0

    :cond_5
    iget-object p2, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mWiredHeadsetDevice:Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;

    invoke-virtual {p2}, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;->activeDevice()V

    goto :goto_0

    :cond_6
    iget-object p2, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mBuiltInSpeakerDevice:Lcom/bytedance/bae/router/device/impl/BuiltInSpeakerDevice;

    invoke-virtual {p2}, Lcom/bytedance/bae/router/device/impl/BuiltInSpeakerDevice;->activeDevice()V

    goto :goto_0

    :cond_7
    iget-object p2, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mBuiltInEarpieceDevice:Lcom/bytedance/bae/router/device/impl/BuiltInEarpieceDevice;

    invoke-virtual {p2}, Lcom/bytedance/bae/router/device/impl/BuiltInEarpieceDevice;->activeDevice()V

    :cond_8
    :goto_0
    iput p1, p0, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->mCurrentRouting:I

    const-string p1, "AudioRouteDeviceManager: setAudioRouting, success."

    invoke-static {v1, p1}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    return v3
.end method
