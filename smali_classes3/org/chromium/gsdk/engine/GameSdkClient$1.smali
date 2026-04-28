.class final Lorg/chromium/gsdk/engine/GameSdkClient$1;
.super Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;
.source "GameSdkClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/chromium/gsdk/engine/GameSdkClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getAppInfo()Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;
    .locals 4

    new-instance v0, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;

    invoke-direct {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;-><init>()V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getUserId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setUserId(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getAppId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setAppId(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getOSApi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setOSApi(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setDeviceId(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getNetAccessType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setNetAccessType(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getVersionCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setVersionCode(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getDeviceType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setDeviceType(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getAppName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setAppName(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getSdkAppId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setSdkAppID(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getSdkVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setSdkVersion(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getChannel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setChannel(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getOSVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setOSVersion(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getDevicePlatform()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setDevicePlatform(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getDeviceBrand()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setDeviceBrand(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getDeviceModel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setDeviceModel(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getVersionName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setVersionName(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getUpdateVersionCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setUpdateVersionCode(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getManifestVersionCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setManifestVersionCode(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getAbi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setAbi(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getTNCHostFirst()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setHostFirst(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getTNCHostSecond()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setHostSecond(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getTNCHostThird()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setHostThird(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->isMainProcess()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setIsMainProcess(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getStoreIdc()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setStoreIdc(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getRegion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setRegion(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getSysRegion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setSysRegion(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getCarrierRegion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setCarrierRegion(Ljava/lang/String;)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getClsReportHosts()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    new-array v3, v2, [Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setClsReportHosts([Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getClsSettingHosts()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setClsSettingHosts([Ljava/lang/String;)V

    :cond_1
    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getSecret()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;->setSecret(Ljava/lang/String;)V

    return-object v0
.end method
