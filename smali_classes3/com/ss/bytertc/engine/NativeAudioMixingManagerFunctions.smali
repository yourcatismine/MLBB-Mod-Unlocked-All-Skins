.class public Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;
.super Ljava/lang/Object;
.source "NativeAudioMixingManagerFunctions.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native nativeDisableAudioMixingFrame(JI)V
.end method

.method public static native nativeEnableAudioMixingFrame(JII)V
.end method

.method public static native nativeGetAudioMixingCurrentPosition(JI)I
.end method

.method public static native nativeGetAudioMixingDuration(JI)I
.end method

.method public static native nativeGetAudioTrackCount(JI)I
.end method

.method public static native nativePauseAudioMixing(JI)V
.end method

.method public static native nativePreloadAudioMixing(JILjava/lang/String;)V
.end method

.method public static native nativePushAudioMixingFrame(JI[BIII)I
.end method

.method public static native nativeResumeAudioMixing(JI)V
.end method

.method public static native nativeSelectAudioTrack(JII)V
.end method

.method public static native nativeSetAudioMixingDualMonoMode(JII)V
.end method

.method public static native nativeSetAudioMixingLoudness(JIF)V
.end method

.method public static native nativeSetAudioMixingPitch(JII)V
.end method

.method public static native nativeSetAudioMixingPosition(JII)V
.end method

.method public static native nativeSetAudioMixingProgressInterval(JIJ)V
.end method

.method public static native nativeSetAudioMixingVolume(JIII)V
.end method

.method public static native nativeStartAudioMixing(JILjava/lang/String;IIIJ)V
.end method

.method public static native nativeStopAudioMixing(JI)V
.end method

.method public static native nativeUnloadAudioMixing(JI)V
.end method
