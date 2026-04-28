.class public abstract Lcom/ss/bytertc/engine/RTCEngine;
.super Ljava/lang/Object;
.source "RTCEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/RTCEngine$TorchState;,
        Lcom/ss/bytertc/engine/RTCEngine$RecordingType;,
        Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;,
        Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;,
        Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;,
        Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;,
        Lcom/ss/bytertc/engine/RTCEngine$SubscribeFallbackOptions;,
        Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;,
        Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;,
        Lcom/ss/bytertc/engine/RTCEngine$AudioProfileType;,
        Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;,
        Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;,
        Lcom/ss/bytertc/engine/RTCEngine$ClientRole;,
        Lcom/ss/bytertc/engine/RTCEngine$DivideModel;,
        Lcom/ss/bytertc/engine/RTCEngine$BackgroundMode;,
        Lcom/ss/bytertc/engine/RTCEngine$RangeAudioMode;,
        Lcom/ss/bytertc/engine/RTCEngine$SubscribeMode;,
        Lcom/ss/bytertc/engine/RTCEngine$RtcMode;,
        Lcom/ss/bytertc/engine/RTCEngine$Env;,
        Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;,
        Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;,
        Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;,
        Lcom/ss/bytertc/engine/RTCEngine$RtcRenderViewType;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RtcEngine"

.field private static mInstance:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

.field protected static mRtcEglContextChecker:Lcom/ss/bytertc/engine/utils/RTCEglContextChecker;

.field protected static mRtcNativeLibraryLoader:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderImpl;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderImpl;-><init>()V

    sput-object v0, Lcom/ss/bytertc/engine/RTCEngine;->mRtcNativeLibraryLoader:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized create(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;)Lcom/ss/bytertc/engine/RTCEngine;
    .locals 2

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, p1, p2, v1}, Lcom/ss/bytertc/engine/RTCEngine;->createShared(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;Ljava/lang/Object;)Lcom/ss/bytertc/engine/RTCEngine;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized create(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;Landroid/opengl/EGLContext;)Lcom/ss/bytertc/engine/RTCEngine;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine;

    monitor-enter v0

    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lcom/ss/bytertc/engine/RTCEngine;->createShared(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;Ljava/lang/Object;)Lcom/ss/bytertc/engine/RTCEngine;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized create(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;Lcom/ss/bytertc/engine/RTCEngine$Env;Landroid/opengl/EGLContext;)Lcom/ss/bytertc/engine/RTCEngine;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine;

    monitor-enter v0

    :try_start_0
    invoke-static {p3}, Lcom/ss/bytertc/engine/RTCEngine;->setEnv(Lcom/ss/bytertc/engine/RTCEngine$Env;)I

    invoke-static {p0, p1, p2, p4}, Lcom/ss/bytertc/engine/RTCEngine;->createShared(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;Ljava/lang/Object;)Lcom/ss/bytertc/engine/RTCEngine;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized create(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;Lcom/ss/bytertc/engine/RTCEngine$Env;Ljavax/microedition/khronos/egl/EGLContext;)Lcom/ss/bytertc/engine/RTCEngine;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine;

    monitor-enter v0

    :try_start_0
    invoke-static {p3}, Lcom/ss/bytertc/engine/RTCEngine;->setEnv(Lcom/ss/bytertc/engine/RTCEngine$Env;)I

    invoke-static {p0, p1, p2, p4}, Lcom/ss/bytertc/engine/RTCEngine;->createShared(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;Ljava/lang/Object;)Lcom/ss/bytertc/engine/RTCEngine;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized create(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;Ljava/lang/Object;)Lcom/ss/bytertc/engine/RTCEngine;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine;

    monitor-enter v0

    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lcom/ss/bytertc/engine/RTCEngine;->createShared(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;Ljava/lang/Object;)Lcom/ss/bytertc/engine/RTCEngine;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized create(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;Ljavax/microedition/khronos/egl/EGLContext;)Lcom/ss/bytertc/engine/RTCEngine;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine;

    monitor-enter v0

    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lcom/ss/bytertc/engine/RTCEngine;->createShared(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;Ljava/lang/Object;)Lcom/ss/bytertc/engine/RTCEngine;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized createAudioDeviceManager(Lcom/ss/bytertc/engine/IRTCAudioDeviceManager$IRTCAudioDeviceEventHandler;)Lcom/ss/bytertc/engine/IRTCAudioDeviceManager;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine;

    monitor-enter v0

    :try_start_0
    invoke-static {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->createAudioDeviceManager(Lcom/ss/bytertc/engine/IRTCAudioDeviceManager$IRTCAudioDeviceEventHandler;)Lcom/ss/bytertc/engine/IRTCAudioDeviceManager;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized createEngine(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;Ljava/lang/Object;Lorg/json/JSONObject;)Lcom/ss/bytertc/engine/RTCEngine;
    .locals 9

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine;

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    :try_start_0
    new-instance v8, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    move-object v2, v8

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;Ljava/lang/Object;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v8

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :catch_0
    monitor-exit v0

    return-object v1

    :cond_0
    monitor-exit v0

    return-object v1
.end method

.method protected static declared-synchronized createShared(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;Ljava/lang/Object;)Lcom/ss/bytertc/engine/RTCEngine;
    .locals 9

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine;

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    :try_start_0
    sget-object v2, Lcom/ss/bytertc/engine/RTCEngine;->mInstance:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    :try_start_1
    new-instance v2, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    const/4 v8, 0x0

    move-object v3, v2

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v3 .. v8}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;Ljava/lang/Object;Lorg/json/JSONObject;)V

    sput-object v2, Lcom/ss/bytertc/engine/RTCEngine;->mInstance:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    monitor-exit v0

    return-object v1

    :cond_0
    :goto_0
    :try_start_2
    sget-object p0, Lcom/ss/bytertc/engine/RTCEngine;->mInstance:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_1
    monitor-exit v0

    return-object v1
