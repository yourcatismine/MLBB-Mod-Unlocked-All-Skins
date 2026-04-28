.class public Lcom/bytedance/bae/hwearback/VivoEarback;
.super Ljava/lang/Object;
.source "VivoEarback.java"

# interfaces
.implements Lcom/bytedance/bae/hwearback/IHardWareEarback;


# static fields
.field private static final TAG:Ljava/lang/String; = "com.bytedance.bae.hwearback.VivoEarback"


# instance fields
.field private slientPlayer:Lcom/bytedance/bae/hwearback/SlientPlayer;

.field private vivoKtvHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

.field private webRtcAudioEarBack:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->webRtcAudioEarBack:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;

    return-void
.end method


# virtual methods
.method public close()I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->vivoKtvHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->slientPlayer:Lcom/bytedance/bae/hwearback/SlientPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/bae/hwearback/SlientPlayer;->stop()V

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->vivoKtvHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->setPlayFeedbackParam(I)V

    return v1

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public init()I
    .locals 2

    new-instance v0, Lcom/bytedance/bae/router/device/VivoKTVHelper;

    invoke-static {}, Lcom/bytedance/bae/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/bytedance/bae/router/device/VivoKTVHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->vivoKtvHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

    new-instance v0, Lcom/bytedance/bae/hwearback/SlientPlayer;

    invoke-direct {v0}, Lcom/bytedance/bae/hwearback/SlientPlayer;-><init>()V

    iput-object v0, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->slientPlayer:Lcom/bytedance/bae/hwearback/SlientPlayer;

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->vivoKtvHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->isDeviceSupportKaraoke()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->vivoKtvHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->openKTVDevice()V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->webRtcAudioEarBack:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/bae/hwearback/VivoEarback;->isSupport()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->onHardwareEarbackSupported(Z)V

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public isSupport()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->vivoKtvHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->isDeviceSupportKaraoke()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public open()I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->vivoKtvHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->slientPlayer:Lcom/bytedance/bae/hwearback/SlientPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/bae/hwearback/SlientPlayer;->play()V

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->vivoKtvHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->setPlayFeedbackParam(I)V

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public release()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->vivoKtvHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/bae/hwearback/VivoEarback;->close()I

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->vivoKtvHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->closeKTVDevice()V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setEffect(I)I
    .locals 5

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->vivoKtvHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

    const/4 v1, -0x1

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    if-ltz p1, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->getEffectSize()I

    move-result v0

    if-gt p1, v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->vivoKtvHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

    invoke-virtual {v0, p1}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->setCustomMode(I)V

    return v2

    :cond_0
    sget-object v0, Lcom/bytedance/bae/hwearback/VivoEarback;->TAG:Ljava/lang/String;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v2

    iget-object v2, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->vivoKtvHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

    invoke-virtual {v2}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->getEffectSize()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v3, v4

    const/4 v2, 0x2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v2

    const-string p1, "ByteAudioEarBackEffect vivo valid is [%d,%d], value is %d, ignore it"

    invoke-static {p1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/bytedance/bae/base/BaeLogging;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return v1
.end method

.method public setEqualizer(I)I
    .locals 0

    const/4 p1, -0x1

    return p1
.end method

.method public setVolume(I)I
    .locals 5

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/VivoEarback;->vivoKtvHelper:Lcom/bytedance/bae/router/device/VivoKTVHelper;

    if-eqz v0, :cond_0

    const-wide/high16 v1, 0x402e000000000000L    # 15.0

    int-to-double v3, p1

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v1

    const-wide/high16 v1, 0x4059000000000000L    # 100.0

    div-double/2addr v3, v1

    double-to-int p1, v3

    invoke-virtual {v0, p1}, Lcom/bytedance/bae/router/device/VivoKTVHelper;->setMicVolParam(I)V

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method
