.class Lcom/muf/sdk/rtc/GameRTC$1;
.super Ljava/lang/Object;
.source "GameRTC.java"

# interfaces
.implements Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/rtc/GameRTC;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/muf/sdk/rtc/GameRTCEventHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/muf/sdk/rtc/GameRTC;

.field final synthetic val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;


# direct methods
.method constructor <init>(Lcom/muf/sdk/rtc/GameRTC;Lcom/muf/sdk/rtc/GameRTCEventHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/rtc/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/GameRTC;

    iput-object p2, p0, Lcom/muf/sdk/rtc/GameRTC$1;->val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic onAudioDeviceWarning(Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceWarning;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$-CC;->$default$onAudioDeviceWarning(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceWarning;)V

    return-void
.end method

.method public onAudioPlaybackDeviceChanged(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC$1;->val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->getValue()I

    move-result p1

    invoke-interface {v0, p1}, Lcom/muf/sdk/rtc/GameRTCEventHandler;->onAudioPlaybackDeviceChanged(I)V

    return-void
.end method

.method public onAudioSendEnabled(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC$1;->val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;

    invoke-interface {v0, p1, p2, p3}, Lcom/muf/sdk/rtc/GameRTCEventHandler;->onAudioSendEnabled(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public onAudioVolumeIndication(Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;I)V
    .locals 2

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC$1;->val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;

    iget-object v1, p2, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;->userNames:[Ljava/lang/String;

    iget-object p2, p2, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;->volumes:[I

    invoke-interface {v0, p1, v1, p2, p3}, Lcom/muf/sdk/rtc/GameRTCEventHandler;->onAudioVolumeIndication(Ljava/lang/String;[Ljava/lang/String;[II)V

    return-void
.end method

.method public onConnectionStateChanged(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC$1;->val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;->value()I

    move-result p1

    invoke-interface {v0, p1}, Lcom/muf/sdk/rtc/GameRTCEventHandler;->onConnectionStateChanged(I)V

    return-void
.end method

.method public onEngineWarning(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC$1;->val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->value()I

    move-result p1

    invoke-interface {v0, p1}, Lcom/muf/sdk/rtc/GameRTCEventHandler;->onEngineWarning(I)V

    return-void
.end method

.method public onJoinRoomResult(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;ZI)V
    .locals 6

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC$1;->val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;

    invoke-virtual {p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;->value()I

    move-result v3

    move-object v1, p1

    move-object v2, p2

    move v4, p4

    move v5, p5

    invoke-interface/range {v0 .. v5}, Lcom/muf/sdk/rtc/GameRTCEventHandler;->onJoinRoomResult(Ljava/lang/String;Ljava/lang/String;IZI)V

    return-void
.end method

.method public onLeaveRoom(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC$1;->val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;

    invoke-interface {v0, p1}, Lcom/muf/sdk/rtc/GameRTCEventHandler;->onLeaveRoom(Ljava/lang/String;)V

    return-void
.end method

.method public onLogReport(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC$1;->val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;

    invoke-interface {v0, p1, p2}, Lcom/muf/sdk/rtc/GameRTCEventHandler;->onLogReport(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public onLoggerMessage(Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC$1;->val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->ordinal()I

    move-result p1

    invoke-interface {v0, p1, p2, p3}, Lcom/muf/sdk/rtc/GameRTCEventHandler;->onLoggerMessage(ILjava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onMicrophoneEnabled(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC$1;->val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;

    invoke-interface {v0, p1, p2, p3}, Lcom/muf/sdk/rtc/GameRTCEventHandler;->onMicrophoneEnabled(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public onNetworkQuality(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC$1;->val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;

    invoke-virtual {p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;->value()I

    move-result p3

    invoke-virtual {p4}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;->value()I

    move-result p4

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/muf/sdk/rtc/GameRTCEventHandler;->onNetworkQuality(Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method public onRoomError(Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC$1;->val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;->value()I

    move-result p2

    invoke-interface {v0, p1, p2}, Lcom/muf/sdk/rtc/GameRTCEventHandler;->onRoomError(Ljava/lang/String;I)V

    return-void
.end method

.method public onRoomWarning(Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC$1;->val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;->value()I

    move-result p2

    invoke-interface {v0, p1, p2}, Lcom/muf/sdk/rtc/GameRTCEventHandler;->onRoomWarning(Ljava/lang/String;I)V

    return-void
.end method

.method public onSpeakerphoneEnabled(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC$1;->val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;

    invoke-interface {v0, p1, p2, p3}, Lcom/muf/sdk/rtc/GameRTCEventHandler;->onSpeakerphoneEnabled(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public onUserJoined(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC$1;->val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;

    invoke-interface {v0, p1, p2}, Lcom/muf/sdk/rtc/GameRTCEventHandler;->onUserJoined(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onUserLeave(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/GameRTC$1;->val$handler:Lcom/muf/sdk/rtc/GameRTCEventHandler;

    invoke-virtual {p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;->value()I

    move-result p3

    invoke-interface {v0, p1, p2, p3}, Lcom/muf/sdk/rtc/GameRTCEventHandler;->onUserLeave(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
