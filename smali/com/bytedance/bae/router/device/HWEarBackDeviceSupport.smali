.class public Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;
.super Ljava/lang/Object;
.source "HWEarBackDeviceSupport.java"

# interfaces
.implements Lcom/huawei/multimedia/audiokit/interfaces/IAudioKitCallback;


# static fields
.field private static final TAG:Ljava/lang/String; = "HWEarBackDeviceSupport"


# instance fields
.field private earBack:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;

.field private mHwAudioKaraokeFeatureKit:Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit;

.field private mHwAudioKit:Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKit;

.field private mIsAudiokitBindSuccess:Z

.field private mIsAudiokitKaraokeBindSuccess:Z

.field private mResultType:Ljava/lang/String;

.field private mSupportLowLatencyEarBack:Z


# direct methods
.method public constructor <init>(Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mResultType:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mIsAudiokitBindSuccess:Z

    iput-boolean v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mIsAudiokitKaraokeBindSuccess:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mSupportLowLatencyEarBack:Z

    iput-object p1, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->earBack:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;

    return-void
.end method

.method private initAudioKit()V
    .locals 2

    new-instance v0, Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKit;

    invoke-static {}, Lcom/bytedance/bae/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKit;-><init>(Landroid/content/Context;Lcom/huawei/multimedia/audiokit/interfaces/IAudioKitCallback;)V

    iput-object v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mHwAudioKit:Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKit;

    invoke-virtual {v0}, Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKit;->initialize()V

    return-void
.end method

.method private initKaraokeFeature()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mHwAudioKit:Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKit;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKit$FeatureType;->HWAUDIO_FEATURE_KARAOKE:Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKit$FeatureType;

    invoke-virtual {v0, v1}, Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKit;->createFeature(Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKit$FeatureType;)Lcom/huawei/multimedia/audiokit/interfaces/AudioFeaturesKit;

    move-result-object v0

    check-cast v0, Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit;

    iput-object v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mHwAudioKaraokeFeatureKit:Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit;

    :cond_0
    return-void
.end method


# virtual methods
.method public HWDestroy()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mIsAudiokitBindSuccess:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mHwAudioKit:Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKit;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mHwAudioKaraokeFeatureKit:Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit;->destroy()V

    iput-boolean v1, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mIsAudiokitKaraokeBindSuccess:Z

    :cond_0
    iget-object v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mHwAudioKit:Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKit;

    invoke-virtual {v0}, Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKit;->destroy()V

    iput-boolean v1, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mIsAudiokitBindSuccess:Z

    :cond_1
    return-void
.end method

.method public HWEarBack_init()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->initAudioKit()V

    return-void
.end method

.method public HWEnableKaraoke(Z)I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mHwAudioKaraokeFeatureKit:Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mIsAudiokitKaraokeBindSuccess:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0, p1}, Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit;->enableKaraokeFeature(Z)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    return p1
.end method

.method public HWGetKaraokeSupport()Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mHwAudioKaraokeFeatureKit:Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mIsAudiokitKaraokeBindSuccess:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit;->isKaraokeFeatureSupport()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public HWSetEffectMode(I)I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mHwAudioKaraokeFeatureKit:Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit;

    sget-object v1, Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit$ParameName;->CMD_SET_AUDIO_EFFECT_MODE_BASE:Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit$ParameName;

    invoke-virtual {v0, v1, p1}, Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit;->setParameter(Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit$ParameName;I)I

    move-result p1

    return p1
.end method

.method public HWSetEqualizerMode(I)I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mHwAudioKaraokeFeatureKit:Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit;

    sget-object v1, Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit$ParameName;->CMD_SET_VOCAL_EQUALIZER_MODE:Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit$ParameName;

    invoke-virtual {v0, v1, p1}, Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit;->setParameter(Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit$ParameName;I)I

    move-result p1

    return p1
.end method

.method public onDeviceSupported(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->earBack:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->onHardwareEarbackSupported(Z)V

    :cond_0
    return-void
.end method

.method public onResult(I)V
    .locals 3

    const/4 v0, 0x1

    if-eqz p1, :cond_5

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eq p1, v1, :cond_4

    const/4 v1, 0x4

    if-eq p1, v1, :cond_3

    const/4 v1, 0x6

    if-eq p1, v1, :cond_3

    const/16 v1, 0x3eb

    if-eq p1, v1, :cond_2

    const/16 v1, 0x70e

    if-eq p1, v1, :cond_1

    const/16 v1, 0x3e8

    if-eq p1, v1, :cond_0

    const/16 v0, 0x3e9

    if-eq p1, v0, :cond_2

    goto :goto_0

    :cond_0
    iput-boolean v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mIsAudiokitKaraokeBindSuccess:Z

    const/16 p1, 0x5a

    invoke-virtual {p0, p1}, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->setVolume(I)I

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->HWGetKaraokeSupport()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->onDeviceSupported(Z)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v2}, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->onDeviceSupported(Z)V

    goto :goto_0

    :cond_2
    iput-boolean v2, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mIsAudiokitKaraokeBindSuccess:Z

    goto :goto_0

    :cond_3
    iput-boolean v2, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mIsAudiokitBindSuccess:Z

    goto :goto_0

    :cond_4
    iput-boolean v2, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mIsAudiokitBindSuccess:Z

    iput-boolean v2, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mIsAudiokitKaraokeBindSuccess:Z

    invoke-virtual {p0, v2}, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->onDeviceSupported(Z)V

    goto :goto_0

    :cond_5
    invoke-direct {p0}, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->initKaraokeFeature()V

    iput-boolean v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mIsAudiokitBindSuccess:Z

    :goto_0
    return-void
.end method

.method public setVolume(I)I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mHwAudioKaraokeFeatureKit:Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/bae/router/device/HWEarBackDeviceSupport;->mIsAudiokitKaraokeBindSuccess:Z

    if-eqz v1, :cond_0

    sget-object v1, Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit$ParameName;->CMD_SET_VOCAL_VOLUME_BASE:Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit$ParameName;

    invoke-virtual {v0, v1, p1}, Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit;->setParameter(Lcom/huawei/multimedia/audiokit/interfaces/HwAudioKaraokeFeatureKit$ParameName;I)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    return p1
.end method
