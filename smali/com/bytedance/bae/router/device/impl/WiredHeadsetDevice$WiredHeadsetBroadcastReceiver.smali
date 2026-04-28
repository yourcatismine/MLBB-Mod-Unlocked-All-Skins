.class Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice$WiredHeadsetBroadcastReceiver;
.super Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;
.source "WiredHeadsetDevice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "WiredHeadsetBroadcastReceiver"
.end annotation


# direct methods
.method constructor <init>(Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;-><init>(Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    const-string p1, "android.intent.action.HEADSET_PLUG"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "state"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "address"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "portName"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v3, "WiredHeadsetDevice"

    if-nez v0, :cond_1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz v1, :cond_1

    const-string v0, "USB"

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "usb"

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const-string p1, "this device is a non analog headset. will be drop it, perhaps will be in usb device logged."

    invoke-static {v3, p1}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iget-object v1, p0, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice$WiredHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    if-nez v1, :cond_2

    return-void

    :cond_2
    const/4 v1, 0x1

    if-ne p1, v1, :cond_4

    const-string p1, "microphone"

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iget-object p2, p0, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice$WiredHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    check-cast p2, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;

    if-ne p1, v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    invoke-static {p2, v1}, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;->access$000(Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;Z)V

    goto :goto_1

    :cond_4
    if-nez p1, :cond_5

    const-string p1, "Headset wired disconnected"

    invoke-static {v3, p1}, Lcom/bytedance/bae/base/BaeLogging;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice$WiredHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    check-cast p1, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;

    invoke-virtual {p1}, Lcom/bytedance/bae/router/device/impl/WiredHeadsetDevice;->onDeviceOffline()V

    goto :goto_1

    :cond_5
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Headset unknown event detected, state="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_1
    return-void
.end method
