.class public interface abstract Lcom/transsion/tms/sdk/aidl/ITMSServer;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/transsion/tms/sdk/aidl/ITMSServer$Stub;,
        Lcom/transsion/tms/sdk/aidl/ITMSServer$Default;
    }
.end annotation


# virtual methods
.method public abstract appStartCompleted()V
.end method

.method public abstract cancelAllRequest()Z
.end method

.method public abstract cancelRequest(Ljava/lang/String;)Z
.end method

.method public abstract getDeviceTemperature(Ljava/lang/String;)F
.end method

.method public abstract getServerVersion()Ljava/lang/String;
.end method

.method public abstract isAcceleratedEnabled(Ljava/lang/String;)Z
.end method

.method public abstract isAppNetWorkAccelerated()Z
.end method

.method public abstract isAppStartAccelerated()Z
.end method

.method public abstract isLowRamDevice()Z
.end method

.method public abstract isSupportAccelerate()Z
.end method

.method public abstract isSupportFeatureByType(Ljava/lang/String;)Z
.end method

.method public abstract registerCallBack(Lcom/transsion/tms/sdk/aidl/ITMSCallback;)Z
.end method

.method public abstract registerClient()Z
.end method

.method public abstract requestBindCpu(Ljava/lang/String;J)Z
.end method

.method public abstract requestBoost(Ljava/lang/String;ILjava/lang/String;)Z
.end method

.method public abstract requestRefreshMode(I)Z
.end method

.method public abstract requestResource(Ljava/lang/String;IZ)Z
.end method

.method public abstract requestUnbindCpu(J)Z
.end method

.method public abstract setForeground(Z)V
.end method

.method public abstract setMultilinkEnabledByPhone(Z)Z
.end method

.method public abstract startVibrator(Ljava/lang/String;IIII)V
.end method

.method public abstract stopVibrator()V
.end method

.method public abstract switchAppNetWorkAccelerated(ZLjava/lang/String;)Z
.end method

.method public abstract uploadAppInfo(Ljava/lang/String;)V
.end method
