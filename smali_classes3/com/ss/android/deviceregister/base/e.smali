.class public Lcom/ss/android/deviceregister/base/e;
.super Ljava/lang/Object;
.source "RegistrationHeaderHelper.java"


# static fields
.field private static A:Ljava/lang/String; = null

.field private static B:Lcom/ss/android/common/a; = null

.field private static C:Ljava/lang/String; = null

.field private static D:Ljava/lang/String; = null

.field private static E:I = 0x0

.field private static F:I = 0x0

.field private static G:Ljava/lang/String; = null

.field private static H:Ljava/lang/String; = "2.15.0"

.field private static I:Ljava/util/concurrent/ConcurrentHashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static J:Z = false

.field private static volatile K:Lorg/json/JSONObject; = null

.field public static final KEY_APP_LANGUAGE:Ljava/lang/String; = "app_language"

.field public static final KEY_APP_REGION:Ljava/lang/String; = "app_region"

.field public static final KEY_APP_VERSION:Ljava/lang/String; = "app_version"

.field public static final KEY_CDID:Ljava/lang/String; = "cdid"

.field public static final KEY_GOOGLE_AID:Ljava/lang/String; = "google_aid"

.field public static final KEY_GOOGLE_AID_LIMIT:Ljava/lang/String; = "gaid_limited"

.field public static final KEY_NEW_USER_MODE:Ljava/lang/String; = "new_user_mode"

.field public static final KEY_NOT_REQUEST_SENDER:Ljava/lang/String; = "not_request_sender"

.field public static final KEY_OS:Ljava/lang/String; = "os"

.field public static final KEY_OS_API:Ljava/lang/String; = "os_api"

.field public static final KEY_OS_VERSION:Ljava/lang/String; = "os_version"

.field public static final KEY_PACKAGE:Ljava/lang/String; = "package"

.field public static final KEY_REAL_PACKAGE_NAME:Ljava/lang/String; = "real_package_name"

.field public static final KEY_REGISON:Ljava/lang/String; = "region"

.field public static final KEY_SDK_VERSION:Ljava/lang/String; = "sdk_version"

.field public static final KEY_SIM_REGION:Ljava/lang/String; = "sim_region"

.field public static final KEY_TIMEZONE_NAME:Ljava/lang/String; = "tz_name"

.field public static final KEY_TIMEZONE_OFFSET:Ljava/lang/String; = "tz_offset"

.field public static final KEY_VERSION_CODE:Ljava/lang/String; = "version_code"

.field private static L:Ljava/lang/String; = null

.field private static M:Ljava/lang/String; = null

.field private static N:Ljava/lang/String; = null

.field private static O:Ljava/lang/String; = null

.field private static final P:Ljava/lang/Object;

.field private static Q:Lcom/ss/android/deviceregister/core/d; = null

.field private static R:Lcom/ss/android/deviceregister/base/d; = null

.field private static S:Z = false

.field public static final SP_KEY_APP_LANGUAGE:Ljava/lang/String; = "app_language"

.field public static final SP_KEY_APP_REGION:Ljava/lang/String; = "app_region"

.field public static final SP_KEY_GOOGLE_AID:Ljava/lang/String; = "google_aid"

.field private static T:Ljava/lang/String; = null

.field private static U:Ljava/lang/String; = null

.field private static volatile V:Z = false

.field private static W:Ljava/util/concurrent/ConcurrentHashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field static final a:Ljava/lang/String; = "appkey"

.field static final b:Ljava/lang/String; = "sig_hash"

.field static final c:Ljava/lang/String; = "sdk_target_version"

.field static final d:Ljava/lang/String; = "git_hash"

.field static final e:Ljava/lang/String; = "channel"

.field static final f:Ljava/lang/String; = "display_name"

.field static final g:Ljava/lang/String; = "timezone"

.field static final h:Ljava/lang/String; = "access"

.field static final i:Ljava/lang/String; = "rom"

.field static final j:Ljava/lang/String; = "device_model"

.field static final k:Ljava/lang/String; = "device_brand"

.field static final l:Ljava/lang/String; = "device_manufacturer"