.end method

.method public static declared-synchronized destroy()V
    .locals 2

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/bytertc/engine/RTCEngine;->mInstance:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->doDestroy()V

    const/4 v1, 0x0

    sput-object v1, Lcom/ss/bytertc/engine/RTCEngine;->mInstance:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    sput-object v1, Lcom/ss/bytertc/engine/RTCEngine;->mRtcNativeLibraryLoader:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;

    sput-object v1, Lcom/ss/bytertc/engine/RTCEngine;->mRtcEglContextChecker:Lcom/ss/bytertc/engine/utils/RTCEglContextChecker;

    invoke-static {}, Ljava/lang/System;->gc()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized destroyEngine(Lcom/ss/bytertc/engine/RTCEngine;)V
    .locals 2

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine;

    monitor-enter v0

    if-eqz p0, :cond_1

    :try_start_0
    sget-object v1, Lcom/ss/bytertc/engine/RTCEngine;->mInstance:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    if-ne p0, v1, :cond_0

    invoke-static {}, Lcom/ss/bytertc/engine/RTCEngine;->destroy()V

    goto :goto_0

    :cond_0
    check-cast p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->doDestroy()V

    invoke-static {}, Ljava/lang/System;->gc()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_1
    :goto_0
    monitor-exit v0

    return-void
.end method

