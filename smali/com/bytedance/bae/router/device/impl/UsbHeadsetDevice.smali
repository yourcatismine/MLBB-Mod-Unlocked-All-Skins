.class public Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;
.super Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;
.source "UsbHeadsetDevice.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice$UsbHeadsetBroadcastReceiver;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final TAG:Ljava/lang/String; = "UsbHeadsetDevice"

.field private static final USB_DEVICE_ATTACHED:Ljava/lang/String; = "android.hardware.usb.action.USB_DEVICE_ATTACHED"

.field private static final USB_DEVICE_DETACHED:Ljava/lang/String; = "android.hardware.usb.action.USB_DEVICE_DETACHED"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;-><init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V

    invoke-direct {p0}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->initUsbHeadset()V

    return-void
.end method

.method static synthetic access$000(Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;Landroid/hardware/usb/UsbDevice;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->isUsbHeadsetDevice(Landroid/hardware/usb/UsbDevice;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;Landroid/hardware/usb/UsbDevice;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->onDeviceOnline(Landroid/hardware/usb/UsbDevice;)V

    return-void
.end method

.method private initUsbHeadset()V
    .locals 5

    const-string v0, "UsbHeadsetDevice"

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-ge v1, v2, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    :try_start_0
    const-string v2, "usb"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/usb/UsbManager;

    invoke-virtual {v1}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/usb/UsbDevice;

    invoke-direct {p0, v3}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->isUsbHeadsetDevice(Landroid/hardware/usb/UsbDevice;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-direct {p0, v3}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->onDeviceOnline(Landroid/hardware/usb/UsbDevice;)V

    goto :goto_0

    :cond_3
    const-string v1, "initUsbHeadset finished."

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    const-string v2, "initUsbHeadset failed."

    invoke-static {v0, v2, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    return-void
.end method

.method private isUsbHeadsetDevice(Landroid/hardware/usb/UsbDevice;)Z
    .locals 9

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    :cond_0
    invoke-static {}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return v2

    :cond_1
    if-nez p1, :cond_2

    return v2

    :cond_2
    invoke-virtual {p1}, Landroid/hardware/usb/UsbDevice;->getConfigurationCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v1, v0, :cond_5

    invoke-virtual {p1, v1}, Landroid/hardware/usb/UsbDevice;->getConfiguration(I)Landroid/hardware/usb/UsbConfiguration;

    move-result-object v4

    invoke-virtual {v4}, Landroid/hardware/usb/UsbConfiguration;->getInterfaceCount()I

    move-result v5

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v5, :cond_4

    invoke-virtual {v4, v6}, Landroid/hardware/usb/UsbConfiguration;->getInterface(I)Landroid/hardware/usb/UsbInterface;

    move-result-object v7

    invoke-virtual {v7}, Landroid/hardware/usb/UsbInterface;->getInterfaceClass()I

    move-result v7

    const/4 v8, 0x1

    if-ne v7, v8, :cond_3

    const/4 v3, 0x1

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return v3
.end method

.method private onDeviceOnline(Landroid/hardware/usb/UsbDevice;)V
    .locals 0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/hardware/usb/UsbDevice;->getDeviceName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->setCurrentDevice(Ljava/lang/String;)Z

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->onDeviceOnline()V

    :cond_0
    return-void
.end method

.method private onDeviceOnline(Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->setCurrentDevice(Ljava/lang/String;)Z

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->onDeviceOnline()V

    :cond_0
    return-void
.end method


# virtual methods
.method public activeDevice()V
    .locals 3

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->devicePlugged()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    const/4 v1, -0x4

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/bytedance/bae/router/IAudioRouterCallback;->onError(ILjava/lang/String;)V

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->getAudioManager()Landroid/media/AudioManager;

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

    const-string v1, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v1, "android.hardware.usb.action.USB_DEVICE_DETACHED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-object v0
.end method

.method protected onDeviceOffline()V
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->devicePlugged()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->setCurrentDevice(Ljava/lang/String;)Z

    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    invoke-interface {v0}, Lcom/bytedance/bae/router/IAudioRouterCallback;->onUsbHeadsetOffline()V

    :cond_0
    return-void
.end method

.method protected onDeviceOnline()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->mCallback:Lcom/bytedance/bae/router/IAudioRouterCallback;

    invoke-interface {v0}, Lcom/bytedance/bae/router/IAudioRouterCallback;->onUsbHeadsetOnline()V

    return-void
.end method

.method protected prepareForBroadcastReceiver()V
    .locals 1

    new-instance v0, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice$UsbHeadsetBroadcastReceiver;

    invoke-direct {v0, p0}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice$UsbHeadsetBroadcastReceiver;-><init>(Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;)V

    invoke-virtual {p0, v0}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->setBroadcastReceiver(Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;)V

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->setIntentFilter()V

    return-void
.end method

.method public release()V
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->setCurrentDevice(Ljava/lang/String;)Z

    invoke-super {p0}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->release()V

    const-string v0, "UsbHeadsetDevice"

    const-string v1, "release finished."

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
