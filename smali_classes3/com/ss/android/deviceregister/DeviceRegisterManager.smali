.class public Lcom/ss/android/deviceregister/DeviceRegisterManager;
.super Ljava/lang/Object;
.source "DeviceRegisterManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/deviceregister/DeviceRegisterManager$a;
    }
.end annotation


# static fields
.field private static volatile sAdIdConfig:Lcom/ss/android/deviceregister/k; = null

.field private static volatile sAppTraitCallback:Lcom/bytedance/bdinstall/intf/a; = null

.field private static volatile sAppVersionMinor:Ljava/lang/String; = null

.field private static sCheckPermissionBeforeCallSensitiveApi:Z = false

.field private static volatile sChildMode:Z = false

.field private static sContext:Landroid/content/Context; = null

.field private static volatile sDeleteSharedStorage:Z = false

.field private static sDeviceRequestId:Ljava/lang/String; = null

.field private static volatile sGaidMonitor:Lcom/ss/android/deviceregister/base/g; = null

.field private static sGaidTimeOut:J = 0x0L

.field private static volatile sIgnoreMigration:Z = false

.field private static volatile sInitGuard:Z = false

.field private static sInitWithActivity:Z = false

.field private static volatile sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager; = null

.field private static sIsLocalTest:Z = false

.field private static volatile sIsTouristMode:Z = false

.field private static final sLock:Ljava/lang/Object;

.field private static volatile sNeedSharedStorage:Z = false

.field private static sRetryCount:I = -0x1


# instance fields
.field private final mRegisterService:Lcom/ss/android/deviceregister/core/d;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/ss/android/deviceregister/k$a;

    invoke-direct {v0}, Lcom/ss/android/deviceregister/k$a;-><init>()V

    sput-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sAdIdConfig:Lcom/ss/android/deviceregister/k;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sCheckPermissionBeforeCallSensitiveApi:Z

    const-string v1, ""

    sput-object v1, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sAppVersionMinor:Ljava/lang/String;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sLock:Ljava/lang/Object;

    sput-boolean v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sDeleteSharedStorage:Z

    const/4 v1, 0x1

    sput-boolean v1, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sNeedSharedStorage:Z

    sput-boolean v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sChildMode:Z

    sput-boolean v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sIgnoreMigration:Z

    return-void
.end method

.method private constructor <init>(Z)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sput-boolean p1, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sChildMode:Z

    sget-boolean v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sIgnoreMigration:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/deviceregister/m;->a(Landroid/content/Context;)V

    :cond_0
    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/b;->doInDeviceRegisterInit(Landroid/content/Context;)V

    new-instance v0, Lcom/ss/android/deviceregister/core/d;

    sget-object v1, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sContext:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/ss/android/deviceregister/core/d;-><init>(Landroid/content/Context;Z)V

    iput-object v0, p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->mRegisterService:Lcom/ss/android/deviceregister/core/d;

    sget-boolean p1, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInitWithActivity:Z

    invoke-static {p1}, Lcom/ss/android/deviceregister/core/a;->setInitWithActivity(Z)V

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->setRegisterController(Lcom/ss/android/deviceregister/core/d;)V

    return-void
.end method

