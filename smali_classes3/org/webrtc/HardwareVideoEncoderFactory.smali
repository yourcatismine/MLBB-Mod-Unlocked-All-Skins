.class public Lorg/webrtc/HardwareVideoEncoderFactory;
.super Ljava/lang/Object;
.source "HardwareVideoEncoderFactory.java"


# static fields
.field private static final QCOM_VP8_KEY_FRAME_INTERVAL_ANDROID_L_MS:I = 0x3a98

.field private static final QCOM_VP8_KEY_FRAME_INTERVAL_ANDROID_M_MS:I = 0x4e20

.field private static final QCOM_VP8_KEY_FRAME_INTERVAL_ANDROID_N_MS:I = 0x3a98

.field private static final TAG:Ljava/lang/String; = "HwVideoEncoderFactory"


# instance fields
.field private sharedContext:Lorg/webrtc/EglBase14$Context;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/webrtc/HardwareVideoEncoderFactory;->sharedContext:Lorg/webrtc/EglBase14$Context;

    return-void
.end method

.method private static findCodecForType(Lorg/webrtc/RXVideoCodecStandard;)Landroid/media/MediaCodecInfo;
    .locals 6

    const-string v0, "HwVideoEncoderFactory"

    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Landroid/media/MediaCodecList;->getCodecCount()I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    :try_start_1
    invoke-static {v3}, Landroid/media/MediaCodecList;->getCodecInfoAt(I)Landroid/media/MediaCodecInfo;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v4

    const-string v5, "Cannot retrieve encoder codec info"

    invoke-static {v0, v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v4, v1

    :goto_1
    if-eqz v4, :cond_1

    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_2

    :cond_0
    invoke-static {v4, p0}, Lorg/webrtc/HardwareVideoEncoderFactory;->isSupportedCodec(Landroid/media/MediaCodecInfo;Lorg/webrtc/RXVideoCodecStandard;)Z

    move-result v5

    if-eqz v5, :cond_1

    return-object v4

    :cond_1
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v1

    :catch_1
    move-exception p0

    const-string v2, "Cannot getCodecCount"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method private static getForcedKeyFrameIntervalMs(Lorg/webrtc/RXVideoCodecStandard;Ljava/lang/String;)I
    .locals 1

    sget-object v0, Lorg/webrtc/RXVideoCodecStandard;->VP8:Lorg/webrtc/RXVideoCodecStandard;

    if-ne p0, v0, :cond_3

    const-string p0, "OMX.qcom."

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p1, 0x15

    const/16 v0, 0x3a98

    if-eq p0, p1, :cond_2

    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p1, 0x16

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p1, 0x17

    if-ne p0, p1, :cond_1

    const/16 p0, 0x4e20

    return p0

    :cond_1
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le p0, p1, :cond_3

    :cond_2
    :goto_0
    return v0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method private static getKeyFrameIntervalSec(Lorg/webrtc/RXVideoCodecStandard;)I
    .locals 3

    sget-object v0, Lorg/webrtc/HardwareVideoEncoderFactory$1;->$SwitchMap$org$webrtc$RXVideoCodecStandard:[I

    invoke-virtual {p0}, Lorg/webrtc/RXVideoCodecStandard;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported VideoCodecType "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    const/16 p0, 0x64

    return p0

    :cond_2
    const/16 p0, 0x14

    return p0

    :cond_3
    const/16 p0, 0xf0

    return p0
.end method

.method public static getSupportedCodecs()[Lorg/webrtc/RXVideoCodecDesc;
    .locals 8

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x2

    new-array v2, v1, [Lorg/webrtc/RXVideoCodecStandard;

    sget-object v3, Lorg/webrtc/RXVideoCodecStandard;->ByteVC1:Lorg/webrtc/RXVideoCodecStandard;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lorg/webrtc/RXVideoCodecStandard;->H264:Lorg/webrtc/RXVideoCodecStandard;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    :goto_0
    if-ge v4, v1, :cond_3

    aget-object v3, v2, v4

    invoke-static {v3}, Lorg/webrtc/HardwareVideoEncoderFactory;->findCodecForType(Lorg/webrtc/RXVideoCodecStandard;)Landroid/media/MediaCodecInfo;

    move-result-object v5

    if-eqz v5, :cond_2

    sget-object v6, Lorg/webrtc/RXVideoCodecStandard;->ByteVC1:Lorg/webrtc/RXVideoCodecStandard;

    if-ne v3, v6, :cond_0

    invoke-static {v5, v3}, Lorg/webrtc/HardwareVideoEncoderFactory;->isSupportedCodec(Landroid/media/MediaCodecInfo;Lorg/webrtc/RXVideoCodecStandard;)Z

    move-result v6

    if-eqz v6, :cond_0

    new-instance v6, Lorg/webrtc/RXVideoCodecDesc;

    sget-object v7, Lorg/webrtc/RXVideoCodecProfile;->ByteVC1ProfileMain:Lorg/webrtc/RXVideoCodecProfile;

    invoke-direct {v6, v3, v7}, Lorg/webrtc/RXVideoCodecDesc;-><init>(Lorg/webrtc/RXVideoCodecStandard;Lorg/webrtc/RXVideoCodecProfile;)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    sget-object v6, Lorg/webrtc/RXVideoCodecStandard;->H264:Lorg/webrtc/RXVideoCodecStandard;

    if-ne v3, v6, :cond_2

    invoke-static {v5}, Lorg/webrtc/HardwareVideoEncoderFactory;->isH264HighProfileSupported(Landroid/media/MediaCodecInfo;)Z

    move-result v5

    if-eqz v5, :cond_1

    new-instance v5, Lorg/webrtc/RXVideoCodecDesc;

    sget-object v6, Lorg/webrtc/RXVideoCodecProfile;->ProfileHigh:Lorg/webrtc/RXVideoCodecProfile;

    invoke-direct {v5, v3, v6}, Lorg/webrtc/RXVideoCodecDesc;-><init>(Lorg/webrtc/RXVideoCodecStandard;Lorg/webrtc/RXVideoCodecProfile;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    new-instance v5, Lorg/webrtc/RXVideoCodecDesc;

    sget-object v6, Lorg/webrtc/RXVideoCodecProfile;->ProfileBaseline:Lorg/webrtc/RXVideoCodecProfile;

    invoke-direct {v5, v3, v6}, Lorg/webrtc/RXVideoCodecDesc;-><init>(Lorg/webrtc/RXVideoCodecStandard;Lorg/webrtc/RXVideoCodecProfile;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Lorg/webrtc/RXVideoCodecDesc;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/webrtc/RXVideoCodecDesc;

    return-object v0
.end method

.method private static isH264HighProfileSupported(Landroid/media/MediaCodecInfo;)Z
    .locals 2

    invoke-static {}, Lcom/bytedance/realx/RXDeviceInfo;->GetCpuModel()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Amlogic"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    return v0

    :cond_0
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-le p0, v1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method private static isHardwareSupportedInCurrentSdk(Landroid/media/MediaCodecInfo;Lorg/webrtc/RXVideoCodecStandard;)Z
    .locals 1

    sget-object v0, Lorg/webrtc/HardwareVideoEncoderFactory$1;->$SwitchMap$org$webrtc$RXVideoCodecStandard:[I

    invoke-virtual {p1}, Lorg/webrtc/RXVideoCodecStandard;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-static {p0}, Lorg/webrtc/HardwareVideoEncoderFactory;->isHardwareSupportedInCurrentSdkByteVC1(Landroid/media/MediaCodecInfo;)Z

    move-result p0

    return p0

    :cond_1
    invoke-static {p0}, Lorg/webrtc/HardwareVideoEncoderFactory;->isHardwareSupportedInCurrentSdkH264(Landroid/media/MediaCodecInfo;)Z

    move-result p0

    return p0
.end method

.method private static isHardwareSupportedInCurrentSdkByteVC1(Landroid/media/MediaCodecInfo;)Z
    .locals 3

    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "OMX.qcom."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const-string v0, "OMX.Exynos."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    const/4 v0, 0x0

    const/16 v2, 0x15

    if-eqz p0, :cond_2

    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p0, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1

    :cond_2
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p0, v2, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method private static isHardwareSupportedInCurrentSdkH264(Landroid/media/MediaCodecInfo;)Z
    .locals 3

    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "OMX.qcom."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const-string v0, "OMX.Exynos."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    const/4 v0, 0x0

    const/16 v2, 0x15

    if-eqz p0, :cond_2

    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p0, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1

    :cond_2
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p0, v2, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method private static isSupportedCodec(Landroid/media/MediaCodecInfo;Lorg/webrtc/RXVideoCodecStandard;)Z
    .locals 3

    invoke-static {p0, p1}, Lorg/webrtc/MediaCodecUtils;->codecSupportsType(Landroid/media/MediaCodecInfo;Lorg/webrtc/RXVideoCodecStandard;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lorg/webrtc/RXVideoCodecStandard;->mimeType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v0

    sget-object v2, Lorg/webrtc/MediaCodecUtils;->ENCODER_COLOR_FORMATS:[I

    invoke-static {v2, v0}, Lorg/webrtc/MediaCodecUtils;->selectColorFormat([ILandroid/media/MediaCodecInfo$CodecCapabilities;)Ljava/lang/Integer;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_1

    return v1

    :cond_1
    invoke-static {p0, p1}, Lorg/webrtc/HardwareVideoEncoderFactory;->isHardwareSupportedInCurrentSdk(Landroid/media/MediaCodecInfo;Lorg/webrtc/RXVideoCodecStandard;)Z

    move-result p0

    return p0

    :catch_0
    return v1
.end method

.method public static isTrustedCodec(Lorg/webrtc/RXVideoCodecDesc;)Z
    .locals 3

    invoke-virtual {p0}, Lorg/webrtc/RXVideoCodecDesc;->getStandard()Lorg/webrtc/RXVideoCodecStandard;

    move-result-object p0

    sget-object v0, Lorg/webrtc/RXVideoCodecStandard;->H264:Lorg/webrtc/RXVideoCodecStandard;

    const/4 v1, 0x0

    if-eq p0, v0, :cond_0

    return v1

    :cond_0
    invoke-static {p0}, Lorg/webrtc/HardwareVideoEncoderFactory;->findCodecForType(Lorg/webrtc/RXVideoCodecStandard;)Landroid/media/MediaCodecInfo;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    const-string v2, "HUAWEI"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "HONOR"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "OMX.qcom."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_3
    :goto_0
    return v1

    :cond_4
    :goto_1
    const-string p0, "HwVideoEncoderFactory"

    const-string v0, "get null or wrong codec"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method


# virtual methods
.method public createEncoder(Lorg/webrtc/RXVideoCodecDesc;)Lorg/webrtc/VideoEncoder;
    .locals 12

    invoke-virtual {p1}, Lorg/webrtc/RXVideoCodecDesc;->getStandard()Lorg/webrtc/RXVideoCodecStandard;

    move-result-object v0

    invoke-static {v0}, Lorg/webrtc/HardwareVideoEncoderFactory;->findCodecForType(Lorg/webrtc/RXVideoCodecStandard;)Landroid/media/MediaCodecInfo;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    :cond_0
    invoke-virtual {v1}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lorg/webrtc/RXVideoCodecStandard;->mimeType()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lorg/webrtc/MediaCodecUtils;->TEXTURE_COLOR_FORMATS:[I

    invoke-virtual {v1, v3}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v6

    invoke-static {v4, v6}, Lorg/webrtc/MediaCodecUtils;->selectColorFormat([ILandroid/media/MediaCodecInfo$CodecCapabilities;)Ljava/lang/Integer;

    move-result-object v7

    const-string v4, "HwVideoEncoderFactory"

    if-nez v7, :cond_1

    const-string/jumbo p1, "surfaceColorFormat is null object."

    invoke-static {v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :cond_1
    sget-object v6, Lorg/webrtc/MediaCodecUtils;->ENCODER_COLOR_FORMATS:[I

    invoke-virtual {v1, v3}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v1

    invoke-static {v6, v1}, Lorg/webrtc/MediaCodecUtils;->selectColorFormat([ILandroid/media/MediaCodecInfo$CodecCapabilities;)Ljava/lang/Integer;

    move-result-object v8

    if-nez v8, :cond_2

    const-string/jumbo p1, "yuvColorFormat is null object."

    invoke-static {v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :cond_2
    iget-object v1, p0, Lorg/webrtc/HardwareVideoEncoderFactory;->sharedContext:Lorg/webrtc/EglBase14$Context;

    if-nez v1, :cond_3

    const-string v1, "No shared EglBase.Context.  Encoders will not use texture mode."

    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    new-instance v1, Lorg/webrtc/HardwareVideoEncoder;

    new-instance v4, Lorg/webrtc/MediaCodecWrapperFactoryImpl;

    invoke-direct {v4}, Lorg/webrtc/MediaCodecWrapperFactoryImpl;-><init>()V

    invoke-static {v0}, Lorg/webrtc/HardwareVideoEncoderFactory;->getKeyFrameIntervalSec(Lorg/webrtc/RXVideoCodecStandard;)I

    move-result v9

    invoke-static {v0, v5}, Lorg/webrtc/HardwareVideoEncoderFactory;->getForcedKeyFrameIntervalMs(Lorg/webrtc/RXVideoCodecStandard;Ljava/lang/String;)I

    move-result v10

    iget-object v11, p0, Lorg/webrtc/HardwareVideoEncoderFactory;->sharedContext:Lorg/webrtc/EglBase14$Context;

    move-object v3, v1

    move-object v6, p1

    invoke-direct/range {v3 .. v11}, Lorg/webrtc/HardwareVideoEncoder;-><init>(Lorg/webrtc/MediaCodecWrapperFactory;Ljava/lang/String;Lorg/webrtc/RXVideoCodecDesc;Ljava/lang/Integer;Ljava/lang/Integer;IILorg/webrtc/EglBase14$Context;)V

    return-object v1
.end method

.method public setHardwareContext(Lorg/webrtc/EglBase$Context;)V
    .locals 1

    instance-of v0, p1, Lorg/webrtc/EglBase14$Context;

    if-eqz v0, :cond_0

    check-cast p1, Lorg/webrtc/EglBase14$Context;

    iput-object p1, p0, Lorg/webrtc/HardwareVideoEncoderFactory;->sharedContext:Lorg/webrtc/EglBase14$Context;

    :cond_0
    return-void
.end method
