.class Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice$UsbHeadsetBroadcastReceiver;
.super Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;
.source "UsbHeadsetDevice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "UsbHeadsetBroadcastReceiver"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;

    return-void
.end method

.method constructor <init>(Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;-><init>(Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    const-string p1, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v0, "device"

    const/16 v1, 0x15

    const-string v2, "UsbHeadsetDevice"

    if-eqz p1, :cond_3

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge p1, v1, :cond_0

    const-string p1, "USB_DEVICE_ATTACHED needs api level 21"

    invoke-static {v2, p1}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/hardware/usb/UsbDevice;

    iget-object p2, p0, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice$UsbHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    if-nez p2, :cond_1

    return-void

    :cond_1
    iget-object p2, p0, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice$UsbHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    check-cast p2, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;

    invoke-static {p2, p1}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->access$000(Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;Landroid/hardware/usb/UsbDevice;)Z

    move-result p2

    if-eqz p2, :cond_2

    const-string p2, "Headset usb connected"

    invoke-static {v2, p2}, Lcom/bytedance/bae/base/BaeLogging;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice$UsbHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    check-cast p2, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;

    invoke-static {p2, p1}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->access$100(Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;Landroid/hardware/usb/UsbDevice;)V

    goto :goto_0

    :cond_2
    const-string p1, "Headset unknown usb device detected attached"

    invoke-static {v2, p1}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    const-string p1, "android.hardware.usb.action.USB_DEVICE_DETACHED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge p1, v1, :cond_4

    const-string p1, "USB_DEVICE_DETACHED needs api level 21"

    invoke-static {v2, p1}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/hardware/usb/UsbDevice;

    iget-object p2, p0, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice$UsbHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    if-nez p2, :cond_5

    return-void

    :cond_5
    iget-object p2, p0, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice$UsbHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    check-cast p2, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;

    invoke-static {p2, p1}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->access$000(Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;Landroid/hardware/usb/UsbDevice;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "Headset usb disconnected"

    invoke-static {v2, p1}, Lcom/bytedance/bae/base/BaeLogging;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice$UsbHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    check-cast p1, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;

    invoke-virtual {p1}, Lcom/bytedance/bae/router/device/impl/UsbHeadsetDevice;->onDeviceOffline()V

    goto :goto_0

    :cond_6
    const-string p1, "Headset unknown usb device detected datached"

    invoke-static {v2, p1}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    :goto_0
    return-void
.end method
