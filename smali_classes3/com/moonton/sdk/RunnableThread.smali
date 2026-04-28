.class public Lcom/moonton/sdk/RunnableThread;
.super Ljava/lang/Object;
.source "RunnableThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moonton/sdk/RunnableThread;->mContext:Landroid/content/Context;

    return-void
.end method

.method private addBoolean(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ")V"
        }
    .end annotation

    if-nez p3, :cond_0

    const-string p3, ""

    invoke-direct {p0, p1, p2, p3}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    int-to-long v0, p3

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/moonton/sdk/RunnableThread;->addLong(Ljava/util/Map;Ljava/lang/String;J)V

    return-void
.end method

.method private addLong(Ljava/util/Map;Ljava/lang/String;J)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "J)V"
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-gez v2, :cond_0

    const-string p3, ""

    invoke-direct {p0, p1, p2, p3}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {p3, p4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-nez p3, :cond_0

    :try_start_0
    const-string p3, ""

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "RunnableThread, run begin"

    const-string v1, "DeviceInformation"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lcom/moba/unityplugin/device/DeviceUtil;

    iget-object v2, p0, Lcom/moonton/sdk/RunnableThread;->mContext:Landroid/content/Context;

    invoke-direct {v0, v2}, Lcom/moba/unityplugin/device/DeviceUtil;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-string v3, "mac_md5"

    const-string v4, ""

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "android_id"

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "idfa"

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "idfv"

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "cpu_type"

    iget-object v4, v0, Lcom/moba/unityplugin/device/DeviceUtil;->abi:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "device_manufacturer"

    iget-object v4, v0, Lcom/moba/unityplugin/device/DeviceUtil;->deviceManufacturer:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "device_name"

    iget-object v4, v0, Lcom/moba/unityplugin/device/DeviceUtil;->deviceName:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "hardware_name"

    iget-object v4, v0, Lcom/moba/unityplugin/device/DeviceUtil;->hardwareName:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "device_type"

    iget-object v4, v0, Lcom/moba/unityplugin/device/DeviceUtil;->deviceType:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "display_height"

    iget-object v4, v0, Lcom/moba/unityplugin/device/DeviceUtil;->displayHeight:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "display_width"

    iget-object v4, v0, Lcom/moba/unityplugin/device/DeviceUtil;->displayWidth:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v3, "screen_density"

    iget-object v4, v0, Lcom/moba/unityplugin/device/DeviceUtil;->screenDensity:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v3, "screen_format"

    iget-object v4, v0, Lcom/moba/unityplugin/device/DeviceUtil;->screenFormat:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v3, "screen_size"

    iget-object v4, v0, Lcom/moba/unityplugin/device/DeviceUtil;->screenSize:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/moonton/sdk/RunnableThread;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/moba/unityplugin/device/Util;->getMcc(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "mcc"

    invoke-direct {p0, v2, v4, v3}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/moonton/sdk/RunnableThread;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/moba/unityplugin/device/Util;->getMnc(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "mnc"

    invoke-direct {p0, v2, v4, v3}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/moonton/sdk/RunnableThread;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/moba/unityplugin/device/Util;->getNetworkType(Landroid/content/Context;)I

    move-result v3

    int-to-long v3, v3

    const-string v5, "network_type"

    invoke-direct {p0, v2, v5, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addLong(Ljava/util/Map;Ljava/lang/String;J)V

    const-string v3, "country"

    iget-object v4, v0, Lcom/moba/unityplugin/device/DeviceUtil;->country:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "language"

    iget-object v4, v0, Lcom/moba/unityplugin/device/DeviceUtil;->language:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "os_build"

    iget-object v4, v0, Lcom/moba/unityplugin/device/DeviceUtil;->buildName:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "os_name"

    iget-object v4, v0, Lcom/moba/unityplugin/device/DeviceUtil;->osName:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "os_version"

    iget-object v4, v0, Lcom/moba/unityplugin/device/DeviceUtil;->osVersion:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v4}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/moonton/sdk/RunnableThread;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v3}, Lcom/moba/unityplugin/device/DeviceUtil;->reloadPlayIds(Landroid/content/Context;)V

    const-string v3, "gps_adid"

    iget-object v0, v0, Lcom/moba/unityplugin/device/DeviceUtil;->playAdId:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v0}, Lcom/moonton/sdk/RunnableThread;->addString(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/moonton/sdk/DeviceInformation;->SetParams(Ljava/util/Map;)V

    const-string v0, "RunnableThread, run end"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
