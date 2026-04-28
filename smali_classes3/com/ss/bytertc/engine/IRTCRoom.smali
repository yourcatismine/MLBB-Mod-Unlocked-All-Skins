.class public abstract Lcom/ss/bytertc/engine/IRTCRoom;
.super Ljava/lang/Object;
.source "IRTCRoom.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract destroy()V
.end method

.method public abstract enableSubscribeLocalStream(Z)V
.end method

.method public abstract joinRoom(Ljava/lang/String;Lcom/ss/bytertc/engine/UserInfo;Lcom/ss/bytertc/engine/MultiRoomConfig;)I
.end method

.method public abstract joinRoom(Ljava/lang/String;Lcom/ss/bytertc/engine/UserInfo;Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract leaveRoom()V
.end method

.method public abstract muteAllRemoteAudio(Lcom/ss/bytertc/engine/data/MuteState;)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract muteAllRemoteVideo(Lcom/ss/bytertc/engine/data/MuteState;)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract muteRemoteAudio(Ljava/lang/String;Lcom/ss/bytertc/engine/data/MuteState;)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract muteRemoteVideo(Ljava/lang/String;Lcom/ss/bytertc/engine/data/MuteState;)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract pauseAllSubscribedStream(Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;)V
.end method

.method public abstract pauseForwardStreamToAllRooms()V
.end method

.method public abstract publish()V
.end method

.method public abstract publishScreen()V
.end method

.method public abstract publishScreen(Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
.end method

.method public abstract publishStream(Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
.end method

.method public abstract resumeAllSubscribedStream(Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;)V
.end method

.method public abstract resumeForwardStreamToAllRooms()V
.end method

.method public abstract sendRoomBinaryMessage([B)V
.end method

.method public abstract sendRoomMessage(Ljava/lang/String;)V
.end method

.method public abstract sendUserBinaryMessage(Ljava/lang/String;[B)V
.end method

.method public abstract sendUserMessage(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract setAudioVolumeIndicationInterval(I)V
.end method

.method public abstract setAutoSubscribe(Lcom/ss/bytertc/engine/RTCEngine$SubscribeMode;Lcom/ss/bytertc/engine/RTCEngine$SubscribeMode;)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract setCustomUserRole(Ljava/lang/String;)V
.end method

.method public abstract setRTCRoomEventHandler(Lcom/ss/bytertc/engine/handler/IRTCRoomEventHandler;)V
.end method

.method public abstract setRemoteAudioPlaybackVolume(Ljava/lang/String;I)V
.end method

.method public abstract setRemoteVideoCanvas(Ljava/lang/String;Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/VideoCanvas;)V
.end method

.method public abstract setRemoteVideoConfig(Ljava/lang/String;Lcom/ss/bytertc/engine/data/RemoteVideoConfig;)V
.end method

.method public abstract setUserRole(Lcom/ss/bytertc/engine/RTCEngine$ClientRole;)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract setUserVisibility(Z)V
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

.method public abstract startPushPublicStream(Ljava/lang/String;Lcom/ss/bytertc/engine/publicstream/PublicStreaming;)I
.end method

.method public abstract stopForwardStreamToRooms()V
.end method

.method public abstract stopLiveTranscoding(Ljava/lang/String;)V
.end method

.method public abstract stopPushPublicStream(Ljava/lang/String;)I
.end method

.method public abstract subscribe(Ljava/lang/String;Lcom/ss/bytertc/engine/SubscribeConfig;)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract subscribeScreen(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
.end method

.method public abstract subscribeStream(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
.end method

.method public abstract subscribeUserStream(Ljava/lang/String;Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;Lcom/ss/bytertc/engine/SubscribeVideoConfig;)V
.end method

.method public abstract unpublish()V
.end method

.method public abstract unpublishScreen()V
.end method

.method public abstract unpublishScreen(Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
.end method

.method public abstract unpublishStream(Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
.end method

.method public abstract unsubscribe(Ljava/lang/String;Z)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract unsubscribeScreen(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
.end method

.method public abstract unsubscribeStream(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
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

.method public abstract updatePublicStreamParam(Ljava/lang/String;Lcom/ss/bytertc/engine/publicstream/PublicStreaming;)I
.end method

.method public abstract updateToken(Ljava/lang/String;)V
.end method
