.class public abstract Lcom/ss/bytertc/engine/handler/IRTCRoomEventHandler;
.super Ljava/lang/Object;
.source "IRTCRoomEventHandler.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioFramePlayStateChanged(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RtcUser;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FirstFramePlayState;)V
    .locals 0

    return-void
.end method

.method public onAudioFrameSendStateChanged(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RtcUser;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FirstFrameSendState;)V
    .locals 0

    return-void
.end method

.method public abstract onAudioStreamBanned(Ljava/lang/String;Z)V
.end method

.method public abstract onAudioVolumeIndication([Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$AudioVolumeInfo;II)V
.end method

.method public abstract onFirstLocalAudioFrame(Lcom/ss/bytertc/engine/data/StreamIndex;)V
.end method

.method public abstract onFirstLocalVideoFrameCaptured(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/data/VideoFrameInfo;)V
.end method

.method public abstract onFirstRemoteAudioFrame(Lcom/ss/bytertc/engine/data/RemoteStreamKey;)V
.end method

.method public abstract onFirstRemoteVideoFrameDecoded(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/data/VideoFrameInfo;)V
.end method

.method public abstract onFirstRemoteVideoFrameRendered(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/data/VideoFrameInfo;)V
.end method

.method public onForwardStreamEvent([Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo;)V
    .locals 0

    return-void
.end method

.method public onForwardStreamStateChanged([Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo;)V
    .locals 0

    return-void
.end method

.method public abstract onJoinRoomResult(Ljava/lang/String;Ljava/lang/String;III)V
.end method

.method public abstract onLeaveRoom(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;)V
.end method

.method public onLocalAudioStateChanged(Lcom/ss/bytertc/engine/data/LocalAudioStreamState;Lcom/ss/bytertc/engine/data/LocalAudioStreamError;)V
    .locals 0

    return-void
.end method

.method public abstract onLocalStreamStats(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalStreamStats;)V
.end method

.method public abstract onLocalVideoSizeChanged(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/data/VideoFrameInfo;)V
.end method

.method public onLocalVideoStateChanged(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamState;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;)V
    .locals 0

    return-void
.end method

.method public onPushPublicStreamResult(Ljava/lang/String;I)V
    .locals 0

    return-void
.end method

.method public onRemoteAudioStateChanged(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/data/RemoteAudioState;Lcom/ss/bytertc/engine/data/RemoteAudioStateChangeReason;)V
    .locals 0

    return-void
.end method

.method public abstract onRemoteStreamStats(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamStats;)V
.end method

.method public abstract onRemoteVideoSizeChanged(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/data/VideoFrameInfo;)V
.end method

.method public onRemoteVideoStateChanged(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoState;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;)V
    .locals 0

    return-void
.end method

.method public abstract onRoomBinaryMessageReceived(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
.end method

.method public abstract onRoomError(I)V
.end method

.method public abstract onRoomMessageReceived(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract onRoomMessageSendResult(JI)V
.end method

.method public abstract onRoomWarning(I)V
.end method

.method public abstract onRtcStats(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;)V
.end method

.method public onScreenVideoFramePlayStateChanged(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RtcUser;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FirstFramePlayState;)V
    .locals 0

    return-void
.end method

.method public onScreenVideoFrameSendStateChanged(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RtcUser;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FirstFrameSendState;)V
    .locals 0

    return-void
.end method

.method public onSimulcastSubscribeFallback(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;)V
    .locals 0

    return-void
.end method

.method public abstract onStreamAdd(Lcom/ss/bytertc/engine/RTCStream;)V
.end method

.method public abstract onStreamPublishSuccess(Ljava/lang/String;Z)V
.end method

.method public abstract onStreamRemove(Lcom/ss/bytertc/engine/RTCStream;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;)V
.end method

.method public abstract onStreamSubscribed(ILjava/lang/String;Lcom/ss/bytertc/engine/SubscribeConfig;)V
.end method

.method public onSubscribe(Ljava/lang/String;Z)V
    .locals 0

    return-void
.end method

.method public onUnSubscribe(Ljava/lang/String;Z)V
    .locals 0

    return-void
.end method

.method public abstract onUserBinaryMessageReceived(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
.end method

.method public abstract onUserEnableLocalAudio(Ljava/lang/String;Z)V
.end method

.method public abstract onUserJoined(Lcom/ss/bytertc/engine/UserInfo;I)V
.end method

.method public abstract onUserLeave(Ljava/lang/String;I)V
.end method

.method public abstract onUserMessageReceived(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract onUserMessageSendResult(JI)V
.end method

.method public abstract onUserMuteAudio(Ljava/lang/String;Lcom/ss/bytertc/engine/data/MuteState;)V
.end method

.method public abstract onUserMuteVideo(Ljava/lang/String;Lcom/ss/bytertc/engine/data/MuteState;)V
.end method

.method public abstract onUserPublishScreen(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
.end method

.method public abstract onUserPublishStream(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
.end method

.method public abstract onUserStartAudioCapture(Ljava/lang/String;)V
.end method

.method public abstract onUserStartVideoCapture(Ljava/lang/String;)V
.end method

.method public abstract onUserStopAudioCapture(Ljava/lang/String;)V
.end method

.method public abstract onUserStopVideoCapture(Ljava/lang/String;)V
.end method

.method public abstract onUserUnPublishScreen(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;)V
.end method

.method public abstract onUserUnPublishStream(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;)V
.end method

.method public onVideoFramePlayStateChanged(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RtcUser;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FirstFramePlayState;)V
    .locals 0

    return-void
.end method

.method public onVideoFrameSendStateChanged(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RtcUser;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FirstFrameSendState;)V
    .locals 0

    return-void
.end method

.method public abstract onVideoStreamBanned(Ljava/lang/String;Z)V
.end method
