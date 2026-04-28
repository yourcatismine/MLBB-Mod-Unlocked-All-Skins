.class public interface abstract Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;
.super Ljava/lang/Object;
.source "IGameRTCEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceWarning;,
        Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;,
        Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;,
        Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;,
        Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;,
        Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;,
        Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;,
        Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;,
        Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;,
        Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;,
        Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;,
        Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfo;
    }
.end annotation


# virtual methods
.method public abstract onAudioDeviceWarning(Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceWarning;)V
.end method

.method public abstract onAudioPlaybackDeviceChanged(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;)V
.end method

.method public abstract onAudioSendEnabled(Ljava/lang/String;Ljava/lang/String;Z)V
.end method

.method public abstract onAudioVolumeIndication(Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;I)V
.end method

.method public abstract onConnectionStateChanged(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;)V
.end method

.method public abstract onEngineWarning(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;)V
.end method

.method public abstract onJoinRoomResult(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;ZI)V
.end method

.method public abstract onLeaveRoom(Ljava/lang/String;)V
.end method

.method public abstract onLogReport(Ljava/lang/String;Lorg/json/JSONObject;)V
.end method

.method public abstract onLoggerMessage(Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V
.end method

.method public abstract onMicrophoneEnabled(Ljava/lang/String;Ljava/lang/String;Z)V
.end method

.method public abstract onNetworkQuality(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;)V
.end method

.method public abstract onRoomError(Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;)V
.end method

.method public abstract onRoomWarning(Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;)V
.end method

.method public abstract onSpeakerphoneEnabled(Ljava/lang/String;Ljava/lang/String;Z)V
.end method

.method public abstract onUserJoined(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract onUserLeave(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;)V
.end method
