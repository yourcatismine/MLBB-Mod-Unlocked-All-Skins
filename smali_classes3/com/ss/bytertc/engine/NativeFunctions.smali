.class public final Lcom/ss/bytertc/engine/NativeFunctions;
.super Ljava/lang/Object;
.source "NativeFunctions.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native nativeAdjustAudioMixingPlayoutVolume(JI)I
.end method

.method public static native nativeAdjustAudioMixingPublishVolume(JI)I
.end method

.method public static native nativeAdjustAudioMixingVolume(JI)I
.end method

.method public static native nativeAppendVideoEffectNodes(J[Ljava/lang/String;)I
.end method

.method public static native nativeCheckVideoEffectLicense(Landroid/content/Context;JLjava/lang/String;)I
.end method

.method public static native nativeClearHardWareEncodeContext()V
.end method

.method public static native nativeCreateAudioDeviceManager(Lcom/ss/bytertc/engine/handler/RTCAudioDeviceEventHandler;)J
.end method

.method public static native nativeCreateEngine(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler;Ljava/lang/String;)J
.end method

.method public static native nativeCreateRtcRoom(JLjava/lang/String;)J
.end method

.method public static native nativeDestroyEngine(J)V
.end method

.method public static native nativeDisableAudioFrameCallback(JI)V
.end method

.method public static native nativeDisableExternalAudioDevice(J)V
.end method

.method public static native nativeDisableVirtualBackground(J)I
.end method

.method public static native nativeEnableAudioFrameCallback(JIII)V
.end method

.method public static native nativeEnableAudioPropertiesReport(JIZZ)V
.end method

.method public static native nativeEnableAutoSubscribe(JII)I
.end method

.method public static native nativeEnableCameraTorch(JZ)I
.end method

.method public static native nativeEnableExternalAudioDevice(JIIII)V
.end method

.method public static native nativeEnablePlaybackDucking(JZ)V
.end method

.method public static native nativeEnableRangeAudio(JZ)I
.end method

.method public static native nativeEnableSimulcastMode(JZ)V
.end method

.method public static native nativeEnableSubscribeLocalStream(JZ)I
.end method

.method public static native nativeEnableVideoEffect(JZ)I
.end method

.method public static native nativeEnableVirtualBackground(JIILjava/lang/String;)I
.end method

.method public static native nativeEnableVocalInstrumentBalance(JZ)V
.end method

.method public static native nativeGetAudioMixingCurrentPosition(J)I
.end method

.method public static native nativeGetAudioMixingDuration(J)I
.end method

.method public static native nativeGetAudioMixingManager(J)J
.end method

.method public static native nativeGetAudioMixingStreamCachedFrameNum(J)I
.end method

.method public static native nativeGetCameraZoomMaxRatio(J)F
.end method

.method public static native nativeGetEffectVolume(JI)I
.end method

.method public static native nativeGetErrorDescription(I)Ljava/lang/String;
.end method

.method public static native nativeGetPeerOnlineStatus(JLjava/lang/String;)V
.end method

.method public static native nativeGetPositionAudioRender(J)J
.end method

.method public static native nativeGetSDKVersion()Ljava/lang/String;
.end method

.method public static native nativeHttpClientCallback(IIILjava/lang/String;)I
.end method

.method public static native nativeInitVirtualBackground(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;)I
.end method

.method public static native nativeInvokeWorkerUninterruptibly(JLcom/ss/bytertc/engine/utils/RTCRunnable;)V
.end method

.method public static native nativeIsCameraZoomSupported(J)Z
.end method

.method public static native nativeIsSupportFlashLight(J)Z
.end method

.method public static native nativeJoinRoom(JLjava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/UserInfo;I)I
.end method

.method public static native nativeJoinRoomWithRoomConfig(JLjava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/UserInfo;Lcom/ss/bytertc/engine/RTCRoomConfig;)I
.end method

.method public static native nativeLeaveRoom(J)I
.end method

.method public static native nativeLogin(JLjava/lang/String;Ljava/lang/String;)V
.end method

.method public static native nativeLogout(J)V
.end method

.method public static native nativeMuteAllRemoteAudio(JI)V
.end method

.method public static native nativeMuteAllRemoteVideo(JI)I
.end method

.method public static native nativeMuteAudioPlayback(JI)V
.end method

.method public static native nativeMuteLocalAudio(JI)V
.end method

.method public static native nativeMuteLocalVideo(JI)V
.end method

.method public static native nativeMuteRemoteAudio(JLjava/lang/String;I)V
.end method

.method public static native nativeMuteRemoteVideo(JLjava/lang/String;I)I
.end method

.method public static native nativePauseAllEffects(J)I
.end method

.method public static native nativePauseAllSubscribedStream(JI)V
.end method

.method public static native nativePauseAudioMixing(J)I
.end method

.method public static native nativePauseEffect(JI)I
.end method

.method public static native nativePauseForwardStreamToAllRooms(J)I
.end method

.method public static native nativePlayEffect(JILjava/lang/String;ZII)I
.end method

.method public static native nativePreloadEffect(JILjava/lang/String;)I
.end method

.method public static native nativePublish(J)I
.end method

.method public static native nativePublishScreen(J)I
.end method

.method public static native nativePublishScreenWithMediaStreamType(JI)I
.end method

.method public static native nativePublishStream(JI)I
.end method

.method public static native nativePullExternalAudioFrame(J[BI)Z
.end method

.method public static native nativePushAudioMixingStreamData(J[BI)Z
.end method

.method public static native nativePushExternalAudioFrame(J[BI)Z
.end method

.method public static native nativePushExternalByteRtcVideoFrame(JLcom/ss/bytertc/engine/video/VideoFrame;)Z
.end method

.method public static native nativePushExternalEncodedVideoFrame(JIILjava/nio/ByteBuffer;JJIIIII)Z
.end method

.method public static native nativePushExternalWebrtcVideoFrame(JLorg/webrtc/VideoFrame;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;J)Z
.end method

.method public static native nativePushScreenAudioFrame(J[BIII)I
.end method

.method public static native nativePushScreenByteRtcFrame(JLcom/ss/bytertc/engine/video/VideoFrame;)Z
.end method

.method public static native nativePushScreenFrame(JLorg/webrtc/VideoFrame;)Z
.end method

.method public static native nativeRegisterFaceDetectionObserver(JLcom/ss/bytertc/engine/handler/RTCFaceDetectionObserver;I)I
.end method

.method public static native nativeRegisterInternalEventObserver(JLcom/ss/bytertc/engine/handler/RTCEngineInternalEventHandler;)V
.end method

.method public static native nativeRegisterLocalEncodedVideoFrameObserver(JLcom/ss/bytertc/engine/handler/RTCLocalEncodedVideoFrameObserver;)V
.end method

.method public static native nativeRegisterLocalVideoProcessor(JLcom/ss/bytertc/engine/handler/RTCVideoProcessor;I)I
.end method

.method public static native nativeRegisterRemoteEncodedVideoFrameObserver(JLcom/ss/bytertc/engine/handler/RTCRemoteEncodedVideoFrameObserver;)V
.end method

.method public static native nativeRegisterVideoFrameObserver(JLcom/ss/bytertc/engine/handler/RTCVideoFrameObserver;)V
.end method

.method public static native nativeRemoveVideoEffectNodes(J[Ljava/lang/String;)I
.end method

.method public static native nativeReportFeedback(JLjava/lang/String;)I
.end method

.method public static native nativeRequestRemoteVideoKeyFrame(JLjava/lang/String;Ljava/lang/String;I)V
.end method

.method public static native nativeResumeAllEffects(J)I
.end method

.method public static native nativeResumeAllSubscribedStream(JI)V
.end method

.method public static native nativeResumeAudioMixing(J)I
.end method

.method public static native nativeResumeEffect(JI)I
.end method

.method public static native nativeResumeForwardStreamToAllRooms(J)I
.end method

.method public static native nativeSendRoomBinaryMessage(J[B)I
.end method

.method public static native nativeSendRoomMessage(JLjava/lang/String;)I
.end method

.method public static native nativeSendSEIMessage(JI[BI)I
.end method

.method public static native nativeSendServerBinaryMessage(J[B)J
.end method

.method public static native nativeSendServerMessage(JLjava/lang/String;)J
.end method

.method public static native nativeSendStreamSyncInfo(J[BIII)I
.end method

.method public static native nativeSendUserBinaryMessage(JLjava/lang/String;[B)J
.end method

.method public static native nativeSendUserBinaryMessageOutsideRoom(JLjava/lang/String;[B)J
.end method

.method public static native nativeSendUserMessage(JLjava/lang/String;Ljava/lang/String;)J
.end method

.method public static native nativeSendUserMessageOutsideRoom(JLjava/lang/String;Ljava/lang/String;)J
.end method

.method public static native nativeSetAppState(JLjava/lang/String;)V
.end method

.method public static native nativeSetAudioFrameObserver(JLcom/ss/bytertc/engine/handler/RTCAudioFrameObserver;)V
.end method

.method public static native nativeSetAudioMixingPosition(JI)I
.end method

.method public static native nativeSetAudioPlaybackDevice(JI)I
.end method

.method public static native nativeSetAudioPlayoutMixStream(JZII)V
.end method

.method public static native nativeSetAudioProcessor(JLcom/ss/bytertc/engine/handler/NativeAudioProcessor;II)V
.end method

.method public static native nativeSetAudioProfile(JI)V
.end method

.method public static native nativeSetAudioRecvMode(JI)I
.end method

.method public static native nativeSetAudioScenario(JI)V
.end method

.method public static native nativeSetAudioSendMode(JI)I
.end method

.method public static native nativeSetAudioVolumeIndicationInterval(JI)V
.end method

.method public static native nativeSetBusinessId(JLjava/lang/String;)I
.end method

.method public static native nativeSetCameraZoomRatio(JF)I
.end method

.method public static native nativeSetCaptureVolume(JII)V
.end method

.method public static native nativeSetCustomizeEncryptHandler(JLcom/ss/bytertc/engine/handler/RTCEncryptHandler;)V
.end method

.method public static native nativeSetDeviceId(Ljava/lang/String;)I
.end method

.method public static native nativeSetEarMonitorMode(JI)V
.end method

.method public static native nativeSetEarMonitorVolume(JI)V
.end method

.method public static native nativeSetEffectsVolume(JI)I
.end method

.method public static native nativeSetEnableSpeakerphoneForTest(JZ)V
.end method

.method public static native nativeSetEncryptInfo(JILjava/lang/String;)V
.end method

.method public static native nativeSetEnv(I)I
.end method

.method public static native nativeSetExternalVideoEncoderEventHandler(JLcom/ss/bytertc/engine/handler/RTCExternalVideoEncoderEventHandler;)V
.end method

.method public static native nativeSetHardWareEncodeContext()Z
.end method

.method public static native nativeSetLocalVideoCanvas(JILandroid/view/View;II)I
.end method

.method public static native nativeSetLocalVideoMirrorMode(JI)I
.end method

.method public static native nativeSetLocalVideoMirrorType(JI)I
.end method

.method public static native nativeSetLocalVideoSink(JILcom/ss/bytertc/engine/video/IVideoSink;I)I
.end method

.method public static native nativeSetLocalVoicePitch(JI)V
.end method

.method public static native nativeSetMetadataObserver(JLcom/ss/bytertc/engine/handler/RTCMetadataObserver;)V
.end method

.method public static native nativeSetMirror(JZ)I
.end method

.method public static native nativeSetNetworkRequestIntercept(I)V
.end method

.method public static native nativeSetNetworkType(JILjava/lang/String;)V
.end method

.method public static native nativeSetParameters(Ljava/lang/String;)I
.end method

.method public static native nativeSetPlaybackVolume(JI)V
.end method

.method public static native nativeSetPublicStreamVideoCanvas(JLjava/lang/String;Landroid/view/View;I)I
.end method

.method public static native nativeSetPublicStreamVideoSink(JLjava/lang/String;Lcom/ss/bytertc/engine/video/IVideoSink;I)V
.end method

.method public static native nativeSetPublishFallbackOption(JI)I
.end method

.method public static native nativeSetRecordingVolume(JI)V
.end method

.method public static native nativeSetRemoteAudioPlaybackVolume(JLjava/lang/String;I)V
.end method

.method public static native nativeSetRemoteSubscribeFallbackOption(JI)I
.end method

.method public static native nativeSetRemoteUserPriority(JLjava/lang/String;I)I
.end method

.method public static native nativeSetRemoteVideoCanvas(JLjava/lang/String;ILandroid/view/View;II)I
.end method

.method public static native nativeSetRemoteVideoConfig(JLjava/lang/String;III)V
.end method

.method public static native nativeSetRemoteVideoSink(JLjava/lang/String;Ljava/lang/String;ILcom/ss/bytertc/engine/video/IVideoSink;I)I
.end method

.method public static native nativeSetRtcMode(JI)I
.end method

.method public static native nativeSetRuntimeParameters(JLjava/lang/String;)V
.end method

.method public static native nativeSetScreenAudioSourceType(JI)V
.end method

.method public static native nativeSetScreenAudioStreamIndex(JI)V
.end method

.method public static native nativeSetScreenVideoEncoderConfig(JLcom/ss/bytertc/engine/InternalVideoEncoderConfig;)I
.end method

.method public static native nativeSetServerParams(JLjava/lang/String;Ljava/lang/String;)V
.end method

.method public static native nativeSetTeamId(JLjava/lang/String;)I
.end method

.method public static native nativeSetUpperHttpClient(Z)V
.end method

.method public static native nativeSetUserRole(JI)I
.end method

.method public static native nativeSetUserVisibility(JZ)I
.end method

.method public static native nativeSetVideoCaptureConfig(JLcom/ss/bytertc/engine/InternalVideoCaptureConfig;)I
.end method

.method public static native nativeSetVideoDecoderConfig(JLjava/lang/String;Ljava/lang/String;II)V
.end method

.method public static native nativeSetVideoEffectAlgoModelPath(JLjava/lang/String;)V
.end method

.method public static native nativeSetVideoEffectAlgoModelResourceFinder(JJJ)I
.end method

.method public static native nativeSetVideoEffectColorFilter(JLjava/lang/String;)I
.end method

.method public static native nativeSetVideoEffectColorFilterIntensity(JF)I
.end method

.method public static native nativeSetVideoEffectExpressionDetect(JLcom/ss/bytertc/engine/InternalExpressDetectConfig;)I
.end method

.method public static native nativeSetVideoEffectNodes(J[Ljava/lang/String;)I
.end method

.method public static native nativeSetVideoEncoderConfig(JILjava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JI",
            "Ljava/util/List<",
            "Lcom/ss/bytertc/engine/InternalVideoStreamDescription;",
            ">;)V"
        }
    .end annotation
.end method

.method public static native nativeSetVideoEncoderConfigV2(JLjava/util/List;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;",
            ">;)I"
        }
    .end annotation
.end method

.method public static native nativeSetVideoInputType(JI)V
.end method

.method public static native nativeSetVideoRotationMode(JI)I
.end method

.method public static native nativeSetVideoSourceType(JI)V
.end method

.method public static native nativeSetVideoSourceTypeWithStreamId(JII)V
.end method

.method public static native nativeSetVoiceChangerType(JI)V
.end method

.method public static native nativeSetVoiceReverbType(JI)V
.end method

.method public static native nativeSetVolumeOfEffect(JII)I
.end method

.method public static native nativeSetupLocalScreenSink(JLcom/ss/bytertc/engine/video/IVideoSink;Ljava/lang/String;)I
.end method

.method public static native nativeSetupLocalVideoSink(JLcom/ss/bytertc/engine/video/IVideoSink;Ljava/lang/String;)I
.end method

.method public static native nativeStartASR(JLcom/ss/bytertc/engine/handler/RTCASREngineEventHandler;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
.end method

.method public static native nativeStartAudioCapture(J)V
.end method

.method public static native nativeStartAudioCaptureDeviceTest(JI)I
.end method

.method public static native nativeStartAudioMixing(JLjava/lang/String;ZZI)I
.end method

.method public static native nativeStartAudioPlaybackDeviceTest(JLjava/lang/String;)I
.end method

.method public static native nativeStartFileRecording(JILjava/lang/String;II)I
.end method

.method public static native nativeStartForwardStreamToRooms(JLjava/util/List;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Lcom/ss/bytertc/engine/InternalForwardStreamInfo;",
            ">;)I"
        }
    .end annotation
.end method

.method public static native nativeStartLiveTranscoding(JLjava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;)V
.end method

.method public static native nativeStartNetworkProbe(JZIZI)I
.end method

.method public static native nativeStartPlayPublicStream(JLjava/lang/String;)I
.end method

.method public static native nativeStartPushPublicStream(JLjava/lang/String;Ljava/lang/String;)I
.end method

.method public static native nativeStartScreenAudioCapture(J)V
.end method

.method public static native nativeStartScreenCapture(JILandroid/content/Intent;)V
.end method

.method public static native nativeStartScreenSharing(JLandroid/content/Intent;Lcom/ss/bytertc/engine/InternalScreenSharingParams;)I
.end method

.method public static native nativeStartScreenVideoCapture(JLandroid/content/Intent;)I
.end method

.method public static native nativeStartVideoCapture(J)V
.end method

.method public static native nativeStopASR(J)V
.end method

.method public static native nativeStopAllEffects(J)I
.end method

.method public static native nativeStopAudioCapture(J)V
.end method

.method public static native nativeStopAudioCaptureDeviceTest(J)I
.end method

.method public static native nativeStopAudioMixing(J)V
.end method

.method public static native nativeStopAudioPlaybackDeviceTest(J)I
.end method

.method public static native nativeStopEffect(JI)I
.end method

.method public static native nativeStopFileRecording(JI)V
.end method

.method public static native nativeStopForwardStreamToRooms(J)I
.end method

.method public static native nativeStopLiveTranscoding(JLjava/lang/String;)V
.end method

.method public static native nativeStopNetworkProbe(J)V
.end method

.method public static native nativeStopPlayPublicStream(JLjava/lang/String;)I
.end method

.method public static native nativeStopPushPublicStream(JLjava/lang/String;)I
.end method

.method public static native nativeStopScreenAudioCapture(J)V
.end method

.method public static native nativeStopScreenCapture(J)V
.end method

.method public static native nativeStopScreenSharing(J)I
.end method

.method public static native nativeStopScreenVideoCapture(J)I
.end method

.method public static native nativeStopVideoCapture(J)V
.end method

.method public static native nativeSubscribeScreenWithMediaStreamType(JLjava/lang/String;I)V
.end method

.method public static native nativeSubscribeStream(JLjava/lang/String;ZZZIIIII)V
.end method

.method public static native nativeSubscribeStreamWithMediaStreamType(JLjava/lang/String;I)V
.end method

.method public static native nativeSubscribeUserStream(JLjava/lang/String;ZIII)V
.end method

.method public static native nativeSwitchCamera(JI)I
.end method

.method public static native nativeUnPublish(J)I
.end method

.method public static native nativeUnSubscribe(JLjava/lang/String;Z)I
.end method

.method public static native nativeUnloadAllEffects(J)I
.end method

.method public static native nativeUnloadEffect(JI)I
.end method

.method public static native nativeUnpublishScreen(J)I
.end method

.method public static native nativeUnpublishScreenWithMediaStreamType(JI)I
.end method

.method public static native nativeUnpublishStream(JI)I
.end method

.method public static native nativeUnsubscribeScreenWithMediaStreamType(JLjava/lang/String;I)V
.end method

.method public static native nativeUnsubscribeStreamWithMediaStreamType(JLjava/lang/String;I)V
.end method

.method public static native nativeUpdateAudioRecvRange(JII)I
.end method

.method public static native nativeUpdateCloudRending(JLjava/lang/String;)V
.end method

.method public static native nativeUpdateForwardStreamToRooms(JLjava/util/List;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Lcom/ss/bytertc/engine/InternalForwardStreamInfo;",
            ">;)I"
        }
    .end annotation
.end method

.method public static native nativeUpdateLiveTranscoding(JLjava/lang/String;Ljava/lang/String;)V
.end method

.method public static native nativeUpdateLocalVideoCanvas(JIII)I
.end method

.method public static native nativeUpdateLoginToken(JLjava/lang/String;)V
.end method

.method public static native nativeUpdatePublicStreamParam(JLjava/lang/String;Ljava/lang/String;)I
.end method

.method public static native nativeUpdateRemoteVideoCanvas(JLjava/lang/String;Ljava/lang/String;III)I
.end method

.method public static native nativeUpdateScreenCapture(JI)V
.end method

.method public static native nativeUpdateScreenSharingParameters(JLcom/ss/bytertc/engine/InternalScreenSharingParams;)I
.end method

.method public static native nativeUpdateSelfPosition(JIII)I
.end method

.method public static native nativeUpdateToken(JLjava/lang/String;)I
.end method

.method public static native nativeUpdateVideoEffectNode(JLjava/lang/String;Ljava/lang/String;F)I
.end method
