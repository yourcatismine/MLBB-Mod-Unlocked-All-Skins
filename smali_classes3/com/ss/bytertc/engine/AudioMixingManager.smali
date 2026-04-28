.class public Lcom/ss/bytertc/engine/AudioMixingManager;
.super Lcom/ss/bytertc/engine/audio/IAudioMixingManager;
.source "AudioMixingManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AudioMixingManager"


# instance fields
.field private mNativeAudioMixingManager:J


# direct methods
.method public constructor <init>(J)V
    .locals 0

    invoke-direct {p0}, Lcom/ss/bytertc/engine/audio/IAudioMixingManager;-><init>()V

    iput-wide p1, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    return-void
.end method


# virtual methods
.method public disableAudioMixingFrame(I)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string v0, "native AudioMixingManager is invalid, DisableAudioMixingFrame failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativeDisableAudioMixingFrame(JI)V

    return-void
.end method

.method public enableAudioMixingFrame(ILcom/ss/bytertc/engine/data/AudioMixingType;)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string p2, "native AudioMixingManager is invalid, EnableAudioMixingFrame failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/AudioMixingType;->value()I

    move-result p2

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativeEnableAudioMixingFrame(JII)V

    return-void
.end method

.method public getAudioMixingCurrentPosition(I)I
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string v0, "native AudioMixingManager is invalid, GetAudioMixingCurrentPosition failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativeGetAudioMixingCurrentPosition(JI)I

    move-result p1

    return p1
.end method

.method public getAudioMixingDuration(I)I
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string v0, "native AudioMixingManager is invalid, GetAudioMixingDuration failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativeGetAudioMixingDuration(JI)I

    move-result p1

    return p1
.end method

.method public getAudioTrackCount(I)I
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string v0, "native AudioMixingManager is invalid, GetAudioTrackCount failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativeGetAudioTrackCount(JI)I

    move-result p1

    return p1
.end method

.method public pauseAudioMixing(I)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string v0, "native AudioMixingManager is invalid, PauseAudioMixing failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativePauseAudioMixing(JI)V

    return-void
.end method

.method public preloadAudioMixing(ILjava/lang/String;)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string p2, "native AudioMixingManager is invalid, PreloadAudioMixing failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativePreloadAudioMixing(JILjava/lang/String;)V

    return-void
.end method

.method public pushAudioMixingFrame(ILcom/ss/bytertc/engine/utils/AudioFrame;)I
    .locals 7

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string p2, "native AudioMixingManager is invalid, PushAudioMixingFrame failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-object v3, p2, Lcom/ss/bytertc/engine/utils/AudioFrame;->buffer:[B

    iget v4, p2, Lcom/ss/bytertc/engine/utils/AudioFrame;->samples:I

    iget-object v2, p2, Lcom/ss/bytertc/engine/utils/AudioFrame;->sampleRate:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/data/AudioSampleRate;->value()I

    move-result v5

    iget-object p2, p2, Lcom/ss/bytertc/engine/utils/AudioFrame;->channel:Lcom/ss/bytertc/engine/data/AudioChannel;

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/AudioChannel;->value()I

    move-result v6

    move v2, p1

    invoke-static/range {v0 .. v6}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativePushAudioMixingFrame(JI[BIII)I

    move-result p1

    return p1
.end method

.method public resumeAudioMixing(I)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string v0, "native AudioMixingManager is invalid, ResumeAudioMixing failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativeResumeAudioMixing(JI)V

    return-void
.end method

.method public selectAudioTrack(II)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string p2, "native AudioMixingManager is invalid, SelectAudioTrack failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativeSelectAudioTrack(JII)V

    return-void
.end method

.method public setAudioMixingDualMonoMode(ILcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string p2, "native AudioMixingManager is invalid, setAudioMixingDualMonoMode failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;->value()I

    move-result p2

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativeSetAudioMixingDualMonoMode(JII)V

    return-void
.end method

.method public setAudioMixingLoudness(IF)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string p2, "native AudioMixingManager is invalid, setAudioMixingLoudness failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativeSetAudioMixingLoudness(JIF)V

    return-void
.end method

.method public setAudioMixingPitch(II)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string p2, "native AudioMixingManager is invalid, setAudioMixingPitch failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativeSetAudioMixingPitch(JII)V

    return-void
.end method

.method public setAudioMixingPosition(II)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string p2, "native AudioMixingManager is invalid, SetAudioMixingPosition failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativeSetAudioMixingPosition(JII)V

    return-void
.end method

.method public setAudioMixingProgressInterval(IJ)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string p2, "native AudioMixingManager is invalid, setAudioMixingProgressInterval failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v0, v1, p1, p2, p3}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativeSetAudioMixingProgressInterval(JIJ)V

    return-void
.end method

.method public setAudioMixingVolume(IILcom/ss/bytertc/engine/data/AudioMixingType;)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string p2, "native AudioMixingManager is invalid, SetAudioMixingVolume failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p3}, Lcom/ss/bytertc/engine/data/AudioMixingType;->value()I

    move-result p3

    invoke-static {v0, v1, p1, p2, p3}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativeSetAudioMixingVolume(JIII)V

    return-void
.end method

.method public startAudioMixing(ILjava/lang/String;Lcom/ss/bytertc/engine/data/AudioMixingConfig;)V
    .locals 9

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string p2, "native AudioMixingManager is invalid, StartAudioMixing failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v2, p3, Lcom/ss/bytertc/engine/data/AudioMixingConfig;->type:Lcom/ss/bytertc/engine/data/AudioMixingType;

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/data/AudioMixingType;->value()I

    move-result v4

    iget v5, p3, Lcom/ss/bytertc/engine/data/AudioMixingConfig;->playCount:I

    iget v6, p3, Lcom/ss/bytertc/engine/data/AudioMixingConfig;->position:I

    iget-wide v7, p3, Lcom/ss/bytertc/engine/data/AudioMixingConfig;->callbackOnProgressInterval:J

    move v2, p1

    move-object v3, p2

    invoke-static/range {v0 .. v8}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativeStartAudioMixing(JILjava/lang/String;IIIJ)V

    return-void
.end method

.method public stopAudioMixing(I)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string v0, "native AudioMixingManager is invalid, StopAudioMixing failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativeStopAudioMixing(JI)V

    return-void
.end method

.method public unloadAudioMixing(I)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/AudioMixingManager;->mNativeAudioMixingManager:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "AudioMixingManager"

    const-string v0, "native AudioMixingManager is invalid, UnloadAudioMixing failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeAudioMixingManagerFunctions;->nativeUnloadAudioMixing(JI)V

    return-void
.end method
