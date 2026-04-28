.class public Lcom/bytedance/bae/ByteAudioEventHandlerProxy;
.super Ljava/lang/Object;
.source "ByteAudioEventHandlerProxy.java"


# instance fields
.field public handler:Lcom/bytedance/bae/ByteAudioEventHandler;

.field public nativeHandlerPtr:J


# direct methods
.method public constructor <init>(Lcom/bytedance/bae/ByteAudioEventHandler;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/bae/ByteAudioEventHandlerProxy;->nativeHandlerPtr:J

    iput-object p1, p0, Lcom/bytedance/bae/ByteAudioEventHandlerProxy;->handler:Lcom/bytedance/bae/ByteAudioEventHandler;

    return-void
.end method


# virtual methods
.method public onByteAudioDefaultDeviceChange(ILjava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioEventHandlerProxy;->handler:Lcom/bytedance/bae/ByteAudioEventHandler;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Lcom/bytedance/bae/ByteAudioEventHandler;->onByteAudioDefaultDeviceChange(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onByteAudioDeviceStateChange(Ljava/lang/String;IILjava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioEventHandlerProxy;->handler:Lcom/bytedance/bae/ByteAudioEventHandler;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/bytedance/bae/ByteAudioEventHandler;->onByteAudioDeviceStateChange(Ljava/lang/String;IILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onByteAudioEvent(IILjava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioEventHandlerProxy;->handler:Lcom/bytedance/bae/ByteAudioEventHandler;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2, p3}, Lcom/bytedance/bae/ByteAudioEventHandler;->onByteAudioEvent(IILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onByteAudioLogMessage(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioEventHandlerProxy;->handler:Lcom/bytedance/bae/ByteAudioEventHandler;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/bytedance/bae/ByteAudioEventHandler;->onByteAudioLogMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onByteAudioVolumeChanged(IIZZLjava/lang/String;)V
    .locals 6

    iget-object v0, p0, Lcom/bytedance/bae/ByteAudioEventHandlerProxy;->handler:Lcom/bytedance/bae/ByteAudioEventHandler;

    if-eqz v0, :cond_0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-interface/range {v0 .. v5}, Lcom/bytedance/bae/ByteAudioEventHandler;->onByteAudioVolumeChanged(IIZZLjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setNativeHandler(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/bae/ByteAudioEventHandlerProxy;->nativeHandlerPtr:J

    return-void
.end method
