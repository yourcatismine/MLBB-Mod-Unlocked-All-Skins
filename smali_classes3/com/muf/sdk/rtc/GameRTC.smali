.class public Lcom/muf/sdk/rtc/GameRTC;
.super Ljava/lang/Object;
.source "GameRTC.java"


# static fields
.field private static TAG:Ljava/lang/String; = "GameRTC"


# instance fields
.field private rtc:Lcom/ss/bytertc/engine/GameRTCEngine;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/muf/sdk/rtc/GameRTCEventHandler;)V
    .locals 5

    const-string v0, "app_version"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string/jumbo v3, "rtc.device_id"

    const-string v4, "device_id"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v3, "rtc.aid"

    const-string v4, "aid"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v3, "rtc.privacy"

    const/4 v4, 0x1

    invoke-virtual {p2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v0, "rtc.common_extra_info"

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Lcom/ss/bytertc/engine/game/GameRTCEngineConfig;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/game/GameRTCEngineConfig;-><init>()V

    const-string v2, "app_id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/ss/bytertc/engine/game/GameRTCEngineConfig;->appId:Ljava/lang/String;

    new-instance v1, Lcom/muf/sdk/rtc/GameRTC$1;

    invoke-direct {v1, p0, p3}, Lcom/muf/sdk/rtc/GameRTC$1;-><init>(Lcom/muf/sdk/rtc/GameRTC;Lcom/muf/sdk/rtc/GameRTCEventHandler;)V

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v0, v1, p2}, Lcom/ss/bytertc/engine/GameRTCEngine;->create(Landroid/content/Context;Lcom/ss/bytertc/engine/game/GameRTCEngineConfig;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;)Lcom/ss/bytertc/engine/GameRTCEngine;

    move-result-object p1

    iput-object p1, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-object p2, Lcom/muf/sdk/rtc/GameRTC;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "GameRTC, Throwable: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public destroyEngine()V
    .locals 0

    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngine;->destroy()V

    return-void
.end method

