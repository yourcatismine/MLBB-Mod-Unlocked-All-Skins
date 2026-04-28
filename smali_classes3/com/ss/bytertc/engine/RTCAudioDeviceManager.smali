.class public Lcom/ss/bytertc/engine/RTCAudioDeviceManager;
.super Ljava/lang/Object;
.source "RTCAudioDeviceManager.java"

# interfaces
.implements Lcom/ss/bytertc/engine/IRTCAudioDeviceManager;


# instance fields
.field private mAudioDeviceManager:J


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/handler/RTCAudioDeviceEventHandler;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/ss/bytertc/engine/RTCAudioDeviceManager;->mAudioDeviceManager:J

    invoke-static {p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeCreateAudioDeviceManager(Lcom/ss/bytertc/engine/handler/RTCAudioDeviceEventHandler;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ss/bytertc/engine/RTCAudioDeviceManager;->mAudioDeviceManager:J

    return-void
.end method


# virtual methods
.method public setEnableSpeakerphone(Z)V
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCAudioDeviceManager;->mAudioDeviceManager:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetEnableSpeakerphoneForTest(JZ)V

    return-void
.end method

.method public startAudioCaptureDeviceTest(I)I
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCAudioDeviceManager;->mAudioDeviceManager:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStartAudioCaptureDeviceTest(JI)I

    move-result p1

    return p1
.end method

.method public startAudioPlaybackDeviceTest(Ljava/lang/String;)I
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCAudioDeviceManager;->mAudioDeviceManager:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStartAudioPlaybackDeviceTest(JLjava/lang/String;)I

    move-result p1

    return p1
.end method

.method public stopAudioCaptureDeviceTest()I
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCAudioDeviceManager;->mAudioDeviceManager:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopAudioCaptureDeviceTest(J)I

    move-result v0

    return v0
.end method

.method public stopAudioPlaybackDeviceTest()I
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCAudioDeviceManager;->mAudioDeviceManager:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopAudioPlaybackDeviceTest(J)I

    move-result v0

    return v0
.end method
