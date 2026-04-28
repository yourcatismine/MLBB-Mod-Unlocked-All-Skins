.class public Lcom/ttnet/gsdk/org/chromium/net/AndroidDeviceBasicInfo;
.super Ljava/lang/Object;
.source "AndroidDeviceBasicInfo.java"


# annotations
.annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/JNINamespace;
    value = "net::android"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCpuCores()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/CpuUtils;->getCPUCores()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getCpuModel()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/CpuUtils;->getCPUModel()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getDeviceModel()Ljava/lang/String;
    .locals 1

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    return-object v0
.end method

.method public static getGpuModel()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/GpuUtils;->getGPUModel()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getTotalMemoryGB()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/MemoryUtils;->getTotalMemoryGB()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static initDeviceScorer()V
    .locals 2

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/net/AndroidDeviceBasicInfo$1;

    invoke-direct {v0}, Lcom/ttnet/gsdk/org/chromium/net/AndroidDeviceBasicInfo$1;-><init>()V

    sget-object v1, Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/org/chromium/net/AndroidDeviceBasicInfo$1;->executeOnExecutor(Ljava/util/concurrent/Executor;)Lcom/ttnet/gsdk/org/chromium/base/task/AsyncTask;

    return-void
.end method
