.class Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$1;
.super Ljava/lang/Object;
.source "BluetoothHeadsetScoDevice.java"

# interfaces
.implements Landroid/bluetooth/BluetoothProfile$ServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->createServiceListener()Landroid/bluetooth/BluetoothProfile$ServiceListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;


# direct methods
.method constructor <init>(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$1;->this$0:Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(ILandroid/bluetooth/BluetoothProfile;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$1;->this$0:Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->access$002(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;Z)Z

    const-string v0, "BluetoothHeadsetDevice"

    const-string v1, "BluetoothHeadsetDevice: createServiceListener: onServiceConnected"

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$1;->this$0:Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    check-cast p2, Landroid/bluetooth/BluetoothHeadset;

    invoke-static {p1, p2}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->access$102(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;Landroid/bluetooth/BluetoothHeadset;)Landroid/bluetooth/BluetoothHeadset;

    iget-object p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$1;->this$0:Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    invoke-static {p1}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->access$200(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;)V

    :cond_0
    return-void
.end method

.method public onServiceDisconnected(I)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$1;->this$0:Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->access$002(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;Z)Z

    const-string v0, "BluetoothHeadsetDevice"

    const-string v2, "BluetoothHeadsetDevice: createServiceListener: onServiceDisconnected"

    invoke-static {v0, v2}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-ne p1, v1, :cond_0

    iget-object p1, p0, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice$1;->this$0:Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;->access$102(Lcom/bytedance/bae/router/device/impl/BluetoothHeadsetScoDevice;Landroid/bluetooth/BluetoothHeadset;)Landroid/bluetooth/BluetoothHeadset;

    invoke-static {}, Lcom/bytedance/bae/router/device/IAudioRouteDevice;->getAudioManager()Landroid/media/AudioManager;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/media/AudioManager;->isBluetoothScoOn()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/media/AudioManager;->stopBluetoothSco()V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V

    :cond_0
    return-void
.end method
