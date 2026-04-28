.class public abstract Lcom/ss/bytertc/engine/GameRTCEngine;
.super Ljava/lang/Object;
.source "GameRTCEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/GameRTCEngine$VoiceReverbType;,
        Lcom/ss/bytertc/engine/GameRTCEngine$VoiceChangerType;,
        Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;,
        Lcom/ss/bytertc/engine/GameRTCEngine$AudioScenarioType;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "GameRTCEngine"

.field private static mInstance:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

.field protected static mRtcNativeLibraryLoader:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderImpl;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderImpl;-><init>()V

    sput-object v0, Lcom/ss/bytertc/engine/GameRTCEngine;->mRtcNativeLibraryLoader:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized create(Landroid/content/Context;Lcom/ss/bytertc/engine/game/GameRTCEngineConfig;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;)Lcom/ss/bytertc/engine/GameRTCEngine;
    .locals 2

    const-class v0, Lcom/ss/bytertc/engine/GameRTCEngine;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/bytertc/engine/GameRTCEngine;->mInstance:Lcom/ss/bytertc/engine/GameRTCEngineImpl;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    :try_start_1
    new-instance v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;-><init>(Landroid/content/Context;Lcom/ss/bytertc/engine/game/GameRTCEngineConfig;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;)V

    sput-object v1, Lcom/ss/bytertc/engine/GameRTCEngine;->mInstance:Lcom/ss/bytertc/engine/GameRTCEngineImpl;
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    :goto_0
    :try_start_2
    sget-object p0, Lcom/ss/bytertc/engine/GameRTCEngine;->mInstance:Lcom/ss/bytertc/engine/GameRTCEngineImpl;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized destroy()V
    .locals 2

    const-class v0, Lcom/ss/bytertc/engine/GameRTCEngine;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/bytertc/engine/GameRTCEngine;->mInstance:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->doDestroy()V

    const/4 v1, 0x0

    sput-object v1, Lcom/ss/bytertc/engine/GameRTCEngine;->mInstance:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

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

.method public static getSdkVersion()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getSDKVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static setRtcNativeLibraryLoader(Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "set rtc native library loader "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GameRTCEngine"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    sput-object p0, Lcom/ss/bytertc/engine/GameRTCEngine;->mRtcNativeLibraryLoader:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;

    return-void
.end method


# virtual methods
.method public abstract DisableExternalAudioDevice()V
.end method

.method public abstract EnableExternalAudioDevice(Lcom/ss/bytertc/engine/data/AudioFormat;Lcom/ss/bytertc/engine/data/AudioFormat;)V
.end method

.method public abstract enableAudioReceive(Ljava/lang/String;Ljava/lang/String;Z)I
.end method

.method public abstract enableAudioSend(Ljava/lang/String;Z)I
.end method

.method public abstract enableMicrophone(Ljava/lang/String;Z)I
.end method

.method public abstract enableRequestAudioFocus(Z)V
.end method

.method public abstract enableSpeakerphone(Ljava/lang/String;Z)I
.end method

.method public abstract joinRoom(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/game/GameRTCRoomConfig;)I
.end method

.method public abstract leaveRoom(Ljava/lang/String;)I
.end method

.method public abstract pullExternalAudioFrame(Lcom/ss/bytertc/engine/utils/AudioFrame;)I
.end method

.method public abstract pushExternalAudioFrame(Lcom/ss/bytertc/engine/utils/AudioFrame;)I
.end method

.method public abstract setAudioProfile(Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;)V
.end method

.method public abstract setAudioScenario(Lcom/ss/bytertc/engine/GameRTCEngine$AudioScenarioType;)V
.end method

.method public abstract setPlaybackVolume(I)I
.end method

.method public abstract setRecordingVolume(I)I
.end method

.method public abstract setRemoteAudioPlaybackVolume(Ljava/lang/String;Ljava/lang/String;I)I
.end method

.method public abstract setVoiceChangerType(Lcom/ss/bytertc/engine/GameRTCEngine$VoiceChangerType;)V
.end method

.method public abstract setVoiceReverbType(Lcom/ss/bytertc/engine/GameRTCEngine$VoiceReverbType;)V
.end method

.method public abstract updateOrientation(Ljava/lang/String;Lcom/ss/bytertc/engine/game/GameRTCOrientationInfo;)I
.end method

.method public abstract updatePosition(Ljava/lang/String;Lcom/ss/bytertc/engine/game/GameRTCPositionInfo;)I
.end method

.method public abstract updateReceiveRange(Ljava/lang/String;Lcom/ss/bytertc/engine/game/GameRTCReceiveRange;)I
.end method

.method public abstract updateToken(Ljava/lang/String;Ljava/lang/String;)I
.end method
