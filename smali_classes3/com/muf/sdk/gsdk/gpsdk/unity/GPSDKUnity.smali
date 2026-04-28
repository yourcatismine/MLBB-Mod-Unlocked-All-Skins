.class public final Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;
.super Ljava/lang/Object;
.source "GPSDKUnity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "GPSDKUnity"

.field private static volatile sInstance:Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static getInstance()Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;
    .locals 2

    sget-object v0, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;->sInstance:Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;

    if-nez v0, :cond_1

    const-class v0, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;->sInstance:Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;

    if-nez v1, :cond_0

    new-instance v1, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;

    invoke-direct {v1}, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;-><init>()V

    sput-object v1, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;->sInstance:Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;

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
    sget-object v0, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;->sInstance:Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;

    return-object v0
.end method

.method private static getJsonFromHashMap(Ljava/util/Map;)Ljava/lang/String;
    .locals 3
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

    sget-object v0, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getJsonFromHashMap, JsonParse Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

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

    sget-object p1, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "sendMessage, Throwable: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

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

    invoke-static {p2}, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;->getJsonFromHashMap(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public SetDebug(Z)V
    .locals 0

    invoke-static {p1}, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->setDebug(Z)V

    return-void
.end method

.method public SetSandbox(Z)V
    .locals 0

    invoke-static {p1}, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->setSandbox(Z)V

    return-void
.end method

.method public init(Landroid/content/Context;Ljava/lang/String;IZ)V
    .locals 0

    invoke-static {}, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->isSandbox()Z

    invoke-static {p1, p2, p3, p4}, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->init(Landroid/content/Context;Ljava/lang/String;IZ)V

    return-void
.end method

.method public isEmulator(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 1

    new-instance v0, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity$1;-><init>(Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, p3, p4}, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->isEmulator(Lcom/bytedance/gameprotect/IEmulatorCallback;J)V

    return-void
.end method

.method public reportRiskInfo(Ljava/lang/String;)V
    .locals 0

    invoke-static {p1}, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->reportRiskInfo(Ljava/lang/String;)V

    return-void
.end method

.method public setDeviceInfo(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p1, p2}, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->setDeviceInfo(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setNativeTypeBundle(Z)V
    .locals 0

    invoke-static {p1}, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->setNativeTypeBundle(Z)V

    return-void
.end method

.method public setPriority(I)V
    .locals 0

    invoke-static {p1}, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->setPriority(I)V

    return-void
.end method

.method public setUserInfo(ILjava/lang/String;JLjava/lang/String;)V
    .locals 0

    invoke-static {p1, p2, p3, p4, p5}, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->setUserInfo(ILjava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public startGPInterface()V
    .locals 0

    invoke-static {}, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->startGPInterface()V

    return-void
.end method