.field static final m:Ljava/lang/String; = "cpu_abi"

.field static final n:Ljava/lang/String; = "language"

.field static final o:Ljava/lang/String; = "resolution"

.field static final p:Ljava/lang/String; = "display_density"

.field static final q:Ljava/lang/String; = "density_dpi"

.field static final r:Ljava/lang/String; = "carrier"

.field static final s:Ljava/lang/String; = "mcc_mnc"

.field static final t:Ljava/lang/String; = "release_build"

.field static final u:Ljava/lang/String; = "update_version_code"

.field static final v:Ljava/lang/String; = "manifest_version_code"

.field static final w:Ljava/lang/String; = "rom_version"

.field static final x:Ljava/lang/String; = "app_version_minor"

.field private static final y:Ljava/lang/String; = "app_track"

.field private static final z:I = 0x140


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/ss/android/deviceregister/base/e;->I:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/ss/android/deviceregister/base/e;->J:Z

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Lcom/ss/android/deviceregister/base/e;->P:Ljava/lang/Object;

    sput-boolean v0, Lcom/ss/android/deviceregister/base/e;->S:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 1

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/e;->getSigHash(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    :try_start_0
    const-string/jumbo v0, "sig_hash"

    invoke-virtual {p1, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private static a(Ljava/lang/Throwable;)V
    .locals 3

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->B:Lcom/ss/android/common/a;

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v1, Lcom/ss/android/deviceregister/base/e;->R:Lcom/ss/android/deviceregister/base/d;

    invoke-interface {v0}, Lcom/ss/android/common/a;->getContext()Landroid/content/Context;

    if-eqz p0, :cond_1

    if-eqz v1, :cond_1

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string/jumbo v2, "stack"

    invoke-virtual {v0, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    const-string p0, "device_register"

    invoke-interface {v1, p0, v0}, Lcom/ss/android/deviceregister/base/d;->onDeviceRegisterEvent(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_1
    return-void
.end method

.method public static addCustomHeader(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->I:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static clearHeaderCache()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/ss/android/deviceregister/base/e;->K:Lorg/json/JSONObject;

    return-void
.end method

.method public static copy(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 3

    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    :try_start_0
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static filterHeader(Lorg/json/JSONObject;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/b;->filterHeader(Lorg/json/JSONObject;)V

    return-void
.end method

.method public static getAppId()I
    .locals 1

    sget v0, Lcom/ss/android/deviceregister/base/e;->F:I

    if-gtz v0, :cond_0

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->B:Lcom/ss/android/common/a;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/ss/android/common/a;->getAid()I

    :cond_0
    sget v0, Lcom/ss/android/deviceregister/base/e;->F:I

    return v0
.end method

.method public static getChannel()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->A:Ljava/lang/String;

    return-object v0
.end method

.method public static getChannelCompat(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->A:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object p0, Lcom/ss/android/deviceregister/base/e;->A:Ljava/lang/String;

    return-object p0

    :cond_0
    sget-object v0, Lcom/ss/android/deviceregister/base/e;->B:Lcom/ss/android/common/a;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/ss/android/common/a;->getTweakedChannel()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x80

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz p0, :cond_2

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/b;->a(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ss/android/deviceregister/base/e;->A:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getCustomVersion()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->D:Ljava/lang/String;

    return-object v0
.end method

.method public static getFakePackage()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->U:Ljava/lang/String;

    return-object v0
.end method

.method public static getHeader(Landroid/content/Context;Lorg/json/JSONObject;Z)Z
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    sget-object v5, Lcom/ss/android/deviceregister/base/e;->P:Ljava/lang/Object;

    monitor-enter v5

    :try_start_0
    sget-object v0, Lcom/ss/android/deviceregister/base/e;->K:Lorg/json/JSONObject;

    const/4 v6, 0x1

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/ss/android/deviceregister/base/e;->V:Z

    if-ne v0, v3, :cond_0

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->K:Lorg/json/JSONObject;

    invoke-static {v0, v2}, Lcom/ss/android/deviceregister/base/e;->copy(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    monitor-exit v5

    return v6

    :cond_0
    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->isTouristMode()Z

    move-result v5

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const/4 v8, 0x0

    :try_start_1
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_a

    :try_start_2
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/16 v10, 0x80

    invoke-virtual {v0, v9, v10}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    sget-object v10, Lcom/ss/android/deviceregister/base/e;->A:Ljava/lang/String;

    if-eqz v10, :cond_1

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_1

    const-string v10, "channel"

    sget-object v11, Lcom/ss/android/deviceregister/base/e;->A:Ljava/lang/String;

    invoke-interface {v4, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    const-string v10, ""

    if-eqz v0, :cond_2

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_2

    const-string v10, "channel"

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/b;->a(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v4, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    :goto_0
    const-string v10, ""

    if-eqz v0, :cond_3

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_3

    const-string v11, "appkey"

    invoke-virtual {v0, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v11, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_3
    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->a(Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_1
    sget-object v0, Lcom/ss/android/deviceregister/base/e;->U:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "package"

    sget-object v10, Lcom/ss/android/deviceregister/base/e;->U:Ljava/lang/String;

    invoke-interface {v4, v0, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v10, "real_package_name"

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v10, v11}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->addCustomerHeaser(Landroid/os/Bundle;)V

    goto :goto_2

    :cond_4
    const-string v0, "package"

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v4, v0, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_2
    sget-object v0, Lcom/ss/android/deviceregister/base/e;->B:Lcom/ss/android/common/a;

    if-eqz v0, :cond_5

    invoke-interface {v0}, Lcom/ss/android/common/a;->getVersion()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/android/deviceregister/base/e;->C:Ljava/lang/String;

    :cond_5
    sget-object v0, Lcom/ss/android/deviceregister/base/e;->D:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->D:Ljava/lang/String;

    sput-object v0, Lcom/ss/android/deviceregister/base/e;->C:Ljava/lang/String;

    :cond_6
    const-string v0, "app_version"

    sget-object v10, Lcom/ss/android/deviceregister/base/e;->C:Ljava/lang/String;

    invoke-interface {v4, v0, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->B:Lcom/ss/android/common/a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/ss/android/common/a;->getVersionCode()I

    move-result v0

    sput v0, Lcom/ss/android/deviceregister/base/e;->E:I

    :cond_7
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v9, v8}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v9, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v9, :cond_8

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->labelRes:I

    if-lez v0, :cond_8

    const-string v9, "display_name"

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_8
    sget-object v0, Lcom/ss/android/deviceregister/base/e;->B:Lcom/ss/android/common/a;

    if-eqz v0, :cond_c

    invoke-interface {v0}, Lcom/ss/android/common/a;->getUpdateVersionCode()I

    move-result v0

    if-lez v0, :cond_9

    const-string/jumbo v9, "update_version_code"

    invoke-virtual {v7, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_9
    sget-object v0, Lcom/ss/android/deviceregister/base/e;->B:Lcom/ss/android/common/a;

    invoke-interface {v0}, Lcom/ss/android/common/a;->getManifestVersionCode()I

    move-result v0

    if-lez v0, :cond_a

    const-string v9, "manifest_version_code"

    invoke-virtual {v7, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_a
    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getAppVersionMinor()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "app_version_minor"

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getAppVersionMinor()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_3

    :cond_b
    const-string v0, "app_version_minor"

    const-string v9, ""

    invoke-virtual {v7, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_a

    :cond_c
    :goto_3
    const-string v0, "channel"

    const-string v9, "appkey"

    const-string v10, "package"

    const-string v11, "app_version"

    filled-new-array {v0, v9, v10, v11}, [Ljava/lang/String;

    move-result-object v0

    :try_start_4
    sget v9, Lcom/ss/android/deviceregister/base/e;->F:I

    if-nez v9, :cond_d

    sget-object v9, Lcom/ss/android/deviceregister/base/e;->B:Lcom/ss/android/common/a;

    if-eqz v9, :cond_d

    invoke-interface {v9}, Lcom/ss/android/common/a;->getAid()I

    move-result v9

    sput v9, Lcom/ss/android/deviceregister/base/e;->F:I

    :cond_d
    const-string v9, "aid"

    sget v10, Lcom/ss/android/deviceregister/base/e;->F:I

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/4 v9, 0x0

    :goto_4
    const/4 v10, 0x4

    if-ge v9, v10, :cond_10

    aget-object v10, v0, v9

    invoke-interface {v4, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_e

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "init fail empty field: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V

    const-string v11, "appkey"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_f

    return v8

    :cond_e
    invoke-virtual {v7, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_f
    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_10
    const-string/jumbo v0, "version_code"

    sget v4, Lcom/ss/android/deviceregister/base/e;->E:I

    invoke-virtual {v7, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v0, "sdk_version"

    sget-object v4, Lcom/ss/android/deviceregister/base/e;->H:Ljava/lang/String;

    invoke-virtual {v7, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v0, "sdk_target_version"

    const/16 v4, 0x1d

    invoke-virtual {v7, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "git_hash"

    const-string v4, "a238bf5c"

    invoke-virtual {v7, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "os"

    const-string v4, "Android"

    invoke-virtual {v7, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "os_version"

    sget-object v4, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v7, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "os_api"

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v7, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "device_model"

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v7, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "device_brand"

    sget-object v4, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v7, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "device_manufacturer"

    sget-object v4, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v7, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "cpu_abi"

    sget-object v4, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    invoke-virtual {v7, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->G:Ljava/lang/String;

    if-nez v0, :cond_11

    const-string v0, ""

    :cond_11
    const-string v4, "release_build"

    invoke-virtual {v7, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_5

    :catch_1
    move-exception v0

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->a(Ljava/lang/Throwable;)V

    :goto_5
    :try_start_5
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v4, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    const-string v9, "density_dpi"

    invoke-virtual {v7, v9, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/16 v9, 0x78

    if-eq v4, v9, :cond_14

    const/16 v9, 0xf0

    if-eq v4, v9, :cond_13

    const/16 v9, 0x140

    if-eq v4, v9, :cond_12

    const-string v4, "mdpi"

    goto :goto_6

    :cond_12
    const-string/jumbo v4, "xhdpi"

    goto :goto_6

    :cond_13
    const-string v4, "hdpi"

    goto :goto_6

    :cond_14
    const-string v4, "ldpi"

    :goto_6
    const-string v9, "display_density"

    invoke-virtual {v7, v9, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v4, "resolution"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget v10, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v10, "x"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_7

    :catch_2
    move-exception v0

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->a(Ljava/lang/Throwable;)V

    :goto_7
    invoke-static/range {p0 .. p0}, Lcom/ss/android/deviceregister/base/a;->getApplogStatsSp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    :try_start_6
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_15

    const-string v9, "language"

    invoke-virtual {v7, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_15
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v0

    int-to-float v0, v0

    const/high16 v9, 0x3f800000    # 1.0f

    mul-float v0, v0, v9

    const v9, 0x4a5bba00    # 3600000.0f

    div-float/2addr v0, v9

    const/high16 v9, -0x3ec00000    # -12.0f

    cmpg-float v10, v0, v9

    if-gez v10, :cond_16

    const/high16 v0, -0x3ec00000    # -12.0f

    :cond_16
    const/high16 v9, 0x41400000    # 12.0f

    cmpl-float v10, v0, v9

    if-lez v10, :cond_17

    const/high16 v0, 0x41400000    # 12.0f

    :cond_17
    const-string/jumbo v9, "timezone"

    float-to-double v10, v0

    invoke-virtual {v7, v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    invoke-static/range {p0 .. p0}, Lcom/bytedance/common/utility/l;->getNetworkAccessType(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_18

    const-string v9, "access"

    invoke-virtual {v7, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_8

    :catch_3
    move-exception v0

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->a(Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_18
    :goto_8
    :try_start_7
    sget-object v0, Lcom/ss/android/deviceregister/base/e;->I:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1a

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->I:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    if-nez v9, :cond_19

    goto :goto_9

    :cond_19
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v7, v10, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_9

    :cond_1a
    const-string v0, "not_request_sender"

    sget-boolean v9, Lcom/ss/android/deviceregister/base/e;->J:Z

    if-eqz v9, :cond_1b

    const/4 v9, 0x1

    goto :goto_a

    :cond_1b
    const/4 v9, 0x0

    :goto_a
    invoke-virtual {v7, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4

    goto :goto_b

    :catch_4
    move-exception v0

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->a(Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_b
    :try_start_8
    const-string v0, "phone"

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_1c

    const-string v10, "carrier"

    invoke-virtual {v7, v10, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1c
    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_1d

    const-string v9, "mcc_mnc"

    invoke-virtual {v7, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_5

    goto :goto_c

    :catch_5
    move-exception v0

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->a(Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1d
    :goto_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :try_start_9
    invoke-static {}, Lcom/ss/android/common/util/d;->isMiui()Z

    move-result v9

    if-eqz v9, :cond_1e

    const-string v9, "MIUI-"

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_d

    :cond_1e
    invoke-static {}, Lcom/ss/android/common/util/d;->isFlyme()Z

    move-result v9

    if-eqz v9, :cond_1f

    const-string v9, "FLYME-"

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_d

    :cond_1f
    invoke-static {}, Lcom/ss/android/common/util/d;->getEmuiInfo()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/ss/android/deviceregister/utils/e;->isHwOrHonor(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_20

    const-string v10, "EMUI-"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_20
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_21

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "-"

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_21
    :goto_d
    sget-object v9, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_22

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/android/deviceregister/base/e;->N:Ljava/lang/String;

    const-string/jumbo v9, "rom"

    invoke-virtual {v7, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    goto :goto_e

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->a(Ljava/lang/Throwable;)V

    :cond_22
    :goto_e
    :try_start_a
    invoke-static {}, Lcom/ss/android/deviceregister/utils/e;->getRomInfo()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_23

    const-string/jumbo v9, "rom_version"

    invoke-virtual {v7, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    goto :goto_f

    :catchall_1
    move-exception v0

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->a(Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_23
    :goto_f
    :try_start_b
    invoke-static/range {p0 .. p0}, Lcom/ss/android/deviceregister/utils/a;->get(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_24

    const-string v9, "cdid"

    invoke-virtual {v7, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    goto :goto_10

    :catchall_2
    move-exception v0

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->a(Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_24
    :goto_10
    invoke-static {v1, v7}, Lcom/ss/android/deviceregister/base/e;->a(Landroid/content/Context;Lorg/json/JSONObject;)V

    const-string v0, "app_language"

    const/4 v9, 0x0

    invoke-interface {v4, v0, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v10, "app_region"

    invoke-interface {v4, v10, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :try_start_c
    invoke-static {}, Lcom/ss/android/c;->getAppLanguage()Ljava/lang/String;

    move-result-object v10

    invoke-static {}, Lcom/ss/android/c;->getAppRegion()Ljava/lang/String;

    move-result-object v11

    if-nez v3, :cond_29

    if-nez v5, :cond_29

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getGaidTimeOut()J

    move-result-wide v12

    const-wide/16 v14, 0x0

    cmp-long v16, v12, v14

    if-eqz v16, :cond_25

    const/4 v14, 0x1

    goto :goto_11

    :cond_25
    const/4 v14, 0x0

    :goto_11
    if-eqz v14, :cond_26

    invoke-static {v1, v12, v13}, Lcom/ss/android/deviceregister/utils/c;->getGaid(Landroid/content/Context;J)Landroid/util/Pair;

    move-result-object v12

    goto :goto_12

    :cond_26
    invoke-static/range {p0 .. p0}, Lcom/ss/android/deviceregister/i;->getGaid(Landroid/content/Context;)Landroid/util/Pair;

    move-result-object v12

    :goto_12
    invoke-static/range {p0 .. p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->isNewUserMode(Landroid/content/Context;)Z

    move-result v13

    if-nez v13, :cond_29

    if-eqz v12, :cond_29

    iget-object v13, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v13, :cond_27

    iget-object v13, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v13, Ljava/lang/Boolean;

    invoke-virtual {v13}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    if-eqz v13, :cond_27

    const/4 v13, 0x1

    goto :goto_13

    :cond_27
    const/4 v13, 0x0

    :goto_13
    const-string v14, "gaid_limited"

    if-eqz v13, :cond_28

    const/4 v13, 0x1

    goto :goto_14

    :cond_28
    const/4 v13, 0x0

    :goto_14
    invoke-virtual {v7, v14, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v13, "google_aid"

    iget-object v12, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v7, v13, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_29
    invoke-static {v10}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_2a

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_2a

    move-object v0, v10

    const/4 v10, 0x1

    goto :goto_15

    :cond_2a
    const/4 v10, 0x0

    :goto_15
    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_2b

    const-string v12, "app_language"

    invoke-virtual {v7, v12, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2b
    invoke-static {v11}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_2c

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_2c

    move-object v9, v11

    const/4 v8, 0x1

    :cond_2c
    invoke-static {v9}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_2d

    const-string v11, "app_region"

    invoke-virtual {v7, v11, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2d
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    if-eqz v10, :cond_2e

    const-string v12, "app_language"

    invoke-interface {v11, v12, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_2e
    if-eqz v8, :cond_2f

    const-string v0, "app_region"

    invoke-interface {v11, v0, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_2f
    if-nez v10, :cond_30

    if-eqz v8, :cond_31

    :cond_30
    invoke-interface {v11}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    goto :goto_16

    :catchall_3
    move-exception v0

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->a(Ljava/lang/Throwable;)V

    :cond_31
    :goto_16
    const-string v0, "app_track"

    const-string v8, ""

    invoke-interface {v4, v0, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/android/deviceregister/base/e;->O:Ljava/lang/String;

    :try_start_d
    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_32

    const-string v0, "app_track"

    new-instance v4, Lorg/json/JSONObject;

    sget-object v8, Lcom/ss/android/deviceregister/base/e;->O:Ljava/lang/String;

    invoke-direct {v4, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    goto :goto_17

    :catchall_4
    move-exception v0

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->a(Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_32
    :goto_17
    sget-object v0, Lcom/ss/android/deviceregister/base/e;->Q:Lcom/ss/android/deviceregister/core/d;

    if-eqz v0, :cond_36

    :try_start_e
    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/d;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_33

    const-string v4, "device_id"

    invoke-virtual {v7, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_33
    if-nez v3, :cond_34

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->Q:Lcom/ss/android/deviceregister/core/d;

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/d;->getOpenUdid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_34

    const-string v4, "openudid"

    invoke-virtual {v7, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_34
    sget-object v0, Lcom/ss/android/deviceregister/base/e;->Q:Lcom/ss/android/deviceregister/core/d;

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/d;->getInstallId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_35

    const-string v4, "install_id"

    invoke-virtual {v7, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_35
    sget-object v0, Lcom/ss/android/deviceregister/base/e;->Q:Lcom/ss/android/deviceregister/core/d;

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/d;->getClientUDID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_36

    const-string v4, "clientudid"

    invoke-virtual {v7, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_6

    goto :goto_18

    :catch_6
    move-exception v0

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->a(Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_36
    :goto_18
    invoke-static/range {p0 .. p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->isNewUserMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_37

    :try_start_f
    const-string v0, "new_user_mode"

    invoke-virtual {v7, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_f
    .catch Lorg/json/JSONException; {:try_start_f .. :try_end_f} :catch_7

    goto :goto_19

    :catch_7
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_37
    :goto_19
    sget-object v0, Lcom/ss/android/deviceregister/base/e;->W:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v0, :cond_39

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_38
    :goto_1a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    :try_start_10
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_38

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_10 .. :try_end_10} :catch_8

    goto :goto_1a

    :catch_8
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_1a

    :cond_39
    :try_start_11
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3a

    const-string v4, "region"

    invoke-virtual {v7, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3a
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3b

    const-string/jumbo v4, "tz_name"

    invoke-virtual {v7, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3b
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v0, v8, v9}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v0

    div-int/lit16 v0, v0, 0x3e8

    const-string/jumbo v4, "tz_offset"

    invoke-virtual {v7, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "phone"

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimCountryIso()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3c

    const-string/jumbo v4, "sim_region"

    invoke-virtual {v7, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    goto :goto_1b

    :catchall_5
    move-exception v0

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->a(Ljava/lang/Throwable;)V

    :cond_3c
    :goto_1b
    if-nez v3, :cond_3d

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->Q:Lcom/ss/android/deviceregister/core/d;

    invoke-static {}, Lcom/ss/android/deviceregister/base/e;->reportPhoneDetailInfo()Z

    move-result v4

    invoke-static {v1, v0, v7, v4, v5}, Lcom/ss/android/deviceregister/base/b;->a(Landroid/content/Context;Lcom/ss/android/deviceregister/core/d;Lorg/json/JSONObject;ZZ)V

    :cond_3d
    sget-object v0, Lcom/ss/android/deviceregister/base/e;->T:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3e

    :try_start_12
    const-string v0, "old_did"

    sget-object v1, Lcom/ss/android/deviceregister/base/e;->T:Ljava/lang/String;

    invoke-virtual {v7, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_12
    .catch Lorg/json/JSONException; {:try_start_12 .. :try_end_12} :catch_9

    goto :goto_1c

    :catch_9
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_3e
    :goto_1c
    sget-object v1, Lcom/ss/android/deviceregister/base/e;->P:Ljava/lang/Object;

    monitor-enter v1

    :try_start_13
    sput-object v7, Lcom/ss/android/deviceregister/base/e;->K:Lorg/json/JSONObject;

    sput-boolean v3, Lcom/ss/android/deviceregister/base/e;->V:Z

    invoke-static {v7, v2}, Lcom/ss/android/deviceregister/base/e;->copy(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    monitor-exit v1

    return v6

    :catchall_6
    move-exception v0

    monitor-exit v1
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_6

    throw v0

    :catch_a
    move-exception v0

    const-string v1, "init exception: "

    invoke-static {v1, v0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->a(Ljava/lang/Throwable;)V

    return v8

    :catchall_7
    move-exception v0

    :try_start_14
    monitor-exit v5
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_7

    goto :goto_1e

    :goto_1d
    throw v0

    :goto_1e
    goto :goto_1d
.end method

.method public static getReleaseBuild()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->G:Ljava/lang/String;

    return-object v0
.end method

.method public static getSigHash(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->L:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-eqz p0, :cond_3

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x40

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-eqz p0, :cond_2

    iget-object v0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    if-eqz v0, :cond_2

    iget-object v0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length v0, v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    const/4 v0, 0x0

    aget-object p0, p0, v0

    if-nez p0, :cond_1

    sget-object p0, Lcom/ss/android/deviceregister/base/e;->L:Ljava/lang/String;

    return-object p0

    :cond_1
    invoke-virtual {p0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/common/utility/f;->md5Hex([B)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ss/android/deviceregister/base/e;->L:Ljava/lang/String;

    goto :goto_1

    :cond_2
    :goto_0
    sget-object p0, Lcom/ss/android/deviceregister/base/e;->L:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const-string v0, "failed to inst package sianature: "

    invoke-static {v0, p0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    sget-object p0, Lcom/ss/android/deviceregister/base/e;->L:Ljava/lang/String;

    return-object p0
.end method

.method public static getUserAgent(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->M:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/a;->getApplogStatsSp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string/jumbo v0, "user_agent"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ss/android/deviceregister/base/e;->M:Ljava/lang/String;

    :cond_0
    sget-object p0, Lcom/ss/android/deviceregister/base/e;->M:Ljava/lang/String;

    return-object p0
.end method

.method public static getVersionCode()I
    .locals 1

    sget v0, Lcom/ss/android/deviceregister/base/e;->E:I

    if-gtz v0, :cond_0

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->B:Lcom/ss/android/common/a;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/ss/android/common/a;->getVersionCode()I

    move-result v0

    sput v0, Lcom/ss/android/deviceregister/base/e;->E:I

    :cond_0
    sget v0, Lcom/ss/android/deviceregister/base/e;->E:I

    return v0
.end method

.method public static getVersionName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->C:Ljava/lang/String;

    return-object v0
.end method

.method public static putCommonHeader(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "put header : key = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", val = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->W:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/ss/android/deviceregister/base/e;->W:Ljava/util/concurrent/ConcurrentHashMap;

    :cond_1
    sget-object v0, Lcom/ss/android/deviceregister/base/e;->W:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    :goto_0
    return-void
.end method

.method public static putCommonHeaders(Ljava/util/HashMap;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/ss/android/deviceregister/base/e;->putCommonHeader(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static reportPhoneDetailInfo()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/deviceregister/base/e;->S:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public static saveAppTrack(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    :try_start_0
    invoke-static {p0}, Lcom/ss/android/deviceregister/base/a;->getApplogStatsSp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "app_track"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static setAppContext(Lcom/ss/android/common/a;)V
    .locals 0

    sput-object p0, Lcom/ss/android/deviceregister/base/e;->B:Lcom/ss/android/common/a;

    return-void
.end method

.method public static setAppId(I)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sput p0, Lcom/ss/android/deviceregister/base/e;->F:I

    return-void
.end method

.method public static setChannel(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/ss/android/deviceregister/base/e;->A:Ljava/lang/String;

    return-void
.end method

.method public static setCustomVersion(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/ss/android/deviceregister/base/e;->D:Ljava/lang/String;

    return-void
.end method

.method public static setFakePackage(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/ss/android/deviceregister/base/e;->U:Ljava/lang/String;

    return-void
.end method

.method public static setForbidReportPhoneDetailInfo(Z)V
    .locals 1

    sput-boolean p0, Lcom/ss/android/deviceregister/base/e;->S:Z

    sget-object p0, Lcom/ss/android/deviceregister/base/e;->K:Lorg/json/JSONObject;

    if-eqz p0, :cond_0

    sget-object p0, Lcom/ss/android/deviceregister/base/e;->P:Ljava/lang/Object;

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/ss/android/deviceregister/base/e;->K:Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->filterHeader(Lorg/json/JSONObject;)V

    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_0
    :goto_0
    return-void
.end method

.method public static setILogDepend(Lcom/ss/android/deviceregister/base/d;)V
    .locals 0

    sput-object p0, Lcom/ss/android/deviceregister/base/e;->R:Lcom/ss/android/deviceregister/base/d;

    return-void
.end method

.method public static setIsNotRequestSender(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/deviceregister/base/e;->J:Z

    return-void
.end method

.method public static setOldDeviceId(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/ss/android/deviceregister/base/e;->T:Ljava/lang/String;

    return-void
.end method

.method public static setRegisterController(Lcom/ss/android/deviceregister/core/d;)V
    .locals 0

    sput-object p0, Lcom/ss/android/deviceregister/base/e;->Q:Lcom/ss/android/deviceregister/core/d;

    return-void
.end method

.method public static setReleaseBuild(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/ss/android/deviceregister/base/e;->G:Ljava/lang/String;

    return-void
.end method

.method public static setSDKVersion(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/ss/android/deviceregister/base/e;->H:Ljava/lang/String;

    return-void
.end method

.method public static setUserAgent(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->M:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sput-object p1, Lcom/ss/android/deviceregister/base/e;->M:Ljava/lang/String;

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/a;->getApplogStatsSp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string/jumbo v0, "user_agent"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_0
    return-void
.end method

.method public static updateHeaderDidAndIid(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    sget-object v0, Lcom/ss/android/deviceregister/base/e;->P:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/android/deviceregister/base/e;->K:Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    :try_start_1
    sget-object v1, Lcom/ss/android/deviceregister/base/e;->K:Lorg/json/JSONObject;

    const-string v2, "device_id"

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object p0, Lcom/ss/android/deviceregister/base/e;->K:Lorg/json/JSONObject;

    const-string v1, "install_id"

    invoke-virtual {p0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p0

    :try_start_2
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method
