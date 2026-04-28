.class public Lcom/bytedance/bae/hwearback/XiaomEarback;
.super Ljava/lang/Object;
.source "XiaomEarback.java"

# interfaces
.implements Lcom/bytedance/bae/hwearback/IHardWareEarback;


# instance fields
.field private slientPlayer:Lcom/bytedance/bae/hwearback/SlientPlayer;

.field private webRtcAudioEarBack:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;

.field private xiaomiKtvHelper:Lcom/bytedance/bae/router/device/KaraokeMediaHelper;


# direct methods
.method public constructor <init>(Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->webRtcAudioEarBack:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;

    return-void
.end method


# virtual methods
.method public close()I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->xiaomiKtvHelper:Lcom/bytedance/bae/router/device/KaraokeMediaHelper;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->slientPlayer:Lcom/bytedance/bae/hwearback/SlientPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/bae/hwearback/SlientPlayer;->stop()V

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->xiaomiKtvHelper:Lcom/bytedance/bae/router/device/KaraokeMediaHelper;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->setPlayFeedbackParam(I)V

    return v1

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public init()I
    .locals 2

    new-instance v0, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;

    invoke-static {}, Lcom/bytedance/bae/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->xiaomiKtvHelper:Lcom/bytedance/bae/router/device/KaraokeMediaHelper;

    new-instance v0, Lcom/bytedance/bae/hwearback/SlientPlayer;

    invoke-direct {v0}, Lcom/bytedance/bae/hwearback/SlientPlayer;-><init>()V

    iput-object v0, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->slientPlayer:Lcom/bytedance/bae/hwearback/SlientPlayer;

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->xiaomiKtvHelper:Lcom/bytedance/bae/router/device/KaraokeMediaHelper;

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->isDeviceSupportKaraoke()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->xiaomiKtvHelper:Lcom/bytedance/bae/router/device/KaraokeMediaHelper;

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->openKTVDevice()V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->webRtcAudioEarBack:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/bae/hwearback/XiaomEarback;->isSupport()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->onHardwareEarbackSupported(Z)V

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public isSupport()Z
    .locals 3

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->xiaomiKtvHelper:Lcom/bytedance/bae/router/device/KaraokeMediaHelper;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->isDeviceSupportKaraoke()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->xiaomiKtvHelper:Lcom/bytedance/bae/router/device/KaraokeMediaHelper;

    invoke-static {}, Lcom/bytedance/bae/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->isAppSupportKaraoke(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public open()I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->xiaomiKtvHelper:Lcom/bytedance/bae/router/device/KaraokeMediaHelper;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->slientPlayer:Lcom/bytedance/bae/hwearback/SlientPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/bae/hwearback/SlientPlayer;->play()V

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->xiaomiKtvHelper:Lcom/bytedance/bae/router/device/KaraokeMediaHelper;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->setPlayFeedbackParam(I)V

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public release()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->xiaomiKtvHelper:Lcom/bytedance/bae/router/device/KaraokeMediaHelper;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/bae/hwearback/XiaomEarback;->close()I

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->xiaomiKtvHelper:Lcom/bytedance/bae/router/device/KaraokeMediaHelper;

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->closeKTVDevice()V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setEffect(I)I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->xiaomiKtvHelper:Lcom/bytedance/bae/router/device/KaraokeMediaHelper;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->setFeedbackEffect(I)V

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public setEqualizer(I)I
    .locals 0

    const/4 p1, -0x1

    return p1
.end method

.method public setVolume(I)I
    .locals 5

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/XiaomEarback;->xiaomiKtvHelper:Lcom/bytedance/bae/router/device/KaraokeMediaHelper;

    if-eqz v0, :cond_0

    const-wide/high16 v1, 0x402e000000000000L    # 15.0

    int-to-double v3, p1

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v1

    const-wide/high16 v1, 0x4059000000000000L    # 100.0

    div-double/2addr v3, v1

    double-to-int p1, v3

    invoke-virtual {v0, p1}, Lcom/bytedance/bae/router/device/KaraokeMediaHelper;->setMicVolParam(I)V

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method
