.class public Lcom/transsion/tms/sdk/aidl/ITMSServer$Default;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/tms/sdk/aidl/ITMSServer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/transsion/tms/sdk/aidl/ITMSServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public appStartCompleted()V
    .locals 0

    return-void
.end method

.method public asBinder()Landroid/os/IBinder;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public cancelAllRequest()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public cancelRequest(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public getDeviceTemperature(Ljava/lang/String;)F
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public getServerVersion()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public isAcceleratedEnabled(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public isAppNetWorkAccelerated()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isAppStartAccelerated()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isLowRamDevice()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isSupportAccelerate()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isSupportFeatureByType(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public registerCallBack(Lcom/transsion/tms/sdk/aidl/ITMSCallback;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public registerClient()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public requestBindCpu(Ljava/lang/String;J)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public requestBoost(Ljava/lang/String;ILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public requestRefreshMode(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public requestResource(Ljava/lang/String;IZ)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public requestUnbindCpu(J)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setForeground(Z)V
    .locals 0

    return-void
.end method

.method public setMultilinkEnabledByPhone(Z)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public startVibrator(Ljava/lang/String;IIII)V
    .locals 0

    return-void
.end method

.method public stopVibrator()V
    .locals 0

    return-void
.end method

.method public switchAppNetWorkAccelerated(ZLjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public uploadAppInfo(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
