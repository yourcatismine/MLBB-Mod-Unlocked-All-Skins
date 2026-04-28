.class public Lcom/muf/sdk/bytebench/SDKByteBench;
.super Ljava/lang/Object;
.source "SDKByteBench.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SDKByteBench"

.field private static featureMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/benchmark/port/BTCFeature;",
            ">;"
        }
    .end annotation
.end field

.field protected static sandbox:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Init(Landroid/content/Context;Ljava/lang/String;)V
    .locals 16

    move-object/from16 v0, p1

    const-string v1, "SDKByteBench"

    const-string v2, "Init, parameters: "

    invoke-static/range {p1 .. p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "appId"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const-string v5, "appName"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "appVersion"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "did"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string/jumbo v8, "uid"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "baseUrl"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object v11

    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v11, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v11, "sdk"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v11, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "bytebench"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string/jumbo v11, "sandbox"

    const/4 v12, 0x0

    invoke-virtual {v3, v11, v12}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v11

    sput-boolean v11, Lcom/muf/sdk/bytebench/SDKByteBench;->sandbox:Z

    const-string v11, "accessKey"

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string/jumbo v13, "secretKey"

    invoke-virtual {v3, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    sget-object v14, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v15, "features"

    invoke-virtual {v3, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v12, "gameObject"

    invoke-virtual {v3, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-boolean v12, Lcom/muf/sdk/bytebench/SDKByteBench;->sandbox:Z

    if-eqz v12, :cond_1

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    new-instance v0, Lcom/benchmark/ByteBenchConfiguration$Builder;

    invoke-direct {v0}, Lcom/benchmark/ByteBenchConfiguration$Builder;-><init>()V

    invoke-virtual {v0, v4}, Lcom/benchmark/ByteBenchConfiguration$Builder;->setAid(I)Lcom/benchmark/ByteBenchConfiguration$Builder;

    move-result-object v0

    invoke-virtual {v0, v5}, Lcom/benchmark/ByteBenchConfiguration$Builder;->setAppName(Ljava/lang/String;)Lcom/benchmark/ByteBenchConfiguration$Builder;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/benchmark/ByteBenchConfiguration$Builder;->setAppVersion(Ljava/lang/String;)Lcom/benchmark/ByteBenchConfiguration$Builder;

    move-result-object v0

    invoke-virtual {v0, v14}, Lcom/benchmark/ByteBenchConfiguration$Builder;->setDeviceModel(Ljava/lang/String;)Lcom/benchmark/ByteBenchConfiguration$Builder;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/benchmark/ByteBenchConfiguration$Builder;->setContext(Landroid/content/Context;)Lcom/benchmark/ByteBenchConfiguration$Builder;

    move-result-object v0

    invoke-virtual {v0, v10}, Lcom/benchmark/ByteBenchConfiguration$Builder;->setWorkspace(Ljava/lang/String;)Lcom/benchmark/ByteBenchConfiguration$Builder;

    move-result-object v0

    invoke-virtual {v0, v9}, Lcom/benchmark/ByteBenchConfiguration$Builder;->setBaseUrl(Ljava/lang/String;)Lcom/benchmark/ByteBenchConfiguration$Builder;

    move-result-object v0

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v0, v7}, Lcom/benchmark/ByteBenchConfiguration$Builder;->setDid(Ljava/lang/String;)Lcom/benchmark/ByteBenchConfiguration$Builder;

    :cond_2
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v0, v8}, Lcom/benchmark/ByteBenchConfiguration$Builder;->setUid(Ljava/lang/String;)Lcom/benchmark/ByteBenchConfiguration$Builder;

    :cond_3
    new-instance v2, Lcom/muf/sdk/bytebench/ByteBenchNetWorkImp;

    invoke-direct {v2}, Lcom/muf/sdk/bytebench/ByteBenchNetWorkImp;-><init>()V

    invoke-static {v2}, Lcom/benchmark/port/ByteBench;->registerNetworkImp(Lcom/benchmark/network/IByteBenchNetWorker;)V

    sget-boolean v2, Lcom/muf/sdk/bytebench/SDKByteBench;->sandbox:Z

    if-eqz v2, :cond_4

    const/16 v12, 0x1f

    goto :goto_0

    :cond_4
    const/4 v12, 0x0

    :goto_0
    invoke-virtual {v0, v12}, Lcom/benchmark/ByteBenchConfiguration$Builder;->setLogLevel(B)Lcom/benchmark/ByteBenchConfiguration$Builder;

    invoke-virtual {v0}, Lcom/benchmark/ByteBenchConfiguration$Builder;->build()Lcom/benchmark/ByteBenchConfiguration;

    move-result-object v0

    invoke-static {v0}, Lcom/benchmark/port/ByteBench;->init(Lcom/benchmark/ByteBenchConfiguration;)V

    new-instance v0, Lcom/benchmark/settings/StrategySettings$Builder;

    invoke-direct {v0}, Lcom/benchmark/settings/StrategySettings$Builder;-><init>()V

    invoke-virtual {v0, v11}, Lcom/benchmark/settings/StrategySettings$Builder;->setAccessKey(Ljava/lang/String;)Lcom/benchmark/settings/StrategySettings$Builder;

    move-result-object v0

    invoke-virtual {v0, v13}, Lcom/benchmark/settings/StrategySettings$Builder;->setSecretKey(Ljava/lang/String;)Lcom/benchmark/settings/StrategySettings$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/settings/StrategySettings$Builder;->build()Lcom/benchmark/settings/StrategySettings;

    move-result-object v0

    invoke-static {}, Lcom/benchmark/runtime/BTCStrategyManagement;->getInstance()Lcom/benchmark/runtime/BTCStrategyManagement;

    move-result-object v2

    invoke-virtual {v2, v4}, Lcom/benchmark/runtime/BTCStrategyManagement;->getByteBenchStrategy(I)Lcom/benchmark/port/IByteBenchStrategy;

    move-result-object v2

    invoke-interface {v2, v0}, Lcom/benchmark/port/IByteBenchStrategy;->init(Lcom/benchmark/settings/StrategySettings;)I

    invoke-static {v2, v3, v15}, Lcom/muf/sdk/bytebench/SDKByteBench;->getDeviceFeature(Lcom/benchmark/port/IByteBenchStrategy;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    sget-boolean v2, Lcom/muf/sdk/bytebench/SDKByteBench;->sandbox:Z

    if-eqz v2, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Init, Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_1
    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/muf/sdk/bytebench/SDKByteBench;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static getDeviceFeature(Lcom/benchmark/port/IByteBenchStrategy;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const-string v0, ";"

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length p2, v5

    new-array v3, p2, [Lcom/benchmark/port/BTCFeature;

    invoke-static {}, Lcom/muf/sdk/bytebench/SDKByteBench;->loadFeaturesMap()V

    const/4 p2, 0x0

    :goto_0
    array-length v0, v5

    if-ge p2, v0, :cond_2

    sget-object v0, Lcom/muf/sdk/bytebench/SDKByteBench;->featureMap:Ljava/util/Map;

    aget-object v1, v5, p2

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/benchmark/port/BTCFeature;

    aput-object v0, v3, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/muf/sdk/bytebench/SDKByteBench;->unLoadFeaturesMap()V

    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/muf/sdk/bytebench/SDKByteBench$1;

    move-object v1, v0

    move-object v2, p0

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/muf/sdk/bytebench/SDKByteBench$1;-><init>(Lcom/benchmark/port/IByteBenchStrategy;[Lcom/benchmark/port/BTCFeature;Landroid/os/Bundle;[Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p0, 0xfa0

    invoke-virtual {p2, v0, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static loadFeaturesMap()V
    .locals 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/muf/sdk/bytebench/SDKByteBench;->featureMap:Ljava/util/Map;

    const-string v1, "overall_score"

    sget-object v2, Lcom/benchmark/port/BTCFeature;->DEVICE_OVERALL_SCORE:Lcom/benchmark/port/BTCFeature;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/muf/sdk/bytebench/SDKByteBench;->featureMap:Ljava/util/Map;

    const-string v1, "cpu_score"

    sget-object v2, Lcom/benchmark/port/BTCFeature;->DEVICE_CPU_SCORE:Lcom/benchmark/port/BTCFeature;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/muf/sdk/bytebench/SDKByteBench;->featureMap:Ljava/util/Map;

    const-string v1, "gpu_score"

    sget-object v2, Lcom/benchmark/port/BTCFeature;->DEVICE_GPU_SCORE:Lcom/benchmark/port/BTCFeature;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/muf/sdk/bytebench/SDKByteBench;->featureMap:Ljava/util/Map;

    const-string v1, "memory_score"

    sget-object v2, Lcom/benchmark/port/BTCFeature;->DEVICE_MEMORY_SCORE:Lcom/benchmark/port/BTCFeature;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/muf/sdk/bytebench/SDKByteBench;->featureMap:Ljava/util/Map;

    const-string/jumbo v1, "video_score"

    sget-object v2, Lcom/benchmark/port/BTCFeature;->DEVICE_VIDEO_SCORE:Lcom/benchmark/port/BTCFeature;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/muf/sdk/bytebench/SDKByteBench;->featureMap:Ljava/util/Map;

    const-string v1, "io_score"

    sget-object v2, Lcom/benchmark/port/BTCFeature;->DEVICE_IO_SCORE:Lcom/benchmark/port/BTCFeature;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/muf/sdk/bytebench/SDKByteBench;->featureMap:Ljava/util/Map;

    const-string/jumbo v1, "video_play_scene"

    sget-object v2, Lcom/benchmark/port/BTCFeature;->DEVICE_VIDEO_PLAY_SCENE_SCORE:Lcom/benchmark/port/BTCFeature;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/muf/sdk/bytebench/SDKByteBench;->featureMap:Ljava/util/Map;

    const-string v1, "app_launch_scene"

    sget-object v2, Lcom/benchmark/port/BTCFeature;->DEVICE_APP_LAUNCH_SCENE_SCORE:Lcom/benchmark/port/BTCFeature;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/muf/sdk/bytebench/SDKByteBench;->featureMap:Ljava/util/Map;

    const-string/jumbo v1, "video_record_scene"

    sget-object v2, Lcom/benchmark/port/BTCFeature;->DEVICE_VIDEO_RECORD_SCENE_SCORE:Lcom/benchmark/port/BTCFeature;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    if-nez p2, :cond_2

    return-void

    :cond_2
    :try_start_0
    const-string v0, "com.unity3d.player.UnityPlayer"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "UnitySendMessage"

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const-class v4, Ljava/lang/String;

    const/4 v7, 0x2

    aput-object v4, v3, v7

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v5

    aput-object p1, v2, v6

    aput-object p2, v2, v7

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-boolean p1, Lcom/muf/sdk/bytebench/SDKByteBench;->sandbox:Z

    if-eqz p1, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "sendMessage, Throwable: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SDKByteBench"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    return-void
.end method

.method private static unLoadFeaturesMap()V
    .locals 1

    sget-object v0, Lcom/muf/sdk/bytebench/SDKByteBench;->featureMap:Ljava/util/Map;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lcom/muf/sdk/bytebench/SDKByteBench;->featureMap:Ljava/util/Map;

    return-void
.end method
