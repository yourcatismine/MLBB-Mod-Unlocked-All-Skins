.class public interface abstract Lcom/bytedance/bae/ByteAudioEventHandler;
.super Ljava/lang/Object;
.source "ByteAudioEventHandler.java"


# static fields
.field public static final PlayoutDeviceVolumeChanged:I = 0x451

.field public static final PlayoutFirstCallback:I = 0x4b1

.field public static final PlayoutNoCallbackError:I = 0x4b2

.field public static final PlayoutStart:I = 0x4b0

.field public static final PlayoutStop:I = 0x4b3

.field public static final PlayoutStreamError:I = 0x4b4

.field public static final RecordingDeviceVolumeChanged:I = 0x451

.field public static final RecordingFirstCallback:I = 0x44d

.field public static final RecordingNoCallbackError:I = 0x44e

.field public static final RecordingStart:I = 0x44c

.field public static final RecordingStop:I = 0x44f

.field public static final RecordingStreamError:I = 0x450

.field public static final RouteChanged:I = 0x3e8


# virtual methods
.method public abstract onByteAudioDefaultDeviceChange(ILjava/lang/String;)V
.end method

.method public abstract onByteAudioDeviceStateChange(Ljava/lang/String;IILjava/lang/String;)V
.end method

.method public abstract onByteAudioEvent(IILjava/lang/String;)V
.end method

.method public abstract onByteAudioLogMessage(Ljava/lang/String;)V
.end method

.method public abstract onByteAudioVolumeChanged(IIZZLjava/lang/String;)V
.end method
