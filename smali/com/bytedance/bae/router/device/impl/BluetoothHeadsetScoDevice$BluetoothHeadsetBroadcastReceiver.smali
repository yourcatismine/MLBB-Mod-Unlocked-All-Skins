.class Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;
.super Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;
.source "BluetoothHeadsetScoDevice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BluetoothHeadsetBroadcastReceiver"
.end annotation


# instance fields
.field private firstScoBroadcast:Z


# direct methods
.method constructor <init>(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;-><init>(Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;->firstScoBroadcast:Z

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 7

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.bluetooth.headset.profile.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x2

    const-string v2, ":"

    const-string v3, "BluetoothHeadsetDevice: "

    const-string v4, "BluetoothHeadsetDevice"

    const-string v5, "android.bluetooth.device.extra.DEVICE"

    const/16 v6, -0x63

    if-eqz v0, :cond_3

    const-string v0, "android.bluetooth.profile.extra.STATE"

    invoke-virtual {p2, v0, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p2, v5}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Landroid/bluetooth/BluetoothDevice;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    if-nez p1, :cond_0

    return-void

    :cond_0
    if-eqz v0, :cond_2

    if-eq v0, v1, :cond_1

    goto/16 :goto_0

    :cond_1
    iget-object p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    check-cast p1, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    invoke-static {p1, p2}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->access$300(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;Landroid/bluetooth/BluetoothDevice;)V

    goto/16 :goto_0

    :cond_2
    iget-object p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    check-cast p1, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    invoke-virtual {p1}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->onDeviceOffline()V

    goto/16 :goto_0

    :cond_3
    const-string v0, "android.media.ACTION_SCO_AUDIO_STATE_UPDATED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p1, "android.media.extra.SCO_AUDIO_STATE"

    invoke-virtual {p2, p1, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iget-object p2, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    if-nez p2, :cond_4

    return-void

    :cond_4
    if-eqz p1, :cond_7

    const/4 p2, 0x1

    if-eq p1, p2, :cond_5

    goto/16 :goto_0

    :cond_5
    iget-object p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    check-cast p1, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    invoke-static {p1}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->access$500(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    if-nez p1, :cond_6

    return-void

    :cond_6
    iget-object p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    check-cast p1, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    invoke-static {p1}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->access$500(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I

    move-result p1

    if-ne p1, v1, :cond_d

    iget-object p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    check-cast p1, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    invoke-static {p1}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->access$600(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;)V

    goto :goto_0

    :cond_7
    iget-object p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    check-cast p1, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    if-eqz p1, :cond_d

    iget-boolean p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;->firstScoBroadcast:Z

    if-nez p1, :cond_8

    iget-object p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    check-cast p1, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    invoke-static {p1}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->access$400(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;)V

    :cond_8
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;->firstScoBroadcast:Z

    goto :goto_0

    :cond_9
    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "android.bluetooth.adapter.extra.STATE"

    invoke-virtual {p2, v0, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p2, v5}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Landroid/bluetooth/BluetoothDevice;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    if-nez p1, :cond_a

    return-void

    :cond_a
    const/16 p1, 0xa

    if-eq v0, p1, :cond_c

    const/16 p1, 0xc

    if-eq v0, p1, :cond_b

    goto :goto_0

    :cond_b
    iget-object p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    check-cast p1, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    invoke-static {p1, p2}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->access$300(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;Landroid/bluetooth/BluetoothDevice;)V

    goto :goto_0

    :cond_c
    iget-object p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$BluetoothHeadsetBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    check-cast p1, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    invoke-virtual {p1}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->onDeviceOffline()V

    :cond_d
    :goto_0
    return-void
.end method
