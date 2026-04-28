.class public Lcom/muf/sdk/gsdk/crash/GPM;
.super Ljava/lang/Object;
.source "GPM.java"


# static fields
.field private static DEBUG:Z = false

.field private static final SP_GPM:Ljava/lang/String; = "__gpm__"

.field private static final SP_GPM_APPID:Ljava/lang/String; = "appid"

.field private static final SP_GPM_APP_NAME:Ljava/lang/String; = "appName"

.field private static final SP_GPM_APP_VERSION:Ljava/lang/String; = "app_version"

.field private static final SP_GPM_APP_VERSION_CODE:Ljava/lang/String; = "version_code"

.field private static final SP_GPM_CHANNEL:Ljava/lang/String; = "channel"

.field private static final SP_GPM_ENABLE:Ljava/lang/String; = "enable"

.field private static final SP_GPM_ENABLE_ALOG:Ljava/lang/String; = "__gpm__alog"

.field private static final SP_GPM_ENABLE_NEWANRMONITOR:Ljava/lang/String; = "__gpm__enableNewAnrMonitor"

.field private static final SP_GPM_SERVERREGION:Ljava/lang/String; = "serverRegion"

.field private static final SP_GPM_UPDATE_VERSION_CODE:Ljava/lang/String; = "update_version_code"

.field private static final SP_GPM_USERID:Ljava/lang/String; = "userid"

.field private static final SP_GPM_ZONEID:Ljava/lang/String; = "zoneid"

.field private static final TAG:Ljava/lang/String; = "GPM"

.field private static _deviceId:Ljava/lang/String; = null

.field private static _installId:Ljava/lang/String; = null

.field private static appId:Ljava/lang/String; = null

.field private static appName:Ljava/lang/String; = null

.field private static appVersion:Ljava/lang/String; = null

.field private static appVersionCode:Ljava/lang/String; = null

.field private static buildid:Ljava/util/Map; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static channel:Ljava/lang/String; = null

.field private static crashUploadHandler:Lcom/bytedance/crash/upload/CrashUploadHandler; = null

.field private static enable:Z = false

.field private static enableAlog:Z = false

.field private static enableNewAnrMonitor:Z = false

.field private static h:Landroid/os/Handler; = null

.field private static logger:Lcom/muf/sdk/gsdk/crash/Alog; = null

.field private static onDeviceConfigReadyListener:Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener; = null

.field private static onNetworkClientListener:Lcom/bytedance/ttgame/module/crash/OnNetworkClientListener; = null

.field private static running:Z = false

.field private static sContext:Landroid/content/Context; = null

.field private static serverRegion:I = 0x14

.field private static updateVersionCode:Ljava/lang/String;

.field private static userId:Ljava/lang/String;