.method public static getErrorDescription(I)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getErrorDescription(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getSdkVersion()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getSdkVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static setDeviceId(Ljava/lang/String;)I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->setDeviceId(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static setEnv(Lcom/ss/bytertc/engine/RTCEngine$Env;)I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->setEnv(Lcom/ss/bytertc/engine/RTCEngine$Env;)I

    move-result p0

    return p0
.end method

.method public static setHttpClient(Lcom/ss/bytertc/engine/RTCHttpClient;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->setRtcHttpClient(Lcom/ss/bytertc/engine/RTCHttpClient;)V

    return-void
.end method

.method public static setParameters(Ljava/lang/String;)I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->setParameters(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static setRtcEglContextChecker(Lcom/ss/bytertc/engine/utils/RTCEglContextChecker;)V
    .locals 0

    if-eqz p0, :cond_0

    sput-object p0, Lcom/ss/bytertc/engine/RTCEngine;->mRtcEglContextChecker:Lcom/ss/bytertc/engine/utils/RTCEglContextChecker;

    invoke-static {p0}, Lorg/webrtc/EglBase$-CC;->setEglContextChecker(Lorg/webrtc/EglBase$EglContextChecker;)V

    :cond_0
    return-void
.end method

.method public static setRtcNativeLibraryLoader(Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "set rtc native library loader"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngine"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    sput-object p0, Lcom/ss/bytertc/engine/RTCEngine;->mRtcNativeLibraryLoader:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;

    return-void
.end method


# virtual methods
.method public abstract EnableRangeAudio(Z)I
.end method

.method public abstract SetAudioRecvMode(Lcom/ss/bytertc/engine/RTCEngine$RangeAudioMode;)I
.end method

.method public abstract SetAudioSendMode(Lcom/ss/bytertc/engine/RTCEngine$RangeAudioMode;)I
.end method

.method public abstract SetRtcMode(Lcom/ss/bytertc/engine/RTCEngine$RtcMode;)I
.end method

.method public abstract SetTeamId(Ljava/lang/String;)I
.end method

.method public abstract UpdateAudioRecvRange(II)I
.end method

.method public abstract UpdateSelfPosition(III)I
.end method

.method public abstract adjustAudioMixingPlayoutVolume(I)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract adjustAudioMixingPublishVolume(I)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract adjustAudioMixingVolume(I)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract appendVideoEffectNodes(Ljava/util/List;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation
.end method

.method public abstract checkVideoEffectLicense(Landroid/content/Context;Ljava/lang/String;)I
.end method

.method public abstract createRoom(Ljava/lang/String;)Lcom/ss/bytertc/engine/IRTCRoom;
.end method

.method public abstract disableAudioFrameCallback(Lcom/ss/bytertc/engine/data/AudioFrameCallbackMethod;)V
.end method

.method public abstract disableExternalAudioDevice()V
.end method

.method public abstract disableVirtualBackground()I
.end method

.method public abstract enableAudioFrameCallback(Lcom/ss/bytertc/engine/data/AudioFrameCallbackMethod;Lcom/ss/bytertc/engine/data/AudioFormat;)V
.end method

.method public abstract enableAudioPropertiesReport(Lcom/ss/bytertc/engine/data/AudioPropertiesConfig;)V
.end method

.method public abstract enableAutoSubscribe(Lcom/ss/bytertc/engine/RTCEngine$SubscribeMode;Lcom/ss/bytertc/engine/RTCEngine$SubscribeMode;)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract enableExternalAudioDevice(Lcom/ss/bytertc/engine/data/AudioFormat;Lcom/ss/bytertc/engine/data/AudioFormat;)V
.end method

.method public abstract enablePlaybackDucking(Z)V
.end method

.method public abstract enableSimulcastMode(Z)I
.end method

.method public abstract enableSubscribeLocalStream(Z)V
.end method

.method public abstract enableVideoEffect(Z)I
.end method

.method public abstract enableVirtualBackground(Lcom/ss/bytertc/engine/data/VirtualBackgroundSource;)I
.end method

.method public abstract enableVocalInstrumentBalance(Z)V
.end method

.method public abstract feedback(Ljava/util/List;Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;",
            ">;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation
.end method

.method public abstract getAudioMixingCurrentPosition()I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract getAudioMixingDuration()I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract getAudioMixingManager()Lcom/ss/bytertc/engine/audio/IAudioMixingManager;
.end method

.method public abstract getAudioMixingStreamCachedFrameNum()I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract getCameraZoomMaxRatio()F
.end method

.method public abstract getEffectVolume(I)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract getPeerOnlineStatus(Ljava/lang/String;)V
.end method

.method public abstract getPositionAudioRender()Lcom/ss/bytertc/engine/audio/IPositionAudioRender;
.end method

.method public abstract initVirtualBackground(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
.end method

.method public abstract isCameraTorchSupported()Z
.end method

.method public abstract isCameraZoomSupported()Z
.end method

.method public abstract isSpeakerphoneEnabled()Z
.end method

.method public abstract joinRoom(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/UserInfo;Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract joinRoom(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/UserInfo;Lcom/ss/bytertc/engine/RTCRoomConfig;)I
.end method

.method public abstract leaveRoom()I
.end method

.method public abstract login(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract logout()V
.end method

.method public abstract muteAllRemoteAudio(Lcom/ss/bytertc/engine/data/MuteState;)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract muteAllRemoteVideo(Lcom/ss/bytertc/engine/data/MuteState;)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract muteAudioPlayback(Lcom/ss/bytertc/engine/data/MuteState;)V
.end method

.method public abstract muteLocalAudio(Lcom/ss/bytertc/engine/data/MuteState;)V
.end method

.method public abstract muteLocalVideo(Lcom/ss/bytertc/engine/data/MuteState;)V
.end method

.method public abstract muteRemoteAudio(Ljava/lang/String;Lcom/ss/bytertc/engine/data/MuteState;)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract muteRemoteVideo(Ljava/lang/String;Lcom/ss/bytertc/engine/data/MuteState;)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract pauseAllEffects()I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract pauseAllSubscribedStream(Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;)V
.end method

.method public abstract pauseAudioMixing()I
.end method

.method public abstract pauseEffect(I)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract pauseForwardStreamToAllRooms()V
.end method

.method public abstract playEffect(ILjava/lang/String;ZII)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract preloadEffect(ILjava/lang/String;)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract publish()I
.end method

.method public abstract publishScreen()I
.end method

.method public abstract publishScreen(Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)I
.end method

.method public abstract publishStream(Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)I
.end method

.method public abstract pullExternalAudioFrame(Lcom/ss/bytertc/engine/utils/AudioFrame;)I
.end method

.method public abstract pushAudioMixingStreamData([BI)Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract pushExternalAudioFrame(Lcom/ss/bytertc/engine/utils/AudioFrame;)I
.end method

.method public abstract pushExternalEncodedVideoFrame(Lcom/ss/bytertc/engine/data/StreamIndex;ILcom/ss/bytertc/engine/mediaio/RTCEncodedVideoFrame;)Z
.end method

.method public abstract pushExternalVideoFrame(Lcom/ss/bytertc/engine/video/VideoFrame;)Z
.end method

.method public abstract pushExternalVideoFrame(Lcom/ss/bytertc/engine/video/VideoFrame;Z)Z
.end method

.method public abstract pushScreenAudioFrame(Lcom/ss/bytertc/engine/utils/AudioFrame;)I
.end method

.method public abstract pushScreenFrame(Lcom/ss/bytertc/engine/video/VideoFrame;)Z
.end method

.method public abstract registerAudioFrameObserver(Lcom/ss/bytertc/engine/IAudioFrameObserver;)I
.end method

.method public abstract registerFaceDetectionObserver(Lcom/ss/bytertc/engine/video/IFaceDetectionObserver;I)I
.end method

.method public abstract registerLocalAudioProcessor(Lcom/ss/bytertc/engine/IAudioProcessor;Lcom/ss/bytertc/engine/data/AudioFormat;)I
.end method

.method public abstract registerLocalEncodedVideoFrameObserver(Lcom/ss/bytertc/engine/mediaio/ILocalEncodedVideoFrameObserver;)V
.end method

.method public abstract registerLocalVideoProcessor(Lcom/ss/bytertc/engine/video/IVideoProcessor;Lcom/ss/bytertc/engine/video/VideoPreprocessorConfig;)I
.end method

.method public abstract registerMetadataObserver(Lcom/ss/bytertc/engine/IMetadataObserver;)V
.end method

.method public abstract registerRemoteEncodedVideoFrameObserver(Lcom/ss/bytertc/engine/mediaio/IRemoteEncodedVideoFrameObserver;)V
.end method

.method public abstract removeVideoEffectNodes(Ljava/util/List;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation
.end method

.method public abstract replaceBackground(Lcom/ss/bytertc/engine/RTCEngine$BackgroundMode;Lcom/ss/bytertc/engine/RTCEngine$DivideModel;)I
.end method

.method public abstract requestRemoteVideoKeyFrame(Lcom/ss/bytertc/engine/data/RemoteStreamKey;)V
.end method

.method public abstract resumeAllEffects()I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract resumeAllSubscribedStream(Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;)V
.end method

.method public abstract resumeAudioMixing()I
.end method

.method public abstract resumeEffect(I)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract resumeForwardStreamToAllRooms()V
.end method

.method public abstract sendRoomBinaryMessage([B)J
.end method

.method public abstract sendRoomMessage(Ljava/lang/String;)J
.end method

.method public abstract sendSEIMessage(Lcom/ss/bytertc/engine/data/StreamIndex;[BI)I
.end method

.method public abstract sendServerBinaryMessage([B)J
.end method

.method public abstract sendServerMessage(Ljava/lang/String;)J
.end method

.method public abstract sendStreamSyncInfo([BLcom/ss/bytertc/engine/data/StreamSycnInfoConfig;)I
.end method

.method public abstract sendUserBinaryMessage(Ljava/lang/String;[B)J
.end method

.method public abstract sendUserBinaryMessageOutsideRoom(Ljava/lang/String;[B)J
.end method

.method public abstract sendUserMessage(Ljava/lang/String;Ljava/lang/String;)J
.end method

.method public abstract sendUserMessageOutsideRoom(Ljava/lang/String;Ljava/lang/String;)J
.end method

.method public abstract setAudioMixingPosition(I)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract setAudioPlaybackDevice(Lcom/ss/bytertc/engine/data/AudioPlaybackDevice;)I
.end method

.method public abstract setAudioPlayoutMixStream(ZII)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract setAudioProfile(Lcom/ss/bytertc/engine/RTCEngine$AudioProfileType;)V
.end method

.method public abstract setAudioScenario(Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;)V
.end method

.method public abstract setAudioVolumeIndicationInterval(I)V
.end method

.method public abstract setBusinessId(Ljava/lang/String;)I
.end method

.method public abstract setCameraTorch(Lcom/ss/bytertc/engine/RTCEngine$TorchState;)I
.end method

.method public abstract setCameraZoomRatio(F)I
.end method

.method public abstract setCaptureVolume(Lcom/ss/bytertc/engine/data/StreamIndex;I)V
.end method

.method public abstract setCustomizeEncryptHandler(Lcom/ss/bytertc/engine/handler/RTCEncryptHandler;)V
.end method

.method public abstract setEarMonitorMode(Lcom/ss/bytertc/engine/data/EarMonitorMode;)V
.end method

.method public abstract setEarMonitorVolume(I)V
.end method

.method public abstract setEffectsVolume(I)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract setEncryptInfo(ILjava/lang/String;)V
.end method

.method public abstract setExternalVideoEncoderEventHandler(Lcom/ss/bytertc/engine/handler/IExternalVideoEncoderEventHandler;)V
.end method

.method public abstract setInternalEventHandler(Lcom/ss/bytertc/engine/handler/IRTCEngineInternalEventHandler;)V
.end method

.method public abstract setLocalVideoCanvas(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/VideoCanvas;)I
.end method

.method public abstract setLocalVideoMirrorMode(Lcom/ss/bytertc/engine/data/MirrorMode;)I
.end method

.method public abstract setLocalVideoMirrorType(Lcom/ss/bytertc/engine/data/MirrorType;)I
.end method

.method public abstract setLocalVideoSink(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/video/IVideoSink;I)V
.end method

.method public abstract setLocalVoicePitch(I)V
.end method

.method public abstract setOnDestroyCompletedCallback(Ljava/lang/Runnable;)V
.end method

.method public abstract setPlaybackVolume(I)V
.end method

.method public abstract setPublicStreamVideoCanvas(Ljava/lang/String;Lcom/ss/bytertc/engine/VideoCanvas;)I
.end method

.method public abstract setPublicStreamVideoSink(Ljava/lang/String;Lcom/ss/bytertc/engine/video/IVideoSink;I)V
.end method

.method public abstract setPublishFallbackOption(Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;)I
.end method

.method public abstract setRecordingVolume(I)V
.end method

.method public abstract setRemoteAudioPlaybackVolume(Ljava/lang/String;I)V
.end method

.method public abstract setRemoteUserPriority(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;)I
.end method

.method public abstract setRemoteVideoCanvas(Ljava/lang/String;Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/VideoCanvas;)I
.end method

.method public abstract setRemoteVideoConfig(Ljava/lang/String;Lcom/ss/bytertc/engine/data/RemoteVideoConfig;)I
.end method

.method public abstract setRemoteVideoSink(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/video/IVideoSink;I)V
.end method

.method public abstract setRtcEngineEventHandler(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;)V
.end method

.method public abstract setRuntimeParameters(Lorg/json/JSONObject;)V
.end method

.method public abstract setScreenAudioSourceType(Lcom/ss/bytertc/engine/data/AudioSourceType;)V
.end method

.method public abstract setScreenAudioStreamIndex(Lcom/ss/bytertc/engine/data/StreamIndex;)V
.end method

.method public abstract setScreenVideoEncoderConfig(Lcom/ss/bytertc/engine/VideoEncoderConfig;)I
.end method

.method public abstract setServerParams(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract setSubscribeFallbackOption(Lcom/ss/bytertc/engine/RTCEngine$SubscribeFallbackOptions;)I
.end method

.method public abstract setUserRole(Lcom/ss/bytertc/engine/RTCEngine$ClientRole;)I
.end method

.method public abstract setUserVisibility(Z)I
.end method

.method public abstract setVideoCaptureConfig(Lcom/ss/bytertc/engine/video/VideoCaptureConfig;)I
.end method

.method public abstract setVideoDecoderConfig(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/video/VideoDecoderConfig;)V
.end method

.method public abstract setVideoEffectAlgoModelPath(Ljava/lang/String;)V
.end method

.method public abstract setVideoEffectAlgoModelResourceFinder(JJ)I
.end method

.method public abstract setVideoEffectColorFilter(Ljava/lang/String;)I
.end method

.method public abstract setVideoEffectColorFilterIntensity(F)I
.end method

.method public abstract setVideoEffectExpressionDetect(Lcom/ss/bytertc/engine/video/VideoEffectExpressionConfig;)I
.end method

.method public abstract setVideoEffectNodes(Ljava/util/List;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation
.end method

.method public abstract setVideoEncoderConfig(Lcom/ss/bytertc/engine/VideoEncoderConfig;)I
.end method

.method public abstract setVideoEncoderConfig(Lcom/ss/bytertc/engine/data/StreamIndex;Ljava/util/List;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ss/bytertc/engine/data/StreamIndex;",
            "Ljava/util/List<",
            "Lcom/ss/bytertc/engine/VideoStreamDescription;",
            ">;)I"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract setVideoEncoderConfig(Ljava/util/List;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ss/bytertc/engine/VideoStreamDescription;",
            ">;)I"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract setVideoEncoderConfig(Ljava/util/List;Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ss/bytertc/engine/VideoStreamDescription;",
            ">;",
            "Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;",
            ")I"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract setVideoEncoderConfig([Lcom/ss/bytertc/engine/VideoEncoderConfig;)I
.end method

.method public abstract setVideoInputType(Lcom/ss/bytertc/engine/data/MediaInputType;)V
.end method

.method public abstract setVideoRotationMode(Lcom/ss/bytertc/engine/data/VideoRotationMode;)I
.end method

.method public abstract setVideoSourceType(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/data/VideoSourceType;)V
.end method

.method public abstract setVideoSourceType(Lcom/ss/bytertc/engine/data/VideoSourceType;)V
.end method

.method public abstract setVoiceChangerType(Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;)V
.end method

.method public abstract setVoiceReverbType(Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;)V
.end method

.method public abstract setVolumeOfEffect(II)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract setupLocalVideoRender(Lcom/ss/bytertc/engine/mediaio/IVideoSink;Ljava/lang/String;)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract setupRemoteVideoRender(Lcom/ss/bytertc/engine/mediaio/IVideoSink;Ljava/lang/String;)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract setupRemoteVideoRender(Lcom/ss/bytertc/engine/mediaio/IVideoSink;Ljava/lang/String;Ljava/lang/String;)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract startASR(Lcom/ss/bytertc/engine/data/RTCASRConfig;Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler;)V
.end method

.method public abstract startAudioCapture()V
.end method

.method public abstract startAudioMixing(Ljava/lang/String;ZZI)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract startCloudRendering(Ljava/lang/String;)V
.end method

.method public abstract startFileRecording(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/data/RecordingConfig;Lcom/ss/bytertc/engine/RTCEngine$RecordingType;)I
.end method

.method public abstract startForwardStreamToRooms(Ljava/util/List;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ss/bytertc/engine/data/ForwardStreamInfo;",
            ">;)I"
        }
    .end annotation
.end method

.method public abstract startLiveTranscoding(Ljava/lang/String;Lcom/ss/bytertc/engine/live/LiveTranscoding;Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;)V
.end method

.method public abstract startNetworkDetection(ZIZI)Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;
.end method

.method public abstract startPlayPublicStream(Ljava/lang/String;)I
.end method

.method public abstract startPushPublicStream(Ljava/lang/String;Lcom/ss/bytertc/engine/publicstream/PublicStreaming;)I
.end method

.method public abstract startScreenAudioCapture()V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract startScreenCapture(Lcom/ss/bytertc/engine/data/ScreenMediaType;Landroid/content/Intent;)V
.end method

.method public abstract startScreenSharing(Landroid/content/Intent;Lcom/ss/bytertc/engine/video/ScreenSharingParameters;)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract startScreenVideoCapture(Landroid/content/Intent;)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract startVideoCapture()V
.end method

.method public abstract stopASR()V
.end method

.method public abstract stopAllEffects()I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract stopAudioCapture()V
.end method

.method public abstract stopAudioMixing()I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract stopCloudRendering()V
.end method

.method public abstract stopEffect(I)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract stopFileRecording(Lcom/ss/bytertc/engine/data/StreamIndex;)V
.end method

.method public abstract stopForwardStreamToRooms()V
.end method

.method public abstract stopLiveTranscoding(Ljava/lang/String;)V
.end method

.method public abstract stopNetworkDetection()V
.end method

.method public abstract stopPlayPublicStream(Ljava/lang/String;)I
.end method

.method public abstract stopPushPublicStream(Ljava/lang/String;)I
.end method

.method public abstract stopScreenAudioCapture()V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract stopScreenCapture()V
.end method

.method public abstract stopScreenSharing()I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract stopScreenVideoCapture()I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract stopVideoCapture()V
.end method

.method public abstract subscribeScreen(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
.end method

.method public abstract subscribeStream(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
.end method

.method public abstract subscribeStream(Ljava/lang/String;Lcom/ss/bytertc/engine/SubscribeConfig;)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract subscribeUserStream(Ljava/lang/String;Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;Lcom/ss/bytertc/engine/SubscribeVideoConfig;)V
.end method

.method public abstract switchCamera(Lcom/ss/bytertc/engine/data/CameraId;)I
.end method

.method public abstract unSubscribe(Ljava/lang/String;Z)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract unloadAllEffects()I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract unloadEffect(I)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract unpublish()I
.end method

.method public abstract unpublishScreen()I
.end method

.method public abstract unpublishScreen(Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)I
.end method

.method public abstract unpublishStream(Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)I
.end method

.method public abstract unsubscribeScreen(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
.end method

.method public abstract unsubscribeStream(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
.end method

.method public abstract updateCloudRendering(Ljava/lang/String;)V
.end method

.method public abstract updateForwardStreamToRooms(Ljava/util/List;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ss/bytertc/engine/data/ForwardStreamInfo;",
            ">;)I"
        }
    .end annotation
.end method

.method public abstract updateLiveTranscoding(Ljava/lang/String;Lcom/ss/bytertc/engine/live/LiveTranscoding;)V
.end method

.method public abstract updateLocalVideoCanvas(Lcom/ss/bytertc/engine/data/StreamIndex;II)I
.end method

.method public abstract updateLoginToken(Ljava/lang/String;)V
.end method

.method public abstract updatePublicStreamParam(Ljava/lang/String;Lcom/ss/bytertc/engine/publicstream/PublicStreaming;)I
.end method

.method public abstract updateRemoteVideoCanvas(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/data/StreamIndex;II)V
.end method

.method public abstract updateScreenCapture(Lcom/ss/bytertc/engine/data/ScreenMediaType;)V
.end method

.method public abstract updateScreenSharingParameters(Lcom/ss/bytertc/engine/video/ScreenSharingParameters;)I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract updateToken(Ljava/lang/String;)I
.end method

.method public abstract updateVideoEffectNode(Ljava/lang/String;Ljava/lang/String;F)I
.end method
