.class public final Lcom/ss/bytertc/engine/NativeGameFunctions;
.super Ljava/lang/Object;
.source "NativeGameFunctions.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native nativeCreateEngine(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;Ljava/lang/String;Lorg/webrtc/EglBase$Context;J)J
.end method

.method public static native nativeDestroyEngine(J)V
.end method

.method public static native nativeDisableExternalAudioDevice(J)V
.end method

.method public static native nativeEnableAudioReceive(JLjava/lang/String;Ljava/lang/String;Z)I
.end method

.method public static native nativeEnableAudioSend(JLjava/lang/String;Z)I
.end method

.method public static native nativeEnableExternalAudioDevice(JIIII)V
.end method

.method public static native nativeEnableMicrophone(JLjava/lang/String;Z)I
.end method

.method public static native nativeEnableSpeakerphone(JLjava/lang/String;Z)I
.end method

.method public static native nativeGetSDKVersion()Ljava/lang/String;
.end method

.method public static native nativeJoinRoom(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZII)I
.end method

.method public static native nativeLeaveRoom(JLjava/lang/String;)I
.end method

.method public static native nativePullExternalAudioFrame(J[BI)Z
.end method

.method public static native nativePushExternalAudioFrame(J[BI)Z
.end method

.method public static native nativeSetAppState(JLjava/lang/String;)V
.end method

.method public static native nativeSetAudioProfile(JI)V
.end method

.method public static native nativeSetAudioScenario(JI)V
.end method

.method public static native nativeSetNetworkType(JILjava/lang/String;)V
.end method

.method public static native nativeSetPlaybackVolume(JI)I
.end method

.method public static native nativeSetRecordingVolume(JI)I
.end method

.method public static native nativeSetRemoteAudioPlaybackVolume(JLjava/lang/String;Ljava/lang/String;I)I
.end method

.method public static native nativeSetVoiceChangerType(JI)I
.end method

.method public static native nativeSetVoiceReverbType(JI)I
.end method

.method public static native nativeUpdateOrientation(JLjava/lang/String;FFFFFFFFF)I
.end method

.method public static native nativeUpdatePosition(JLjava/lang/String;III)I
.end method

.method public static native nativeUpdateReceiveRange(JLjava/lang/String;II)I
.end method

.method public static native nativeUpdateToken(JLjava/lang/String;Ljava/lang/String;)I
.end method