.field private static zoneId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/muf/sdk/gsdk/crash/GPM$1;

    invoke-direct {v0}, Lcom/muf/sdk/gsdk/crash/GPM$1;-><init>()V

    sput-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->onDeviceConfigReadyListener:Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;

    new-instance v0, Lcom/muf/sdk/gsdk/crash/GPM$2;

    invoke-direct {v0}, Lcom/muf/sdk/gsdk/crash/GPM$2;-><init>()V

    sput-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->crashUploadHandler:Lcom/bytedance/crash/upload/CrashUploadHandler;

    new-instance v0, Lcom/muf/sdk/gsdk/crash/GPM$3;

    invoke-direct {v0}, Lcom/muf/sdk/gsdk/crash/GPM$3;-><init>()V

    sput-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->onNetworkClientListener:Lcom/bytedance/ttgame/module/crash/OnNetworkClientListener;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->buildid:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static AddCustomParams(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->sContext:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    new-instance v0, Lcom/muf/sdk/gsdk/crash/GPM$5;

    invoke-direct {v0, p0}, Lcom/muf/sdk/gsdk/crash/GPM$5;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/muf/sdk/gsdk/crash/GPM;->runOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static AddTags(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->sContext:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    new-instance v0, Lcom/muf/sdk/gsdk/crash/GPM$6;

    invoke-direct {v0, p0}, Lcom/muf/sdk/gsdk/crash/GPM$6;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/muf/sdk/gsdk/crash/GPM;->runOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static GetDeviceId()Ljava/lang/String;
    .locals 2

    sget-boolean v0, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GetDeviceId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/muf/sdk/gsdk/crash/GPM;->_deviceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GPM"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->_deviceId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, ""

    return-object v0

    :cond_1
    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->_deviceId:Ljava/lang/String;

    return-object v0
.end method

.method public static GetInstallId()Ljava/lang/String;
    .locals 2

    sget-boolean v0, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GetInstallId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/muf/sdk/gsdk/crash/GPM;->_installId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GPM"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->_installId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, ""

    return-object v0

    :cond_1
    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->_installId:Ljava/lang/String;

    return-object v0
.end method

.method public static InitConfig(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 10

    const-string v0, "1"

    const-string v1, "appName"

    const-string/jumbo v2, "serverRegion"

    const-string v3, "channel"

    const-string v4, "0"

    const-string v5, "CrashInitConfig, Exception: "

    sget-boolean v6, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    const-string v7, "GPM"

    if-eqz v6, :cond_0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "CrashInitConfig, parameter: "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    return-void

    :cond_1
    :try_start_0
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "debug"

    const/4 v8, 0x0

    invoke-virtual {v6, p1, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    const/4 v9, 0x1

    if-ne p1, v9, :cond_2

    goto :goto_0

    :cond_2
    const/4 v9, 0x0

    :goto_0
    sput-boolean v9, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    const-string p1, "__gpm__"

    invoke-virtual {p0, p1, v8}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "appid"

    const-string v8, "appId"

    const-string v9, "6571"

    invoke-virtual {v6, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {p0, p1, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string/jumbo p1, "zoneid"

    const-string/jumbo v8, "zoneId"

    invoke-virtual {v6, v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {p0, p1, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string/jumbo p1, "userid"

    const-string/jumbo v8, "userId"

    invoke-virtual {v6, v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, p1, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string p1, "and_usa"

    invoke-virtual {v6, v3, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    const-string p1, "20"

    invoke-virtual {v6, v2, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_2
    sget-boolean v2, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v7, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    const-string p1, "MobileLegends"

    invoke-virtual {v6, v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string p1, "app_version"

    const-string v1, "appVersion"

    const-string v2, "1.0"

    invoke-virtual {v6, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string/jumbo p1, "version_code"

    const-string v1, "appVersionCode"

    invoke-virtual {v6, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string/jumbo p1, "update_version_code"

    const-string/jumbo v1, "updateVersionCode"

    invoke-virtual {v6, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception p0

    sget-boolean p1, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    if-eqz p1, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_2
    return-void
.end method

.method public static InitJava(Landroid/app/Application;Ljava/lang/String;Z)V
    .locals 2

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->sContext:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {v0}, Lcom/muf/sdk/gsdk/crash/GPM;->loadLocalConfig(Landroid/content/Context;)V

    sget-boolean v0, Lcom/muf/sdk/gsdk/crash/GPM;->enable:Z

    if-nez v0, :cond_1

    return-void

    :cond_1
    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->h:Landroid/os/Handler;

    if-eqz v0, :cond_2

    return-void

    :cond_2
    sget-boolean v0, Lcom/muf/sdk/gsdk/crash/GPM;->enableAlog:Z

    if-eqz v0, :cond_3

    new-instance v0, Lcom/muf/sdk/gsdk/crash/Alog;

    invoke-direct {v0}, Lcom/muf/sdk/gsdk/crash/Alog;-><init>()V

    sput-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->logger:Lcom/muf/sdk/gsdk/crash/Alog;

    sget-boolean v1, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    invoke-virtual {v0, p0, v1}, Lcom/muf/sdk/gsdk/crash/Alog;->Init(Landroid/app/Application;Z)V

    :cond_3
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->h:Landroid/os/Handler;

    new-instance v0, Lcom/muf/sdk/gsdk/crash/GPM$4;

    invoke-direct {v0, p1, p2, p0}, Lcom/muf/sdk/gsdk/crash/GPM$4;-><init>(Ljava/lang/String;ZLandroid/app/Application;)V

    invoke-static {v0}, Lcom/muf/sdk/gsdk/crash/GPM;->runOnMainThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    sget-boolean p1, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    if-eqz p1, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Init 0, Exception:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "GPM"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_0
    return-void
.end method

.method public static LogE(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->logger:Lcom/muf/sdk/gsdk/crash/Alog;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0, p1}, Lcom/muf/sdk/gsdk/crash/Alog;->E(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static LogI(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->logger:Lcom/muf/sdk/gsdk/crash/Alog;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0, p1}, Lcom/muf/sdk/gsdk/crash/Alog;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static LogW(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->logger:Lcom/muf/sdk/gsdk/crash/Alog;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0, p1}, Lcom/muf/sdk/gsdk/crash/Alog;->W(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static declared-synchronized ReadBuildid(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    const-class v0, Lcom/muf/sdk/gsdk/crash/GPM;

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, ".so"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    sget-boolean p1, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    if-eqz p1, :cond_0

    const-string p1, "GPM"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ReadBuildid, soname: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " no found "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v0

    return-void

    :cond_1
    :try_start_1
    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/bytedance/ttgame/module/crash/CrashService;->getSoFileBuildId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "Unknown"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    sget-boolean v1, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    if-eqz v1, :cond_3

    const-string v1, "GPM"

    const-string v2, "ReadBuildid, soname: %s, buildid: %s "

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p0, v3, v4

    const/4 v4, 0x1

    aput-object p1, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    sget-object v1, Lcom/muf/sdk/gsdk/crash/GPM;->buildid:Ljava/util/Map;

    invoke-interface {v1, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    :cond_4
    :goto_0
    :try_start_2
    sget-boolean p1, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    if-eqz p1, :cond_5

    const-string p1, "GPM"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ReadBuildid, soname: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " cannot read buildid "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_5
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized SetBuildid()V
    .locals 8

    const-class v0, Lcom/muf/sdk/gsdk/crash/GPM;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/muf/sdk/gsdk/crash/GPM;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    sget-object v1, Lcom/muf/sdk/gsdk/crash/GPM;->buildid:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    sget-boolean v1, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    if-eqz v1, :cond_1

    const-string v1, "GPM"

    const-string v2, "SetBuildid, buildid is empty"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    monitor-exit v0

    return-void

    :cond_2
    :try_start_2
    sget-object v1, Lcom/muf/sdk/gsdk/crash/GPM;->buildid:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_3

    sget-object v1, Lcom/muf/sdk/gsdk/crash/GPM;->buildid:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-void

    :cond_3
    :try_start_3
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    sget-boolean v4, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    if-eqz v4, :cond_4

    const-string v4, "GPM"

    const-string v5, "SetBuildid, soname: %s buildid: %s"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v3, v6, v7

    const/4 v7, 0x1

    aput-object v2, v6, v7

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_1

    :cond_5
    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v4

    invoke-virtual {v4, v3, v2}, Lcom/bytedance/ttgame/module/crash/CrashService;->setSoFileBuildId(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :cond_6
    :goto_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method

.method public static SetDebug(Z)V
    .locals 0

    sput-boolean p0, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    return-void
.end method

.method public static SetEnable(I)V
    .locals 3

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->sContext:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "__gpm__"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_1

    const/4 v2, 0x1

    :cond_1
    const-string p0, "enable"

    invoke-interface {v0, p0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static SetScriptStackCallback(Lcom/bytedance/ttgame/module/crash/IScriptCallback;)V
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->sContext:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p0, :cond_1

    return-void

    :cond_1
    new-instance v0, Lcom/muf/sdk/gsdk/crash/GPM$7;

    invoke-direct {v0, p0}, Lcom/muf/sdk/gsdk/crash/GPM$7;-><init>(Lcom/bytedance/ttgame/module/crash/IScriptCallback;)V

    invoke-static {v0}, Lcom/muf/sdk/gsdk/crash/GPM;->runOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$0()Z
    .locals 1

    sget-boolean v0, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    return v0
.end method

.method static synthetic access$1(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/muf/sdk/gsdk/crash/GPM;->_deviceId:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$10()Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->onDeviceConfigReadyListener:Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;

    return-object v0
.end method

.method static synthetic access$11()Lcom/bytedance/crash/upload/CrashUploadHandler;
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->crashUploadHandler:Lcom/bytedance/crash/upload/CrashUploadHandler;

    return-object v0
.end method

.method static synthetic access$12()Lcom/bytedance/ttgame/module/crash/OnNetworkClientListener;
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->onNetworkClientListener:Lcom/bytedance/ttgame/module/crash/OnNetworkClientListener;

    return-object v0
.end method

.method static synthetic access$13()Z
    .locals 1

    sget-boolean v0, Lcom/muf/sdk/gsdk/crash/GPM;->enableNewAnrMonitor:Z

    return v0
.end method

.method static synthetic access$14()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->appVersionCode:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$15()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->appVersion:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$16()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->updateVersionCode:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$17(Z)V
    .locals 0

    sput-boolean p0, Lcom/muf/sdk/gsdk/crash/GPM;->running:Z

    return-void
.end method

.method static synthetic access$2(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/muf/sdk/gsdk/crash/GPM;->_installId:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$3(Lcom/bytedance/crash/CrashType;Lorg/json/JSONObject;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/muf/sdk/gsdk/crash/GPM;->writeCrashInfo(Lcom/bytedance/crash/CrashType;Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$4()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->sContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$5()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->appId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$6()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->channel:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$7()I
    .locals 1

    sget v0, Lcom/muf/sdk/gsdk/crash/GPM;->serverRegion:I

    return v0
.end method

.method static synthetic access$8()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->userId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$9()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->appName:Ljava/lang/String;

    return-object v0
.end method

.method private static loadLocalConfig(Landroid/content/Context;)V
    .locals 9

    const-string v0, "getExternalClientVersion"

    const-string v1, "__gpm__"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "enable"

    const/4 v4, 0x1

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/muf/sdk/gsdk/crash/GPM;->enable:Z

    const-string v3, "appid"

    const-string v5, "6571"

    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/muf/sdk/gsdk/crash/GPM;->appId:Ljava/lang/String;

    const-string/jumbo v3, "zoneid"

    const-string v5, "0"

    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/muf/sdk/gsdk/crash/GPM;->zoneId:Ljava/lang/String;

    const-string/jumbo v3, "userid"

    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/muf/sdk/gsdk/crash/GPM;->userId:Ljava/lang/String;

    const-string v3, "channel"

    const-string v6, ""

    invoke-interface {v1, v3, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/muf/sdk/gsdk/crash/GPM;->channel:Ljava/lang/String;

    const-string/jumbo v3, "serverRegion"

    const/16 v7, 0x14

    invoke-interface {v1, v3, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/muf/sdk/gsdk/crash/GPM;->serverRegion:I

    const-string v3, "appName"

    const-string v7, "MobileLegends"

    invoke-interface {v1, v3, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/muf/sdk/gsdk/crash/GPM;->appName:Ljava/lang/String;

    const-string v3, "app_version"

    const-string v7, "1.0"

    invoke-interface {v1, v3, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/muf/sdk/gsdk/crash/GPM;->appVersion:Ljava/lang/String;

    const-string/jumbo v3, "version_code"

    const-string v7, "1"

    invoke-interface {v1, v3, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/muf/sdk/gsdk/crash/GPM;->appVersionCode:Ljava/lang/String;

    const-string/jumbo v3, "update_version_code"

    invoke-interface {v1, v3, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/muf/sdk/gsdk/crash/GPM;->updateVersionCode:Ljava/lang/String;

    const-string v1, "__gpm__enableNewAnrMonitor"

    invoke-static {p0, v1, v5}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    sput-boolean v1, Lcom/muf/sdk/gsdk/crash/GPM;->enableNewAnrMonitor:Z

    const-string v1, "__gpm__alog"

    invoke-static {p0, v1, v5}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    sput-boolean v1, Lcom/muf/sdk/gsdk/crash/GPM;->enableAlog:Z

    sget-object v1, Lcom/muf/sdk/gsdk/crash/GPM;->appVersionCode:Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v3, "."

    if-eqz v1, :cond_2

    :try_start_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    sput-boolean v1, Lcom/muf/sdk/gsdk/crash/GPM;->enable:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    :goto_1
    sget-boolean v1, Lcom/muf/sdk/gsdk/crash/GPM;->enable:Z

    if-nez v1, :cond_1

    return-void

    :cond_1
    invoke-static {p0}, Lcom/muf/sdk/gsdk/crash/GPM;->readAppVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    sput-object p0, Lcom/muf/sdk/gsdk/crash/GPM;->appVersion:Ljava/lang/String;

    invoke-virtual {p0, v3, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/muf/sdk/gsdk/crash/GPM;->appVersionCode:Ljava/lang/String;

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getExternalClientVersion()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    :try_start_1
    const-class v5, Lcom/moba/unityplugin/AppInfo;

    new-array v7, v2, [Ljava/lang/Class;

    invoke-virtual {v5, v0, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v7, v2, [Ljava/lang/Object;

    invoke-virtual {v5, v1, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object p0, v5

    goto :goto_2

    :catch_0
    nop

    :goto_2
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    :try_start_2
    const-class v5, Lcom/moba/unityplugin/AppInfo;

    new-array v7, v4, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v2

    invoke-virtual {v5, v0, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v6, v4, v2

    invoke-virtual {v0, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-object p0, v0

    goto :goto_3

    :catch_1
    nop

    :cond_3
    :goto_3
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0, v3, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/muf/sdk/gsdk/crash/GPM;->updateVersionCode:Ljava/lang/String;

    :cond_4
    sget-object p0, Lcom/muf/sdk/gsdk/crash/GPM;->channel:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getChannel()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/muf/sdk/gsdk/crash/GPM;->channel:Ljava/lang/String;

    :cond_5
    sget-boolean p0, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    if-eqz p0, :cond_6

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "loadLocalConfig, enable:"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v0, Lcom/muf/sdk/gsdk/crash/GPM;->enable:Z

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "\tappId:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->appId:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\tzoneId:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->zoneId:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\tuserId:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->userId:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\tchannel:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->channel:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\tserverRegion:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Lcom/muf/sdk/gsdk/crash/GPM;->serverRegion:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " appName:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->appName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " appVersion:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->appVersion:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " appVersionCode:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->appVersionCode:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " updateVersionCode:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->updateVersionCode:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GPM"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    return-void
.end method

.method private static readAppVersionName(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "\\."

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v2, 0x3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    :goto_0
    if-lt v1, v0, :cond_0

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_0
    if-eqz v1, :cond_1

    const/16 v3, 0x2e

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    aget-object v3, p0, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-boolean v0, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "readAppVersionName, Exception: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GPM"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const-string p0, ""

    :goto_1
    return-object p0
.end method

.method private static runOnMainThread(Ljava/lang/Runnable;)V
    .locals 2

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->h:Landroid/os/Handler;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_1

    sget-object v0, Lcom/muf/sdk/gsdk/crash/GPM;->h:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_1
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void
.end method

.method private static writeCrashInfo(Lcom/bytedance/crash/CrashType;Lorg/json/JSONObject;)V
    .locals 8

    const-string/jumbo v0, "sys_memory_info"

    const-string v1, "memory_info"

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v2, Lcom/muf/sdk/gsdk/crash/GPM;->sContext:Landroid/content/Context;

    if-nez v2, :cond_1

    return-void

    :cond_1
    sget-object v2, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    if-ne v2, p0, :cond_2

    const-string p0, "anrTrace: "

    const-string v2, "ML-ANR.temp"

    goto :goto_0

    :cond_2
    const-string/jumbo p0, "stackTrace: "

    const-string v2, "ML-UncaughtException.temp"

    :goto_0
    :try_start_0
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    const-wide/16 v4, 0x0

    if-eqz v3, :cond_3

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string/jumbo v3, "totalPss"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    goto :goto_1

    :cond_3
    move-wide v6, v4

    :goto_1
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "availMem"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    :cond_4
    const-string/jumbo p1, "{\"totalPss\": %s, \"availMem\": %s}"

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v3, 0x0

    aput-object v1, v0, v3

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    sget-boolean v0, Lcom/muf/sdk/gsdk/crash/GPM;->DEBUG:Z

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "writeCrashInfo get json data, Exception: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GPM"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    const-string p1, ""

    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/muf/sdk/gsdk/crash/GPM$8;

    invoke-direct {v0, p0, v2}, Lcom/muf/sdk/gsdk/crash/GPM$8;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method
