.class public Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;
.super Ljava/lang/Object;
.source "NativeRTCRoomFunctions.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native nativeDestory(J)V
.end method

.method public static native nativeEnableSubscribeLocalStream(JZ)V
.end method

.method public static native nativeJoinRoom(JLjava/lang/String;Lcom/ss/bytertc/engine/UserInfo;I)I
.end method

.method public static native nativeJoinRoomWithRoomConfig(JLjava/lang/String;Lcom/ss/bytertc/engine/UserInfo;Lcom/ss/bytertc/engine/MultiRoomConfig;)I
.end method

.method public static native nativeLeaveRoom(J)V
.end method

.method public static native nativeMuteAllRemoteAudio(JI)V
.end method

.method public static native nativeMuteAllRemoteVideo(JI)V
.end method

.method public static native nativeMuteRemoteAudio(JLjava/lang/String;I)V
.end method

.method public static native nativeMuteRemoteVideo(JLjava/lang/String;I)V
.end method

.method public static native nativePauseAllSubscribedStream(JI)V
.end method

.method public static native nativePublish(J)V
.end method

.method public static native nativePublishScreen(J)V
.end method

.method public static native nativePublishScreenWithMediaStreamType(JI)V
.end method

.method public static native nativePublishStream(JI)V
.end method

.method public static native nativeReleaseRTCRoomEventHandler(J)V
.end method

.method public static native nativeResumeAllSubscribedStream(JI)V
.end method

.method public static native nativeSendRoomBinaryMessage(J[B)V
.end method

.method public static native nativeSendRoomMessage(JLjava/lang/String;)V
.end method

.method public static native nativeSendUserBinaryMessage(JLjava/lang/String;[B)V
.end method

.method public static native nativeSendUserMessage(JLjava/lang/String;Ljava/lang/String;)V
.end method

.method public static native nativeSetAudioVolumeIndicationInterval(JI)V
.end method

.method public static native nativeSetAutoSubscribe(JII)V
.end method

.method public static native nativeSetCustomUserRole(JLjava/lang/String;)V
.end method

.method public static native nativeSetRTCRoomEventHandler(JLcom/ss/bytertc/engine/handler/RTCRoomEventHandler;)J
.end method

.method public static native nativeSetRemoteAudioPlaybackVolume(JLjava/lang/String;I)V
.end method

.method public static native nativeSetRemoteVideoConfig(JLjava/lang/String;III)V
.end method

.method public static native nativeSetUserRole(JI)V
.end method

.method public static native nativeSetUserVisibility(JZ)V
.end method

.method public static native nativeStartLiveTranscoding(JLjava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;)V
.end method

.method public static native nativeStartPushPublicStream(JLjava/lang/String;Ljava/lang/String;)I
.end method

.method public static native nativeStopLiveTranscoding(JLjava/lang/String;)V
.end method

.method public static native nativeStopPushPublicStream(JLjava/lang/String;)I
.end method

.method public static native nativeSubscribe(JLjava/lang/String;ZZZI)V
.end method

.method public static native nativeSubscribeScreenWithMediaStreamType(JLjava/lang/String;I)V
.end method

.method public static native nativeSubscribeStreamWithMediaStreamType(JLjava/lang/String;I)V
.end method

.method public static native nativeSubscribeUserStream(JLjava/lang/String;ZIII)V
.end method

.method public static native nativeUnpublish(J)V
.end method

.method public static native nativeUnpublishScreen(J)V
.end method

.method public static native nativeUnpublishScreenWithMediaStreamType(JI)V
.end method

.method public static native nativeUnpublishStream(JI)V
.end method

.method public static native nativeUnsubscribe(JLjava/lang/String;Z)V
.end method

.method public static native nativeUnsubscribeScreenWithMediaStreamType(JLjava/lang/String;I)V
.end method

.method public static native nativeUnsubscribeStreamWithMediaStreamType(JLjava/lang/String;I)V
.end method

.method public static native nativeUpdateLiveTranscoding(JLjava/lang/String;Ljava/lang/String;)V
.end method

.method public static native nativeUpdatePublicStreamParam(JLjava/lang/String;Ljava/lang/String;)I
.end method

.method public static native nativeUpdateToken(JLjava/lang/String;)V
.end method