.method public enableAudioReceive(Ljava/lang/String;Ljava/lang/String;Z)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ss/bytertc/engine/GameRTCEngine;->enableAudioReceive(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p1

    return p1
.end method

.method public enableAudioSend(Ljava/lang/String;Z)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    invoke-virtual {v0, p1, p2}, Lcom/ss/bytertc/engine/GameRTCEngine;->enableAudioSend(Ljava/lang/String;Z)I

    move-result p1

    return p1
.end method

.method public enableMicrophone(Ljava/lang/String;Z)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    invoke-virtual {v0, p1, p2}, Lcom/ss/bytertc/engine/GameRTCEngine;->enableMicrophone(Ljava/lang/String;Z)I

    move-result p1

    return p1
.end method

.method public enableRequestAudioFocus(Z)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/GameRTCEngine;->enableRequestAudioFocus(Z)V

    return-void
.end method

.method public enableSpeakerphone(Ljava/lang/String;Z)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    invoke-virtual {v0, p1, p2}, Lcom/ss/bytertc/engine/GameRTCEngine;->enableSpeakerphone(Ljava/lang/String;Z)I

    move-result p1

    return p1
.end method

.method public joinRoom(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZZI)I
    .locals 2

    new-instance v0, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig;-><init>()V

    const/4 v1, 0x1

    if-ne p4, v1, :cond_0

    sget-object p4, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;->RTC_ROOM_WORLD:Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;

    goto :goto_0

    :cond_0
    sget-object p4, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;->RTC_ROOM_TEAM:Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;

    :goto_0
    iput-object p4, v0, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig;->roomType:Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;

    iput-boolean p5, v0, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig;->enableRangeAudio:Z

    iput-boolean p6, v0, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig;->enableSpatialAudio:Z

    iput p7, v0, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig;->audioVolumeIndicationInterval:I

    iget-object p4, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    invoke-virtual {p4, p1, p2, p3, v0}, Lcom/ss/bytertc/engine/GameRTCEngine;->joinRoom(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/game/GameRTCRoomConfig;)I

    move-result p1

    return p1
.end method

.method public leaveRoom(Ljava/lang/String;)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/GameRTCEngine;->leaveRoom(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public setAudioProfile(I)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    invoke-static {p1}, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->fromInt(I)Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/GameRTCEngine;->setAudioProfile(Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;)V

    return-void
.end method

.method public setAudioScenario(I)V
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngine$AudioScenarioType;->AUDIO_SCENARIO_MUSIC:Lcom/ss/bytertc/engine/GameRTCEngine$AudioScenarioType;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngine$AudioScenarioType;->AUDIO_SCENARIO_MEDIA:Lcom/ss/bytertc/engine/GameRTCEngine$AudioScenarioType;

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngine$AudioScenarioType;->AUDIO_SCENARIO_COMMUNICATION:Lcom/ss/bytertc/engine/GameRTCEngine$AudioScenarioType;

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngine$AudioScenarioType;->AUDIO_SCENARIO_HIGH_QUALITY_COMMUNICATION:Lcom/ss/bytertc/engine/GameRTCEngine$AudioScenarioType;

    :goto_0
    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/GameRTCEngine;->setAudioScenario(Lcom/ss/bytertc/engine/GameRTCEngine$AudioScenarioType;)V

    return-void
.end method

.method public setPlaybackVolume(I)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/GameRTCEngine;->setPlaybackVolume(I)I

    move-result p1

    return p1
.end method

.method public setRecordingVolume(I)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/GameRTCEngine;->setRecordingVolume(I)I

    move-result p1

    return p1
.end method

.method public setRemoteAudioPlaybackVolume(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ss/bytertc/engine/GameRTCEngine;->setRemoteAudioPlaybackVolume(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public setVoiceChangerType(I)V
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngine$VoiceChangerType;->VOICE_CHANGER_ORIGINAL:Lcom/ss/bytertc/engine/GameRTCEngine$VoiceChangerType;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngine$VoiceChangerType;->VOICE_CHANGER_ROBOT:Lcom/ss/bytertc/engine/GameRTCEngine$VoiceChangerType;

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngine$VoiceChangerType;->VOICE_CHANGER_VIBRATO:Lcom/ss/bytertc/engine/GameRTCEngine$VoiceChangerType;

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngine$VoiceChangerType;->VOICE_CHANGER_MINIONST:Lcom/ss/bytertc/engine/GameRTCEngine$VoiceChangerType;

    goto :goto_0

    :cond_3
    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngine$VoiceChangerType;->VOICE_CHANGER_CHIPMUNK:Lcom/ss/bytertc/engine/GameRTCEngine$VoiceChangerType;

    goto :goto_0

    :cond_4
    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngine$VoiceChangerType;->VOICE_CHANGER_GIANT:Lcom/ss/bytertc/engine/GameRTCEngine$VoiceChangerType;

    :goto_0
    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/GameRTCEngine;->setVoiceChangerType(Lcom/ss/bytertc/engine/GameRTCEngine$VoiceChangerType;)V

    return-void
.end method

.method public setVoiceReverbType(I)V
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngine$VoiceReverbType;->VOICE_REVERB_ORIGINAL:Lcom/ss/bytertc/engine/GameRTCEngine$VoiceReverbType;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngine$VoiceReverbType;->VOICE_REVERB_STUDIO:Lcom/ss/bytertc/engine/GameRTCEngine$VoiceReverbType;

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngine$VoiceReverbType;->VOICE_REVERB_KTV:Lcom/ss/bytertc/engine/GameRTCEngine$VoiceReverbType;

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngine$VoiceReverbType;->VOICE_REVERB_ETHEREAL:Lcom/ss/bytertc/engine/GameRTCEngine$VoiceReverbType;

    goto :goto_0

    :cond_3
    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngine$VoiceReverbType;->VOICE_REVERB_CONCERT:Lcom/ss/bytertc/engine/GameRTCEngine$VoiceReverbType;

    goto :goto_0

    :cond_4
    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngine$VoiceReverbType;->VOICE_REVERB_ECHO:Lcom/ss/bytertc/engine/GameRTCEngine$VoiceReverbType;

    :goto_0
    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/GameRTCEngine;->setVoiceReverbType(Lcom/ss/bytertc/engine/GameRTCEngine$VoiceReverbType;)V

    return-void
.end method

.method public updateOrientation(Ljava/lang/String;FFFFFFFFF)I
    .locals 13

    move-object v0, p0

    iget-object v1, v0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    new-instance v12, Lcom/ss/bytertc/engine/game/GameRTCOrientationInfo;

    move-object v2, v12

    move v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    invoke-direct/range {v2 .. v11}, Lcom/ss/bytertc/engine/game/GameRTCOrientationInfo;-><init>(FFFFFFFFF)V

    move-object v2, p1

    invoke-virtual {v1, p1, v12}, Lcom/ss/bytertc/engine/GameRTCEngine;->updateOrientation(Ljava/lang/String;Lcom/ss/bytertc/engine/game/GameRTCOrientationInfo;)I

    move-result v1

    return v1
.end method

.method public updatePosition(Ljava/lang/String;III)I
    .locals 2

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    new-instance v1, Lcom/ss/bytertc/engine/game/GameRTCPositionInfo;

    invoke-direct {v1, p2, p3, p4}, Lcom/ss/bytertc/engine/game/GameRTCPositionInfo;-><init>(III)V

    invoke-virtual {v0, p1, v1}, Lcom/ss/bytertc/engine/GameRTCEngine;->updatePosition(Ljava/lang/String;Lcom/ss/bytertc/engine/game/GameRTCPositionInfo;)I

    move-result p1

    return p1
.end method

.method public updateReceiveRange(Ljava/lang/String;II)I
    .locals 2

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    new-instance v1, Lcom/ss/bytertc/engine/game/GameRTCReceiveRange;

    invoke-direct {v1, p2, p3}, Lcom/ss/bytertc/engine/game/GameRTCReceiveRange;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Lcom/ss/bytertc/engine/GameRTCEngine;->updateReceiveRange(Ljava/lang/String;Lcom/ss/bytertc/engine/game/GameRTCReceiveRange;)I

    move-result p1

    return p1
.end method

.method public updateToken(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC;->rtc:Lcom/ss/bytertc/engine/GameRTCEngine;

    invoke-virtual {v0, p1, p2}, Lcom/ss/bytertc/engine/GameRTCEngine;->updateToken(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method
