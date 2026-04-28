.class public Lcom/bytedance/bae/router/AudioRouteController;
.super Ljava/lang/Object;
.source "AudioRouteController.java"

# interfaces
.implements Lcom/bytedance/bae/router/IAudioRouterCallback;


# static fields
.field private static final TAG:Ljava/lang/String; = "AudioRouteController"


# instance fields
.field private mAudioRouteDeviceManager:Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;

.field private mNativeAudioRouteControllerPtr:J


# direct methods
.method constructor <init>(J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    new-instance p1, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;

    invoke-direct {p1, p0}, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;-><init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V

    iput-object p1, p0, Lcom/bytedance/bae/router/AudioRouteController;->mAudioRouteDeviceManager:Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;

    return-void
.end method

.method private getCaptureDeviceName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/router/AudioRouteController;->mAudioRouteDeviceManager:Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->getCaptureDeviceName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getRenderDeviceName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/router/AudioRouteController;->mAudioRouteDeviceManager:Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->getRenderDeviceName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getSessionInfo()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/router/AudioRouteController;->mAudioRouteDeviceManager:Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->getSessionInfo()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private native onBluetoothHeadsetOffline(J)V
.end method

.method private native onBluetoothHeadsetOnline(J)V
.end method

.method private native onBluetoothScoConnected(J)V
.end method

.method private native onBluetoothScoDisconnected(J)V
.end method

.method private native onUsbHeadsetOffline(J)V
.end method

.method private native onUsbHeadsetOnline(J)V
.end method

.method private native onWiredHeadsetOffline(J)V
.end method

.method private native onWiredHeadsetOnline(J)V
.end method

.method private release()I
    .locals 6

    iget-wide v0, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    const-string v2, "AudioRouteController"

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-eqz v5, :cond_0

    iput-wide v3, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    const-string v0, "AudioRouteController: release(Java)"

    invoke-static {v2, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/router/AudioRouteController;->mAudioRouteDeviceManager:Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->release()I

    move-result v0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/bytedance/bae/router/AudioRouteController;->mAudioRouteDeviceManager:Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;

    const-string v1, "AudioRouteController: release(Java) finished"

    invoke-static {v2, v1}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_0
    const-string v0, "AudioRouteController: already released."

    invoke-static {v2, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method private setAudioRouting(IZ)I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/router/AudioRouteController;->mAudioRouteDeviceManager:Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/bae/router/device/AudioRouteDeviceManager;->setAudioRouting(IZ)I

    move-result p1

    return p1
.end method


# virtual methods
.method public onBluetoothHeadsetOffline()V
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioRouteController: onBluetoothHeadsetOffline, nativePtr: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioRouteController"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-direct {p0, v0, v1}, Lcom/bytedance/bae/router/AudioRouteController;->onBluetoothHeadsetOffline(J)V

    :cond_0
    return-void
.end method

.method public onBluetoothHeadsetOnline()V
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioRouteController: onBluetoothHeadsetOnline, nativePtr: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioRouteController"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-direct {p0, v0, v1}, Lcom/bytedance/bae/router/AudioRouteController;->onBluetoothHeadsetOnline(J)V

    :cond_0
    return-void
.end method

.method public onBluetoothScoConnected()V
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioRouteController: onBluetoothScoConnected, nativePtr: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioRouteController"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-direct {p0, v0, v1}, Lcom/bytedance/bae/router/AudioRouteController;->onBluetoothScoConnected(J)V

    :cond_0
    return-void
.end method

.method public onBluetoothScoDisconnected()V
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioRouteController: onBluetoothScoDisconnected, nativePtr: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioRouteController"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-direct {p0, v0, v1}, Lcom/bytedance/bae/router/AudioRouteController;->onBluetoothScoDisconnected(J)V

    :cond_0
    return-void
.end method

.method public onError(ILjava/lang/String;)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-string v2, "AudioRouteController: "

    const-string v3, "AudioRouteController"

    if-eqz p2, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v0

    aput-object p2, v2, v1

    const-string p1, "code: %d, msg: %s"

    invoke-static {p1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v0

    const-string p1, "code: %d"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onUsbHeadsetOffline()V
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioRouteController: onUsbHeadsetOffline, nativePtr: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioRouteController"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-direct {p0, v0, v1}, Lcom/bytedance/bae/router/AudioRouteController;->onUsbHeadsetOffline(J)V

    :cond_0
    return-void
.end method

.method public onUsbHeadsetOnline()V
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioRouteController: onUsbHeadsetOnline, nativePtr: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioRouteController"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-direct {p0, v0, v1}, Lcom/bytedance/bae/router/AudioRouteController;->onUsbHeadsetOnline(J)V

    :cond_0
    return-void
.end method

.method public onWiredHeadsetOffline()V
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioRouteController: onWiredHeadsetOffline, nativePtr: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioRouteController"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-direct {p0, v0, v1}, Lcom/bytedance/bae/router/AudioRouteController;->onWiredHeadsetOffline(J)V

    :cond_0
    return-void
.end method

.method public onWiredHeadsetOnline()V
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioRouteController: onWiredHeadsetOnline, nativePtr: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioRouteController"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/bytedance/bae/router/AudioRouteController;->mNativeAudioRouteControllerPtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-direct {p0, v0, v1}, Lcom/bytedance/bae/router/AudioRouteController;->onWiredHeadsetOnline(J)V

    :cond_0
    return-void
.end method
