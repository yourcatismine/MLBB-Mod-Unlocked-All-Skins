.class public Lcom/ss/bytertc/engine/handler/RTCAudioDeviceEventHandler;
.super Ljava/lang/Object;
.source "RTCAudioDeviceEventHandler.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RtcAudioDeviceEventHandler"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method OnLoopbackAudioVolumeIndication(I)V
    .locals 0

    return-void
.end method

.method onRecordingAudioVolumeIndication(I)V
    .locals 1

    invoke-static {}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getAudioDeviceManagerEvent()Lcom/ss/bytertc/engine/IRTCAudioDeviceManager$IRTCAudioDeviceEventHandler;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/ss/bytertc/engine/IRTCAudioDeviceManager$IRTCAudioDeviceEventHandler;->onRecordingAudioVolumeIndication(I)V

    :cond_0
    return-void
.end method
