.class public final Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;
.super Ljava/lang/Object;
.source "GNASDKUnity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "GNASDKUnity"

.field private static mGameObjectName:Ljava/lang/String;

.field private static volatile sInstance:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;


# instance fields
.field private mActivity:Landroid/app/Activity;

.field private mAppId:Ljava/lang/String;

.field private mAppName:Ljava/lang/String;

.field private mChannel:Ljava/lang/String;

.field private mDeviceId:Ljava/lang/String;

.field private mGameSdkAbsAdapter:Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

.field private mLogReportGameObjectMethodName:Ljava/lang/String;

.field private mTNCHoseFirst:Ljava/lang/String;

.field private mTNCHoseSecond:Ljava/lang/String;

.field private mTNCHoseThird:Ljava/lang/String;

.field private mUserId:Ljava/lang/String;

.field private mVersionCode:Ljava/lang/String;

.field private mVersionName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mActivity:Landroid/app/Activity;

    iput-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mGameSdkAbsAdapter:Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    const-string v0, ""

    iput-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mAppId:Ljava/lang/String;

    iput-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mDeviceId:Ljava/lang/String;

    iput-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mChannel:Ljava/lang/String;

    iput-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mAppName:Ljava/lang/String;

    iput-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mUserId:Ljava/lang/String;

    const-string v1, "16991001"

    iput-object v1, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mVersionCode:Ljava/lang/String;

    iput-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mVersionName:Ljava/lang/String;

    const-string/jumbo v0, "tnc16-alisg.isnssdk.com"

    iput-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mTNCHoseFirst:Ljava/lang/String;

    const-string/jumbo v0, "tnc16-alisg.byteoversea.com"

    iput-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mTNCHoseSecond:Ljava/lang/String;

    const-string/jumbo v0, "tnc16-useast1a.isnssdk.com"

    iput-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mTNCHoseThird:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$0(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mDeviceId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mUserId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$10(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mLogReportGameObjectMethodName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$11()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mGameObjectName:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$12(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mAppId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mAppName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$4(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mChannel:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$5(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mVersionCode:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$6(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mVersionName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$7(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mTNCHoseFirst:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$8(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mTNCHoseSecond:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$9(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mTNCHoseThird:Ljava/lang/String;

    return-object p0
.end method

.method public static getInstance()Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;
    .locals 2

    sget-object v0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->sInstance:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    if-nez v0, :cond_1

    const-class v0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->sInstance:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    if-nez v1, :cond_0

    new-instance v1, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    invoke-direct {v1}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;-><init>()V

    sput-object v1, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->sInstance:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->sInstance:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    return-object v0
.end method

.method private static getJsonFromHashMap(Ljava/util/Map;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getJsonFromHashMap, JsonParse Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GNASDKUnity"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string p0, ""

    :goto_0
    if-nez p0, :cond_0

    const-string/jumbo p0, "{}"

    :cond_0
    return-object p0
.end method

.method private static sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    if-nez p2, :cond_0

    const-string/jumbo p2, "{}"

    :cond_0
    :try_start_0
    const-string v0, "com.unity3d.player.UnityPlayer"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_1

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

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "sendMessage, Throwable: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "GNASDKUnity"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method private static sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-static {p2}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->getJsonFromHashMap(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public CancelNetDiagnosis()V
    .locals 1

    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->cancelNetDiagnosisRequest()V

    return-void
.end method

.method public CreateNetDiagnosis(Ljava/lang/String;)Z
    .locals 10

    const-string/jumbo v0, "timeout"

    const-string v1, "multiNetAction"

    const-string v2, "netDetectType"

    const-string/jumbo v3, "targets"

    const-string/jumbo v4, "target"

    const-string v5, "reqType"

    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object v6

    invoke-virtual {v6}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->isSandbox()Z

    move-result v6

    const-string v7, "GNASDKUnity"

    if-eqz v6, :cond_0

    const-string v6, "CreateNetDiagnosis"

    invoke-static {v7, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :try_start_0
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v9, ""

    if-eqz p1, :cond_1

    :try_start_1
    invoke-virtual {v8, v5, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, v5, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {v8, v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, v4, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {v8, v3, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, v3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {v8, v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, v2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {v8, v1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-virtual {v8, v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object p1

    invoke-virtual {p1, v6}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->createNetDiagnosisRequest(Ljava/util/HashMap;)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->isSandbox()Z

    move-result v0

    if-eqz v0, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CreateNetDiagnosis, Exception: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v7, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    const/4 p1, 0x0

    return p1
.end method

.method public DoDiagnosisDuringGaming(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->doDiagnosisDuringGaming(Ljava/lang/String;)V

    return-void
.end method

.method public DoExtraCommandNetDiagnosis(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->doExtraCommandNetDiagnosisRequest(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public Init(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 4

    const-string v0, ""

    const-string v1, "GNASDKUnity"

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->isSandbox()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Init, parametersJsonStr: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p2, "appId"

    invoke-virtual {v2, p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mAppId:Ljava/lang/String;

    const-string p2, "deviceId"

    invoke-virtual {v2, p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mDeviceId:Ljava/lang/String;

    const-string p2, "gameObjectName"

    invoke-virtual {v2, p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mGameObjectName:Ljava/lang/String;

    const-string p2, "channel"

    invoke-virtual {v2, p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mChannel:Ljava/lang/String;

    const-string p2, "appName"

    invoke-virtual {v2, p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mAppName:Ljava/lang/String;

    const-string/jumbo p2, "userId"

    invoke-virtual {v2, p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mUserId:Ljava/lang/String;

    const-string/jumbo p2, "versionName"

    invoke-virtual {v2, p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mVersionName:Ljava/lang/String;

    const-string/jumbo p2, "versionCode"

    invoke-virtual {v2, p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mVersionCode:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->isSandbox()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Init, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    iget-object p2, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mAppId:Ljava/lang/String;

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_1

    :cond_3
    iput-object p1, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mActivity:Landroid/app/Activity;

    iget-object p1, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mGameSdkAbsAdapter:Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    if-nez p1, :cond_4

    new-instance p1, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1TestGameSdkAdpater;

    iget-object p2, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mActivity:Landroid/app/Activity;

    invoke-direct {p1, p0, p2}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1TestGameSdkAdpater;-><init>(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;Landroid/content/Context;)V

    iput-object p1, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mGameSdkAbsAdapter:Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    :cond_4
    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object p1

    iget-object p2, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mGameSdkAbsAdapter:Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    invoke-virtual {p1, p2}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->init(Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;)V

    return-void

    :cond_5
    :goto_1
    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->isSandbox()Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "Init, mAppId is null or empty"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    return-void

    :cond_7
    :goto_2
    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->isSandbox()Z

    move-result p1

    if-eqz p1, :cond_8

    const-string p1, "Init, parametersJsonStr is null or empty"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    return-void
.end method

.method public MonitorBegin(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->monitorBegin(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public MonitorEnd(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->monitorEnd(Ljava/lang/String;)V

    return-void
.end method

.method public ReportUserLog(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->reportUserLog(Ljava/lang/String;)V

    return-void
.end method

.method public SetLogReportListener(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->isSandbox()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SetLogReportListener, gameObjectMethodName: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GNASDKUnity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iput-object p1, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->mLogReportGameObjectMethodName:Ljava/lang/String;

    return-void
.end method

.method public SetSandbox(Z)V
    .locals 1

    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->setSandbox(Z)V

    return-void
.end method

.method public SetUserExtraInfoNetDiagnosis(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->setUserExtraInfo(Ljava/lang/String;)V

    return-void
.end method

.method public StartNetDiagnosis(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object v0

    new-instance v1, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1;

    invoke-direct {v1, p0, p1}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1;-><init>(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->startNetDiagnosisRequest(Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisCallback;)V

    return-void
.end method
