.class public final Lcom/bytedance/bae/ByteAudioNativeFunctions;
.super Ljava/lang/Object;
.source "ByteAudioNativeFunctions.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native nativeAddEnableAudioRouteReference(J)I
.end method

.method public static native nativeAddEventHandler(JLcom/bytedance/bae/ByteAudioEventHandlerProxy;)J
.end method

.method public static native nativeAddInputStreamNameForMix(JLjava/lang/String;)I
.end method

.method public static native nativeAdjustHeadsetMonitorVolume(JI)I
.end method

.method public static native nativeAdjustPlaybackVolume(JI)I
.end method

.method public static native nativeAdjustRecordVolume(JI)I
.end method

.method public static native nativeAuxStreamGetId(J)J
.end method

.method public static native nativeAuxStreamGetName(J)Ljava/lang/String;
.end method

.method public static native nativeAuxStreamGetValue(JI)Lcom/bytedance/bae/ByteAudioStreamOption;
.end method

.method public static native nativeAuxStreamPause(J)I
.end method

.method public static native nativeAuxStreamResume(J)I
.end method

.method public static native nativeAuxStreamSetFormat(JLcom/bytedance/bae/ByteAudioStreamFormat;)I
.end method

.method public static native nativeAuxStreamSetGain(JI)I
.end method

.method public static native nativeAuxStreamSetPath(JLjava/lang/String;)I
.end method

.method public static native nativeAuxStreamSetSink(JLcom/bytedance/bae/ByteAudioAuxSinkProxy;)J
.end method

.method public static native nativeAuxStreamSetValue(JILcom/bytedance/bae/ByteAudioStreamOption;)I
.end method

.method public static native nativeAuxStreamStart(J)I
.end method

.method public static native nativeAuxStreamStop(J)I
.end method

.method public static native nativeClearInputStreamNameForMix(J)I
.end method

.method public static native nativeCreateAuxStream(JLjava/lang/String;)J
.end method

.method public static native nativeCreateInputStream(JLjava/lang/String;)J
.end method

.method public static native nativeCreateOutputStream(JLjava/lang/String;)J
.end method

.method public static native nativeDestroyAuxStream(JJ)V
.end method

.method public static native nativeDestroyInputStream(JJ)V
.end method

.method public static native nativeDestroyOutputStream(JJ)V
.end method

.method public static native nativeEnableEarMonitor(JZ)V
.end method

.method public static native nativeEnableLocalAudio(JZ)V
.end method

.method public static native nativeGetInstance()J
.end method

.method public static native nativeGetValue(JI)Lcom/bytedance/bae/ByteAudioStreamOption;
.end method

.method public static native nativeInputStreamGetId(J)J
.end method

.method public static native nativeInputStreamGetName(J)Ljava/lang/String;
.end method

.method public static native nativeInputStreamGetStatsReport(J)Ljava/util/LinkedHashMap;
.end method

.method public static native nativeInputStreamGetValue(JI)Lcom/bytedance/bae/ByteAudioStreamOption;
.end method

.method public static native nativeInputStreamSetFormat(JLcom/bytedance/bae/ByteAudioStreamFormat;)I
.end method

.method public static native nativeInputStreamSetGain(JI)I
.end method

.method public static native nativeInputStreamSetMute(JZ)I
.end method

.method public static native nativeInputStreamSetSink(JLcom/bytedance/bae/ByteAudioInputSinkProxy;)J
.end method

.method public static native nativeInputStreamSetValue(JILcom/bytedance/bae/ByteAudioStreamOption;)I
.end method

.method public static native nativeInputStreamStart(J)I
.end method

.method public static native nativeInputStreamStop(J)I
.end method

.method public static native nativeInputStreamUpdateFormat(JLcom/bytedance/bae/ByteAudioStreamFormat;)I
.end method

.method public static native nativeOutputStreamGetId(J)J
.end method

.method public static native nativeOutputStreamGetName(J)Ljava/lang/String;
.end method

.method public static native nativeOutputStreamGetStatsReport(J)Ljava/util/LinkedHashMap;
.end method

.method public static native nativeOutputStreamGetValue(JI)Lcom/bytedance/bae/ByteAudioStreamOption;
.end method

.method public static native nativeOutputStreamSetFormat(JLcom/bytedance/bae/ByteAudioStreamFormat;)I
.end method

.method public static native nativeOutputStreamSetGain(JI)I
.end method

.method public static native nativeOutputStreamSetGainWithFade(JII)I
.end method

.method public static native nativeOutputStreamSetMute(JZ)I
.end method

.method public static native nativeOutputStreamSetSink(JLcom/bytedance/bae/ByteAudioOutputSinkProxy;)J
.end method

.method public static native nativeOutputStreamSetValue(JILcom/bytedance/bae/ByteAudioStreamOption;)I
.end method

.method public static native nativeOutputStreamStart(J)I
.end method

.method public static native nativeOutputStreamStop(J)I
.end method

.method public static native nativePullExternalAudioBuffer(JLcom/bytedance/bae/ByteAudioStreamBuffer;)I
.end method

.method public static native nativePushExternalAudioBuffer(JLcom/bytedance/bae/ByteAudioStreamBuffer;)I
.end method

.method public static native nativePushExternalReferenceBuffer(JILcom/bytedance/bae/ByteAudioStreamBuffer;I)I
.end method

.method public static native nativeReleaseAuxStreamSink(J)V
.end method

.method public static native nativeReleaseInputStreamSink(J)V
.end method

.method public static native nativeReleaseInstance()I
.end method

.method public static native nativeReleaseOutputStreamSink(J)V
.end method

.method public static native nativeRemoveEnableAudioRouteReference(J)I
.end method

.method public static native nativeRemoveEventHandler(JJ)V
.end method

.method public static native nativeSetAudioModeStrategy(JI)I
.end method

.method public static native nativeSetEnableSpeakerphone(JZ)V
.end method

.method public static native nativeSetExternalAudioSource(JZIIII)V
.end method

.method public static native nativeSetFrontInputFilter(JLcom/bytedance/bae/ByteAudioFilterProxy;II)J
.end method

.method public static native nativeSetInputFilter(JLcom/bytedance/bae/ByteAudioFilterProxy;II)J
.end method

.method public static native nativeSetOutputFilter(JLcom/bytedance/bae/ByteAudioFilterProxy;II)J
.end method

.method public static native nativeSetServerConfigure(JLjava/lang/String;)I
.end method

.method public static native nativeSetValue(JILcom/bytedance/bae/ByteAudioStreamOption;)I
.end method

.method public static native nativeStopPushExternalReferenceBuffer(JI)I
.end method