.method public static addCustomerHeaser(Landroid/os/Bundle;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/os/Bundle;->size()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/ss/android/deviceregister/core/e;->addCustomHeader(Landroid/os/Bundle;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static addOnDeviceConfigUpdateListener(Lcom/ss/android/deviceregister/DeviceRegisterManager$a;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/core/e;->addOnDeviceRegisterConfigUpdateListener(Lcom/ss/android/deviceregister/DeviceRegisterManager$a;)V

    return-void
.end method

.method public static checkPermissionBeforeCallSensitiveApi(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sCheckPermissionBeforeCallSensitiveApi:Z

    return-void
.end method

.method public static checkPermissionBeforeCallSensitiveApi()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sCheckPermissionBeforeCallSensitiveApi:Z

    return v0
.end method

.method public static clearDidAndIid(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    sget-boolean v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInitGuard:Z

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/ss/android/deviceregister/h;->getProvider(Landroid/content/Context;)Lcom/ss/android/deviceregister/core/cache/a;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/ss/android/deviceregister/f;

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->isLocalTest()Z

    move-result v1

    invoke-direct {v0, p0, v1}, Lcom/ss/android/deviceregister/f;-><init>(Landroid/content/Context;Z)V

    :goto_0
    instance-of v1, v0, Lcom/ss/android/deviceregister/f;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/ss/android/deviceregister/f;

    invoke-virtual {v0, p0, p1}, Lcom/ss/android/deviceregister/f;->clearDidAndIid(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    invoke-static {p0}, Lcom/ss/android/deviceregister/base/a;->getApplogStatsSp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "device_token"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static clearValue(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Lcom/ss/android/deviceregister/h;->getProvider(Landroid/content/Context;)Lcom/ss/android/deviceregister/core/cache/a;

    move-result-object p0

    instance-of v0, p0, Lcom/ss/android/deviceregister/f;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/ss/android/deviceregister/f;

    invoke-virtual {p0, p1}, Lcom/ss/android/deviceregister/f;->clear(Ljava/lang/String;)V

    :cond_0
    sget-object p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    invoke-direct {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->tryUpdateDeviceId()V

    return-void
.end method

.method public static clearWhenSwitchChildMode(Z)Z
    .locals 2

    sput-boolean p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sChildMode:Z

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->hasInit()Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->mRegisterService:Lcom/ss/android/deviceregister/core/d;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    sput-object v1, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sDeviceRequestId:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/ss/android/deviceregister/core/d;->clearWhenSwitchChildMode(Z)V

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static getAdIdConfig()Lcom/ss/android/deviceregister/k;
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sAdIdConfig:Lcom/ss/android/deviceregister/k;

    return-object v0
.end method

.method public static getAppTraitCallback()Lcom/bytedance/bdinstall/intf/a;
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sAppTraitCallback:Lcom/bytedance/bdinstall/intf/a;

    return-object v0
.end method

.method public static getAppVersionMinor()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sAppVersionMinor:Ljava/lang/String;

    return-object v0
.end method

.method public static getClientUDID()Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->mRegisterService:Lcom/ss/android/deviceregister/core/d;

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/d;->getClientUDID()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getClientUDID() called,return value : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    return-object v0
.end method

.method public static getClientUDIDWithBackup()Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    if-nez v0, :cond_0

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "clientudid"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getClientUDID()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getDeviceId()Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->mRegisterService:Lcom/ss/android/deviceregister/core/d;

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/d;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getDeviceId() called,return value : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    return-object v0
.end method

.method public static getDeviceIdWithBackup()Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    if-nez v0, :cond_0

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "device_id"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getGaidMonitor()Lcom/ss/android/deviceregister/base/g;
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sGaidMonitor:Lcom/ss/android/deviceregister/base/g;

    return-object v0
.end method

.method public static getGaidTimeOut()J
    .locals 2

    sget-wide v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sGaidTimeOut:J

    return-wide v0
.end method

.method public static getInstallId()Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->mRegisterService:Lcom/ss/android/deviceregister/core/d;

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/d;->getInstallId()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getInstallId() called,return value : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public static getInstallIdWithBackup()Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    if-nez v0, :cond_0

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "install_id"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getInstallId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getOpenIdWithBackup()Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    if-nez v0, :cond_0

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "openudid"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getOpenUdId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getOpenUdId()Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->mRegisterService:Lcom/ss/android/deviceregister/core/d;

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/d;->getOpenUdid()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getOpenUdId() called,return value : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    return-object v0
.end method

.method public static getRequestHeader()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sContext:Landroid/content/Context;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-static {v0}, Lcom/ss/android/deviceregister/base/a;->getApplogStatsSp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "device_token"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v2, "x-tt-dt"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method

.method public static getRequestId()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sDeviceRequestId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sDeviceRequestId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sDeviceRequestId:Ljava/lang/String;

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
    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sDeviceRequestId:Ljava/lang/String;

    return-object v0
.end method

.method public static getRetryCount()I
    .locals 1

    sget v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sRetryCount:I

    return v0
.end method

.method public static getSSIDs(Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    const-string v1, "install_id"

    const-string v2, "openudid"

    const-string v3, "device_id"

    if-eqz p0, :cond_5

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getOpenUdId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {p0, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getClientUDID()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string v2, "clientudid"

    invoke-interface {p0, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getInstallId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-interface {p0, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    return-void

    :cond_5
    :goto_0
    if-nez v0, :cond_8

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sContext:Landroid/content/Context;

    if-eqz v0, :cond_8

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v4, ""

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_6

    invoke-interface {p0, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sContext:Landroid/content/Context;

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getDeviceParamsSpName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    invoke-interface {p0, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    return-void
.end method

.method public static getSigHash(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/e;->getSigHash(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static hasInit()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInitGuard:Z

    return v0
.end method

.method static init(Landroid/content/Context;Z)V
    .locals 2

    if-eqz p0, :cond_3

    const/4 v0, 0x1

    sput-boolean v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInitGuard:Z

    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    sput-boolean v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInitWithActivity:Z

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sContext:Landroid/content/Context;

    sget-object p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    if-nez p0, :cond_2

    const-class p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    if-nez v0, :cond_1

    new-instance v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;

    invoke-direct {v0, p1}, Lcom/ss/android/deviceregister/DeviceRegisterManager;-><init>(Z)V

    sput-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    sget-object p1, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    iget-object p1, p1, Lcom/ss/android/deviceregister/DeviceRegisterManager;->mRegisterService:Lcom/ss/android/deviceregister/core/d;

    invoke-virtual {p1}, Lcom/ss/android/deviceregister/core/d;->init()V

    sget-object p1, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/ss/android/deviceregister/core/c;->setAccepted(Landroid/content/Context;)V

    :cond_1
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_2
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "DeviceRegister init, DeviceRegister : "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p1, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", process : "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    return-void

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "context = null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static isChildMode()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sChildMode:Z

    return v0
.end method

.method public static isDeleteSharedStorage()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sDeleteSharedStorage:Z

    return v0
.end method

.method public static isLocalTest()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sIsLocalTest:Z

    return v0
.end method

.method public static isNeedSharedStorage()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sNeedSharedStorage:Z

    return v0
.end method

.method public static isNewUserMode(Landroid/content/Context;)Z
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/h;->isNewUserMode(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static isTouristMode()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sIsTouristMode:Z

    return v0
.end method

.method public static onPause()V
    .locals 0

    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->onUpdateActivityTime()V

    return-void
.end method

.method public static onResume()V
    .locals 0

    invoke-static {}, Lcom/ss/android/deviceregister/core/e;->onUpdateActivityTime()V

    return-void
.end method

.method public static resetDidWhenSwitchChildMode(ZJLcom/ss/android/deviceregister/n;)V
    .locals 2

    sput-boolean p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sChildMode:Z

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->hasInit()Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->mRegisterService:Lcom/ss/android/deviceregister/core/d;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/ss/android/deviceregister/core/d;->resetDidWhenSwitchChildMode(ZJLcom/ss/android/deviceregister/n;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static saveAppTrack(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    sget-object v1, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->mRegisterService:Lcom/ss/android/deviceregister/core/d;

    invoke-virtual {v0, p0, p1}, Lcom/ss/android/deviceregister/core/d;->saveAppTrack(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static setAccount(Landroid/content/Context;Landroid/accounts/Account;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ss/android/deviceregister/h;->setAccount(Landroid/content/Context;Landroid/accounts/Account;)V

    return-void
.end method

.method public static setAdIdConfig(Lcom/ss/android/deviceregister/k;)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    :cond_0
    sput-object p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sAdIdConfig:Lcom/ss/android/deviceregister/k;

    return-void
.end method

.method public static setAnonymous(Z)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/a;->setAnonymous(Z)V

    return-void
.end method

.method public static setAntiCheatingSwitch(Z)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/core/a;->setAntiCheatingSwitch(Z)V

    return-void
.end method

.method public static setAppContext(Lcom/ss/android/common/a;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/e;->setAppContext(Lcom/ss/android/common/a;)V

    invoke-static {p0}, Lcom/ss/android/common/applog/NetUtil;->setAppContext(Lcom/ss/android/common/a;)V

    return-void
.end method

.method public static setAppId(I)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/e;->setAppId(I)V

    return-void
.end method

.method public static setAppTraitCallback(Lcom/bytedance/bdinstall/intf/a;)V
    .locals 0

    sput-object p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sAppTraitCallback:Lcom/bytedance/bdinstall/intf/a;

    return-void
.end method

.method public static setAppVersionMinor(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sAppVersionMinor:Ljava/lang/String;

    return-void
.end method

.method public static setChannel(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/e;->setChannel(Ljava/lang/String;)V

    return-void
.end method

.method public static setChildModeBeforeInit(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sChildMode:Z

    return-void
.end method

.method public static setContext(Landroid/content/Context;)V
    .locals 0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sContext:Landroid/content/Context;

    return-void
.end method

.method public static setContextAndUploader(Landroid/content/Context;Lcom/bytedance/applog/monitor/b;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ss/android/common/applog/AppLogMonitor;->initMonitor(Landroid/content/Context;Lcom/bytedance/applog/monitor/b;)V

    return-void
.end method

.method public static setCustomMonitor(Lcom/ss/android/deviceregister/base/c;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/core/e;->setCustomMonitor(Lcom/ss/android/deviceregister/base/c;)V

    return-void
.end method

.method public static setCustomVersion(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/e;->setCustomVersion(Ljava/lang/String;)V

    return-void
.end method

.method public static setDeviceRegisterURL([Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/core/a;->setDeviceRegisterURL([Ljava/lang/String;)V

    return-void
.end method

.method public static setForbidReportPhoneDetailInfo(Z)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/e;->setForbidReportPhoneDetailInfo(Z)V

    return-void
.end method

.method public static setGaidMonitor(Lcom/ss/android/deviceregister/base/g;)V
    .locals 0

    sput-object p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sGaidMonitor:Lcom/ss/android/deviceregister/base/g;

    return-void
.end method

.method public static setGaidTimeOut(J)V
    .locals 0

    sput-wide p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sGaidTimeOut:J

    return-void
.end method

.method public static setILogDepend(Lcom/ss/android/deviceregister/base/d;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/core/e;->setILogDepend(Lcom/ss/android/deviceregister/base/d;)V

    return-void
.end method

.method public static setIgnoreMigration(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sIgnoreMigration:Z

    return-void
.end method

.method public static setInitWithActivity(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInitWithActivity:Z

    return-void
.end method

.method public static setLocalTest(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sIsLocalTest:Z

    return-void
.end method

.method public static setNewUserMode(Landroid/content/Context;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ss/android/deviceregister/h;->setNewUserMode(Landroid/content/Context;Z)V

    return-void
.end method

.method public static setPreInstallChannelCallback(Lcom/ss/android/deviceregister/o;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/core/e;->setPreInstallChannelCallback(Lcom/ss/android/deviceregister/o;)V

    return-void
.end method

.method public static setRetryCount(I)V
    .locals 0

    sput p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sRetryCount:I

    return-void
.end method

.method public static setSDKVersion(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/e;->setSDKVersion(Ljava/lang/String;)V

    return-void
.end method

.method public static setSharedStorageConfig(ZZ)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sNeedSharedStorage:Z

    sput-boolean p1, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sDeleteSharedStorage:Z

    return-void
.end method

.method public static setTouristMode(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sIsTouristMode:Z

    return-void
.end method

.method public static setUseGoogleAdId(Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method private tryUpdateDeviceId()V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->mRegisterService:Lcom/ss/android/deviceregister/core/d;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/d;->tryUpdateDeviceId()V

    :cond_0
    return-void
.end method

.method public static tryWaitDeviceIdInit()V
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/deviceregister/core/e;->tryWaitDeviceInit(Landroid/content/Context;)V

    return-void
.end method

.method public static updateDeviceInfo()V
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->mRegisterService:Lcom/ss/android/deviceregister/core/d;

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/d;->updateDeviceInfo()V

    const-string/jumbo v0, "updateDeviceInfo call  device_register"

    invoke-static {v0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static updateDidAndIid()V
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->sInstance:Lcom/ss/android/deviceregister/DeviceRegisterManager;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->mRegisterService:Lcom/ss/android/deviceregister/core/d;

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/d;->tryUpdateDeviceId()V

    const-string/jumbo v0, "updateDidAndIid call  device_register"

    invoke-static {v0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public stop()V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/deviceregister/DeviceRegisterManager;->mRegisterService:Lcom/ss/android/deviceregister/core/d;

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/d;->stop()V

    return-void
.end method
