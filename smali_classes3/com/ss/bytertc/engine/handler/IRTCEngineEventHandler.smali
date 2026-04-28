.class public abstract Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$MediaDeviceWarning;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$MediaDeviceError;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$MediaDeviceState;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$MediaDeviceType;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$UserMessageSendResult;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$USER_ONLINE_STATUS;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LoginErrorCode;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$TranscodingError;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$ProviderEvent;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RtcErrorCodeDescription;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$WarningCode;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$ErrorCode;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$SourceWantedData;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$PerformanceAlarmReason;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$PerformanceAlarmMode;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamStats;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalStreamStats;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalAudioStats;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteAudioStats;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStats;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStats;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$AudioVolumeInfo;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FirstFramePlayState;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FirstFrameSendState;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RtcUser;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$ConnectionState;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingState;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoState;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamState;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionLinkType;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStopReason;,
        Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQuality;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActiveSpeaker(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onActiveSpeaker(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onAudioDeviceStateChanged(Ljava/lang/String;Lcom/ss/bytertc/engine/type/AudioDeviceType;II)V
    .locals 0

    return-void
.end method

.method public onAudioDeviceWarning(Ljava/lang/String;Lcom/ss/bytertc/engine/type/AudioDeviceType;I)V
    .locals 0

    return-void
.end method

.method public onAudioEffectFinished(I)V
    .locals 0

    return-void
.end method

.method public onAudioFramePlayStateChanged(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RtcUser;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FirstFramePlayState;)V
    .locals 0

    return-void
.end method

.method public onAudioFrameSendStateChanged(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RtcUser;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FirstFrameSendState;)V
    .locals 0

    return-void
.end method

.method public onAudioMixingFinished()V
    .locals 0

    return-void
.end method

.method public onAudioMixingPlayingProgress(IJ)V
    .locals 0

    return-void
.end method

.method public onAudioMixingStateChanged(ILcom/ss/bytertc/engine/data/AudioMixingState;Lcom/ss/bytertc/engine/data/AudioMixingError;)V
    .locals 0

    return-void
.end method

.method public onAudioPlaybackDeviceChanged(Lcom/ss/bytertc/engine/data/AudioPlaybackDevice;)V
    .locals 0

    return-void
.end method

.method public onAudioStreamBanned(Ljava/lang/String;Z)V
    .locals 0

    return-void
.end method

.method public onAudioVolumeIndication([Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$AudioVolumeInfo;I)V
    .locals 0

    return-void
.end method

.method public onConnectionStateChanged(II)V
    .locals 0

    return-void
.end method

.method public onError(I)V
    .locals 0

    return-void
.end method

.method public onFirstLocalAudioFrame(Lcom/ss/bytertc/engine/data/StreamIndex;)V
    .locals 0

    return-void
.end method

.method public onFirstLocalVideoFrameCaptured(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/data/VideoFrameInfo;)V
    .locals 0

    return-void
.end method

.method public onFirstPublicStreamAudioFrame(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onFirstPublicStreamVideoFrameDecoded(Ljava/lang/String;Lcom/ss/bytertc/engine/data/VideoFrameInfo;)V
    .locals 0

    return-void
.end method

.method public onFirstRemoteAudioFrame(Lcom/ss/bytertc/engine/data/RemoteStreamKey;)V
    .locals 0

    return-void
.end method

.method public onFirstRemoteVideoFrameDecoded(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/data/VideoFrameInfo;)V
    .locals 0

    return-void
.end method

.method public onFirstRemoteVideoFrameRendered(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/data/VideoFrameInfo;)V
    .locals 0

    return-void
.end method

.method public onForwardStreamEvent([Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo;)V
    .locals 0

    return-void
.end method

.method public onForwardStreamStateChanged([Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo;)V
    .locals 0

    return-void
.end method

.method public onGetPeerOnlineStatus(Ljava/lang/String;I)V
    .locals 0

    return-void
.end method

.method public onHttpProxyState(I)V
    .locals 0

    return-void
.end method

.method public onHttpsProxyState(I)V
    .locals 0

    return-void
.end method

.method public onJoinRoomResult(Ljava/lang/String;Ljava/lang/String;III)V
    .locals 0

    return-void
.end method

.method public onLeaveRoom(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;)V
    .locals 0

    return-void
.end method

.method public onLocalAudioPropertiesReport([Lcom/ss/bytertc/engine/data/LocalAudioPropertiesInfo;)V
    .locals 0

    return-void
.end method

.method public onLocalAudioStateChanged(Lcom/ss/bytertc/engine/data/LocalAudioStreamState;Lcom/ss/bytertc/engine/data/LocalAudioStreamError;)V
    .locals 0

    return-void
.end method

.method public onLocalStreamStats(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalStreamStats;)V
    .locals 0

    return-void
.end method

.method public onLocalVideoSizeChanged(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/data/VideoFrameInfo;)V
    .locals 0

    return-void
.end method

.method public onLocalVideoStateChanged(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamState;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;)V
    .locals 0

    return-void
.end method

.method public onLogReport(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    return-void
.end method

.method public onLoggerMessage(Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method

.method public onLoginResult(Ljava/lang/String;II)V
    .locals 0

    return-void
.end method

.method public onLogout()V
    .locals 0

    return-void
.end method

.method public onMediaDeviceStateChanged(Ljava/lang/String;III)V
    .locals 0

    return-void
.end method

.method public onMediaDeviceWarning(Ljava/lang/String;II)V
    .locals 0

    return-void
.end method

.method public onMuteAllRemoteAudio(Ljava/lang/String;Lcom/ss/bytertc/engine/data/MuteState;)V
    .locals 0

    return-void
.end method

.method public onMuteAllRemoteVideo(Ljava/lang/String;Lcom/ss/bytertc/engine/data/MuteState;)V
    .locals 0

    return-void
.end method

.method public onNetworkDetectionResult(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionLinkType;IIDII)V
    .locals 0

    return-void
.end method

.method public onNetworkDetectionStopped(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStopReason;)V
    .locals 0

    return-void
.end method

.method public onNetworkQuality(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQualityStats;)V
    .locals 0

    return-void
.end method

.method public onNetworkTypeChanged(I)V
    .locals 0

    return-void
.end method

.method public onPerformanceAlarms(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$PerformanceAlarmMode;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$PerformanceAlarmReason;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$SourceWantedData;)V
    .locals 0

    return-void
.end method

.method public onPlayPublicStreamResult(Ljava/lang/String;I)V
    .locals 0

    return-void
.end method

.method public onPublicStreamSEIMessageReceived(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
    .locals 0

    return-void
.end method

.method public onPushPublicStreamResult(Ljava/lang/String;I)V
    .locals 0

    return-void
.end method

.method public onRecordingProgressUpdate(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/data/RecordingProgress;Lcom/ss/bytertc/engine/data/RecordingInfo;)V
    .locals 0

    return-void
.end method

.method public onRecordingStateUpdate(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingState;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;Lcom/ss/bytertc/engine/data/RecordingInfo;)V
    .locals 0

    return-void
.end method

.method public onRemoteAudioPropertiesReport([Lcom/ss/bytertc/engine/data/RemoteAudioPropertiesInfo;I)V
    .locals 0

    return-void
.end method

.method public onRemoteAudioStateChanged(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/data/RemoteAudioState;Lcom/ss/bytertc/engine/data/RemoteAudioStateChangeReason;)V
    .locals 0

    return-void
.end method

.method public onRemoteStreamStats(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamStats;)V
    .locals 0

    return-void
.end method

.method public onRemoteUserAudioRecvModeChange(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$RangeAudioMode;)V
    .locals 0

    return-void
.end method

.method public onRemoteUserAudioSendModeChange(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$RangeAudioMode;)V
    .locals 0

    return-void
.end method

.method public onRemoteVideoSizeChanged(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/data/VideoFrameInfo;)V
    .locals 0

    return-void
.end method

.method public onRemoteVideoStateChanged(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoState;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;)V
    .locals 0

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onRoomBinaryMessageReceived(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
    .locals 0

    return-void
.end method

.method public onRoomMessageReceived(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onRoomMessageSendResult(JI)V
    .locals 0

    return-void
.end method

.method public onRoomStats(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;)V
    .locals 0

    return-void
.end method

.method public onSEIMessageReceived(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Ljava/nio/ByteBuffer;)V
    .locals 0

    return-void
.end method

.method public onScreenVideoFramePlayStateChanged(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RtcUser;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FirstFramePlayState;)V
    .locals 0

    return-void
.end method

.method public onScreenVideoFrameSendStateChanged(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RtcUser;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FirstFrameSendState;)V
    .locals 0

    return-void
.end method

.method public onServerMessageSendResult(JI)V
    .locals 0

    return-void
.end method

.method public onServerParamsSetResult(I)V
    .locals 0

    return-void
.end method

.method public onSimulcastSubscribeFallback(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;)V
    .locals 0

    return-void
.end method

.method public onSocks5ProxyState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onStreamAdd(Lcom/ss/bytertc/engine/RTCStream;)V
    .locals 0

    return-void
.end method

.method public onStreamPublishSuccess(Ljava/lang/String;Z)V
    .locals 0

    return-void
.end method

.method public onStreamRemove(Lcom/ss/bytertc/engine/RTCStream;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;)V
    .locals 0

    return-void
.end method

.method public onStreamSubscribed(Lcom/ss/bytertc/engine/SubscribeState;Ljava/lang/String;Lcom/ss/bytertc/engine/SubscribeConfig;)V
    .locals 0

    return-void
.end method

.method public onStreamSyncInfoReceived(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/data/StreamSycnInfoConfig$SyncInfoStreamType;Ljava/nio/ByteBuffer;)V
    .locals 0

    return-void
.end method

.method public onSubscribe(Ljava/lang/String;Z)V
    .locals 0

    return-void
.end method

.method public onSysStats(Lcom/ss/bytertc/engine/SysStats;)V
    .locals 0

    return-void
.end method

.method public onUnSubscribe(Ljava/lang/String;Z)V
    .locals 0

    return-void
.end method

.method public onUserBinaryMessageReceived(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
    .locals 0

    return-void
.end method

.method public onUserBinaryMessageReceivedOutsideRoom(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
    .locals 0

    return-void
.end method

.method public onUserEnableLocalAudio(Ljava/lang/String;Z)V
    .locals 0

    return-void
.end method

.method public onUserJoined(Lcom/ss/bytertc/engine/UserInfo;I)V
    .locals 0

    return-void
.end method

.method public onUserLeave(Ljava/lang/String;I)V
    .locals 0

    return-void
.end method

.method public onUserMessageReceived(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onUserMessageReceivedOutsideRoom(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onUserMessageSendResult(JI)V
    .locals 0

    return-void
.end method

.method public onUserMessageSendResultOutsideRoom(JI)V
    .locals 0

    return-void
.end method

.method public onUserMuteAudio(Ljava/lang/String;Lcom/ss/bytertc/engine/data/MuteState;)V
    .locals 0

    return-void
.end method

.method public onUserMuteVideo(Ljava/lang/String;Lcom/ss/bytertc/engine/data/MuteState;)V
    .locals 0

    return-void
.end method

.method public onUserPublishScreen(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
    .locals 0

    return-void
.end method

.method public onUserPublishStream(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
    .locals 0

    return-void
.end method

.method public onUserStartAudioCapture(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onUserStartVideoCapture(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onUserStopAudioCapture(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onUserStopVideoCapture(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onUserUnPublishScreen(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;)V
    .locals 0

    return-void
.end method

.method public onUserUnPublishStream(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;)V
    .locals 0

    return-void
.end method

.method public onVideoDeviceStateChanged(Ljava/lang/String;Lcom/ss/bytertc/engine/type/VideoDeviceType;II)V
    .locals 0

    return-void
.end method

.method public onVideoDeviceWarning(Ljava/lang/String;Lcom/ss/bytertc/engine/type/VideoDeviceType;I)V
    .locals 0

    return-void
.end method

.method public onVideoFramePlayStateChanged(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RtcUser;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FirstFramePlayState;)V
    .locals 0

    return-void
.end method

.method public onVideoFrameSendStateChanged(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RtcUser;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FirstFrameSendState;)V
    .locals 0

    return-void
.end method

.method public onVideoStreamBanned(Ljava/lang/String;Z)V
    .locals 0

    return-void
.end method

.method public onWarning(I)V
    .locals 0

    return-void
.end method
