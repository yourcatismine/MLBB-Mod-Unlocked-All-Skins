.class public Lcom/ss/android/common/applog/TeaAgent;
.super Ljava/lang/Object;
.source "TeaAgent.java"


# static fields
.field public static final EVENT_V1_CATEGORY:Ljava/lang/String; = "event_v1"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static activeUser(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->activeUser(Landroid/content/Context;)V

    return-void
.end method

.method public static addSessionHook(Lcom/ss/android/common/applog/AppLog$ILogSessionHook;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->addSessionHook(Lcom/ss/android/common/applog/AppLog$ILogSessionHook;)V

    return-void
.end method

.method public static clearDidAndIid(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ss/android/common/applog/AppLog;->clearDidAndIid(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static getAbSDKVersion()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getAbSDKVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getAppVersionMinor()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getAppVersionMinor()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getClientUDID()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getClientId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getHeaderCopy()Lorg/json/JSONObject;
    .locals 1

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getHeaderCopy()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public static getInstallId()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getInstallId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getSSIDs(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->getSSIDs(Ljava/util/Map;)V

    return-void
.end method

.method public static getServerDeviceId()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getServerDeviceId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getSessionKey()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getSessionKey()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getSigHash(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->getSigHash(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static init(Lcom/ss/android/common/applog/TeaConfig;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/TeaAgentHelper;->init(Lcom/ss/android/common/applog/TeaConfig;)V

    return-void
.end method

.method public static onActivityCreate(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->onActivityCreate(Landroid/content/Context;)V

    return-void
.end method

.method public static onActivityCreate(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->onActivityCreate(Ljava/lang/String;)V

    return-void
.end method

.method public static onAppQuit()V
    .locals 0

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->onAppQuit()V

    return-void
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;)V
    .locals 10

    const-string v1, "event_v1"

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v2, p1

    invoke-static/range {v0 .. v9}, Lcom/ss/android/common/applog/TeaAgent;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V

    return-void
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    const-string v1, "event_v1"

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    invoke-static/range {v0 .. v9}, Lcom/ss/android/common/applog/TeaAgent;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V

    return-void
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V
    .locals 10

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    move-wide/from16 v6, p6

    invoke-static/range {v0 .. v9}, Lcom/ss/android/common/applog/TeaAgent;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V

    return-void
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLorg/json/JSONObject;)V
    .locals 10

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    move-wide/from16 v6, p6

    move-object/from16 v9, p8

    invoke-static/range {v0 .. v9}, Lcom/ss/android/common/applog/TeaAgent;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V

    return-void
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZ)V
    .locals 10

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    move-wide/from16 v6, p6

    move/from16 v8, p8

    invoke-static/range {v0 .. v9}, Lcom/ss/android/common/applog/TeaAgent;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V

    return-void
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V
    .locals 0

    invoke-static/range {p0 .. p9}, Lcom/ss/android/common/applog/AppLog;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V

    return-void
.end method

.method public static onPause(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->onPause(Landroid/content/Context;)V

    return-void
.end method

.method public static onPause(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/ss/android/common/applog/AppLog;->onPause(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method public static onQuit()V
    .locals 0

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->onQuit()V

    return-void
.end method

.method public static onResume(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->onResume(Landroid/content/Context;)V

    return-void
.end method

.method public static onResume(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/ss/android/common/applog/AppLog;->onResume(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method public static onTaskPause(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/task/c;->inst(Landroid/content/Context;)Lcom/ss/android/common/applog/task/c;

    move-result-object p0

    invoke-virtual {p0}, Lcom/ss/android/common/applog/task/c;->onTaskPause()V

    return-void
.end method

.method public static onTaskResume(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/task/c;->inst(Landroid/content/Context;)Lcom/ss/android/common/applog/task/c;

    move-result-object p0

    invoke-virtual {p0}, Lcom/ss/android/common/applog/task/c;->onTaskResume()V

    return-void
.end method

.method public static recordMiscLog(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/ss/android/common/applog/AppLog;->recordMiscLog(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static registerGlobalEventCallback(Lcom/ss/android/common/applog/GlobalEventCallback;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->registerGlobalEventCallback(Lcom/ss/android/common/applog/GlobalEventCallback;)V

    return-void
.end method

.method public static removeSessionHook(Lcom/ss/android/common/applog/AppLog$ILogSessionHook;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->removeSessionHook(Lcom/ss/android/common/applog/AppLog$ILogSessionHook;)V

    return-void
.end method

.method public static setAbSDKVersion(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->setAbSDKVersion(Ljava/lang/String;)V

    return-void
.end method

.method public static setAccount(Landroid/content/Context;Landroid/accounts/Account;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ss/android/common/applog/AppLog;->setAccount(Landroid/content/Context;Landroid/accounts/Account;)V

    return-void
.end method

.method public static setAppVersionMinor(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->setAppVersionMinor(Ljava/lang/String;)V

    return-void
.end method

.method public static setConfigUpdateListener(Lcom/ss/android/common/applog/AppLog$ConfigUpdateListenerEnhanced;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->setConfigUpdateListener(Lcom/ss/android/common/applog/AppLog$ConfigUpdateListenerEnhanced;)V

    return-void
.end method

.method public static setDefaultUserAgent(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->setDefaultUserAgent(Ljava/lang/String;)V

    return-void
.end method

.method public static setSessionHook(Lcom/ss/android/common/applog/AppLog$ILogSessionHook;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->setSessionHook(Lcom/ss/android/common/applog/AppLog$ILogSessionHook;)V

    return-void
.end method

.method public static setSessionKey(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->setSessionKey(Ljava/lang/String;)V

    return-void
.end method

.method public static tryWaitDeviceInit()V
    .locals 0

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->tryWaitDeviceInit()V

    return-void
.end method
