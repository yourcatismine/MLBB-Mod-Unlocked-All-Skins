.class public interface abstract Lcom/bytedance/bae/router/IAudioRouterCallback;
.super Ljava/lang/Object;
.source "IAudioRouterCallback.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/bae/router/IAudioRouterCallback$RouteCallbackErrorCode;
    }
.end annotation


# virtual methods
.method public abstract onBluetoothHeadsetOffline()V
.end method

.method public abstract onBluetoothHeadsetOnline()V
.end method

.method public abstract onBluetoothScoConnected()V
.end method

.method public abstract onBluetoothScoDisconnected()V
.end method

.method public abstract onError(ILjava/lang/String;)V
.end method

.method public abstract onUsbHeadsetOffline()V
.end method

.method public abstract onUsbHeadsetOnline()V
.end method

.method public abstract onWiredHeadsetOffline()V
.end method

.method public abstract onWiredHeadsetOnline()V
.end method
