.class Lcom/muf/sdk/rtc/unity/GameRTC$1;
.super Ljava/lang/Object;
.source "GameRTC.java"

# interfaces
.implements Lcom/muf/sdk/rtc/GameRTCEventHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/rtc/unity/GameRTC;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/muf/sdk/rtc/unity/GameRTC;


# direct methods
.method constructor <init>(Lcom/muf/sdk/rtc/unity/GameRTC;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/unity/GameRTC;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioPlaybackDeviceChanged(I)V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "deviceType"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/unity/GameRTC;

    const-string v1, "onAudioPlaybackDeviceChanged"

    invoke-static {p1, v1, v0}, Lcom/muf/sdk/rtc/unity/GameRTC;->access$000(Lcom/muf/sdk/rtc/unity/GameRTC;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onAudioSendEnabled(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "roomId"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p1, "userId"

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "enable"

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/unity/GameRTC;

    const-string p2, "onAudioSendEnabled"

    invoke-static {p1, p2, v0}, Lcom/muf/sdk/rtc/unity/GameRTC;->access$000(Lcom/muf/sdk/rtc/unity/GameRTC;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onAudioVolumeIndication(Ljava/lang/String;[Ljava/lang/String;[II)V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "roomId"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p1, "userNames"

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p1, "volumes"

    invoke-virtual {v0, p1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p1, "totalVolume"

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/unity/GameRTC;

    const-string p2, "onAudioVolumeIndication"

    invoke-static {p1, p2, v0}, Lcom/muf/sdk/rtc/unity/GameRTC;->access$000(Lcom/muf/sdk/rtc/unity/GameRTC;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onConnectionStateChanged(I)V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "state"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/unity/GameRTC;

    const-string v1, "onConnectionStateChanged"

    invoke-static {p1, v1, v0}, Lcom/muf/sdk/rtc/unity/GameRTC;->access$000(Lcom/muf/sdk/rtc/unity/GameRTC;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onEngineWarning(I)V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "code"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/unity/GameRTC;

    const-string v1, "onEngineWarning"

    invoke-static {p1, v1, v0}, Lcom/muf/sdk/rtc/unity/GameRTC;->access$000(Lcom/muf/sdk/rtc/unity/GameRTC;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onJoinRoomResult(Ljava/lang/String;Ljava/lang/String;IZI)V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "roomId"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p1, "userId"

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "code"

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "isRejoined"

    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "elapsed"

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/unity/GameRTC;

    const-string p2, "onJoinRoomResult"

    invoke-static {p1, p2, v0}, Lcom/muf/sdk/rtc/unity/GameRTC;->access$000(Lcom/muf/sdk/rtc/unity/GameRTC;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onLeaveRoom(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "roomId"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/unity/GameRTC;

    const-string v1, "onLeaveRoom"

    invoke-static {p1, v1, v0}, Lcom/muf/sdk/rtc/unity/GameRTC;->access$000(Lcom/muf/sdk/rtc/unity/GameRTC;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onLogReport(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "logType"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "logContent"

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/unity/GameRTC;

    const-string p2, "onLogReport"

    invoke-static {p1, p2, v0}, Lcom/muf/sdk/rtc/unity/GameRTC;->access$000(Lcom/muf/sdk/rtc/unity/GameRTC;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onLoggerMessage(ILjava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "logLevel"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p1, "var2"

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p1, "var3"

    invoke-virtual {p3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/unity/GameRTC;

    const-string p2, "onLoggerMessage"

    invoke-static {p1, p2, v0}, Lcom/muf/sdk/rtc/unity/GameRTC;->access$000(Lcom/muf/sdk/rtc/unity/GameRTC;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onMicrophoneEnabled(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "roomId"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p1, "userId"

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "enable"

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/unity/GameRTC;

    const-string p2, "onMicrophoneEnabled"

    invoke-static {p1, p2, v0}, Lcom/muf/sdk/rtc/unity/GameRTC;->access$000(Lcom/muf/sdk/rtc/unity/GameRTC;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onNetworkQuality(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "roomId"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p1, "userId"

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p1, "txQuality"

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p1, "rxQuality"

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/unity/GameRTC;

    const-string p2, "onNetworkQuality"

    invoke-static {p1, p2, v0}, Lcom/muf/sdk/rtc/unity/GameRTC;->access$000(Lcom/muf/sdk/rtc/unity/GameRTC;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onRoomError(Ljava/lang/String;I)V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "roomId"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "code"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/unity/GameRTC;

    const-string p2, "onRoomError"

    invoke-static {p1, p2, v0}, Lcom/muf/sdk/rtc/unity/GameRTC;->access$000(Lcom/muf/sdk/rtc/unity/GameRTC;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onRoomWarning(Ljava/lang/String;I)V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "roomId"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "code"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/unity/GameRTC;

    const-string p2, "onRoomWarning"

    invoke-static {p1, p2, v0}, Lcom/muf/sdk/rtc/unity/GameRTC;->access$000(Lcom/muf/sdk/rtc/unity/GameRTC;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onSpeakerphoneEnabled(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "roomId"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p1, "userId"

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "enable"

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/unity/GameRTC;

    const-string p2, "onSpeakerphoneEnabled"

    invoke-static {p1, p2, v0}, Lcom/muf/sdk/rtc/unity/GameRTC;->access$000(Lcom/muf/sdk/rtc/unity/GameRTC;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onUserJoined(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "roomId"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p1, "userId"

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/unity/GameRTC;

    const-string p2, "onUserJoined"

    invoke-static {p1, p2, v0}, Lcom/muf/sdk/rtc/unity/GameRTC;->access$000(Lcom/muf/sdk/rtc/unity/GameRTC;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onUserLeave(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "roomId"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p1, "userId"

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "reason"

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC$1;->this$0:Lcom/muf/sdk/rtc/unity/GameRTC;

    const-string p2, "onUserLeave"

    invoke-static {p1, p2, v0}, Lcom/muf/sdk/rtc/unity/GameRTC;->access$000(Lcom/muf/sdk/rtc/unity/GameRTC;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method
