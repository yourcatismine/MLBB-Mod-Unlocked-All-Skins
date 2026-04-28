.class public Lcom/bytedance/crash/MonitorCrashHandler;
.super Ljava/lang/Object;
.source "MonitorCrashHandler.java"


# static fields
.field private static b:Lcom/bytedance/crash/MonitorCrash;


# instance fields
.field protected a:Lcom/bytedance/crash/MonitorCrash;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Lcom/bytedance/crash/MonitorCrash;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    invoke-static {p0}, Lcom/bytedance/crash/entity/c;->register(Lcom/bytedance/crash/MonitorCrashHandler;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/task/b;->updateWhenChange()V

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/n;->checkAndUpdateConfigAsync(J)V

    return-void
.end method

.method private a()Lorg/json/JSONObject;
    .locals 7

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v1, v1, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-object v1, v1, Lcom/bytedance/crash/MonitorCrash$Config;->mPackageName:Ljava/lang/String;

    if-nez v1, :cond_1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x80

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v2, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-wide v2, v2, Lcom/bytedance/crash/MonitorCrash$Config;->mVersionInt:J

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-nez v6, :cond_0

    iget-object v2, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget v3, v1, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v3, v3

    iput-wide v3, v2, Lcom/bytedance/crash/MonitorCrash$Config;->mVersionInt:J

    :cond_0
    iget-object v2, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash$Config;->mVersionStr:Ljava/lang/String;

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    iput-object v1, v2, Lcom/bytedance/crash/MonitorCrash$Config;->mVersionStr:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v1, v1, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-object v1, v1, Lcom/bytedance/crash/MonitorCrash$Config;->mDeviceId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v1, v1, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getSettingManager()Lcom/bytedance/crash/runtime/r;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/crash/runtime/r;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/bytedance/crash/MonitorCrash$Config;->mDeviceId:Ljava/lang/String;

    :cond_2
    :try_start_1
    const-string v1, "aid"

    iget-object v2, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash$Config;->mAid:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "update_version_code"

    iget-object v2, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-wide v2, v2, Lcom/bytedance/crash/MonitorCrash$Config;->mVersionInt:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v1, "version_code"

    iget-object v2, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-wide v2, v2, Lcom/bytedance/crash/MonitorCrash$Config;->mVersionInt:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "app_version"

    iget-object v2, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash$Config;->mVersionStr:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "channel"

    iget-object v2, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash$Config;->mChannel:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "package"

    iget-object v2, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash$Config;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "device_id"

    iget-object v2, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash$Config;->mDeviceId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "user_id"

    iget-object v2, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v2, v2, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-wide v2, v2, Lcom/bytedance/crash/MonitorCrash$Config;->mUID:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "os"

    const-string v2, "Android"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v1, v1, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-object v1, v1, Lcom/bytedance/crash/MonitorCrash$Config;->mSoList:[Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iget-object v3, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v3, v3, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-object v3, v3, Lcom/bytedance/crash/MonitorCrash$Config;->mSoList:[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v4, :cond_3

    aget-object v6, v3, v5

    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    const-string v3, "so_list"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    const-string v1, "single_upload"

    invoke-virtual {p0}, Lcom/bytedance/crash/MonitorCrashHandler;->manuelUpload()Z

    move-result v3

    if-eqz v3, :cond_5

    const/4 v2, 0x1

    :cond_5
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v1

    invoke-static {v1}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :goto_2
    return-object v0
.end method

.method private a(Lcom/bytedance/crash/CrashType;)Lorg/json/JSONObject;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v0, v0, Lcom/bytedance/crash/MonitorCrash;->mCustomData:Lcom/bytedance/crash/AttachUserData;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v0, v0, Lcom/bytedance/crash/MonitorCrash;->mCustomData:Lcom/bytedance/crash/AttachUserData;

    invoke-interface {v0, p1}, Lcom/bytedance/crash/AttachUserData;->getUserData(Lcom/bytedance/crash/CrashType;)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_0

    return-object v1

    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    return-object v0

    :cond_1
    return-object v1
.end method

.method static synthetic a(Lcom/bytedance/crash/MonitorCrashHandler;)Lorg/json/JSONObject;
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/crash/MonitorCrashHandler;->a()Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static a(Landroid/content/Context;Lcom/bytedance/crash/MonitorCrash;)V
    .locals 3

    new-instance v0, Lcom/bytedance/crash/MonitorCrashHandler;

    invoke-direct {v0, p1}, Lcom/bytedance/crash/MonitorCrashHandler;-><init>(Lcom/bytedance/crash/MonitorCrash;)V

    sput-object p1, Lcom/bytedance/crash/MonitorCrashHandler;->b:Lcom/bytedance/crash/MonitorCrash;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Application;

    new-instance v2, Lcom/bytedance/crash/MonitorCrashHandler$1;

    invoke-direct {v2, v0, p1}, Lcom/bytedance/crash/MonitorCrashHandler$1;-><init>(Lcom/bytedance/crash/MonitorCrashHandler;Lcom/bytedance/crash/MonitorCrash;)V

    invoke-static {v1, p0, v2}, Lcom/bytedance/crash/NpthBus;->a(Landroid/app/Application;Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;)V

    return-void
.end method

.method static a(Lcom/bytedance/crash/MonitorCrash;)V
    .locals 1

    new-instance v0, Lcom/bytedance/crash/MonitorCrashHandler;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/MonitorCrashHandler;-><init>(Lcom/bytedance/crash/MonitorCrash;)V

    return-void
.end method

.method private b(Lcom/bytedance/crash/CrashType;)Lorg/json/JSONObject;
    .locals 1

    new-instance p1, Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v0, v0, Lcom/bytedance/crash/MonitorCrash;->mTagMap:Ljava/util/HashMap;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    return-object p1
.end method

.method public static getAppCrash()Lcom/bytedance/crash/MonitorCrash;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/MonitorCrashHandler;->b:Lcom/bytedance/crash/MonitorCrash;

    return-object v0
.end method


# virtual methods
.method public acceptAnr([Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 3

    iget-object v0, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    invoke-virtual {v0}, Lcom/bytedance/crash/MonitorCrash;->config()Lcom/bytedance/crash/MonitorCrash$Config;

    move-result-object v0

    iget-object v0, v0, Lcom/bytedance/crash/MonitorCrash$Config;->mPackageName:Ljava/lang/String;

    if-nez v0, :cond_0

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    new-instance v1, Lcom/bytedance/crash/util/ae$a;

    const/4 v2, 0x0

    array-length p1, p1

    invoke-direct {v1, v2, p1}, Lcom/bytedance/crash/util/ae$a;-><init>(II)V

    invoke-virtual {v1}, Lcom/bytedance/crash/util/ae$a;->toJson()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v0, v0, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-object v0, v0, Lcom/bytedance/crash/MonitorCrash$Config;->mPackageName:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/bytedance/crash/util/ae;->getMatchLines([Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public acceptJavaCrash([Ljava/lang/StackTraceElement;Ljava/lang/Throwable;)Lorg/json/JSONArray;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v0, v0, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-object v0, v0, Lcom/bytedance/crash/MonitorCrash$Config;->mPackageName:Ljava/lang/String;

    if-nez v0, :cond_0

    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    new-instance v0, Lcom/bytedance/crash/util/ae$a;

    const/4 v1, 0x0

    array-length p1, p1

    invoke-direct {v0, v1, p1}, Lcom/bytedance/crash/util/ae$a;-><init>(II)V

    invoke-virtual {v0}, Lcom/bytedance/crash/util/ae$a;->toJson()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1

    :cond_0
    if-eqz p2, :cond_2

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    iget-object p2, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object p2, p2, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-object p2, p2, Lcom/bytedance/crash/MonitorCrash$Config;->mPackageName:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/bytedance/crash/util/ae;->getMatchLines([Ljava/lang/StackTraceElement;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public checkToken(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public getAid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/MonitorCrashHandler;->a:Lcom/bytedance/crash/MonitorCrash;

    iget-object v0, v0, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-object v0, v0, Lcom/bytedance/crash/MonitorCrash$Config;->mAid:Ljava/lang/String;

    return-object v0
.end method

.method public getData(Lcom/bytedance/crash/CrashType;)Lorg/json/JSONObject;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/crash/MonitorCrashHandler;->getData(Lcom/bytedance/crash/CrashType;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public getData(Lcom/bytedance/crash/CrashType;Lorg/json/JSONArray;)Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "header"

    invoke-direct {p0}, Lcom/bytedance/crash/MonitorCrashHandler;->a()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p1, :cond_0

    const-string v1, "custom"

    invoke-direct {p0, p1}, Lcom/bytedance/crash/MonitorCrashHandler;->a(Lcom/bytedance/crash/CrashType;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "filters"

    invoke-direct {p0, p1}, Lcom/bytedance/crash/MonitorCrashHandler;->b(Lcom/bytedance/crash/CrashType;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    const-string p1, "line_num"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object v0
.end method

.method public getHeader()Lorg/json/JSONObject;
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/crash/MonitorCrashHandler;->a()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public getOnlyAidData(Lcom/bytedance/crash/CrashType;)Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "header"

    invoke-direct {p0}, Lcom/bytedance/crash/MonitorCrashHandler;->a()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p1, :cond_0

    const-string v1, "custom"

    invoke-direct {p0, p1}, Lcom/bytedance/crash/MonitorCrashHandler;->a(Lcom/bytedance/crash/CrashType;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "filters"

    invoke-direct {p0, p1}, Lcom/bytedance/crash/MonitorCrashHandler;->b(Lcom/bytedance/crash/CrashType;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-object v0
.end method

.method public manuelUpload()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
