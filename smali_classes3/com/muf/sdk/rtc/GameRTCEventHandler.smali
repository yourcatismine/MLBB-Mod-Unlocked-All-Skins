.class public interface abstract Lcom/muf/sdk/rtc/GameRTCEventHandler;
.super Ljava/lang/Object;
.source "GameRTCEventHandler.java"


# virtual methods
.method public abstract onAudioPlaybackDeviceChanged(I)V
.end method

.method public abstract onAudioSendEnabled(Ljava/lang/String;Ljava/lang/String;Z)V
.end method

.method public abstract onAudioVolumeIndication(Ljava/lang/String;[Ljava/lang/String;[II)V
.end method

.method public abstract onConnectionStateChanged(I)V
.end method

.method public abstract onEngineWarning(I)V
.end method

.method public abstract onJoinRoomResult(Ljava/lang/String;Ljava/lang/String;IZI)V
.end method

.method public abstract onLeaveRoom(Ljava/lang/String;)V
.end method

.method public abstract onLogReport(Ljava/lang/String;Lorg/json/JSONObject;)V
.end method

.method public abstract onLoggerMessage(ILjava/lang/String;Ljava/lang/Throwable;)V
.end method

.method public abstract onMicrophoneEnabled(Ljava/lang/String;Ljava/lang/String;Z)V
.end method

.method public abstract onNetworkQuality(Ljava/lang/String;Ljava/lang/String;II)V
.end method

.method public abstract onRoomError(Ljava/lang/String;I)V
.end method

.method public abstract onRoomWarning(Ljava/lang/String;I)V
.end method

.method public abstract onSpeakerphoneEnabled(Ljava/lang/String;Ljava/lang/String;Z)V
.end method

.method public abstract onUserJoined(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract onUserLeave(Ljava/lang/String;Ljava/lang/String;I)V
.end method
