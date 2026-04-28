.class public Lcom/bytedance/bae/hwearback/HuaweiEarback;
.super Ljava/lang/Object;
.source "HuaweiEarback.java"

# interfaces
.implements Lcom/bytedance/bae/hwearback/IHardWareEarback;


# instance fields
.field private hwEarback:Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;


# direct methods
.method public constructor <init>(Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/hwearback/HuaweiEarback;->hwEarback:Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;

    new-instance v0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;

    invoke-direct {v0, p1}, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;-><init>(Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;)V

    iput-object v0, p0, Lcom/bytedance/bae/hwearback/HuaweiEarback;->hwEarback:Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;

    return-void
.end method


# virtual methods
.method public close()I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/HuaweiEarback;->hwEarback:Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->HWEnableKaraoke(Z)I

    move-result v0

    return v0
.end method

.method public init()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/HuaweiEarback;->hwEarback:Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->HWEarBack_init()V

    const/4 v0, 0x0

    return v0
.end method

.method public isSupport()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/HuaweiEarback;->hwEarback:Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->HWGetKaraokeSupport()Z

    move-result v0

    return v0
.end method

.method public open()I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/HuaweiEarback;->hwEarback:Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->HWEnableKaraoke(Z)I

    move-result v0

    return v0
.end method

.method public release()I
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/bae/hwearback/HuaweiEarback;->close()I

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/HuaweiEarback;->hwEarback:Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->HWDestroy()V

    const/4 v0, 0x0

    return v0
.end method

.method public setEffect(I)I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/HuaweiEarback;->hwEarback:Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;

    invoke-virtual {v0, p1}, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->HWSetEffectMode(I)I

    move-result p1

    return p1
.end method

.method public setEqualizer(I)I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/HuaweiEarback;->hwEarback:Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;

    invoke-virtual {v0, p1}, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->HWSetEqualizerMode(I)I

    move-result p1

    return p1
.end method

.method public setVolume(I)I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/HuaweiEarback;->hwEarback:Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;

    invoke-virtual {v0, p1}, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->setVolume(I)I

    move-result p1

    return p1
.end method
