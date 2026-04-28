.class public abstract Lcom/ss/bytertc/engine/audio/IAudioMixingManager;
.super Ljava/lang/Object;
.source "IAudioMixingManager.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract disableAudioMixingFrame(I)V
.end method

.method public abstract enableAudioMixingFrame(ILcom/ss/bytertc/engine/data/AudioMixingType;)V
.end method

.method public abstract getAudioMixingCurrentPosition(I)I
.end method

.method public abstract getAudioMixingDuration(I)I
.end method

.method public abstract getAudioTrackCount(I)I
.end method

.method public abstract pauseAudioMixing(I)V
.end method

.method public abstract preloadAudioMixing(ILjava/lang/String;)V
.end method

.method public abstract pushAudioMixingFrame(ILcom/ss/bytertc/engine/utils/AudioFrame;)I
.end method

.method public abstract resumeAudioMixing(I)V
.end method

.method public abstract selectAudioTrack(II)V
.end method

.method public abstract setAudioMixingDualMonoMode(ILcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;)V
.end method

.method public abstract setAudioMixingLoudness(IF)V
.end method

.method public abstract setAudioMixingPitch(II)V
.end method

.method public abstract setAudioMixingPosition(II)V
.end method

.method public abstract setAudioMixingProgressInterval(IJ)V
.end method

.method public abstract setAudioMixingVolume(IILcom/ss/bytertc/engine/data/AudioMixingType;)V
.end method

.method public abstract startAudioMixing(ILjava/lang/String;Lcom/ss/bytertc/engine/data/AudioMixingConfig;)V
.end method

.method public abstract stopAudioMixing(I)V
.end method

.method public abstract unloadAudioMixing(I)V
.end method
