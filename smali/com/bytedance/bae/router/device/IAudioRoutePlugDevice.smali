.class public abstract Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;
.super Lcom/bytedance/bae/router/device/IAudioRouteDevice;
.source "IAudioRoutePlugDevice.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;,
        Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceInfo;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final TAG:Ljava/lang/String; = "IAudioRoutePlugDevice"


# instance fields
.field private mBroadcastReceiver:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;

.field private mCurrentDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceInfo;

.field private mIntentFilter:Landroid/content/IntentFilter;

.field private registered:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/bae/router/device/IAudioRouteDevice;-><init>(Lcom/bytedance/bae/router/IAudioRouterCallback;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->registered:Z

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->prepareForBroadcastReceiver()V

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->registerReceiver()V

    return-void
.end method


# virtual methods
.method protected afterRegisterReceiver(Landroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public devicePlugged()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mCurrentDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceInfo;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected getBroadcastReceiver()Landroid/content/BroadcastReceiver;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mBroadcastReceiver:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;

    return-object v0
.end method

.method public getDeviceName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mCurrentDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceInfo;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceInfo;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, "None-disconnected"

    return-object v0
.end method

.method protected abstract getIntentFilter()Landroid/content/IntentFilter;
.end method

.method protected isRegistered()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->registered:Z

    return v0
.end method

.method protected abstract onDeviceOffline()V
.end method

.method protected abstract onDeviceOnline()V
.end method

.method protected abstract prepareForBroadcastReceiver()V
.end method

.method protected registerReceiver()V
    .locals 4

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->isRegistered()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v1, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mBroadcastReceiver:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;

    const-string v2, "IAudioRoutePlugDevice"

    if-eqz v1, :cond_3

    iget-object v3, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mIntentFilter:Landroid/content/IntentFilter;

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->setRegistered(Z)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "registerReceiver:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->getBroadcastReceiver()Landroid/content/BroadcastReceiver;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/bytedance/bae/base/BaeLogging;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->afterRegisterReceiver(Landroid/content/Intent;)V

    return-void

    :cond_3
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "registerReceiver failed. mBroadcastReceiver: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mBroadcastReceiver:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mIntentFilter: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mIntentFilter:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected release()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mBroadcastReceiver:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->unregisterReceiver()V

    iget-object v0, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mBroadcastReceiver:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;

    invoke-virtual {v0}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;->release()V

    iput-object v1, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mBroadcastReceiver:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mCurrentDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceInfo;

    if-eqz v0, :cond_1

    iput-object v1, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mCurrentDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceInfo;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mIntentFilter:Landroid/content/IntentFilter;

    if-eqz v0, :cond_2

    iput-object v1, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mIntentFilter:Landroid/content/IntentFilter;

    :cond_2
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->registered:Z

    invoke-super {p0}, Lcom/bytedance/bae/router/device/IAudioRouteDevice;->release()V

    return-void
.end method

.method protected setBroadcastReceiver(Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mBroadcastReceiver:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;

    return-void
.end method

.method public setCurrentDevice(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mCurrentDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceInfo;

    return v0

    :cond_0
    iget-object v1, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mCurrentDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceInfo;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceInfo;

    invoke-direct {v1, p1}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceInfo;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mCurrentDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceInfo;

    :cond_1
    iget-object v1, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mCurrentDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceInfo;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v0

    return p1
.end method

.method protected setIntentFilter()V
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mIntentFilter:Landroid/content/IntentFilter;

    return-void
.end method

.method protected setRegistered(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->registered:Z

    return-void
.end method

.method protected unregisterReceiver()V
    .locals 6

    const-string v0, "IAudioRoutePlugDevice"

    const-string v1, "unregisterReceiver crash."

    const-string v2, "unregisterReceiver:"

    const/4 v3, 0x0

    :try_start_0
    invoke-static {}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->getContext()Landroid/content/Context;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mBroadcastReceiver:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/bytedance/bae/base/BaeLogging;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mBroadcastReceiver:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;

    invoke-virtual {v4, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iget-object v2, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->mBroadcastReceiver:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;

    invoke-virtual {v2}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;->clearAbortBroadcast()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v2

    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    invoke-virtual {p0, v3}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->setRegistered(Z)V

    return-void

    :goto_1
    invoke-virtual {p0, v3}, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;->setRegistered(Z)V

    throw v0
.end method
