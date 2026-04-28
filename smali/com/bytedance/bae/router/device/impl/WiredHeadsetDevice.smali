.class public Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;
.super Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;
.source "WiredHeadsetDevice.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice$WiredHeadsetBroadcastReceiver;
    }
.end annotation


# static fields
.field private static final HEADSET_PLUG:Ljava/lang/String; = "android.intent.action.HEADSET_PLUG"

.field private static final TAG:Ljava/lang/String; = "WiredHeadsetDevice"


# direct methods
.method public constructor <init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;-><init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V

    const-string p1, "WiredHeadsetDevice"

    const-string v0, "WiredHeadsetDevice ctor"

    invoke-static {p1, v0}, Lcom/bytedance/bae/base/BaeLogging;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;->onDeviceOnline(Z)V

    return-void
.end method

.method private onDeviceOnline(Z)V
    .locals 0

    const-string/jumbo p1, "wired-headset"

    invoke-virtual {p0, p1}, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;->setCurrentDevice(Ljava/lang/String;)Z

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;->onDeviceOnline()V

    return-void
.end method


# virtual methods
.method public activeDevice()V
    .locals 3

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;->devicePlugged()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    const/4 v1, -0x4

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/bytedance/bae/router/IAudioRouterCallback;->onError(ILjava/lang/String;)V

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setSpeakerphoneOn(Z)V

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V

    invoke-virtual {v0}, Landroid/media/AudioManager;->stopBluetoothSco()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setWiredHeadsetOn(Z)V

    return-void
.end method

.method protected getIntentFilter()Landroid/content/IntentFilter;
    .locals 2

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.HEADSET_PLUG"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method protected onDeviceOffline()V
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;->devicePlugged()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;->setCurrentDevice(Ljava/lang/String;)Z

    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    invoke-interface {v0}, Lcom/bytedance/bae/router/IAudioRouterCallback;->onWiredHeadsetOffline()V

    :cond_0
    return-void
.end method

.method protected onDeviceOnline()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    invoke-interface {v0}, Lcom/bytedance/bae/router/IAudioRouterCallback;->onWiredHeadsetOnline()V

    return-void
.end method

.method protected prepareForBroadcastReceiver()V
    .locals 1

    new-instance v0, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice$WiredHeadsetBroadcastReceiver;

    invoke-direct {v0, p0}, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice$WiredHeadsetBroadcastReceiver;-><init>(Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;)V

    invoke-virtual {p0, v0}, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;->setBroadcastReceiver(Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;)V

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;->setIntentFilter()V

    return-void
.end method

.method public release()V
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;->setCurrentDevice(Ljava/lang/String;)Z

    invoke-super {p0}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->release()V

    const-string v0, "WiredHeadsetDevice"

    const-string v1, "release finished."

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
