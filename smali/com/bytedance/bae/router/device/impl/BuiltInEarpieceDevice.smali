.class public Lcom/bytedance/bae/router/device/impl/BuiltInEarpieceDevice;
.super Lcom/bytedance/bae/router/device/IAudioRouteDevice;
.source "BuiltInEarpieceDevice.java"


# direct methods
.method public constructor <init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/bae/router/device/IAudioRouteDevice;-><init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V

    return-void
.end method


# virtual methods
.method public activeDevice()V
    .locals 2

    invoke-static {}, Lcom/bytedance/bae/router/device/impl/BuiltInEarpieceDevice;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setSpeakerphoneOn(Z)V

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setWiredHeadsetOn(Z)V

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V

    invoke-virtual {v0}, Landroid/media/AudioManager;->stopBluetoothSco()V

    return-void
.end method

.method public getDeviceName()Ljava/lang/String;
    .locals 1

    const-string v0, "built-in earpiece"

    return-object v0
.end method
