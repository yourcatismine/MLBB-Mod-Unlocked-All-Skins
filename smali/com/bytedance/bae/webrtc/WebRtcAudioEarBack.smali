.class public Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;
.super Ljava/lang/Object;
.source "WebRtcAudioEarBack.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "com.bytedance.bae.webrtc.WebRtcAudioEarBack"


# instance fields
.field private audioManager:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

.field private earback_type:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

.field hardWareEarback:Lcom/bytedance/bae/hwearback/IHardWareEarback;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/bae/webrtc/WebRtcAudioManager;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->audioManager:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    invoke-virtual {p0}, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->ByteAudioEarBackInit()V

    return-void
.end method


# virtual methods
.method public ByteAudioEarBackEffect(I)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->hardWareEarback:Lcom/bytedance/bae/hwearback/IHardWareEarback;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/bytedance/bae/hwearback/IHardWareEarback;->setEffect(I)I

    :cond_0
    return-void
.end method

.method public ByteAudioEarBackEnable(Z)I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->hardWareEarback:Lcom/bytedance/bae/hwearback/IHardWareEarback;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    invoke-interface {v0}, Lcom/bytedance/bae/hwearback/IHardWareEarback;->open()I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Lcom/bytedance/bae/hwearback/IHardWareEarback;->close()I

    move-result p1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    :goto_0
    return p1
.end method

.method public ByteAudioEarBackEqualizer(I)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->hardWareEarback:Lcom/bytedance/bae/hwearback/IHardWareEarback;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/bytedance/bae/hwearback/IHardWareEarback;->setEqualizer(I)I

    :cond_0
    return-void
.end method

.method public ByteAudioEarBackInit()V
    .locals 2

    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    const-string v1, "HUAWEI"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "HONOR"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "VIVO"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;->vivoEarBackType:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->earback_type:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    new-instance v0, Lcom/bytedance/bae/hwearback/VivoEarback;

    invoke-direct {v0, p0}, Lcom/bytedance/bae/hwearback/VivoEarback;-><init>(Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;)V

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->hardWareEarback:Lcom/bytedance/bae/hwearback/IHardWareEarback;

    goto :goto_1

    :cond_1
    const-string v1, "XIAOMI"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "Redmi"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    sget-object v0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;->openslesType:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->earback_type:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    goto :goto_1

    :cond_3
    :goto_0
    sget-object v0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;->hwEarBackType:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->earback_type:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    new-instance v0, Lcom/bytedance/bae/hwearback/HuaweiEarback;

    invoke-direct {v0, p0}, Lcom/bytedance/bae/hwearback/HuaweiEarback;-><init>(Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;)V

    iput-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->hardWareEarback:Lcom/bytedance/bae/hwearback/IHardWareEarback;

    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->hardWareEarback:Lcom/bytedance/bae/hwearback/IHardWareEarback;

    if-eqz v0, :cond_5

    invoke-interface {v0}, Lcom/bytedance/bae/hwearback/IHardWareEarback;->init()I

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->onHardwareEarbackSupported(Z)V

    :goto_2
    return-void
.end method

.method public ByteAudioEarBackRelease()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->hardWareEarback:Lcom/bytedance/bae/hwearback/IHardWareEarback;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/bytedance/bae/hwearback/IHardWareEarback;->release()I

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->onHardwareEarbackReleased(Z)V

    :cond_0
    return-void
.end method

.method public ByteAudioEarBackSetVolume(I)I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->hardWareEarback:Lcom/bytedance/bae/hwearback/IHardWareEarback;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/bytedance/bae/hwearback/IHardWareEarback;->setVolume(I)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    return p1
.end method

.method public ByteAudioEarBackSupport()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->hardWareEarback:Lcom/bytedance/bae/hwearback/IHardWareEarback;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/bytedance/bae/hwearback/IHardWareEarback;->isSupport()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onHardwareEarbackReleased(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->audioManager:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->onHardwareEarbackReleased(Z)V

    :cond_0
    return-void
.end method

.method public onHardwareEarbackSupported(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;->audioManager:Lcom/bytedance/bae/webrtc/WebRtcAudioManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/bae/webrtc/WebRtcAudioManager;->onHardwareEarbackSupported(Z)V

    :cond_0
    return-void
.end method
